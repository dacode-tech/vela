; ModuleID = 'bootstrap/stage2/src/ffi/core.vl'
source_filename = "bootstrap/stage2/src/ffi/core.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.FfiCheck = type { i8, i64 }
%Type = type { i8, i64 }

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
@.vstr.51 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"param_types[i]}\00" }>
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c", ...\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"...\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.56 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"declare\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" @\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.63 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  call\00" }>
@.vstr.65 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" void @\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.69 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" = call\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" @\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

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

define i64 @calling_conv_from_abi(ptr %0) !dbg !2 {
entry:
  %abi = alloca ptr, align 8
  store ptr %0, ptr %abi, align 8
  %abi1 = load ptr, ptr %abi, align 8
  %v.i64 = ptrtoint ptr %abi1 to i64
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %abi2 = load ptr, ptr %abi, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %abi2 to i64, !dbg !5
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !5
  %cond5 = trunc i64 %streq4 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret i64 1, !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %abi9 = load ptr, ptr %abi, align 8, !dbg !6
  %v.i6410 = ptrtoint ptr %abi9 to i64, !dbg !6
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !6
  %cond12 = trunc i64 %streq11 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %abi16 = load ptr, ptr %abi, align 8, !dbg !7
  %v.i6417 = ptrtoint ptr %abi16 to i64, !dbg !7
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !7
  %cond19 = trunc i64 %streq18 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %abi23 = load ptr, ptr %abi, align 8, !dbg !8
  %v.i6424 = ptrtoint ptr %abi23 to i64, !dbg !8
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !8
  %cond26 = trunc i64 %streq25 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret i64 4, !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %abi30 = load ptr, ptr %abi, align 8, !dbg !9
  %v.i6431 = ptrtoint ptr %abi30 to i64, !dbg !9
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !9
  %cond33 = trunc i64 %streq32 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret i64 5, !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  %abi37 = load ptr, ptr %abi, align 8, !dbg !10
  %v.i6438 = ptrtoint ptr %abi37 to i64, !dbg !10
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !10
  %cond40 = trunc i64 %streq39 to i1, !dbg !10
  br i1 %cond40, label %then41, label %else42, !dbg !10

then41:                                           ; preds = %merge36
  ret i64 6, !dbg !11

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !11

merge43:                                          ; preds = %else42
  %abi44 = load ptr, ptr %abi, align 8, !dbg !11
  %v.i6445 = ptrtoint ptr %abi44 to i64, !dbg !11
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !11
  %cond47 = trunc i64 %streq46 to i1, !dbg !11
  br i1 %cond47, label %then48, label %else49, !dbg !11

then48:                                           ; preds = %merge43
  ret i64 7, !dbg !12

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !12

merge50:                                          ; preds = %else49
  %abi51 = load ptr, ptr %abi, align 8, !dbg !12
  %v.i6452 = ptrtoint ptr %abi51 to i64, !dbg !12
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !12
  %cond54 = trunc i64 %streq53 to i1, !dbg !12
  br i1 %cond54, label %then55, label %else56, !dbg !12

then55:                                           ; preds = %merge50
  ret i64 8, !dbg !13

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !13

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !14
}

declare i64 @str_eq(ptr, ptr)

define ptr @calling_conv_to_llvm(ptr %0) !dbg !15 {
entry:
  %cc = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %cc, align 8, !dbg !14
  %cc1 = load i64, ptr %cc, align 8, !dbg !14
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %cc1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !20
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !20

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !21
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !21

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !22
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !22

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !23
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !23

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !24
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !24

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !16
}

define ptr @calling_conv_display(ptr %0) !dbg !25 {
entry:
  %cc = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %cc, align 8, !dbg !16
  %cc1 = load i64, ptr %cc, align 8, !dbg !16
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %cc1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !27

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !27

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !28

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !28

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !29

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !29
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !29

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !30
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !30

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !31
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !31

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !32

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !32
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !32

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !33
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !33

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !34
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !34

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !26
}

define i64 @FfiParam.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  %name = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %name, !dbg !26
}

define i64 @FfiParam.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiParam.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  %typ = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %typ, !dbg !26
}

define i64 @FfiParam.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiParam.__field_get_is_const(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  %is_const = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %is_const, !dbg !26
}

define i64 @FfiParam.__field_set_is_const(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiFuncDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  %name = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %name, !dbg !26
}

define i64 @FfiFuncDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiFuncDecl.__field_get_link_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  %link_name = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %link_name, !dbg !26
}

define i64 @FfiFuncDecl.__field_set_link_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiFuncDecl.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  %params = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %params, !dbg !26
}

define i64 @FfiFuncDecl.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiFuncDecl.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %ret_type, !dbg !26
}

define i64 @FfiFuncDecl.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiFuncDecl.__field_get_is_variadic(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  %is_variadic = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %is_variadic, !dbg !26
}

define i64 @FfiFuncDecl.__field_set_is_variadic(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @FfiFuncDecl.__field_get_calling_conv(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  %calling_conv = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %calling_conv, !dbg !26
}

define i64 @FfiFuncDecl.__field_set_calling_conv(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_abi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  %abi = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %abi, !dbg !26
}

define i64 @ForeignModule.__field_set_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_calling_conv(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  %calling_conv = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %calling_conv, !dbg !26
}

define i64 @ForeignModule.__field_set_calling_conv(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_link_lib(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  %link_lib = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %link_lib, !dbg !26
}

define i64 @ForeignModule.__field_set_link_lib(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_funcs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  %funcs = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %funcs, !dbg !26
}

define i64 @ForeignModule.__field_set_funcs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_checks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  %checks = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %checks, !dbg !26
}

define i64 @ForeignModule.__field_set_checks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_arena_policy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  %arena_policy = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %arena_policy, !dbg !26
}

define i64 @ForeignModule.__field_set_arena_policy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_isolated_encoded(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !26
  %isolated_encoded = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %isolated_encoded, !dbg !26
}

define i64 @ForeignModule.__field_set_isolated_encoded(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define ptr @new_foreign_module(ptr %0, ptr %1) !dbg !35 {
entry:
  %abi = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %abi, align 8, !dbg !26
  %link_lib = alloca ptr, align 8, !dbg !26
  store ptr %1, ptr %link_lib, align 8, !dbg !26
  %abi1 = load ptr, ptr %abi, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %abi1 to i64, !dbg !39
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %call = call i64 @calling_conv_from_abi(ptr %a.ptr), !dbg !39
  %cc = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %cc, align 8, !dbg !39
    #dbg_declare(ptr %cc, !37, !DIExpression(), !40)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %abi2 = load ptr, ptr %abi, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %abi2 to i64, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %v.i643, ptr %field, align 8, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %call, ptr %field4, align 8, !dbg !41
  %link_lib5 = load ptr, ptr %link_lib, align 8, !dbg !41
  %v.i646 = ptrtoint ptr %link_lib5 to i64, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %v.i646, ptr %field7, align 8, !dbg !41
  %call8 = call i64 @List.new(), !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call8, ptr %field9, align 8, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 2, ptr %field10, align 8, !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 1, ptr %field11, align 8, !dbg !41
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @IsolatedConfig.__field_get_transport(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %transport = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %transport, !dbg !41
}

define i64 @IsolatedConfig.__field_set_transport(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @IsolatedConfig.__field_get_worker_pool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %worker_pool = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %worker_pool, !dbg !41
}

define i64 @IsolatedConfig.__field_set_worker_pool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @IsolatedConfig.__field_get_restart_on_crash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %restart_on_crash = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %restart_on_crash, !dbg !41
}

define i64 @IsolatedConfig.__field_set_restart_on_crash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @IsolatedConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %timeout_ms, !dbg !41
}

define i64 @IsolatedConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @IsolatedConfig.__field_get_max_memory_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  %max_memory_bytes = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %max_memory_bytes, !dbg !41
}

define i64 @IsolatedConfig.__field_set_max_memory_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define ptr @new_isolated_config_default() !dbg !42 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !43
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 1, ptr %field1, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 1, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 30000, ptr %field3, align 8, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 268435456, ptr %field4, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

define void @foreign_module_set_isolated(ptr %0, ptr %1) !dbg !44 {
entry:
  %m = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %m, align 8, !dbg !43
  %encoded = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %encoded, align 8, !dbg !43
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !45
  %m2 = load ptr, ptr %m, align 8, !dbg !45
  %v.i643 = ptrtoint ptr %m2 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !45
  store i64 %v.i64, ptr %field, align 8, !dbg !45
  ret void, !dbg !45
}

define void @foreign_module_add_func(ptr %0, ptr %1) !dbg !46 {
entry:
  %m = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %m, align 8, !dbg !45
  %func = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %func, align 8, !dbg !45
  %m1 = load ptr, ptr %m, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %funcs = load i64, ptr %field, align 8, !dbg !45
  %func2 = load ptr, ptr %func, align 8, !dbg !45
  %v.i643 = ptrtoint ptr %func2 to i64, !dbg !45
  %call = call i64 @List.push(i64 %funcs, i64 %v.i643), !dbg !45
  ret void, !dbg !45
}

declare i64 @List.push(i64, i64)

define ptr @new_ffi_func(ptr %0, i64 %1) !dbg !47 {
entry:
  %name = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %name, align 8, !dbg !45
  %cc = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %cc, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %name1 = load ptr, ptr %name, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %v.i64, ptr %field, align 8, !dbg !48
  %name2 = load ptr, ptr %name, align 8, !dbg !48
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 %v.i643, ptr %field4, align 8, !dbg !48
  %call = call i64 @List.new(), !dbg !48
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 %call, ptr %field5, align 8, !dbg !48
  %etag = call ptr @Type.Void(), !dbg !48
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !48
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !48
  store i64 %enum.i64, ptr %field6, align 8, !dbg !48
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !48
  store i64 0, ptr %field7, align 8, !dbg !48
  %cc8 = load i64, ptr %cc, align 8, !dbg !48
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !48
  store i64 %cc8, ptr %field9, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48
}

declare ptr @Type.Void()

define void @ffi_func_add_param(ptr %0, ptr %1) !dbg !49 {
entry:
  %f = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %f, align 8, !dbg !48
  %p = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %p, align 8, !dbg !48
  %f1 = load ptr, ptr %f, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %f1 to i64, !dbg !48
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %params = load i64, ptr %field, align 8, !dbg !48
  %p2 = load ptr, ptr %p, align 8, !dbg !48
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !48
  %call = call i64 @List.push(i64 %params, i64 %v.i643), !dbg !48
  ret void, !dbg !48
}

define i64 @FfiCheckLevel.None() {
entry:
  ret i64 0, !dbg !48
}

define i64 @FfiCheckLevel.CanaryOnly() {
entry:
  ret i64 1, !dbg !48
}

define i64 @FfiCheckLevel.Full() {
entry:
  ret i64 2, !dbg !48
}

define i64 @check_level_from_string(ptr %0) !dbg !50 {
entry:
  %s = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %s, align 8, !dbg !48
  %s1 = load ptr, ptr %s, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !48
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !48
  %cond = trunc i64 %streq to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 0, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !51
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !51
  %cond5 = trunc i64 %streq4 to i1, !dbg !51
  br i1 %cond5, label %then6, label %else7, !dbg !51

then6:                                            ; preds = %merge
  ret i64 1, !dbg !52

else7:                                            ; preds = %merge
  br label %merge8, !dbg !52

merge8:                                           ; preds = %else7
  %s9 = load ptr, ptr %s, align 8, !dbg !52
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !52
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !52
  %cond12 = trunc i64 %streq11 to i1, !dbg !52
  br i1 %cond12, label %then13, label %else14, !dbg !52

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !53

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !53

merge15:                                          ; preds = %else14
  ret i64 2, !dbg !54
}

define i64 @FfiBoundaryChecks.__field_get_pre_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !54
  %pre_call = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %pre_call, !dbg !54
}

define i64 @FfiBoundaryChecks.__field_set_pre_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @FfiBoundaryChecks.__field_get_post_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !54
  %post_call = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %post_call, !dbg !54
}

define i64 @FfiBoundaryChecks.__field_set_post_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define ptr @FfiCheck.PtrReadable(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !54
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !54
  store i8 0, ptr %tag.ptr, align 1, !dbg !54
  %pay.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 1, !dbg !54
  store i64 %0, ptr %pay.ptr, align 8, !dbg !54
  ret ptr %enum.mem, !dbg !54
}

define ptr @FfiCheck.PtrWritable(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !54
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !54
  store i8 1, ptr %tag.ptr, align 1, !dbg !54
  %pay.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 1, !dbg !54
  store i64 %0, ptr %pay.ptr, align 8, !dbg !54
  ret ptr %enum.mem, !dbg !54
}

define ptr @FfiCheck.Canary() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !54
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !54
  store i8 2, ptr %tag.ptr, align 1, !dbg !54
  ret ptr %enum.mem, !dbg !54
}

define ptr @FfiCheck.PtrBounds(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !54
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !54
  store i8 3, ptr %tag.ptr, align 1, !dbg !54
  %pay.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 1, !dbg !54
  store i64 %0, ptr %pay.ptr, align 8, !dbg !54
  ret ptr %enum.mem, !dbg !54
}

define i64 @PtrCheckInfo.__field_get_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !54
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %param_index, !dbg !54
}

define i64 @PtrCheckInfo.__field_set_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @PtrCheckInfo.__field_get_len_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !54
  %len_param_index = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %len_param_index, !dbg !54
}

define i64 @PtrCheckInfo.__field_set_len_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define ptr @compute_boundary_checks(ptr %0, ptr %1) !dbg !55 {
entry:
  %func = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %func, align 8, !dbg !54
  %level = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %level, align 8, !dbg !54
  %pre = alloca i64, align 8, !dbg !64
  %call = call i64 @List.new(), !dbg !64
  store i64 %call, ptr %pre, align 8, !dbg !64
    #dbg_declare(ptr %pre, !57, !DIExpression(), !65)
  %post = alloca i64, align 8, !dbg !66
  %call1 = call i64 @List.new(), !dbg !66
  store i64 %call1, ptr %post, align 8, !dbg !66
    #dbg_declare(ptr %post, !58, !DIExpression(), !67)
  %level2 = load i64, ptr %level, align 8, !dbg !66
  %match.res = alloca i64, align 8, !dbg !66
  store i64 0, ptr %match.res, align 8, !dbg !66
  %tag = and i64 %level2, 255, !dbg !66
  %match.cmp = icmp eq i64 %tag, 0, !dbg !66
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !66

match.end:                                        ; preds = %match.arm18, %match.next8
  %match.val = load i64, ptr %match.res, align 8, !dbg !68
  %func20 = load ptr, ptr %func, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %func20 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !69
  %params = load i64, ptr %field21, align 8, !dbg !69
  %call22 = call i64 @List.len(i64 %params), !dbg !69
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69
  br label %for.cond, !dbg !69

match.arm:                                        ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %pre3 = load i64, ptr %pre, align 8, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %pre3, ptr %field, align 8, !dbg !70
  %post4 = load i64, ptr %post, align 8, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 %post4, ptr %field5, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !70
  ret ptr %ret.ptr, !dbg !70

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !70
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !70

match.arm6:                                       ; preds = %match.next
  %post9 = load i64, ptr %post, align 8, !dbg !70
  %enum.ptr = call ptr @FfiCheck.Canary(), !dbg !70
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !70
  %call10 = call i64 @List.push(i64 %post9, i64 %enum.i64), !dbg !70
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %pre12 = load i64, ptr %pre, align 8, !dbg !68
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !68
  store i64 %pre12, ptr %field13, align 8, !dbg !68
  %post14 = load i64, ptr %post, align 8, !dbg !68
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !68
  store i64 %post14, ptr %field15, align 8, !dbg !68
  %struct.i6416 = ptrtoint ptr %struct11 to i64, !dbg !68
  %ret.ptr17 = inttoptr i64 %struct.i6416 to ptr, !dbg !68
  ret ptr %ret.ptr17, !dbg !68

match.next8:                                      ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !68
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !68

match.arm18:                                      ; preds = %match.next8
  br label %match.end, !dbg !68

for.cond:                                         ; preds = %for.inc, %match.end
  %i23 = load i64, ptr %i, align 8, !dbg !69
  %cmp = icmp slt i64 %i23, %call22, !dbg !69
  br i1 %cmp, label %for.body, label %for.end, !dbg !69

for.body:                                         ; preds = %for.cond
  %func24 = load ptr, ptr %func, align 8, !dbg !71
  %v.i6425 = ptrtoint ptr %func24 to i64, !dbg !71
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !71
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !71
  %params28 = load i64, ptr %field27, align 8, !dbg !71
  %i29 = load i64, ptr %i, align 8, !dbg !71
  %idx = call i64 @List.__index(i64 %params28, i64 %i29), !dbg !71
  %param = alloca i64, align 8, !dbg !71
  store i64 %idx, ptr %param, align 8, !dbg !71
    #dbg_declare(ptr %param, !59, !DIExpression(), !72)
  %s.ptr30 = inttoptr i64 %idx to ptr, !dbg !73
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !73
  %typ = load i64, ptr %field31, align 8, !dbg !73
  %a.ptr = inttoptr i64 %typ to ptr, !dbg !73
  %call32 = call i1 @is_pointer_type(ptr %a.ptr), !dbg !73
  %p.nat = zext i1 %call32 to i64, !dbg !73
  %is_ptr = alloca i64, align 8, !dbg !73
  store i64 %p.nat, ptr %is_ptr, align 8, !dbg !73
    #dbg_declare(ptr %is_ptr, !60, !DIExpression(), !74)
  %cond = trunc i64 %p.nat to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !75
  %i.next = add i64 %i.cur, 1, !dbg !75
  store i64 %i.next, ptr %i, align 8, !dbg !75
  br label %for.cond, !dbg !75

for.end:                                          ; preds = %for.cond
  %post66 = load i64, ptr %post, align 8, !dbg !75
  %enum.ptr67 = call ptr @FfiCheck.Canary(), !dbg !75
  %enum.i6468 = ptrtoint ptr %enum.ptr67 to i64, !dbg !75
  %call69 = call i64 @List.push(i64 %post66, i64 %enum.i6468), !dbg !75
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %pre71 = load i64, ptr %pre, align 8, !dbg !76
  %field72 = getelementptr inbounds nuw { i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !76
  store i64 %pre71, ptr %field72, align 8, !dbg !76
  %post73 = load i64, ptr %post, align 8, !dbg !76
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !76
  store i64 %post73, ptr %field74, align 8, !dbg !76
  %struct.i6475 = ptrtoint ptr %struct70 to i64, !dbg !76
  %ret.ptr76 = inttoptr i64 %struct.i6475 to ptr, !dbg !76
  ret ptr %ret.ptr76, !dbg !76

then:                                             ; preds = %for.body
  %len_idx = alloca i64, align 8, !dbg !77
  store i64 0, ptr %len_idx, align 8, !dbg !77
    #dbg_declare(ptr %len_idx, !61, !DIExpression(), !78)
  %func33 = load ptr, ptr %func, align 8, !dbg !79
  %v.i6434 = ptrtoint ptr %func33 to i64, !dbg !79
  %i35 = load i64, ptr %i, align 8, !dbg !79
  %len_idx36 = load i64, ptr %len_idx, align 8, !dbg !79
  %a.ptr37 = inttoptr i64 %v.i6434 to ptr, !dbg !79
  %a.ptr38 = inttoptr i64 %len_idx36 to ptr, !dbg !79
  %call39 = call i1 @find_len_param(ptr %a.ptr37, i64 %i35, ptr %a.ptr38), !dbg !79
  %p.nat40 = zext i1 %call39 to i64, !dbg !79
  %has_len = alloca i64, align 8, !dbg !79
  store i64 %p.nat40, ptr %has_len, align 8, !dbg !79
    #dbg_declare(ptr %has_len, !62, !DIExpression(), !80)
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %i42 = load i64, ptr %i, align 8, !dbg !75
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !75
  store i64 %i42, ptr %field43, align 8, !dbg !75
  %len_idx44 = load i64, ptr %len_idx, align 8, !dbg !75
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !75
  store i64 %len_idx44, ptr %field45, align 8, !dbg !75
  %struct.i6446 = ptrtoint ptr %struct41 to i64, !dbg !75
  %check_info = alloca i64, align 8, !dbg !75
  store i64 %struct.i6446, ptr %check_info, align 8, !dbg !75
    #dbg_declare(ptr %check_info, !63, !DIExpression(), !81)
  %s.ptr47 = inttoptr i64 %idx to ptr, !dbg !75
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !75
  %is_const = load i64, ptr %field48, align 8, !dbg !75
  %cond49 = trunc i64 %is_const to i1, !dbg !75
  br i1 %cond49, label %then50, label %else51, !dbg !75

else:                                             ; preds = %for.body
  br label %merge, !dbg !75

merge:                                            ; preds = %else, %merge52
  %ifval65 = phi i64 [ %ifval, %merge52 ], [ 0, %else ], !dbg !75
  br label %for.inc, !dbg !75

then50:                                           ; preds = %then
  %pre53 = load i64, ptr %pre, align 8, !dbg !75
  %enum.ptr54 = call ptr @FfiCheck.PtrReadable(i64 %struct.i6446), !dbg !75
  %enum.i6455 = ptrtoint ptr %enum.ptr54 to i64, !dbg !75
  %call56 = call i64 @List.push(i64 %pre53, i64 %enum.i6455), !dbg !75
  br label %merge52, !dbg !75

else51:                                           ; preds = %then
  %pre57 = load i64, ptr %pre, align 8, !dbg !75
  %enum.ptr58 = call ptr @FfiCheck.PtrWritable(i64 %struct.i6446), !dbg !75
  %enum.i6459 = ptrtoint ptr %enum.ptr58 to i64, !dbg !75
  %call60 = call i64 @List.push(i64 %pre57, i64 %enum.i6459), !dbg !75
  %post61 = load i64, ptr %post, align 8, !dbg !75
  %enum.ptr62 = call ptr @FfiCheck.PtrBounds(i64 %struct.i6446), !dbg !75
  %enum.i6463 = ptrtoint ptr %enum.ptr62 to i64, !dbg !75
  %call64 = call i64 @List.push(i64 %post61, i64 %enum.i6463), !dbg !75
  br label %merge52, !dbg !75

merge52:                                          ; preds = %else51, %then50
  %ifval = phi i64 [ %call56, %then50 ], [ %call64, %else51 ], !dbg !75
  br label %merge, !dbg !75
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i1 @is_pointer_type(ptr %0) !dbg !82 {
entry:
  %t = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %t, align 8, !dbg !76
  %t1 = load ptr, ptr %t, align 8, !dbg !76
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !76
  %match.res = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res, align 8, !dbg !76
  %is.null = icmp eq i64 %v.i64, 0, !dbg !76
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !76

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !76
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !76
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !76
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !76
  br label %tag.done, !dbg !76

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !76
  br label %tag.done, !dbg !76

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !76
  %ctor.ptr = call ptr @Type.Ref(), !dbg !76
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !76
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !76
  %ctag = zext i8 %ctag.i8 to i64, !dbg !76
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !76
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !76

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  %r.i1 = trunc i64 %match.val to i1, !dbg !83
  ret i1 %r.i1, !dbg !83

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !76
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !76
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !76
  ret i1 true, !dbg !84

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Slice(), !dbg !84
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !84
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !84
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !84
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !84
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !84

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !84
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !84
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !84
  ret i1 true, !dbg !85

match.next8:                                      ; preds = %match.next
  br label %match.arm12, !dbg !85

match.arm12:                                      ; preds = %match.next8
  ret i1 false, !dbg !83
}

define internal i1 @find_len_param(ptr %0, i64 %1, ptr %2) !dbg !86 {
entry:
  %func = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %func, align 8, !dbg !83
  %ptr_idx = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %ptr_idx, align 8, !dbg !83
  %out_idx = alloca ptr, align 8, !dbg !83
  store ptr %2, ptr %out_idx, align 8, !dbg !83
  %next = alloca i64, align 8, !dbg !90
  %ptr_idx1 = load i64, ptr %ptr_idx, align 8, !dbg !90
  %add = add i64 %ptr_idx1, 1, !dbg !90
  store i64 %add, ptr %next, align 8, !dbg !90
    #dbg_declare(ptr %next, !88, !DIExpression(), !91)
  %next2 = load i64, ptr %next, align 8, !dbg !90
  %func3 = load ptr, ptr %func, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %func3 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !90
  %params = load i64, ptr %field, align 8, !dbg !90
  %call = call i64 @List.len(i64 %params), !dbg !90
  %lt = icmp slt i64 %next2, %call, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  %func4 = load ptr, ptr %func, align 8, !dbg !92
  %v.i645 = ptrtoint ptr %func4 to i64, !dbg !92
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !92
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !92
  %params8 = load i64, ptr %field7, align 8, !dbg !92
  %next9 = load i64, ptr %next, align 8, !dbg !92
  %idx = call i64 @List.__index(i64 %params8, i64 %next9), !dbg !92
  %np = alloca i64, align 8, !dbg !92
  store i64 %idx, ptr %np, align 8, !dbg !92
    #dbg_declare(ptr %np, !89, !DIExpression(), !93)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !92
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !92
  %typ = load i64, ptr %field11, align 8, !dbg !92
  %a.ptr = inttoptr i64 %typ to ptr, !dbg !92
  %call12 = call i1 @is_integer_type(ptr %a.ptr), !dbg !92
  %p.nat = zext i1 %call12 to i64, !dbg !92
  %cond13 = trunc i64 %p.nat to i1, !dbg !92
  br i1 %cond13, label %then14, label %else15, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else ], !dbg !94
  ret i1 false, !dbg !95

then14:                                           ; preds = %then
  ret i1 true, !dbg !94

else15:                                           ; preds = %then
  br label %merge16, !dbg !94

merge16:                                          ; preds = %else15
  br label %merge, !dbg !94
}

declare ptr @Type.Ref(i64)

declare ptr @Type.Slice(i64)

define internal i1 @is_integer_type(ptr %0) !dbg !96 {
entry:
  %t = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %t, align 8, !dbg !95
  %t1 = load ptr, ptr %t, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !95
  %match.res = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res, align 8, !dbg !95
  %is.null = icmp eq i64 %v.i64, 0, !dbg !95
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !95

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !95
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !95
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !95
  br label %tag.done, !dbg !95

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !95
  br label %tag.done, !dbg !95

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !95
  %ctor.ptr = call ptr @Type.Prim(), !dbg !95
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !95
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !95
  %ctag = zext i8 %ctag.i8 to i64, !dbg !95
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !95
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !95

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !97
  %r.i1 = trunc i64 %match.val to i1, !dbg !97
  ret i1 %r.i1, !dbg !97

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !95
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !95
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !95
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !95
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !95
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !95
  %cond = trunc i64 %streq to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

match.next:                                       ; preds = %tag.done
  br label %match.arm51, !dbg !98

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !99

else:                                             ; preds = %match.arm
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !99
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !99
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !99
  %cond5 = trunc i64 %streq4 to i1, !dbg !99
  br i1 %cond5, label %then6, label %else7, !dbg !99

then6:                                            ; preds = %merge
  ret i1 true, !dbg !100

else7:                                            ; preds = %merge
  br label %merge8, !dbg !100

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !100
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !100
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !100
  %cond12 = trunc i64 %streq11 to i1, !dbg !100
  br i1 %cond12, label %then13, label %else14, !dbg !100

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !101

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !101

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !101
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !101
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !101
  %cond19 = trunc i64 %streq18 to i1, !dbg !101
  br i1 %cond19, label %then20, label %else21, !dbg !101

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !102

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !102

merge22:                                          ; preds = %else21
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !102
  %fget24 = call i64 @PrimType.__field_get_name(ptr %xm.ptr23), !dbg !102
  %streq25 = call i64 @str_eq(i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !102
  %cond26 = trunc i64 %streq25 to i1, !dbg !102
  br i1 %cond26, label %then27, label %else28, !dbg !102

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !103

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !103

merge29:                                          ; preds = %else28
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !103
  %fget31 = call i64 @PrimType.__field_get_name(ptr %xm.ptr30), !dbg !103
  %streq32 = call i64 @str_eq(i64 %fget31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !103
  %cond33 = trunc i64 %streq32 to i1, !dbg !103
  br i1 %cond33, label %then34, label %else35, !dbg !103

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !104

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !104

merge36:                                          ; preds = %else35
  %xm.ptr37 = inttoptr i64 %payload to ptr, !dbg !104
  %fget38 = call i64 @PrimType.__field_get_name(ptr %xm.ptr37), !dbg !104
  %streq39 = call i64 @str_eq(i64 %fget38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !104
  %cond40 = trunc i64 %streq39 to i1, !dbg !104
  br i1 %cond40, label %then41, label %else42, !dbg !104

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !105

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !105

merge43:                                          ; preds = %else42
  %xm.ptr44 = inttoptr i64 %payload to ptr, !dbg !105
  %fget45 = call i64 @PrimType.__field_get_name(ptr %xm.ptr44), !dbg !105
  %streq46 = call i64 @str_eq(i64 %fget45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !105
  %cond47 = trunc i64 %streq46 to i1, !dbg !105
  br i1 %cond47, label %then48, label %else49, !dbg !105

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !106

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !106

merge50:                                          ; preds = %else49
  ret i1 false, !dbg !98

match.arm51:                                      ; preds = %match.next
  ret i1 false, !dbg !97
}

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

define i64 @ArenaPolicy.Shared() {
entry:
  ret i64 0, !dbg !97
}

define i64 @ArenaPolicy.Isolated() {
entry:
  ret i64 1, !dbg !97
}

define i64 @ArenaPolicy.IsolatedGuardPages() {
entry:
  ret i64 2, !dbg !97
}

define i64 @arena_policy_from_string(ptr %0) !dbg !107 {
entry:
  %s = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %s, align 8, !dbg !97
  %s1 = load ptr, ptr %s, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !97
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !97
  %cond = trunc i64 %streq to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i64 0, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !108
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !108
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !108
  %cond5 = trunc i64 %streq4 to i1, !dbg !108
  br i1 %cond5, label %then6, label %else7, !dbg !108

then6:                                            ; preds = %merge
  ret i64 1, !dbg !109

else7:                                            ; preds = %merge
  br label %merge8, !dbg !109

merge8:                                           ; preds = %else7
  %s9 = load ptr, ptr %s, align 8, !dbg !109
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !109
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !109
  %cond12 = trunc i64 %streq11 to i1, !dbg !109
  br i1 %cond12, label %then13, label %else14, !dbg !109

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !110

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !110

merge15:                                          ; preds = %else14
  ret i64 1, !dbg !111
}

define ptr @arena_policy_display(ptr %0) !dbg !112 {
entry:
  %p = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %p, align 8, !dbg !111
  %p1 = load i64, ptr %p, align 8, !dbg !111
  %match.res = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res, align 8, !dbg !111
  %tag = and i64 %p1, 255, !dbg !111
  %match.cmp = icmp eq i64 %tag, 0, !dbg !111
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !111

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !113
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !114

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !114
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !114

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !115

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !115
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !115

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !113
}

define i64 @FfiValidationError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !113
  %message = load i64, ptr %f.ptr, align 8, !dbg !113
  ret i64 %message, !dbg !113
}

define i64 @FfiValidationError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !113
  store i64 %1, ptr %f.ptr, align 8, !dbg !113
  ret i64 0, !dbg !113
}

define i64 @FfiValidationError.__field_get_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !113
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !113
  ret i64 %param_index, !dbg !113
}

define i64 @FfiValidationError.__field_set_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !113
  store i64 %1, ptr %f.ptr, align 8, !dbg !113
  ret i64 0, !dbg !113
}

define ptr @validate_ffi_func(ptr %0) !dbg !116 {
entry:
  %func = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %func, align 8, !dbg !113
  %errors = alloca i64, align 8, !dbg !120
  %call = call i64 @List.new(), !dbg !120
  store i64 %call, ptr %errors, align 8, !dbg !120
    #dbg_declare(ptr %errors, !118, !DIExpression(), !121)
  %func1 = load ptr, ptr %func, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %func1 to i64, !dbg !122
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !122
  %params = load i64, ptr %field, align 8, !dbg !122
  %call2 = call i64 @List.len(i64 %params), !dbg !122
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !122
  %cmp = icmp slt i64 %i3, %call2, !dbg !122
  br i1 %cmp, label %for.body, label %for.end, !dbg !122

for.body:                                         ; preds = %for.cond
  %func4 = load ptr, ptr %func, align 8, !dbg !123
  %v.i645 = ptrtoint ptr %func4 to i64, !dbg !123
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !123
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !123
  %params8 = load i64, ptr %field7, align 8, !dbg !123
  %i9 = load i64, ptr %i, align 8, !dbg !123
  %idx = call i64 @List.__index(i64 %params8, i64 %i9), !dbg !123
  %param = alloca i64, align 8, !dbg !123
  store i64 %idx, ptr %param, align 8, !dbg !123
    #dbg_declare(ptr %param, !119, !DIExpression(), !124)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !123
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !123
  %typ = load i64, ptr %field11, align 8, !dbg !123
  %match.res = alloca i64, align 8, !dbg !123
  store i64 0, ptr %match.res, align 8, !dbg !123
  %is.null = icmp eq i64 %typ, 0, !dbg !123
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !123

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !123
  %i.next = add i64 %i.cur, 1, !dbg !123
  store i64 %i.next, ptr %i, align 8, !dbg !123
  br label %for.cond, !dbg !123

for.end:                                          ; preds = %for.cond
  %func21 = load ptr, ptr %func, align 8, !dbg !123
  %v.i6422 = ptrtoint ptr %func21 to i64, !dbg !123
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !123
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 4, !dbg !123
  %is_variadic = load i64, ptr %field24, align 8, !dbg !123
  %cond = trunc i64 %is_variadic to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %typ to ptr, !dbg !123
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !123
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !123
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !123
  br label %tag.done, !dbg !123

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %typ, 255, !dbg !123
  br label %tag.done, !dbg !123

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !123
  %ctor.ptr = call ptr @Type.Void(), !dbg !123
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !123
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !123
  %ctag = zext i8 %ctag.i8 to i64, !dbg !123
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !123
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !123

match.end:                                        ; preds = %match.arm20, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !123
  br label %for.inc, !dbg !123

match.arm:                                        ; preds = %tag.done
  %errors12 = load i64, ptr %errors, align 8, !dbg !123
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !123
  %field13 = call i64 @FfiParam.__field_get_name(i64 %idx), !dbg !123
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %field13), !dbg !123
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !123
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !123
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !123
  store i64 %concat.i6415, ptr %field16, align 8, !dbg !123
  %i17 = load i64, ptr %i, align 8, !dbg !123
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !123
  store i64 %i17, ptr %field18, align 8, !dbg !123
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !123
  %call19 = call i64 @List.push(i64 %errors12, i64 %struct.i64), !dbg !123
  store i64 %call19, ptr %match.res, align 8, !dbg !123
  br label %match.end, !dbg !123

match.next:                                       ; preds = %tag.done
  br label %match.arm20, !dbg !123

match.arm20:                                      ; preds = %match.next
  br label %match.end, !dbg !123

then:                                             ; preds = %for.end
  %func25 = load ptr, ptr %func, align 8, !dbg !123
  %v.i6426 = ptrtoint ptr %func25 to i64, !dbg !123
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !123
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !123
  %params29 = load i64, ptr %field28, align 8, !dbg !123
  %call30 = call i64 @List.len(i64 %params29), !dbg !123
  %eq = icmp eq i64 %call30, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond31, label %then32, label %else33, !dbg !123

else:                                             ; preds = %for.end
  br label %merge, !dbg !123

merge:                                            ; preds = %else, %merge34
  %ifval41 = phi i64 [ %ifval, %merge34 ], [ 0, %else ], !dbg !123
  %errors42 = load i64, ptr %errors, align 8, !dbg !125
  %ret.ptr = inttoptr i64 %errors42 to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125

then32:                                           ; preds = %then
  %errors35 = load i64, ptr %errors, align 8, !dbg !123
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !123
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !123
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !123
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !123
  store i64 0, ptr %field38, align 8, !dbg !123
  %struct.i6439 = ptrtoint ptr %struct36 to i64, !dbg !123
  %call40 = call i64 @List.push(i64 %errors35, i64 %struct.i6439), !dbg !123
  br label %merge34, !dbg !123

else33:                                           ; preds = %then
  br label %merge34, !dbg !123

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ %call40, %then32 ], [ 0, %else33 ], !dbg !123
  br label %merge, !dbg !123
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @emit_ffi_declare(ptr %0, ptr %1, ptr %2) !dbg !126 {
entry:
  %func = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %func, align 8, !dbg !125
  %ret_llvm = alloca ptr, align 8, !dbg !125
  store ptr %1, ptr %ret_llvm, align 8, !dbg !125
  %param_types = alloca ptr, align 8, !dbg !125
  store ptr %2, ptr %param_types, align 8, !dbg !125
  %params_str = alloca ptr, align 8, !dbg !132
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %params_str, align 8, !dbg !132
    #dbg_declare(ptr %params_str, !128, !DIExpression(), !133)
  %param_types1 = load i64, ptr %param_types, align 8, !dbg !134
  %call = call i64 @List.len(i64 %param_types1), !dbg !134
  %i = alloca i64, align 8, !dbg !134
  store i64 0, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !134
  %cmp = icmp slt i64 %i2, %call, !dbg !134
  br i1 %cmp, label %for.body, label %for.end, !dbg !134

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !134
  %gt = icmp sgt i64 %i3, 0, !dbg !134
  %gt.i64 = zext i1 %gt to i64, !dbg !134
  %cond = trunc i64 %gt.i64 to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !135
  %i.next = add i64 %i.cur, 1, !dbg !135
  store i64 %i.next, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.end:                                          ; preds = %for.cond
  %func8 = load ptr, ptr %func, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %func8 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !135
  %is_variadic = load i64, ptr %field, align 8, !dbg !135
  %cond9 = trunc i64 %is_variadic to i1, !dbg !135
  br i1 %cond9, label %then10, label %else11, !dbg !135

then:                                             ; preds = %for.body
  %params_str4 = load ptr, ptr %params_str, align 8, !dbg !136
  %concat = call ptr @__vela_string_concat(ptr %params_str4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !136
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !136
  store i64 %concat.i64, ptr %params_str, align 8, !dbg !136
  br label %merge, !dbg !136

else:                                             ; preds = %for.body
  br label %merge, !dbg !136

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !136
  %params_str5 = load ptr, ptr %params_str, align 8, !dbg !135
  %concat6 = call ptr @__vela_string_concat(ptr %params_str5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !135
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !135
  store i64 %concat.i647, ptr %params_str, align 8, !dbg !135
  br label %for.inc, !dbg !135

then10:                                           ; preds = %for.end
  %param_types13 = load i64, ptr %param_types, align 8, !dbg !135
  %call14 = call i64 @List.len(i64 %param_types13), !dbg !135
  %gt15 = icmp sgt i64 %call14, 0, !dbg !135
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !135
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !135
  br i1 %cond17, label %then18, label %else19, !dbg !135

else11:                                           ; preds = %for.end
  br label %merge12, !dbg !137

merge12:                                          ; preds = %else11, %merge20
  %ifval25 = phi i64 [ %ifval24, %merge20 ], [ 0, %else11 ], !dbg !137
  %func26 = load ptr, ptr %func, align 8, !dbg !138
  %v.i6427 = ptrtoint ptr %func26 to i64, !dbg !138
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !138
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !138
  %link_name = load i64, ptr %field29, align 8, !dbg !138
  %link = alloca i64, align 8, !dbg !138
  store i64 %link_name, ptr %link, align 8, !dbg !138
    #dbg_declare(ptr %link, !129, !DIExpression(), !139)
  %cc_str = alloca ptr, align 8, !dbg !140
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %cc_str, align 8, !dbg !140
    #dbg_declare(ptr %cc_str, !130, !DIExpression(), !141)
  %func30 = load ptr, ptr %func, align 8, !dbg !140
  %v.i6431 = ptrtoint ptr %func30 to i64, !dbg !140
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !140
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !140
  %calling_conv = load i64, ptr %field33, align 8, !dbg !140
  %match.res = alloca i64, align 8, !dbg !140
  store i64 0, ptr %match.res, align 8, !dbg !140
  %tag = and i64 %calling_conv, 255, !dbg !140
  %match.cmp = icmp eq i64 %tag, 0, !dbg !140
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !140

then18:                                           ; preds = %then10
  %params_str21 = load ptr, ptr %params_str, align 8, !dbg !142
  %concat22 = call ptr @__vela_string_concat(ptr %params_str21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !142
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !142
  store i64 %concat.i6423, ptr %params_str, align 8, !dbg !142
  br label %merge20, !dbg !142

else19:                                           ; preds = %then10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %params_str, align 8, !dbg !137
  br label %merge20, !dbg !137

merge20:                                          ; preds = %else19, %then18
  %ifval24 = phi i64 [ %concat.i6423, %then18 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), %else19 ], !dbg !137
  br label %merge12, !dbg !137

match.end:                                        ; preds = %match.arm34, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !143
  %cc_str43 = load ptr, ptr %cc_str, align 8, !dbg !144
  %concat44 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %cc_str43), !dbg !144
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !144
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !144
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !144
  %ret_llvm48 = load ptr, ptr %ret_llvm, align 8, !dbg !144
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6447, ptr %ret_llvm48), !dbg !144
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !144
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !144
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !144
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 %link_name), !dbg !144
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !144
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !144
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !144
  %params_str57 = load ptr, ptr %params_str, align 8, !dbg !144
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6456, ptr %params_str57), !dbg !144
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !144
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !144
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !144
  %ret.ptr = inttoptr i64 %concat.i6461 to ptr, !dbg !144
  ret ptr %ret.ptr, !dbg !144

match.arm:                                        ; preds = %merge12
  br label %match.end, !dbg !140

match.next:                                       ; preds = %merge12
  br label %match.arm34, !dbg !140

match.arm34:                                      ; preds = %match.next
  %func35 = load ptr, ptr %func, align 8, !dbg !145
  %v.i6436 = ptrtoint ptr %func35 to i64, !dbg !145
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !145
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 5, !dbg !145
  %calling_conv39 = load i64, ptr %field38, align 8, !dbg !145
  %a.ptr = inttoptr i64 %calling_conv39 to ptr, !dbg !145
  %call40 = call ptr @calling_conv_to_llvm(ptr %a.ptr), !dbg !145
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !145
  %cc = alloca i64, align 8, !dbg !145
  store i64 %r.nat, ptr %cc, align 8, !dbg !145
    #dbg_declare(ptr %cc, !131, !DIExpression(), !146)
  %concat41 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %r.nat), !dbg !143
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !143
  store i64 %concat.i6442, ptr %cc_str, align 8, !dbg !143
  store i64 %concat.i6442, ptr %match.res, align 8, !dbg !143
  br label %match.end, !dbg !143
}

define ptr @emit_ffi_call(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !147 {
entry:
  %func = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %func, align 8, !dbg !144
  %ret_llvm = alloca ptr, align 8, !dbg !144
  store ptr %1, ptr %ret_llvm, align 8, !dbg !144
  %args_str = alloca ptr, align 8, !dbg !144
  store ptr %2, ptr %args_str, align 8, !dbg !144
  %result_reg = alloca ptr, align 8, !dbg !144
  store ptr %3, ptr %result_reg, align 8, !dbg !144
  %func1 = load ptr, ptr %func, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %func1 to i64, !dbg !152
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !152
  %link_name = load i64, ptr %field, align 8, !dbg !152
  %link = alloca i64, align 8, !dbg !152
  store i64 %link_name, ptr %link, align 8, !dbg !152
    #dbg_declare(ptr %link, !149, !DIExpression(), !153)
  %cc_str = alloca ptr, align 8, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), ptr %cc_str, align 8, !dbg !154
    #dbg_declare(ptr %cc_str, !150, !DIExpression(), !155)
  %func2 = load ptr, ptr %func, align 8, !dbg !154
  %v.i643 = ptrtoint ptr %func2 to i64, !dbg !154
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !154
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !154
  %calling_conv = load i64, ptr %field5, align 8, !dbg !154
  %match.res = alloca i64, align 8, !dbg !154
  store i64 0, ptr %match.res, align 8, !dbg !154
  %tag = and i64 %calling_conv, 255, !dbg !154
  %match.cmp = icmp eq i64 %tag, 0, !dbg !154
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !154

match.end:                                        ; preds = %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !156
  %ret_llvm12 = load ptr, ptr %ret_llvm, align 8, !dbg !156
  %v.i6413 = ptrtoint ptr %ret_llvm12 to i64, !dbg !156
  %streq = call i64 @str_eq(i64 %v.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !156
  %cond = trunc i64 %streq to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !154

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !154

match.arm6:                                       ; preds = %match.next
  %func7 = load ptr, ptr %func, align 8, !dbg !157
  %v.i648 = ptrtoint ptr %func7 to i64, !dbg !157
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !157
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !157
  %calling_conv11 = load i64, ptr %field10, align 8, !dbg !157
  %a.ptr = inttoptr i64 %calling_conv11 to ptr, !dbg !157
  %call = call ptr @calling_conv_to_llvm(ptr %a.ptr), !dbg !157
  %r.nat = ptrtoint ptr %call to i64, !dbg !157
  %cc = alloca i64, align 8, !dbg !157
  store i64 %r.nat, ptr %cc, align 8, !dbg !157
    #dbg_declare(ptr %cc, !151, !DIExpression(), !158)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 %r.nat), !dbg !156
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !156
  store i64 %concat.i64, ptr %cc_str, align 8, !dbg !156
  store i64 %concat.i64, ptr %match.res, align 8, !dbg !156
  br label %match.end, !dbg !156

then:                                             ; preds = %match.end
  %cc_str14 = load ptr, ptr %cc_str, align 8, !dbg !159
  %concat15 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %cc_str14), !dbg !159
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !159
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !159
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %link_name), !dbg !159
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !159
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !159
  %args_str23 = load ptr, ptr %args_str, align 8, !dbg !159
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6422, ptr %args_str23), !dbg !159
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !159
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !159
  %ret.ptr = inttoptr i64 %concat.i6427 to ptr, !dbg !159
  ret ptr %ret.ptr, !dbg !159

else:                                             ; preds = %match.end
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %result_reg28 = load ptr, ptr %result_reg, align 8, !dbg !160
  %concat29 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %result_reg28), !dbg !160
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !160
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !160
  %cc_str33 = load ptr, ptr %cc_str, align 8, !dbg !160
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6432, ptr %cc_str33), !dbg !160
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !160
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !160
  %ret_llvm38 = load ptr, ptr %ret_llvm, align 8, !dbg !160
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6437, ptr %ret_llvm38), !dbg !160
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !160
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !160
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %link_name), !dbg !160
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !160
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !160
  %args_str47 = load ptr, ptr %args_str, align 8, !dbg !160
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6446, ptr %args_str47), !dbg !160
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !160
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !160
  %ret.ptr52 = inttoptr i64 %concat.i6451 to ptr, !dbg !160
  ret ptr %ret.ptr52, !dbg !160
}

define i64 @UnsafeBlock.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !160
  %reason = load i64, ptr %f.ptr, align 8, !dbg !160
  ret i64 %reason, !dbg !160
}

define i64 @UnsafeBlock.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !160
  store i64 %1, ptr %f.ptr, align 8, !dbg !160
  ret i64 0, !dbg !160
}

define i64 @UnsafeBlock.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !160
  %line = load i64, ptr %f.ptr, align 8, !dbg !160
  ret i64 %line, !dbg !160
}

define i64 @UnsafeBlock.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !160
  store i64 %1, ptr %f.ptr, align 8, !dbg !160
  ret i64 0, !dbg !160
}

define i64 @UnsafeBlock.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !160
  %column = load i64, ptr %f.ptr, align 8, !dbg !160
  ret i64 %column, !dbg !160
}

define i64 @UnsafeBlock.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !160
  store i64 %1, ptr %f.ptr, align 8, !dbg !160
  ret i64 0, !dbg !160
}

define i64 @UnsafeBlock.__field_get_func_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !160
  %func_name = load i64, ptr %f.ptr, align 8, !dbg !160
  ret i64 %func_name, !dbg !160
}

define i64 @UnsafeBlock.__field_set_func_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !160
  store i64 %1, ptr %f.ptr, align 8, !dbg !160
  ret i64 0, !dbg !160
}

define i64 @UnsafeRegistry.__field_get_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !160
  %blocks = load i64, ptr %f.ptr, align 8, !dbg !160
  ret i64 %blocks, !dbg !160
}

define i64 @UnsafeRegistry.__field_set_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !160
  store i64 %1, ptr %f.ptr, align 8, !dbg !160
  ret i64 0, !dbg !160
}

define ptr @new_unsafe_registry() !dbg !161 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !162
  %call = call i64 @List.new(), !dbg !162
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !162
  store i64 %call, ptr %field, align 8, !dbg !162
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !162
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !162
  ret ptr %ret.ptr, !dbg !162
}

define void @register_unsafe(ptr %0, ptr %1) !dbg !163 {
entry:
  %reg = alloca ptr, align 8, !dbg !162
  store ptr %0, ptr %reg, align 8, !dbg !162
  %block = alloca ptr, align 8, !dbg !162
  store ptr %1, ptr %block, align 8, !dbg !162
  %reg1 = load ptr, ptr %reg, align 8, !dbg !162
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !162
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !162
  %blocks = load i64, ptr %field, align 8, !dbg !162
  %block2 = load ptr, ptr %block, align 8, !dbg !162
  %v.i643 = ptrtoint ptr %block2 to i64, !dbg !162
  %call = call i64 @List.push(i64 %blocks, i64 %v.i643), !dbg !162
  ret void, !dbg !162
}

define i64 @unsafe_count(ptr %0) !dbg !164 {
entry:
  %reg = alloca ptr, align 8, !dbg !162
  store ptr %0, ptr %reg, align 8, !dbg !162
  %reg1 = load ptr, ptr %reg, align 8, !dbg !165
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !165
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !165
  %blocks = load i64, ptr %field, align 8, !dbg !165
  %call = call i64 @List.len(i64 %blocks), !dbg !165
  ret i64 %call, !dbg !165
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/core.vl", directory: ".")
!2 = distinct !DISubprogram(name: "calling_conv_from_abi", linkageName: "calling_conv_from_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 32, column: 21, scope: !2)
!6 = !DILocation(line: 33, column: 27, scope: !2)
!7 = !DILocation(line: 34, column: 28, scope: !2)
!8 = !DILocation(line: 35, column: 30, scope: !2)
!9 = !DILocation(line: 36, column: 25, scope: !2)
!10 = !DILocation(line: 37, column: 26, scope: !2)
!11 = !DILocation(line: 38, column: 25, scope: !2)
!12 = !DILocation(line: 39, column: 29, scope: !2)
!13 = !DILocation(line: 40, column: 24, scope: !2)
!14 = !DILocation(line: 41, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "calling_conv_to_llvm", linkageName: "calling_conv_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 54, column: 31, scope: !15)
!17 = !DILocation(line: 46, column: 28, scope: !15)
!18 = !DILocation(line: 47, column: 34, scope: !15)
!19 = !DILocation(line: 48, column: 35, scope: !15)
!20 = !DILocation(line: 49, column: 37, scope: !15)
!21 = !DILocation(line: 50, column: 32, scope: !15)
!22 = !DILocation(line: 51, column: 31, scope: !15)
!23 = !DILocation(line: 52, column: 32, scope: !15)
!24 = !DILocation(line: 53, column: 35, scope: !15)
!25 = distinct !DISubprogram(name: "calling_conv_display", linkageName: "calling_conv_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 68, column: 31, scope: !25)
!27 = !DILocation(line: 60, column: 28, scope: !25)
!28 = !DILocation(line: 61, column: 34, scope: !25)
!29 = !DILocation(line: 62, column: 35, scope: !25)
!30 = !DILocation(line: 63, column: 37, scope: !25)
!31 = !DILocation(line: 64, column: 32, scope: !25)
!32 = !DILocation(line: 65, column: 31, scope: !25)
!33 = !DILocation(line: 66, column: 32, scope: !25)
!34 = !DILocation(line: 67, column: 35, scope: !25)
!35 = distinct !DISubprogram(name: "new_foreign_module", linkageName: "new_foreign_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "cc", scope: !35, file: !1, line: 107, type: !38)
!38 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!39 = !DILocation(line: 107, column: 5, scope: !35)
!40 = !DILocation(line: 107, scope: !35)
!41 = !DILocation(line: 108, column: 5, scope: !35)
!42 = distinct !DISubprogram(name: "new_isolated_config_default", linkageName: "new_isolated_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 130, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "foreign_module_set_isolated", linkageName: "foreign_module_set_isolated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 140, column: 24, scope: !44)
!46 = distinct !DISubprogram(name: "foreign_module_add_func", linkageName: "foreign_module_add_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = distinct !DISubprogram(name: "new_ffi_func", linkageName: "new_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 148, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "ffi_func_add_param", linkageName: "ffi_func_add_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = distinct !DISubprogram(name: "check_level_from_string", linkageName: "check_level_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 173, column: 22, scope: !50)
!52 = !DILocation(line: 174, column: 24, scope: !50)
!53 = !DILocation(line: 175, column: 22, scope: !50)
!54 = !DILocation(line: 176, column: 5, scope: !50)
!55 = distinct !DISubprogram(name: "compute_boundary_checks", linkageName: "compute_boundary_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60, !61, !62, !63}
!57 = !DILocalVariable(name: "pre", scope: !55, file: !1, line: 198, type: !38)
!58 = !DILocalVariable(name: "post", scope: !55, file: !1, line: 199, type: !38)
!59 = !DILocalVariable(name: "param", scope: !55, file: !1, line: 214, type: !38)
!60 = !DILocalVariable(name: "is_ptr", scope: !55, file: !1, line: 215, type: !38)
!61 = !DILocalVariable(name: "len_idx", scope: !55, file: !1, line: 217, type: !38)
!62 = !DILocalVariable(name: "has_len", scope: !55, file: !1, line: 218, type: !38)
!63 = !DILocalVariable(name: "check_info", scope: !55, file: !1, line: 219, type: !38)
!64 = !DILocation(line: 198, column: 5, scope: !55)
!65 = !DILocation(line: 198, scope: !55)
!66 = !DILocation(line: 199, column: 5, scope: !55)
!67 = !DILocation(line: 199, scope: !55)
!68 = !DILocation(line: 207, column: 13, scope: !55)
!69 = !DILocation(line: 213, column: 5, scope: !55)
!70 = !DILocation(line: 203, column: 13, scope: !55)
!71 = !DILocation(line: 214, column: 9, scope: !55)
!72 = !DILocation(line: 214, scope: !55)
!73 = !DILocation(line: 215, column: 9, scope: !55)
!74 = !DILocation(line: 215, scope: !55)
!75 = !DILocation(line: 219, column: 13, scope: !55)
!76 = !DILocation(line: 233, column: 5, scope: !55)
!77 = !DILocation(line: 217, column: 13, scope: !55)
!78 = !DILocation(line: 217, scope: !55)
!79 = !DILocation(line: 218, column: 13, scope: !55)
!80 = !DILocation(line: 218, scope: !55)
!81 = !DILocation(line: 219, scope: !55)
!82 = distinct !DISubprogram(name: "is_pointer_type", linkageName: "is_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 240, column: 16, scope: !82)
!84 = !DILocation(line: 238, column: 26, scope: !82)
!85 = !DILocation(line: 239, column: 28, scope: !82)
!86 = distinct !DISubprogram(name: "find_len_param", linkageName: "find_len_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89}
!88 = !DILocalVariable(name: "next", scope: !86, file: !1, line: 247, type: !38)
!89 = !DILocalVariable(name: "np", scope: !86, file: !1, line: 249, type: !38)
!90 = !DILocation(line: 247, column: 5, scope: !86)
!91 = !DILocation(line: 247, scope: !86)
!92 = !DILocation(line: 249, column: 9, scope: !86)
!93 = !DILocation(line: 249, scope: !86)
!94 = !DILocation(line: 253, column: 13, scope: !86)
!95 = !DILocation(line: 256, column: 5, scope: !86)
!96 = distinct !DISubprogram(name: "is_integer_type", linkageName: "is_integer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 272, column: 16, scope: !96)
!98 = !DILocation(line: 270, column: 13, scope: !96)
!99 = !DILocation(line: 262, column: 33, scope: !96)
!100 = !DILocation(line: 263, column: 34, scope: !96)
!101 = !DILocation(line: 264, column: 34, scope: !96)
!102 = !DILocation(line: 265, column: 34, scope: !96)
!103 = !DILocation(line: 266, column: 33, scope: !96)
!104 = !DILocation(line: 267, column: 34, scope: !96)
!105 = !DILocation(line: 268, column: 34, scope: !96)
!106 = !DILocation(line: 269, column: 34, scope: !96)
!107 = distinct !DISubprogram(name: "arena_policy_from_string", linkageName: "arena_policy_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = !DILocation(line: 287, column: 24, scope: !107)
!109 = !DILocation(line: 288, column: 26, scope: !107)
!110 = !DILocation(line: 289, column: 25, scope: !107)
!111 = !DILocation(line: 290, column: 5, scope: !107)
!112 = distinct !DISubprogram(name: "arena_policy_display", linkageName: "arena_policy_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 297, column: 45, scope: !112)
!114 = !DILocation(line: 295, column: 33, scope: !112)
!115 = !DILocation(line: 296, column: 35, scope: !112)
!116 = distinct !DISubprogram(name: "validate_ffi_func", linkageName: "validate_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "errors", scope: !116, file: !1, line: 311, type: !38)
!119 = !DILocalVariable(name: "param", scope: !116, file: !1, line: 315, type: !38)
!120 = !DILocation(line: 311, column: 5, scope: !116)
!121 = !DILocation(line: 311, scope: !116)
!122 = !DILocation(line: 314, column: 5, scope: !116)
!123 = !DILocation(line: 315, column: 9, scope: !116)
!124 = !DILocation(line: 315, scope: !116)
!125 = !DILocation(line: 337, column: 5, scope: !116)
!126 = distinct !DISubprogram(name: "emit_ffi_declare", linkageName: "emit_ffi_declare", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131}
!128 = !DILocalVariable(name: "params_str", scope: !126, file: !1, line: 345, type: !38)
!129 = !DILocalVariable(name: "link", scope: !126, file: !1, line: 360, type: !38)
!130 = !DILocalVariable(name: "cc_str", scope: !126, file: !1, line: 361, type: !38)
!131 = !DILocalVariable(name: "cc", scope: !126, file: !1, line: 365, type: !38)
!132 = !DILocation(line: 345, column: 5, scope: !126)
!133 = !DILocation(line: 345, scope: !126)
!134 = !DILocation(line: 346, column: 5, scope: !126)
!135 = !DILocation(line: 350, column: 20, scope: !126)
!136 = !DILocation(line: 348, column: 24, scope: !126)
!137 = !DILocation(line: 356, column: 24, scope: !126)
!138 = !DILocation(line: 360, column: 5, scope: !126)
!139 = !DILocation(line: 360, scope: !126)
!140 = !DILocation(line: 361, column: 5, scope: !126)
!141 = !DILocation(line: 361, scope: !126)
!142 = !DILocation(line: 354, column: 24, scope: !126)
!143 = !DILocation(line: 366, column: 20, scope: !126)
!144 = !DILocation(line: 370, column: 5, scope: !126)
!145 = !DILocation(line: 365, column: 13, scope: !126)
!146 = !DILocation(line: 365, scope: !126)
!147 = distinct !DISubprogram(name: "emit_ffi_call", linkageName: "emit_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151}
!149 = !DILocalVariable(name: "link", scope: !147, file: !1, line: 375, type: !38)
!150 = !DILocalVariable(name: "cc_str", scope: !147, file: !1, line: 376, type: !38)
!151 = !DILocalVariable(name: "cc", scope: !147, file: !1, line: 380, type: !38)
!152 = !DILocation(line: 375, column: 5, scope: !147)
!153 = !DILocation(line: 375, scope: !147)
!154 = !DILocation(line: 376, column: 5, scope: !147)
!155 = !DILocation(line: 376, scope: !147)
!156 = !DILocation(line: 381, column: 20, scope: !147)
!157 = !DILocation(line: 380, column: 13, scope: !147)
!158 = !DILocation(line: 380, scope: !147)
!159 = !DILocation(line: 386, column: 9, scope: !147)
!160 = !DILocation(line: 388, column: 5, scope: !147)
!161 = distinct !DISubprogram(name: "new_unsafe_registry", linkageName: "new_unsafe_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 407, column: 5, scope: !161)
!163 = distinct !DISubprogram(name: "register_unsafe", linkageName: "register_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = distinct !DISubprogram(name: "unsafe_count", linkageName: "unsafe_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!165 = !DILocation(line: 415, column: 5, scope: !164)

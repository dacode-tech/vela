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
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"canary\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"full\00" }>
@.vstr.30 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shared\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"guarded\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shared\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.43 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"isolated+guard\00" }>
@.vstr.44 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"parameter '\00" }>
@.vstr.45 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"param.name}\00" }>
@.vstr.46 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"' cannot be void in FFI declaration\00" }>
@.vstr.47 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"variadic FFI function must have at least one fixed parameter\00" }>
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.50 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"param_types[i]}\00" }>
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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  %abi = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %abi, !dbg !26
}

define i64 @ForeignModule.__field_set_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_calling_conv(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  %calling_conv = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %calling_conv, !dbg !26
}

define i64 @ForeignModule.__field_set_calling_conv(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_link_lib(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  %link_lib = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %link_lib, !dbg !26
}

define i64 @ForeignModule.__field_set_link_lib(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_funcs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  %funcs = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %funcs, !dbg !26
}

define i64 @ForeignModule.__field_set_funcs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_checks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  %checks = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %checks, !dbg !26
}

define i64 @ForeignModule.__field_set_checks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !26
  store i64 %1, ptr %f.ptr, align 8, !dbg !26
  ret i64 0, !dbg !26
}

define i64 @ForeignModule.__field_get_arena_policy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
  %arena_policy = load i64, ptr %f.ptr, align 8, !dbg !26
  ret i64 %arena_policy, !dbg !26
}

define i64 @ForeignModule.__field_set_arena_policy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !26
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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %abi2 = load ptr, ptr %abi, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %abi2 to i64, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %v.i643, ptr %field, align 8, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %call, ptr %field4, align 8, !dbg !41
  %link_lib5 = load ptr, ptr %link_lib, align 8, !dbg !41
  %v.i646 = ptrtoint ptr %link_lib5 to i64, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %v.i646, ptr %field7, align 8, !dbg !41
  %call8 = call i64 @List.new(), !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call8, ptr %field9, align 8, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 2, ptr %field10, align 8, !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 1, ptr %field11, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @foreign_module_add_func(ptr %0, ptr %1) !dbg !42 {
entry:
  %m = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %m, align 8, !dbg !41
  %func = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %func, align 8, !dbg !41
  %m1 = load ptr, ptr %m, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !41
  %funcs = load i64, ptr %field, align 8, !dbg !41
  %func2 = load ptr, ptr %func, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %func2 to i64, !dbg !41
  %call = call i64 @List.push(i64 %funcs, i64 %v.i643), !dbg !41
  ret void, !dbg !41
}

declare i64 @List.push(i64, i64)

define ptr @new_ffi_func(ptr %0, i64 %1) !dbg !43 {
entry:
  %name = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %name, align 8, !dbg !41
  %cc = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %cc, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %name1 = load ptr, ptr %name, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %v.i64, ptr %field, align 8, !dbg !44
  %name2 = load ptr, ptr %name, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !44
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 %v.i643, ptr %field4, align 8, !dbg !44
  %call = call i64 @List.new(), !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 %call, ptr %field5, align 8, !dbg !44
  %etag = call ptr @Type.Void(), !dbg !44
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !44
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !44
  store i64 %enum.i64, ptr %field6, align 8, !dbg !44
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !44
  store i64 0, ptr %field7, align 8, !dbg !44
  %cc8 = load i64, ptr %cc, align 8, !dbg !44
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !44
  store i64 %cc8, ptr %field9, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44
}

declare ptr @Type.Void()

define void @ffi_func_add_param(ptr %0, ptr %1) !dbg !45 {
entry:
  %f = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %f, align 8, !dbg !44
  %p = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %p, align 8, !dbg !44
  %f1 = load ptr, ptr %f, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %f1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !44
  %params = load i64, ptr %field, align 8, !dbg !44
  %p2 = load ptr, ptr %p, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !44
  %call = call i64 @List.push(i64 %params, i64 %v.i643), !dbg !44
  ret void, !dbg !44
}

define i64 @FfiCheckLevel.None() {
entry:
  ret i64 0, !dbg !44
}

define i64 @FfiCheckLevel.CanaryOnly() {
entry:
  ret i64 1, !dbg !44
}

define i64 @FfiCheckLevel.Full() {
entry:
  ret i64 2, !dbg !44
}

define i64 @check_level_from_string(ptr %0) !dbg !46 {
entry:
  %s = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %s, align 8, !dbg !44
  %s1 = load ptr, ptr %s, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !44
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !44
  %cond = trunc i64 %streq to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret i64 0, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !47
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !47
  %cond5 = trunc i64 %streq4 to i1, !dbg !47
  br i1 %cond5, label %then6, label %else7, !dbg !47

then6:                                            ; preds = %merge
  ret i64 1, !dbg !48

else7:                                            ; preds = %merge
  br label %merge8, !dbg !48

merge8:                                           ; preds = %else7
  %s9 = load ptr, ptr %s, align 8, !dbg !48
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !48
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !48
  %cond12 = trunc i64 %streq11 to i1, !dbg !48
  br i1 %cond12, label %then13, label %else14, !dbg !48

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !49

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !49

merge15:                                          ; preds = %else14
  ret i64 2, !dbg !50
}

define i64 @FfiBoundaryChecks.__field_get_pre_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !50
  %pre_call = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %pre_call, !dbg !50
}

define i64 @FfiBoundaryChecks.__field_set_pre_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @FfiBoundaryChecks.__field_get_post_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !50
  %post_call = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %post_call, !dbg !50
}

define i64 @FfiBoundaryChecks.__field_set_post_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define ptr @FfiCheck.PtrReadable(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !50
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !50
  store i8 0, ptr %tag.ptr, align 1, !dbg !50
  %pay.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 1, !dbg !50
  store i64 %0, ptr %pay.ptr, align 8, !dbg !50
  ret ptr %enum.mem, !dbg !50
}

define ptr @FfiCheck.PtrWritable(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !50
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !50
  store i8 1, ptr %tag.ptr, align 1, !dbg !50
  %pay.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 1, !dbg !50
  store i64 %0, ptr %pay.ptr, align 8, !dbg !50
  ret ptr %enum.mem, !dbg !50
}

define ptr @FfiCheck.Canary() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !50
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !50
  store i8 2, ptr %tag.ptr, align 1, !dbg !50
  ret ptr %enum.mem, !dbg !50
}

define ptr @FfiCheck.PtrBounds(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.FfiCheck, ptr null, i32 1) to i32)), !dbg !50
  %tag.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 0, !dbg !50
  store i8 3, ptr %tag.ptr, align 1, !dbg !50
  %pay.ptr = getelementptr inbounds nuw %enum.FfiCheck, ptr %enum.mem, i32 0, i32 1, !dbg !50
  store i64 %0, ptr %pay.ptr, align 8, !dbg !50
  ret ptr %enum.mem, !dbg !50
}

define i64 @PtrCheckInfo.__field_get_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !50
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %param_index, !dbg !50
}

define i64 @PtrCheckInfo.__field_set_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @PtrCheckInfo.__field_get_len_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !50
  %len_param_index = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %len_param_index, !dbg !50
}

define i64 @PtrCheckInfo.__field_set_len_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define ptr @compute_boundary_checks(ptr %0, ptr %1) !dbg !51 {
entry:
  %func = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %func, align 8, !dbg !50
  %level = alloca ptr, align 8, !dbg !50
  store ptr %1, ptr %level, align 8, !dbg !50
  %pre = alloca i64, align 8, !dbg !60
  %call = call i64 @List.new(), !dbg !60
  store i64 %call, ptr %pre, align 8, !dbg !60
    #dbg_declare(ptr %pre, !53, !DIExpression(), !61)
  %post = alloca i64, align 8, !dbg !62
  %call1 = call i64 @List.new(), !dbg !62
  store i64 %call1, ptr %post, align 8, !dbg !62
    #dbg_declare(ptr %post, !54, !DIExpression(), !63)
  %level2 = load i64, ptr %level, align 8, !dbg !62
  %match.res = alloca i64, align 8, !dbg !62
  store i64 0, ptr %match.res, align 8, !dbg !62
  %tag = and i64 %level2, 255, !dbg !62
  %match.cmp = icmp eq i64 %tag, 0, !dbg !62
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !62

match.end:                                        ; preds = %match.arm18, %match.next8
  %match.val = load i64, ptr %match.res, align 8, !dbg !64
  %func20 = load ptr, ptr %func, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %func20 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !65
  %params = load i64, ptr %field21, align 8, !dbg !65
  %call22 = call i64 @List.len(i64 %params), !dbg !65
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

match.arm:                                        ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %pre3 = load i64, ptr %pre, align 8, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %pre3, ptr %field, align 8, !dbg !66
  %post4 = load i64, ptr %post, align 8, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %post4, ptr %field5, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !66
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !66

match.arm6:                                       ; preds = %match.next
  %post9 = load i64, ptr %post, align 8, !dbg !66
  %enum.ptr = call ptr @FfiCheck.Canary(), !dbg !66
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !66
  %call10 = call i64 @List.push(i64 %post9, i64 %enum.i64), !dbg !66
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %pre12 = load i64, ptr %pre, align 8, !dbg !64
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !64
  store i64 %pre12, ptr %field13, align 8, !dbg !64
  %post14 = load i64, ptr %post, align 8, !dbg !64
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !64
  store i64 %post14, ptr %field15, align 8, !dbg !64
  %struct.i6416 = ptrtoint ptr %struct11 to i64, !dbg !64
  %ret.ptr17 = inttoptr i64 %struct.i6416 to ptr, !dbg !64
  ret ptr %ret.ptr17, !dbg !64

match.next8:                                      ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !64
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !64

match.arm18:                                      ; preds = %match.next8
  br label %match.end, !dbg !64

for.cond:                                         ; preds = %for.inc, %match.end
  %i23 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i23, %call22, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %func24 = load ptr, ptr %func, align 8, !dbg !67
  %v.i6425 = ptrtoint ptr %func24 to i64, !dbg !67
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !67
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !67
  %params28 = load i64, ptr %field27, align 8, !dbg !67
  %i29 = load i64, ptr %i, align 8, !dbg !67
  %idx = call i64 @List.__index(i64 %params28, i64 %i29), !dbg !67
  %param = alloca i64, align 8, !dbg !67
  store i64 %idx, ptr %param, align 8, !dbg !67
    #dbg_declare(ptr %param, !55, !DIExpression(), !68)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !69
  %fget = call i64 @FfiParam.__field_get_typ(ptr %f.ptr), !dbg !69
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !69
  %call30 = call i1 @is_pointer_type(ptr %a.ptr), !dbg !69
  %p.i64 = zext i1 %call30 to i64, !dbg !69
  %is_ptr = alloca i64, align 8, !dbg !69
  store i64 %p.i64, ptr %is_ptr, align 8, !dbg !69
    #dbg_declare(ptr %is_ptr, !56, !DIExpression(), !70)
  %cond = trunc i64 %p.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !71
  %i.next = add i64 %i.cur, 1, !dbg !71
  store i64 %i.next, ptr %i, align 8, !dbg !71
  br label %for.cond, !dbg !71

for.end:                                          ; preds = %for.cond
  %post64 = load i64, ptr %post, align 8, !dbg !71
  %enum.ptr65 = call ptr @FfiCheck.Canary(), !dbg !71
  %enum.i6466 = ptrtoint ptr %enum.ptr65 to i64, !dbg !71
  %call67 = call i64 @List.push(i64 %post64, i64 %enum.i6466), !dbg !71
  %struct68 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %pre69 = load i64, ptr %pre, align 8, !dbg !72
  %field70 = getelementptr inbounds nuw { i64, i64 }, ptr %struct68, i32 0, i32 0, !dbg !72
  store i64 %pre69, ptr %field70, align 8, !dbg !72
  %post71 = load i64, ptr %post, align 8, !dbg !72
  %field72 = getelementptr inbounds nuw { i64, i64 }, ptr %struct68, i32 0, i32 1, !dbg !72
  store i64 %post71, ptr %field72, align 8, !dbg !72
  %struct.i6473 = ptrtoint ptr %struct68 to i64, !dbg !72
  %ret.ptr74 = inttoptr i64 %struct.i6473 to ptr, !dbg !72
  ret ptr %ret.ptr74, !dbg !72

then:                                             ; preds = %for.body
  %len_idx = alloca i64, align 8, !dbg !73
  store i64 0, ptr %len_idx, align 8, !dbg !73
    #dbg_declare(ptr %len_idx, !57, !DIExpression(), !74)
  %func31 = load ptr, ptr %func, align 8, !dbg !75
  %v.i6432 = ptrtoint ptr %func31 to i64, !dbg !75
  %i33 = load i64, ptr %i, align 8, !dbg !75
  %len_idx34 = load i64, ptr %len_idx, align 8, !dbg !75
  %a.ptr35 = inttoptr i64 %v.i6432 to ptr, !dbg !75
  %a.ptr36 = inttoptr i64 %len_idx34 to ptr, !dbg !75
  %call37 = call i1 @find_len_param(ptr %a.ptr35, i64 %i33, ptr %a.ptr36), !dbg !75
  %p.i6438 = zext i1 %call37 to i64, !dbg !75
  %has_len = alloca i64, align 8, !dbg !75
  store i64 %p.i6438, ptr %has_len, align 8, !dbg !75
    #dbg_declare(ptr %has_len, !58, !DIExpression(), !76)
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %i40 = load i64, ptr %i, align 8, !dbg !71
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !71
  store i64 %i40, ptr %field41, align 8, !dbg !71
  %len_idx42 = load i64, ptr %len_idx, align 8, !dbg !71
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !71
  store i64 %len_idx42, ptr %field43, align 8, !dbg !71
  %struct.i6444 = ptrtoint ptr %struct39 to i64, !dbg !71
  %check_info = alloca i64, align 8, !dbg !71
  store i64 %struct.i6444, ptr %check_info, align 8, !dbg !71
    #dbg_declare(ptr %check_info, !59, !DIExpression(), !77)
  %f.ptr45 = inttoptr i64 %idx to ptr, !dbg !71
  %fget46 = call i64 @FfiParam.__field_get_is_const(ptr %f.ptr45), !dbg !71
  %cond47 = trunc i64 %fget46 to i1, !dbg !71
  br i1 %cond47, label %then48, label %else49, !dbg !71

else:                                             ; preds = %for.body
  br label %merge, !dbg !71

merge:                                            ; preds = %else, %merge50
  %ifval63 = phi i64 [ %ifval, %merge50 ], [ 0, %else ], !dbg !71
  br label %for.inc, !dbg !71

then48:                                           ; preds = %then
  %pre51 = load i64, ptr %pre, align 8, !dbg !71
  %enum.ptr52 = call ptr @FfiCheck.PtrReadable(i64 %struct.i6444), !dbg !71
  %enum.i6453 = ptrtoint ptr %enum.ptr52 to i64, !dbg !71
  %call54 = call i64 @List.push(i64 %pre51, i64 %enum.i6453), !dbg !71
  br label %merge50, !dbg !71

else49:                                           ; preds = %then
  %pre55 = load i64, ptr %pre, align 8, !dbg !71
  %enum.ptr56 = call ptr @FfiCheck.PtrWritable(i64 %struct.i6444), !dbg !71
  %enum.i6457 = ptrtoint ptr %enum.ptr56 to i64, !dbg !71
  %call58 = call i64 @List.push(i64 %pre55, i64 %enum.i6457), !dbg !71
  %post59 = load i64, ptr %post, align 8, !dbg !71
  %enum.ptr60 = call ptr @FfiCheck.PtrBounds(i64 %struct.i6444), !dbg !71
  %enum.i6461 = ptrtoint ptr %enum.ptr60 to i64, !dbg !71
  %call62 = call i64 @List.push(i64 %post59, i64 %enum.i6461), !dbg !71
  br label %merge50, !dbg !71

merge50:                                          ; preds = %else49, %then48
  %ifval = phi i64 [ %call54, %then48 ], [ %call62, %else49 ], !dbg !71
  br label %merge, !dbg !71
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i1 @is_pointer_type(ptr %0) !dbg !78 {
entry:
  %t = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %t, align 8, !dbg !72
  %t1 = load ptr, ptr %t, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !72
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %is.null = icmp eq i64 %v.i64, 0, !dbg !72
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !72

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !72
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !72
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !72
  br label %tag.done, !dbg !72

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !72
  br label %tag.done, !dbg !72

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !72
  %ctor.ptr = call ptr @Type.Ref(), !dbg !72
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !72
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !72
  %ctag = zext i8 %ctag.i8 to i64, !dbg !72
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !79
  %r.i1 = trunc i64 %match.val to i1, !dbg !79
  ret i1 %r.i1, !dbg !79

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !72
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !72
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !72
  ret i1 true, !dbg !80

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Slice(), !dbg !80
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !80
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !80
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !80
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !80
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !80

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !80
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !80
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !80
  ret i1 true, !dbg !81

match.next8:                                      ; preds = %match.next
  br label %match.arm12, !dbg !81

match.arm12:                                      ; preds = %match.next8
  ret i1 false, !dbg !79
}

define internal i1 @find_len_param(ptr %0, i64 %1, ptr %2) !dbg !82 {
entry:
  %func = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %func, align 8, !dbg !79
  %ptr_idx = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %ptr_idx, align 8, !dbg !79
  %out_idx = alloca ptr, align 8, !dbg !79
  store ptr %2, ptr %out_idx, align 8, !dbg !79
  %next = alloca i64, align 8, !dbg !86
  %ptr_idx1 = load i64, ptr %ptr_idx, align 8, !dbg !86
  %add = add i64 %ptr_idx1, 1, !dbg !86
  store i64 %add, ptr %next, align 8, !dbg !86
    #dbg_declare(ptr %next, !84, !DIExpression(), !87)
  %next2 = load i64, ptr %next, align 8, !dbg !86
  %func3 = load ptr, ptr %func, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %func3 to i64, !dbg !86
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !86
  %params = load i64, ptr %field, align 8, !dbg !86
  %call = call i64 @List.len(i64 %params), !dbg !86
  %lt = icmp slt i64 %next2, %call, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  %func4 = load ptr, ptr %func, align 8, !dbg !88
  %v.i645 = ptrtoint ptr %func4 to i64, !dbg !88
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !88
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !88
  %params8 = load i64, ptr %field7, align 8, !dbg !88
  %next9 = load i64, ptr %next, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %params8, i64 %next9), !dbg !88
  %np = alloca i64, align 8, !dbg !88
  store i64 %idx, ptr %np, align 8, !dbg !88
    #dbg_declare(ptr %np, !85, !DIExpression(), !89)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !88
  %fget = call i64 @FfiParam.__field_get_typ(ptr %f.ptr), !dbg !88
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !88
  %call10 = call i1 @is_integer_type(ptr %a.ptr), !dbg !88
  %p.i64 = zext i1 %call10 to i64, !dbg !88
  %cond11 = trunc i64 %p.i64 to i1, !dbg !88
  br i1 %cond11, label %then12, label %else13, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else, %merge14
  %ifval = phi i64 [ 0, %merge14 ], [ 0, %else ], !dbg !90
  ret i1 false, !dbg !91

then12:                                           ; preds = %then
  ret i1 true, !dbg !90

else13:                                           ; preds = %then
  br label %merge14, !dbg !90

merge14:                                          ; preds = %else13
  br label %merge, !dbg !90
}

declare i64 @Type.Ref()

declare i64 @Type.Slice()

define internal i1 @is_integer_type(ptr %0) !dbg !92 {
entry:
  %t = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %t, align 8, !dbg !91
  %t1 = load ptr, ptr %t, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !91
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %is.null = icmp eq i64 %v.i64, 0, !dbg !91
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !91

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !91
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !91
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !91
  br label %tag.done, !dbg !91

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !91
  br label %tag.done, !dbg !91

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !91
  %ctor.ptr = call ptr @Type.Prim(), !dbg !91
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !91
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !91
  %ctag = zext i8 %ctag.i8 to i64, !dbg !91
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !93
  %r.i1 = trunc i64 %match.val to i1, !dbg !93
  ret i1 %r.i1, !dbg !93

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !91
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !91
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !91
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !91
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !91
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !91
  %cond = trunc i64 %streq to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

match.next:                                       ; preds = %tag.done
  br label %match.arm51, !dbg !94

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !95

else:                                             ; preds = %match.arm
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !95
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !95
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !95
  %cond5 = trunc i64 %streq4 to i1, !dbg !95
  br i1 %cond5, label %then6, label %else7, !dbg !95

then6:                                            ; preds = %merge
  ret i1 true, !dbg !96

else7:                                            ; preds = %merge
  br label %merge8, !dbg !96

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !96
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !96
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !96
  %cond12 = trunc i64 %streq11 to i1, !dbg !96
  br i1 %cond12, label %then13, label %else14, !dbg !96

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !97

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !97

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !97
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !97
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !97
  %cond19 = trunc i64 %streq18 to i1, !dbg !97
  br i1 %cond19, label %then20, label %else21, !dbg !97

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !98

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !98

merge22:                                          ; preds = %else21
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !98
  %fget24 = call i64 @PrimType.__field_get_name(ptr %xm.ptr23), !dbg !98
  %streq25 = call i64 @str_eq(i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !98
  %cond26 = trunc i64 %streq25 to i1, !dbg !98
  br i1 %cond26, label %then27, label %else28, !dbg !98

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !99

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !99

merge29:                                          ; preds = %else28
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !99
  %fget31 = call i64 @PrimType.__field_get_name(ptr %xm.ptr30), !dbg !99
  %streq32 = call i64 @str_eq(i64 %fget31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !99
  %cond33 = trunc i64 %streq32 to i1, !dbg !99
  br i1 %cond33, label %then34, label %else35, !dbg !99

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !100

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !100

merge36:                                          ; preds = %else35
  %xm.ptr37 = inttoptr i64 %payload to ptr, !dbg !100
  %fget38 = call i64 @PrimType.__field_get_name(ptr %xm.ptr37), !dbg !100
  %streq39 = call i64 @str_eq(i64 %fget38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !100
  %cond40 = trunc i64 %streq39 to i1, !dbg !100
  br i1 %cond40, label %then41, label %else42, !dbg !100

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !101

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !101

merge43:                                          ; preds = %else42
  %xm.ptr44 = inttoptr i64 %payload to ptr, !dbg !101
  %fget45 = call i64 @PrimType.__field_get_name(ptr %xm.ptr44), !dbg !101
  %streq46 = call i64 @str_eq(i64 %fget45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !101
  %cond47 = trunc i64 %streq46 to i1, !dbg !101
  br i1 %cond47, label %then48, label %else49, !dbg !101

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !102

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !102

merge50:                                          ; preds = %else49
  ret i1 false, !dbg !94

match.arm51:                                      ; preds = %match.next
  ret i1 false, !dbg !93
}

declare i64 @Type.Prim()

declare i64 @PrimType.__field_get_name(i64)

define i64 @ArenaPolicy.Shared() {
entry:
  ret i64 0, !dbg !93
}

define i64 @ArenaPolicy.Isolated() {
entry:
  ret i64 1, !dbg !93
}

define i64 @ArenaPolicy.IsolatedGuardPages() {
entry:
  ret i64 2, !dbg !93
}

define i64 @arena_policy_from_string(ptr %0) !dbg !103 {
entry:
  %s = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %s, align 8, !dbg !93
  %s1 = load ptr, ptr %s, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !93
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !93
  %cond = trunc i64 %streq to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i64 0, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !104
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !104
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !104
  %cond5 = trunc i64 %streq4 to i1, !dbg !104
  br i1 %cond5, label %then6, label %else7, !dbg !104

then6:                                            ; preds = %merge
  ret i64 1, !dbg !105

else7:                                            ; preds = %merge
  br label %merge8, !dbg !105

merge8:                                           ; preds = %else7
  %s9 = load ptr, ptr %s, align 8, !dbg !105
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !105
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !105
  %cond12 = trunc i64 %streq11 to i1, !dbg !105
  br i1 %cond12, label %then13, label %else14, !dbg !105

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !106

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !106

merge15:                                          ; preds = %else14
  ret i64 1, !dbg !107
}

define ptr @arena_policy_display(ptr %0) !dbg !108 {
entry:
  %p = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %p, align 8, !dbg !107
  %p1 = load i64, ptr %p, align 8, !dbg !107
  %match.res = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res, align 8, !dbg !107
  %tag = and i64 %p1, 255, !dbg !107
  %match.cmp = icmp eq i64 %tag, 0, !dbg !107
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !107

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !109
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !110

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !110
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !110

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !111

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !111
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !111

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !109
}

define i64 @FfiValidationError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !109
  %message = load i64, ptr %f.ptr, align 8, !dbg !109
  ret i64 %message, !dbg !109
}

define i64 @FfiValidationError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !109
  store i64 %1, ptr %f.ptr, align 8, !dbg !109
  ret i64 0, !dbg !109
}

define i64 @FfiValidationError.__field_get_param_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !109
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !109
  ret i64 %param_index, !dbg !109
}

define i64 @FfiValidationError.__field_set_param_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !109
  store i64 %1, ptr %f.ptr, align 8, !dbg !109
  ret i64 0, !dbg !109
}

define ptr @validate_ffi_func(ptr %0) !dbg !112 {
entry:
  %func = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %func, align 8, !dbg !109
  %errors = alloca i64, align 8, !dbg !116
  %call = call i64 @List.new(), !dbg !116
  store i64 %call, ptr %errors, align 8, !dbg !116
    #dbg_declare(ptr %errors, !114, !DIExpression(), !117)
  %func1 = load ptr, ptr %func, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %func1 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !118
  %params = load i64, ptr %field, align 8, !dbg !118
  %call2 = call i64 @List.len(i64 %params), !dbg !118
  %i = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i, align 8, !dbg !118
  br label %for.cond, !dbg !118

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !118
  %cmp = icmp slt i64 %i3, %call2, !dbg !118
  br i1 %cmp, label %for.body, label %for.end, !dbg !118

for.body:                                         ; preds = %for.cond
  %func4 = load ptr, ptr %func, align 8, !dbg !119
  %v.i645 = ptrtoint ptr %func4 to i64, !dbg !119
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !119
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !119
  %params8 = load i64, ptr %field7, align 8, !dbg !119
  %i9 = load i64, ptr %i, align 8, !dbg !119
  %idx = call i64 @List.__index(i64 %params8, i64 %i9), !dbg !119
  %param = alloca i64, align 8, !dbg !119
  store i64 %idx, ptr %param, align 8, !dbg !119
    #dbg_declare(ptr %param, !115, !DIExpression(), !120)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !119
  %fget = call i64 @FfiParam.__field_get_typ(ptr %f.ptr), !dbg !119
  %match.res = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res, align 8, !dbg !119
  %is.null = icmp eq i64 %fget, 0, !dbg !119
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !119

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !119
  %i.next = add i64 %i.cur, 1, !dbg !119
  store i64 %i.next, ptr %i, align 8, !dbg !119
  br label %for.cond, !dbg !119

for.end:                                          ; preds = %for.cond
  %func18 = load ptr, ptr %func, align 8, !dbg !119
  %v.i6419 = ptrtoint ptr %func18 to i64, !dbg !119
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !119
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !119
  %is_variadic = load i64, ptr %field21, align 8, !dbg !119
  %cond = trunc i64 %is_variadic to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !119
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !119
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !119
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !119
  br label %tag.done, !dbg !119

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %fget, 255, !dbg !119
  br label %tag.done, !dbg !119

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !119
  %ctor.ptr = call ptr @Type.Void(), !dbg !119
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !119
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !119
  %ctag = zext i8 %ctag.i8 to i64, !dbg !119
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !119
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !119

match.end:                                        ; preds = %match.arm17, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !119
  br label %for.inc, !dbg !119

match.arm:                                        ; preds = %tag.done
  %errors10 = load i64, ptr %errors, align 8, !dbg !119
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !119
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !119
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !119
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !119
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !119
  store i64 %concat.i6412, ptr %field13, align 8, !dbg !119
  %i14 = load i64, ptr %i, align 8, !dbg !119
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !119
  store i64 %i14, ptr %field15, align 8, !dbg !119
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !119
  %call16 = call i64 @List.push(i64 %errors10, i64 %struct.i64), !dbg !119
  store i64 %call16, ptr %match.res, align 8, !dbg !119
  br label %match.end, !dbg !119

match.next:                                       ; preds = %tag.done
  br label %match.arm17, !dbg !119

match.arm17:                                      ; preds = %match.next
  br label %match.end, !dbg !119

then:                                             ; preds = %for.end
  %func22 = load ptr, ptr %func, align 8, !dbg !119
  %v.i6423 = ptrtoint ptr %func22 to i64, !dbg !119
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !119
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !119
  %params26 = load i64, ptr %field25, align 8, !dbg !119
  %call27 = call i64 @List.len(i64 %params26), !dbg !119
  %eq = icmp eq i64 %call27, 0, !dbg !119
  %eq.i64 = zext i1 %eq to i64, !dbg !119
  %cond28 = trunc i64 %eq.i64 to i1, !dbg !119
  br i1 %cond28, label %then29, label %else30, !dbg !119

else:                                             ; preds = %for.end
  br label %merge, !dbg !119

merge:                                            ; preds = %else, %merge31
  %ifval38 = phi i64 [ %ifval, %merge31 ], [ 0, %else ], !dbg !119
  %errors39 = load i64, ptr %errors, align 8, !dbg !121
  %ret.ptr = inttoptr i64 %errors39 to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121

then29:                                           ; preds = %then
  %errors32 = load i64, ptr %errors, align 8, !dbg !119
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !119
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !119
  store i64 0, ptr %field35, align 8, !dbg !119
  %struct.i6436 = ptrtoint ptr %struct33 to i64, !dbg !119
  %call37 = call i64 @List.push(i64 %errors32, i64 %struct.i6436), !dbg !119
  br label %merge31, !dbg !119

else30:                                           ; preds = %then
  br label %merge31, !dbg !119

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %call37, %then29 ], [ 0, %else30 ], !dbg !119
  br label %merge, !dbg !119
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @emit_ffi_declare(ptr %0, ptr %1, ptr %2) !dbg !122 {
entry:
  %func = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %func, align 8, !dbg !121
  %ret_llvm = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %ret_llvm, align 8, !dbg !121
  %param_types = alloca ptr, align 8, !dbg !121
  store ptr %2, ptr %param_types, align 8, !dbg !121
  %params_str = alloca ptr, align 8, !dbg !128
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %params_str, align 8, !dbg !128
    #dbg_declare(ptr %params_str, !124, !DIExpression(), !129)
  %param_types1 = load i64, ptr %param_types, align 8, !dbg !130
  %call = call i64 @List.len(i64 %param_types1), !dbg !130
  %i = alloca i64, align 8, !dbg !130
  store i64 0, ptr %i, align 8, !dbg !130
  br label %for.cond, !dbg !130

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !130
  %cmp = icmp slt i64 %i2, %call, !dbg !130
  br i1 %cmp, label %for.body, label %for.end, !dbg !130

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !130
  %gt = icmp sgt i64 %i3, 0, !dbg !130
  %gt.i64 = zext i1 %gt to i64, !dbg !130
  %cond = trunc i64 %gt.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !131
  %i.next = add i64 %i.cur, 1, !dbg !131
  store i64 %i.next, ptr %i, align 8, !dbg !131
  br label %for.cond, !dbg !131

for.end:                                          ; preds = %for.cond
  %func8 = load ptr, ptr %func, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %func8 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !131
  %is_variadic = load i64, ptr %field, align 8, !dbg !131
  %cond9 = trunc i64 %is_variadic to i1, !dbg !131
  br i1 %cond9, label %then10, label %else11, !dbg !131

then:                                             ; preds = %for.body
  %params_str4 = load ptr, ptr %params_str, align 8, !dbg !132
  %concat = call ptr @__vela_string_concat(ptr %params_str4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !132
  store i64 %concat.i64, ptr %params_str, align 8, !dbg !132
  br label %merge, !dbg !132

else:                                             ; preds = %for.body
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !132
  %params_str5 = load ptr, ptr %params_str, align 8, !dbg !131
  %concat6 = call ptr @__vela_string_concat(ptr %params_str5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !131
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !131
  store i64 %concat.i647, ptr %params_str, align 8, !dbg !131
  br label %for.inc, !dbg !131

then10:                                           ; preds = %for.end
  %param_types13 = load i64, ptr %param_types, align 8, !dbg !131
  %call14 = call i64 @List.len(i64 %param_types13), !dbg !131
  %gt15 = icmp sgt i64 %call14, 0, !dbg !131
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !131
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !131
  br i1 %cond17, label %then18, label %else19, !dbg !131

else11:                                           ; preds = %for.end
  br label %merge12, !dbg !133

merge12:                                          ; preds = %else11, %merge20
  %ifval25 = phi i64 [ %ifval24, %merge20 ], [ 0, %else11 ], !dbg !133
  %func26 = load ptr, ptr %func, align 8, !dbg !134
  %v.i6427 = ptrtoint ptr %func26 to i64, !dbg !134
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !134
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !134
  %link_name = load i64, ptr %field29, align 8, !dbg !134
  %link = alloca i64, align 8, !dbg !134
  store i64 %link_name, ptr %link, align 8, !dbg !134
    #dbg_declare(ptr %link, !125, !DIExpression(), !135)
  %cc_str = alloca ptr, align 8, !dbg !136
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %cc_str, align 8, !dbg !136
    #dbg_declare(ptr %cc_str, !126, !DIExpression(), !137)
  %func30 = load ptr, ptr %func, align 8, !dbg !136
  %v.i6431 = ptrtoint ptr %func30 to i64, !dbg !136
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !136
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !136
  %calling_conv = load i64, ptr %field33, align 8, !dbg !136
  %match.res = alloca i64, align 8, !dbg !136
  store i64 0, ptr %match.res, align 8, !dbg !136
  %tag = and i64 %calling_conv, 255, !dbg !136
  %match.cmp = icmp eq i64 %tag, 0, !dbg !136
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !136

then18:                                           ; preds = %then10
  %params_str21 = load ptr, ptr %params_str, align 8, !dbg !138
  %concat22 = call ptr @__vela_string_concat(ptr %params_str21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !138
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !138
  store i64 %concat.i6423, ptr %params_str, align 8, !dbg !138
  br label %merge20, !dbg !138

else19:                                           ; preds = %then10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %params_str, align 8, !dbg !133
  br label %merge20, !dbg !133

merge20:                                          ; preds = %else19, %then18
  %ifval24 = phi i64 [ %concat.i6423, %then18 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), %else19 ], !dbg !133
  br label %merge12, !dbg !133

match.end:                                        ; preds = %match.arm34, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  %cc_str43 = load ptr, ptr %cc_str, align 8, !dbg !140
  %concat44 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %cc_str43), !dbg !140
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !140
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !140
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !140
  %ret_llvm48 = load ptr, ptr %ret_llvm, align 8, !dbg !140
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6447, ptr %ret_llvm48), !dbg !140
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !140
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !140
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !140
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 %link_name), !dbg !140
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !140
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !140
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !140
  %params_str57 = load ptr, ptr %params_str, align 8, !dbg !140
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6456, ptr %params_str57), !dbg !140
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !140
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !140
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !140
  %ret.ptr = inttoptr i64 %concat.i6461 to ptr, !dbg !140
  ret ptr %ret.ptr, !dbg !140

match.arm:                                        ; preds = %merge12
  br label %match.end, !dbg !136

match.next:                                       ; preds = %merge12
  br label %match.arm34, !dbg !136

match.arm34:                                      ; preds = %match.next
  %func35 = load ptr, ptr %func, align 8, !dbg !141
  %v.i6436 = ptrtoint ptr %func35 to i64, !dbg !141
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !141
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 5, !dbg !141
  %calling_conv39 = load i64, ptr %field38, align 8, !dbg !141
  %a.ptr = inttoptr i64 %calling_conv39 to ptr, !dbg !141
  %call40 = call ptr @calling_conv_to_llvm(ptr %a.ptr), !dbg !141
  %r.i64 = ptrtoint ptr %call40 to i64, !dbg !141
  %cc = alloca i64, align 8, !dbg !141
  store i64 %r.i64, ptr %cc, align 8, !dbg !141
    #dbg_declare(ptr %cc, !127, !DIExpression(), !142)
  %concat41 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %r.i64), !dbg !139
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !139
  store i64 %concat.i6442, ptr %cc_str, align 8, !dbg !139
  store i64 %concat.i6442, ptr %match.res, align 8, !dbg !139
  br label %match.end, !dbg !139
}

define ptr @emit_ffi_call(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !143 {
entry:
  %func = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %func, align 8, !dbg !140
  %ret_llvm = alloca ptr, align 8, !dbg !140
  store ptr %1, ptr %ret_llvm, align 8, !dbg !140
  %args_str = alloca ptr, align 8, !dbg !140
  store ptr %2, ptr %args_str, align 8, !dbg !140
  %result_reg = alloca ptr, align 8, !dbg !140
  store ptr %3, ptr %result_reg, align 8, !dbg !140
  %func1 = load ptr, ptr %func, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %func1 to i64, !dbg !148
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !148
  %link_name = load i64, ptr %field, align 8, !dbg !148
  %link = alloca i64, align 8, !dbg !148
  store i64 %link_name, ptr %link, align 8, !dbg !148
    #dbg_declare(ptr %link, !145, !DIExpression(), !149)
  %cc_str = alloca ptr, align 8, !dbg !150
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), ptr %cc_str, align 8, !dbg !150
    #dbg_declare(ptr %cc_str, !146, !DIExpression(), !151)
  %func2 = load ptr, ptr %func, align 8, !dbg !150
  %v.i643 = ptrtoint ptr %func2 to i64, !dbg !150
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !150
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !150
  %calling_conv = load i64, ptr %field5, align 8, !dbg !150
  %match.res = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res, align 8, !dbg !150
  %tag = and i64 %calling_conv, 255, !dbg !150
  %match.cmp = icmp eq i64 %tag, 0, !dbg !150
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !150

match.end:                                        ; preds = %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !152
  %ret_llvm12 = load ptr, ptr %ret_llvm, align 8, !dbg !152
  %v.i6413 = ptrtoint ptr %ret_llvm12 to i64, !dbg !152
  %streq = call i64 @str_eq(i64 %v.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !152
  %cond = trunc i64 %streq to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !150

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !150

match.arm6:                                       ; preds = %match.next
  %func7 = load ptr, ptr %func, align 8, !dbg !153
  %v.i648 = ptrtoint ptr %func7 to i64, !dbg !153
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !153
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !153
  %calling_conv11 = load i64, ptr %field10, align 8, !dbg !153
  %a.ptr = inttoptr i64 %calling_conv11 to ptr, !dbg !153
  %call = call ptr @calling_conv_to_llvm(ptr %a.ptr), !dbg !153
  %r.i64 = ptrtoint ptr %call to i64, !dbg !153
  %cc = alloca i64, align 8, !dbg !153
  store i64 %r.i64, ptr %cc, align 8, !dbg !153
    #dbg_declare(ptr %cc, !147, !DIExpression(), !154)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %r.i64), !dbg !152
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !152
  store i64 %concat.i64, ptr %cc_str, align 8, !dbg !152
  store i64 %concat.i64, ptr %match.res, align 8, !dbg !152
  br label %match.end, !dbg !152

then:                                             ; preds = %match.end
  %cc_str14 = load ptr, ptr %cc_str, align 8, !dbg !155
  %concat15 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %cc_str14), !dbg !155
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !155
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !155
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !155
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %link_name), !dbg !155
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !155
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !155
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !155
  %args_str23 = load ptr, ptr %args_str, align 8, !dbg !155
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6422, ptr %args_str23), !dbg !155
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !155
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !155
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !155
  %ret.ptr = inttoptr i64 %concat.i6427 to ptr, !dbg !155
  ret ptr %ret.ptr, !dbg !155

else:                                             ; preds = %match.end
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %result_reg28 = load ptr, ptr %result_reg, align 8, !dbg !156
  %concat29 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %result_reg28), !dbg !156
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !156
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !156
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !156
  %cc_str33 = load ptr, ptr %cc_str, align 8, !dbg !156
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6432, ptr %cc_str33), !dbg !156
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !156
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !156
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !156
  %ret_llvm38 = load ptr, ptr %ret_llvm, align 8, !dbg !156
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6437, ptr %ret_llvm38), !dbg !156
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !156
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !156
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !156
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %link_name), !dbg !156
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !156
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !156
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !156
  %args_str47 = load ptr, ptr %args_str, align 8, !dbg !156
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6446, ptr %args_str47), !dbg !156
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !156
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !156
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !156
  %ret.ptr52 = inttoptr i64 %concat.i6451 to ptr, !dbg !156
  ret ptr %ret.ptr52, !dbg !156
}

define i64 @UnsafeBlock.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !156
  %reason = load i64, ptr %f.ptr, align 8, !dbg !156
  ret i64 %reason, !dbg !156
}

define i64 @UnsafeBlock.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !156
  store i64 %1, ptr %f.ptr, align 8, !dbg !156
  ret i64 0, !dbg !156
}

define i64 @UnsafeBlock.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !156
  %line = load i64, ptr %f.ptr, align 8, !dbg !156
  ret i64 %line, !dbg !156
}

define i64 @UnsafeBlock.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !156
  store i64 %1, ptr %f.ptr, align 8, !dbg !156
  ret i64 0, !dbg !156
}

define i64 @UnsafeBlock.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !156
  %column = load i64, ptr %f.ptr, align 8, !dbg !156
  ret i64 %column, !dbg !156
}

define i64 @UnsafeBlock.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !156
  store i64 %1, ptr %f.ptr, align 8, !dbg !156
  ret i64 0, !dbg !156
}

define i64 @UnsafeBlock.__field_get_func_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !156
  %func_name = load i64, ptr %f.ptr, align 8, !dbg !156
  ret i64 %func_name, !dbg !156
}

define i64 @UnsafeBlock.__field_set_func_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !156
  store i64 %1, ptr %f.ptr, align 8, !dbg !156
  ret i64 0, !dbg !156
}

define i64 @UnsafeRegistry.__field_get_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !156
  %blocks = load i64, ptr %f.ptr, align 8, !dbg !156
  ret i64 %blocks, !dbg !156
}

define i64 @UnsafeRegistry.__field_set_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !156
  store i64 %1, ptr %f.ptr, align 8, !dbg !156
  ret i64 0, !dbg !156
}

define ptr @new_unsafe_registry() !dbg !157 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !158
  %call = call i64 @List.new(), !dbg !158
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !158
  store i64 %call, ptr %field, align 8, !dbg !158
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !158
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !158
  ret ptr %ret.ptr, !dbg !158
}

define void @register_unsafe(ptr %0, ptr %1) !dbg !159 {
entry:
  %reg = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %reg, align 8, !dbg !158
  %block = alloca ptr, align 8, !dbg !158
  store ptr %1, ptr %block, align 8, !dbg !158
  %reg1 = load ptr, ptr %reg, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !158
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %blocks = load i64, ptr %field, align 8, !dbg !158
  %block2 = load ptr, ptr %block, align 8, !dbg !158
  %v.i643 = ptrtoint ptr %block2 to i64, !dbg !158
  %call = call i64 @List.push(i64 %blocks, i64 %v.i643), !dbg !158
  ret void, !dbg !158
}

define i64 @unsafe_count(ptr %0) !dbg !160 {
entry:
  %reg = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %reg, align 8, !dbg !158
  %reg1 = load ptr, ptr %reg, align 8, !dbg !161
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !161
  %blocks = load i64, ptr %field, align 8, !dbg !161
  %call = call i64 @List.len(i64 %blocks), !dbg !161
  ret i64 %call, !dbg !161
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
!37 = !DILocalVariable(name: "cc", scope: !35, file: !1, line: 101, type: !38)
!38 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!39 = !DILocation(line: 101, column: 5, scope: !35)
!40 = !DILocation(line: 101, scope: !35)
!41 = !DILocation(line: 102, column: 5, scope: !35)
!42 = distinct !DISubprogram(name: "foreign_module_add_func", linkageName: "foreign_module_add_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = distinct !DISubprogram(name: "new_ffi_func", linkageName: "new_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 117, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "ffi_func_add_param", linkageName: "ffi_func_add_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = distinct !DISubprogram(name: "check_level_from_string", linkageName: "check_level_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 142, column: 22, scope: !46)
!48 = !DILocation(line: 143, column: 24, scope: !46)
!49 = !DILocation(line: 144, column: 22, scope: !46)
!50 = !DILocation(line: 145, column: 5, scope: !46)
!51 = distinct !DISubprogram(name: "compute_boundary_checks", linkageName: "compute_boundary_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57, !58, !59}
!53 = !DILocalVariable(name: "pre", scope: !51, file: !1, line: 167, type: !38)
!54 = !DILocalVariable(name: "post", scope: !51, file: !1, line: 168, type: !38)
!55 = !DILocalVariable(name: "param", scope: !51, file: !1, line: 183, type: !38)
!56 = !DILocalVariable(name: "is_ptr", scope: !51, file: !1, line: 184, type: !38)
!57 = !DILocalVariable(name: "len_idx", scope: !51, file: !1, line: 186, type: !38)
!58 = !DILocalVariable(name: "has_len", scope: !51, file: !1, line: 187, type: !38)
!59 = !DILocalVariable(name: "check_info", scope: !51, file: !1, line: 188, type: !38)
!60 = !DILocation(line: 167, column: 5, scope: !51)
!61 = !DILocation(line: 167, scope: !51)
!62 = !DILocation(line: 168, column: 5, scope: !51)
!63 = !DILocation(line: 168, scope: !51)
!64 = !DILocation(line: 176, column: 13, scope: !51)
!65 = !DILocation(line: 182, column: 5, scope: !51)
!66 = !DILocation(line: 172, column: 13, scope: !51)
!67 = !DILocation(line: 183, column: 9, scope: !51)
!68 = !DILocation(line: 183, scope: !51)
!69 = !DILocation(line: 184, column: 9, scope: !51)
!70 = !DILocation(line: 184, scope: !51)
!71 = !DILocation(line: 188, column: 13, scope: !51)
!72 = !DILocation(line: 202, column: 5, scope: !51)
!73 = !DILocation(line: 186, column: 13, scope: !51)
!74 = !DILocation(line: 186, scope: !51)
!75 = !DILocation(line: 187, column: 13, scope: !51)
!76 = !DILocation(line: 187, scope: !51)
!77 = !DILocation(line: 188, scope: !51)
!78 = distinct !DISubprogram(name: "is_pointer_type", linkageName: "is_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 209, column: 16, scope: !78)
!80 = !DILocation(line: 207, column: 26, scope: !78)
!81 = !DILocation(line: 208, column: 28, scope: !78)
!82 = distinct !DISubprogram(name: "find_len_param", linkageName: "find_len_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "next", scope: !82, file: !1, line: 216, type: !38)
!85 = !DILocalVariable(name: "np", scope: !82, file: !1, line: 218, type: !38)
!86 = !DILocation(line: 216, column: 5, scope: !82)
!87 = !DILocation(line: 216, scope: !82)
!88 = !DILocation(line: 218, column: 9, scope: !82)
!89 = !DILocation(line: 218, scope: !82)
!90 = !DILocation(line: 222, column: 13, scope: !82)
!91 = !DILocation(line: 225, column: 5, scope: !82)
!92 = distinct !DISubprogram(name: "is_integer_type", linkageName: "is_integer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 241, column: 16, scope: !92)
!94 = !DILocation(line: 239, column: 13, scope: !92)
!95 = !DILocation(line: 231, column: 33, scope: !92)
!96 = !DILocation(line: 232, column: 34, scope: !92)
!97 = !DILocation(line: 233, column: 34, scope: !92)
!98 = !DILocation(line: 234, column: 34, scope: !92)
!99 = !DILocation(line: 235, column: 33, scope: !92)
!100 = !DILocation(line: 236, column: 34, scope: !92)
!101 = !DILocation(line: 237, column: 34, scope: !92)
!102 = !DILocation(line: 238, column: 34, scope: !92)
!103 = distinct !DISubprogram(name: "arena_policy_from_string", linkageName: "arena_policy_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 256, column: 24, scope: !103)
!105 = !DILocation(line: 257, column: 26, scope: !103)
!106 = !DILocation(line: 258, column: 25, scope: !103)
!107 = !DILocation(line: 259, column: 5, scope: !103)
!108 = distinct !DISubprogram(name: "arena_policy_display", linkageName: "arena_policy_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 266, column: 45, scope: !108)
!110 = !DILocation(line: 264, column: 33, scope: !108)
!111 = !DILocation(line: 265, column: 35, scope: !108)
!112 = distinct !DISubprogram(name: "validate_ffi_func", linkageName: "validate_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115}
!114 = !DILocalVariable(name: "errors", scope: !112, file: !1, line: 280, type: !38)
!115 = !DILocalVariable(name: "param", scope: !112, file: !1, line: 284, type: !38)
!116 = !DILocation(line: 280, column: 5, scope: !112)
!117 = !DILocation(line: 280, scope: !112)
!118 = !DILocation(line: 283, column: 5, scope: !112)
!119 = !DILocation(line: 284, column: 9, scope: !112)
!120 = !DILocation(line: 284, scope: !112)
!121 = !DILocation(line: 306, column: 5, scope: !112)
!122 = distinct !DISubprogram(name: "emit_ffi_declare", linkageName: "emit_ffi_declare", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127}
!124 = !DILocalVariable(name: "params_str", scope: !122, file: !1, line: 314, type: !38)
!125 = !DILocalVariable(name: "link", scope: !122, file: !1, line: 329, type: !38)
!126 = !DILocalVariable(name: "cc_str", scope: !122, file: !1, line: 330, type: !38)
!127 = !DILocalVariable(name: "cc", scope: !122, file: !1, line: 334, type: !38)
!128 = !DILocation(line: 314, column: 5, scope: !122)
!129 = !DILocation(line: 314, scope: !122)
!130 = !DILocation(line: 315, column: 5, scope: !122)
!131 = !DILocation(line: 319, column: 20, scope: !122)
!132 = !DILocation(line: 317, column: 24, scope: !122)
!133 = !DILocation(line: 325, column: 24, scope: !122)
!134 = !DILocation(line: 329, column: 5, scope: !122)
!135 = !DILocation(line: 329, scope: !122)
!136 = !DILocation(line: 330, column: 5, scope: !122)
!137 = !DILocation(line: 330, scope: !122)
!138 = !DILocation(line: 323, column: 24, scope: !122)
!139 = !DILocation(line: 335, column: 20, scope: !122)
!140 = !DILocation(line: 339, column: 5, scope: !122)
!141 = !DILocation(line: 334, column: 13, scope: !122)
!142 = !DILocation(line: 334, scope: !122)
!143 = distinct !DISubprogram(name: "emit_ffi_call", linkageName: "emit_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147}
!145 = !DILocalVariable(name: "link", scope: !143, file: !1, line: 344, type: !38)
!146 = !DILocalVariable(name: "cc_str", scope: !143, file: !1, line: 345, type: !38)
!147 = !DILocalVariable(name: "cc", scope: !143, file: !1, line: 349, type: !38)
!148 = !DILocation(line: 344, column: 5, scope: !143)
!149 = !DILocation(line: 344, scope: !143)
!150 = !DILocation(line: 345, column: 5, scope: !143)
!151 = !DILocation(line: 345, scope: !143)
!152 = !DILocation(line: 350, column: 20, scope: !143)
!153 = !DILocation(line: 349, column: 13, scope: !143)
!154 = !DILocation(line: 349, scope: !143)
!155 = !DILocation(line: 355, column: 9, scope: !143)
!156 = !DILocation(line: 357, column: 5, scope: !143)
!157 = distinct !DISubprogram(name: "new_unsafe_registry", linkageName: "new_unsafe_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 376, column: 5, scope: !157)
!159 = distinct !DISubprogram(name: "register_unsafe", linkageName: "register_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = distinct !DISubprogram(name: "unsafe_count", linkageName: "unsafe_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 384, column: 5, scope: !160)

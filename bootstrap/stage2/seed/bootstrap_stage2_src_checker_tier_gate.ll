; ModuleID = 'bootstrap/stage2/src/checker/tier_gate.vl'
source_filename = "bootstrap/stage2/src/checker/tier_gate.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.types\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.math\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.string\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.hash\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.fmt\00" }>
@.vstr.5 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"std.collections\00" }>
@.vstr.6 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.unicode\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.arena\00" }>
@.vstr.8 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.encoding\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.sort\00" }>
@.vstr.10 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.os.file\00" }>
@.vstr.11 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"std.os.process\00" }>
@.vstr.12 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"std.os.signal\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.os.env\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.net\00" }>
@.vstr.15 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"std.sync.thread\00" }>
@.vstr.16 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"std.sync.channel\00" }>
@.vstr.17 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"std.sync.atomic\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"std.fs\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"std.io\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.http\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"std.json\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.crypto\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.async\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.log\00" }>
@.vstr.25 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.testing\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.compress\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.ffi\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.jni\00" }>
@.vstr.29 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"std.vendor\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"services\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.35 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.36 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.37 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.38 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.40 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.42 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.43 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"riscv_bare\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>
@.vstr.47 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.48 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.49 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.50 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"module '\00" }>
@.vstr.53 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"' requires FFI (tier 3) which is not available on target '\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"module '\00" }>
@.vstr.57 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"' requires \00" }>
@.vstr.58 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c" tier but target '\00" }>
@.vstr.59 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"' only supports up to \00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasi\00" }>
@.vstr.68 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm_wasi\00" }>
@.vstr.69 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm_browser\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-none\00" }>
@.vstr.71 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.72 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.73 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.74 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm32_bare\00" }>
@.vstr.75 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"riscv_bare\00" }>
@.vstr.76 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"riscv_bare\00" }>
@.vstr.77 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.78 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm64_bare\00" }>
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"darwin\00" }>
@.vstr.80 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.81 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.83 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.84 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.87 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.88 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"apple\00" }>
@.vstr.90 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.91 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"darwin_x86_64\00" }>
@.vstr.92 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"darwin_arm64\00" }>
@.vstr.93 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.94 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.95 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux_arm64\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.97 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.98 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"linux_x86_64\00" }>
@.vstr.99 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @TierGateResult.__field_get_allowed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %allowed = load i64, ptr %f.ptr, align 8
  ret i64 %allowed
}

define i64 @TierGateResult.__field_set_allowed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TierGateResult.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @TierGateResult.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @module_tier(i64 %0) !dbg !2 {
entry:
  %path = alloca i64, align 8
  store i64 %0, ptr %path, align 8
  %path1 = load i64, ptr %path, align 8, !tbaa !5
  %call = call i64 @str_eq(i64 %path1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !9, !tbaa !5
  %call3 = call i64 @str_eq(i64 %path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !9
  %eq4 = icmp eq i64 %call3, 1, !dbg !9
  %eq.i645 = zext i1 %eq4 to i64, !dbg !9
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !9
  br i1 %cond6, label %then7, label %else8, !dbg !9

then7:                                            ; preds = %merge
  ret i64 0, !dbg !10

else8:                                            ; preds = %merge
  br label %merge9, !dbg !10

merge9:                                           ; preds = %else8
  %path10 = load i64, ptr %path, align 8, !dbg !10, !tbaa !5
  %call11 = call i64 @str_eq(i64 %path10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !10
  %eq12 = icmp eq i64 %call11, 1, !dbg !10
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !10
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !10
  br i1 %cond14, label %then15, label %else16, !dbg !10

then15:                                           ; preds = %merge9
  ret i64 0, !dbg !11

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !11

merge17:                                          ; preds = %else16
  %path18 = load i64, ptr %path, align 8, !dbg !11, !tbaa !5
  %call19 = call i64 @str_eq(i64 %path18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %eq20 = icmp eq i64 %call19, 1, !dbg !11
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !11
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !11
  br i1 %cond22, label %then23, label %else24, !dbg !11

then23:                                           ; preds = %merge17
  ret i64 0, !dbg !12

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !12

merge25:                                          ; preds = %else24
  %path26 = load i64, ptr %path, align 8, !dbg !12, !tbaa !5
  %call27 = call i64 @str_eq(i64 %path26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !12
  %eq28 = icmp eq i64 %call27, 1, !dbg !12
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !12
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !12
  br i1 %cond30, label %then31, label %else32, !dbg !12

then31:                                           ; preds = %merge25
  ret i64 0, !dbg !13

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !13

merge33:                                          ; preds = %else32
  %path34 = load i64, ptr %path, align 8, !dbg !13, !tbaa !5
  %call35 = call i64 @str_eq(i64 %path34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !13
  %eq36 = icmp eq i64 %call35, 1, !dbg !13
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !13
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !13
  br i1 %cond38, label %then39, label %else40, !dbg !13

then39:                                           ; preds = %merge33
  ret i64 0, !dbg !14

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !14

merge41:                                          ; preds = %else40
  %path42 = load i64, ptr %path, align 8, !dbg !14, !tbaa !5
  %call43 = call i64 @str_eq(i64 %path42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !14
  %eq44 = icmp eq i64 %call43, 1, !dbg !14
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !14
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !14
  br i1 %cond46, label %then47, label %else48, !dbg !14

then47:                                           ; preds = %merge41
  ret i64 0, !dbg !15

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !15

merge49:                                          ; preds = %else48
  %path50 = load i64, ptr %path, align 8, !dbg !15, !tbaa !5
  %call51 = call i64 @str_eq(i64 %path50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !15
  %eq52 = icmp eq i64 %call51, 1, !dbg !15
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !15
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !15
  br i1 %cond54, label %then55, label %else56, !dbg !15

then55:                                           ; preds = %merge49
  ret i64 0, !dbg !16

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !16

merge57:                                          ; preds = %else56
  %path58 = load i64, ptr %path, align 8, !dbg !16, !tbaa !5
  %call59 = call i64 @str_eq(i64 %path58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !16
  %eq60 = icmp eq i64 %call59, 1, !dbg !16
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !16
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !16
  br i1 %cond62, label %then63, label %else64, !dbg !16

then63:                                           ; preds = %merge57
  ret i64 0, !dbg !17

else64:                                           ; preds = %merge57
  br label %merge65, !dbg !17

merge65:                                          ; preds = %else64
  %path66 = load i64, ptr %path, align 8, !dbg !17, !tbaa !5
  %call67 = call i64 @str_eq(i64 %path66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !17
  %eq68 = icmp eq i64 %call67, 1, !dbg !17
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !17
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !17
  br i1 %cond70, label %then71, label %else72, !dbg !17

then71:                                           ; preds = %merge65
  ret i64 0, !dbg !18

else72:                                           ; preds = %merge65
  br label %merge73, !dbg !18

merge73:                                          ; preds = %else72
  %path74 = load i64, ptr %path, align 8, !dbg !18, !tbaa !5
  %call75 = call i64 @str_eq(i64 %path74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !18
  %eq76 = icmp eq i64 %call75, 1, !dbg !18
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !18
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !18
  br i1 %cond78, label %then79, label %else80, !dbg !18

then79:                                           ; preds = %merge73
  ret i64 1, !dbg !19

else80:                                           ; preds = %merge73
  br label %merge81, !dbg !19

merge81:                                          ; preds = %else80
  %path82 = load i64, ptr %path, align 8, !dbg !19, !tbaa !5
  %call83 = call i64 @str_eq(i64 %path82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !19
  %eq84 = icmp eq i64 %call83, 1, !dbg !19
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !19
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !19
  br i1 %cond86, label %then87, label %else88, !dbg !19

then87:                                           ; preds = %merge81
  ret i64 1, !dbg !20

else88:                                           ; preds = %merge81
  br label %merge89, !dbg !20

merge89:                                          ; preds = %else88
  %path90 = load i64, ptr %path, align 8, !dbg !20, !tbaa !5
  %call91 = call i64 @str_eq(i64 %path90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !20
  %eq92 = icmp eq i64 %call91, 1, !dbg !20
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !20
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !20
  br i1 %cond94, label %then95, label %else96, !dbg !20

then95:                                           ; preds = %merge89
  ret i64 1, !dbg !21

else96:                                           ; preds = %merge89
  br label %merge97, !dbg !21

merge97:                                          ; preds = %else96
  %path98 = load i64, ptr %path, align 8, !dbg !21, !tbaa !5
  %call99 = call i64 @str_eq(i64 %path98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !21
  %eq100 = icmp eq i64 %call99, 1, !dbg !21
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !21
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !21
  br i1 %cond102, label %then103, label %else104, !dbg !21

then103:                                          ; preds = %merge97
  ret i64 1, !dbg !22

else104:                                          ; preds = %merge97
  br label %merge105, !dbg !22

merge105:                                         ; preds = %else104
  %path106 = load i64, ptr %path, align 8, !dbg !22, !tbaa !5
  %call107 = call i64 @str_eq(i64 %path106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !22
  %eq108 = icmp eq i64 %call107, 1, !dbg !22
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !22
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !22
  br i1 %cond110, label %then111, label %else112, !dbg !22

then111:                                          ; preds = %merge105
  ret i64 1, !dbg !23

else112:                                          ; preds = %merge105
  br label %merge113, !dbg !23

merge113:                                         ; preds = %else112
  %path114 = load i64, ptr %path, align 8, !dbg !23, !tbaa !5
  %call115 = call i64 @str_eq(i64 %path114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !23
  %eq116 = icmp eq i64 %call115, 1, !dbg !23
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !23
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !23
  br i1 %cond118, label %then119, label %else120, !dbg !23

then119:                                          ; preds = %merge113
  ret i64 1, !dbg !24

else120:                                          ; preds = %merge113
  br label %merge121, !dbg !24

merge121:                                         ; preds = %else120
  %path122 = load i64, ptr %path, align 8, !dbg !24, !tbaa !5
  %call123 = call i64 @str_eq(i64 %path122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !24
  %eq124 = icmp eq i64 %call123, 1, !dbg !24
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !24
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !24
  br i1 %cond126, label %then127, label %else128, !dbg !24

then127:                                          ; preds = %merge121
  ret i64 1, !dbg !25

else128:                                          ; preds = %merge121
  br label %merge129, !dbg !25

merge129:                                         ; preds = %else128
  %path130 = load i64, ptr %path, align 8, !dbg !25, !tbaa !5
  %call131 = call i64 @str_eq(i64 %path130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !25
  %eq132 = icmp eq i64 %call131, 1, !dbg !25
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !25
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !25
  br i1 %cond134, label %then135, label %else136, !dbg !25

then135:                                          ; preds = %merge129
  ret i64 1, !dbg !26

else136:                                          ; preds = %merge129
  br label %merge137, !dbg !26

merge137:                                         ; preds = %else136
  %path138 = load i64, ptr %path, align 8, !dbg !26, !tbaa !5
  %call139 = call i64 @str_eq(i64 %path138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !26
  %eq140 = icmp eq i64 %call139, 1, !dbg !26
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !26
  %cond142 = trunc i64 %eq.i64141 to i1, !dbg !26
  br i1 %cond142, label %then143, label %else144, !dbg !26

then143:                                          ; preds = %merge137
  ret i64 1, !dbg !27

else144:                                          ; preds = %merge137
  br label %merge145, !dbg !27

merge145:                                         ; preds = %else144
  %path146 = load i64, ptr %path, align 8, !dbg !27, !tbaa !5
  %call147 = call i64 @str_eq(i64 %path146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !27
  %eq148 = icmp eq i64 %call147, 1, !dbg !27
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !27
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !27
  br i1 %cond150, label %then151, label %else152, !dbg !27

then151:                                          ; preds = %merge145
  ret i64 1, !dbg !28

else152:                                          ; preds = %merge145
  br label %merge153, !dbg !28

merge153:                                         ; preds = %else152
  %path154 = load i64, ptr %path, align 8, !dbg !28, !tbaa !5
  %call155 = call i64 @str_eq(i64 %path154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !28
  %eq156 = icmp eq i64 %call155, 1, !dbg !28
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !28
  %cond158 = trunc i64 %eq.i64157 to i1, !dbg !28
  br i1 %cond158, label %then159, label %else160, !dbg !28

then159:                                          ; preds = %merge153
  ret i64 2, !dbg !29

else160:                                          ; preds = %merge153
  br label %merge161, !dbg !29

merge161:                                         ; preds = %else160
  %path162 = load i64, ptr %path, align 8, !dbg !29, !tbaa !5
  %call163 = call i64 @str_eq(i64 %path162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !29
  %eq164 = icmp eq i64 %call163, 1, !dbg !29
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !29
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !29
  br i1 %cond166, label %then167, label %else168, !dbg !29

then167:                                          ; preds = %merge161
  ret i64 2, !dbg !30

else168:                                          ; preds = %merge161
  br label %merge169, !dbg !30

merge169:                                         ; preds = %else168
  %path170 = load i64, ptr %path, align 8, !dbg !30, !tbaa !5
  %call171 = call i64 @str_eq(i64 %path170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !30
  %eq172 = icmp eq i64 %call171, 1, !dbg !30
  %eq.i64173 = zext i1 %eq172 to i64, !dbg !30
  %cond174 = trunc i64 %eq.i64173 to i1, !dbg !30
  br i1 %cond174, label %then175, label %else176, !dbg !30

then175:                                          ; preds = %merge169
  ret i64 2, !dbg !31

else176:                                          ; preds = %merge169
  br label %merge177, !dbg !31

merge177:                                         ; preds = %else176
  %path178 = load i64, ptr %path, align 8, !dbg !31, !tbaa !5
  %call179 = call i64 @str_eq(i64 %path178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !31
  %eq180 = icmp eq i64 %call179, 1, !dbg !31
  %eq.i64181 = zext i1 %eq180 to i64, !dbg !31
  %cond182 = trunc i64 %eq.i64181 to i1, !dbg !31
  br i1 %cond182, label %then183, label %else184, !dbg !31

then183:                                          ; preds = %merge177
  ret i64 2, !dbg !32

else184:                                          ; preds = %merge177
  br label %merge185, !dbg !32

merge185:                                         ; preds = %else184
  %path186 = load i64, ptr %path, align 8, !dbg !32, !tbaa !5
  %call187 = call i64 @str_eq(i64 %path186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !32
  %eq188 = icmp eq i64 %call187, 1, !dbg !32
  %eq.i64189 = zext i1 %eq188 to i64, !dbg !32
  %cond190 = trunc i64 %eq.i64189 to i1, !dbg !32
  br i1 %cond190, label %then191, label %else192, !dbg !32

then191:                                          ; preds = %merge185
  ret i64 2, !dbg !33

else192:                                          ; preds = %merge185
  br label %merge193, !dbg !33

merge193:                                         ; preds = %else192
  %path194 = load i64, ptr %path, align 8, !dbg !33, !tbaa !5
  %call195 = call i64 @str_eq(i64 %path194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !33
  %eq196 = icmp eq i64 %call195, 1, !dbg !33
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !33
  %cond198 = trunc i64 %eq.i64197 to i1, !dbg !33
  br i1 %cond198, label %then199, label %else200, !dbg !33

then199:                                          ; preds = %merge193
  ret i64 2, !dbg !34

else200:                                          ; preds = %merge193
  br label %merge201, !dbg !34

merge201:                                         ; preds = %else200
  %path202 = load i64, ptr %path, align 8, !dbg !34, !tbaa !5
  %call203 = call i64 @str_eq(i64 %path202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !34
  %eq204 = icmp eq i64 %call203, 1, !dbg !34
  %eq.i64205 = zext i1 %eq204 to i64, !dbg !34
  %cond206 = trunc i64 %eq.i64205 to i1, !dbg !34
  br i1 %cond206, label %then207, label %else208, !dbg !34

then207:                                          ; preds = %merge201
  ret i64 2, !dbg !35

else208:                                          ; preds = %merge201
  br label %merge209, !dbg !35

merge209:                                         ; preds = %else208
  %path210 = load i64, ptr %path, align 8, !dbg !35, !tbaa !5
  %call211 = call i64 @str_eq(i64 %path210, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !35
  %eq212 = icmp eq i64 %call211, 1, !dbg !35
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !35
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !35
  br i1 %cond214, label %then215, label %else216, !dbg !35

then215:                                          ; preds = %merge209
  ret i64 3, !dbg !36

else216:                                          ; preds = %merge209
  br label %merge217, !dbg !36

merge217:                                         ; preds = %else216
  %path218 = load i64, ptr %path, align 8, !dbg !36, !tbaa !5
  %call219 = call i64 @str_eq(i64 %path218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !36
  %eq220 = icmp eq i64 %call219, 1, !dbg !36
  %eq.i64221 = zext i1 %eq220 to i64, !dbg !36
  %cond222 = trunc i64 %eq.i64221 to i1, !dbg !36
  br i1 %cond222, label %then223, label %else224, !dbg !36

then223:                                          ; preds = %merge217
  ret i64 3, !dbg !37

else224:                                          ; preds = %merge217
  br label %merge225, !dbg !37

merge225:                                         ; preds = %else224
  %path226 = load i64, ptr %path, align 8, !dbg !37, !tbaa !5
  %call227 = call i64 @str_eq(i64 %path226, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !37
  %eq228 = icmp eq i64 %call227, 1, !dbg !37
  %eq.i64229 = zext i1 %eq228 to i64, !dbg !37
  %cond230 = trunc i64 %eq.i64229 to i1, !dbg !37
  br i1 %cond230, label %then231, label %else232, !dbg !37

then231:                                          ; preds = %merge225
  ret i64 3, !dbg !38

else232:                                          ; preds = %merge225
  br label %merge233, !dbg !38

merge233:                                         ; preds = %else232
  ret i64 -1, !dbg !39
}

define internal i64 @tier_name(i64 %0) !dbg !40 {
entry:
  %tier = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %tier, align 8, !dbg !39
  %tier1 = load i64, ptr %tier, align 8, !dbg !39, !tbaa !5
  %eq = icmp eq i64 %tier1, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %tier2 = load i64, ptr %tier, align 8, !dbg !41, !tbaa !5
  %eq3 = icmp eq i64 %tier2, 1, !dbg !41
  %eq.i644 = zext i1 %eq3 to i64, !dbg !41
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !41
  br i1 %cond5, label %then6, label %else7, !dbg !41

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !42

else7:                                            ; preds = %merge
  br label %merge8, !dbg !42

merge8:                                           ; preds = %else7
  %tier9 = load i64, ptr %tier, align 8, !dbg !42, !tbaa !5
  %eq10 = icmp eq i64 %tier9, 2, !dbg !42
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !42
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !42
  br i1 %cond12, label %then13, label %else14, !dbg !42

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !43

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !43

merge15:                                          ; preds = %else14
  %tier16 = load i64, ptr %tier, align 8, !dbg !43, !tbaa !5
  %eq17 = icmp eq i64 %tier16, 3, !dbg !43
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !43
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !43
  br i1 %cond19, label %then20, label %else21, !dbg !43

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !44

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !44

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !45
}

define internal i64 @target_max_tier(i64 %0) !dbg !46 {
entry:
  %target = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %target, align 8, !dbg !45
  %target1 = load i64, ptr %target, align 8, !dbg !45, !tbaa !5
  %call = call i64 @str_eq(i64 %target1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !45
  %eq = icmp eq i64 %call, 1, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 2, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %target2 = load i64, ptr %target, align 8, !dbg !47, !tbaa !5
  %call3 = call i64 @str_eq(i64 %target2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !47
  %eq4 = icmp eq i64 %call3, 1, !dbg !47
  %eq.i645 = zext i1 %eq4 to i64, !dbg !47
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !47
  br i1 %cond6, label %then7, label %else8, !dbg !47

then7:                                            ; preds = %merge
  ret i64 2, !dbg !48

else8:                                            ; preds = %merge
  br label %merge9, !dbg !48

merge9:                                           ; preds = %else8
  %target10 = load i64, ptr %target, align 8, !dbg !48, !tbaa !5
  %call11 = call i64 @str_eq(i64 %target10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !48
  %eq12 = icmp eq i64 %call11, 1, !dbg !48
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !48
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !48
  br i1 %cond14, label %then15, label %else16, !dbg !48

then15:                                           ; preds = %merge9
  ret i64 2, !dbg !49

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !49

merge17:                                          ; preds = %else16
  %target18 = load i64, ptr %target, align 8, !dbg !49, !tbaa !5
  %call19 = call i64 @str_eq(i64 %target18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !49
  %eq20 = icmp eq i64 %call19, 1, !dbg !49
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !49
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !49
  br i1 %cond22, label %then23, label %else24, !dbg !49

then23:                                           ; preds = %merge17
  ret i64 2, !dbg !50

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !50

merge25:                                          ; preds = %else24
  %target26 = load i64, ptr %target, align 8, !dbg !50, !tbaa !5
  %call27 = call i64 @str_eq(i64 %target26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !50
  %eq28 = icmp eq i64 %call27, 1, !dbg !50
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !50
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !50
  br i1 %cond30, label %then31, label %else32, !dbg !50

then31:                                           ; preds = %merge25
  ret i64 2, !dbg !51

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !51

merge33:                                          ; preds = %else32
  %target34 = load i64, ptr %target, align 8, !dbg !51, !tbaa !5
  %call35 = call i64 @str_eq(i64 %target34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !51
  %eq36 = icmp eq i64 %call35, 1, !dbg !51
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !51
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !51
  br i1 %cond38, label %then39, label %else40, !dbg !51

then39:                                           ; preds = %merge33
  ret i64 2, !dbg !52

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !52

merge41:                                          ; preds = %else40
  %target42 = load i64, ptr %target, align 8, !dbg !52, !tbaa !5
  %call43 = call i64 @str_eq(i64 %target42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !52
  %eq44 = icmp eq i64 %call43, 1, !dbg !52
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !52
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !52
  br i1 %cond46, label %then47, label %else48, !dbg !52

then47:                                           ; preds = %merge41
  ret i64 0, !dbg !53

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !53

merge49:                                          ; preds = %else48
  %target50 = load i64, ptr %target, align 8, !dbg !53, !tbaa !5
  %call51 = call i64 @str_eq(i64 %target50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !53
  %eq52 = icmp eq i64 %call51, 1, !dbg !53
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !53
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !53
  br i1 %cond54, label %then55, label %else56, !dbg !53

then55:                                           ; preds = %merge49
  ret i64 0, !dbg !54

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !54

merge57:                                          ; preds = %else56
  %target58 = load i64, ptr %target, align 8, !dbg !54, !tbaa !5
  %call59 = call i64 @str_eq(i64 %target58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !54
  %eq60 = icmp eq i64 %call59, 1, !dbg !54
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !54
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !54
  br i1 %cond62, label %then63, label %else64, !dbg !54

then63:                                           ; preds = %merge57
  ret i64 0, !dbg !55

else64:                                           ; preds = %merge57
  br label %merge65, !dbg !55

merge65:                                          ; preds = %else64
  %target66 = load i64, ptr %target, align 8, !dbg !55, !tbaa !5
  %call67 = call i64 @str_eq(i64 %target66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !55
  %eq68 = icmp eq i64 %call67, 1, !dbg !55
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !55
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !55
  br i1 %cond70, label %then71, label %else72, !dbg !55

then71:                                           ; preds = %merge65
  ret i64 0, !dbg !56

else72:                                           ; preds = %merge65
  br label %merge73, !dbg !56

merge73:                                          ; preds = %else72
  %target74 = load i64, ptr %target, align 8, !dbg !56, !tbaa !5
  %call75 = call i64 @str_eq(i64 %target74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !56
  %eq76 = icmp eq i64 %call75, 1, !dbg !56
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !56
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !56
  br i1 %cond78, label %then79, label %else80, !dbg !56

then79:                                           ; preds = %merge73
  ret i64 2, !dbg !57

else80:                                           ; preds = %merge73
  br label %merge81, !dbg !57

merge81:                                          ; preds = %else80
  %target82 = load i64, ptr %target, align 8, !dbg !57, !tbaa !5
  %call83 = call i64 @str_eq(i64 %target82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !57
  %eq84 = icmp eq i64 %call83, 1, !dbg !57
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !57
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !57
  br i1 %cond86, label %then87, label %else88, !dbg !57

then87:                                           ; preds = %merge81
  ret i64 2, !dbg !58

else88:                                           ; preds = %merge81
  br label %merge89, !dbg !58

merge89:                                          ; preds = %else88
  ret i64 2, !dbg !59
}

define internal i64 @target_ffi_enabled(i64 %0) !dbg !60 {
entry:
  %target = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %target, align 8, !dbg !59
  %target1 = load i64, ptr %target, align 8, !dbg !59, !tbaa !5
  %call = call i64 @str_eq(i64 %target1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !59
  %eq = icmp eq i64 %call, 1, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 1, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %target2 = load i64, ptr %target, align 8, !dbg !61, !tbaa !5
  %call3 = call i64 @str_eq(i64 %target2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !61
  %eq4 = icmp eq i64 %call3, 1, !dbg !61
  %eq.i645 = zext i1 %eq4 to i64, !dbg !61
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !61
  br i1 %cond6, label %then7, label %else8, !dbg !61

then7:                                            ; preds = %merge
  ret i64 1, !dbg !62

else8:                                            ; preds = %merge
  br label %merge9, !dbg !62

merge9:                                           ; preds = %else8
  %target10 = load i64, ptr %target, align 8, !dbg !62, !tbaa !5
  %call11 = call i64 @str_eq(i64 %target10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !62
  %eq12 = icmp eq i64 %call11, 1, !dbg !62
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !62
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !62
  br i1 %cond14, label %then15, label %else16, !dbg !62

then15:                                           ; preds = %merge9
  ret i64 1, !dbg !63

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !63

merge17:                                          ; preds = %else16
  %target18 = load i64, ptr %target, align 8, !dbg !63, !tbaa !5
  %call19 = call i64 @str_eq(i64 %target18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !63
  %eq20 = icmp eq i64 %call19, 1, !dbg !63
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !63
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !63
  br i1 %cond22, label %then23, label %else24, !dbg !63

then23:                                           ; preds = %merge17
  ret i64 1, !dbg !64

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !64

merge25:                                          ; preds = %else24
  ret i64 0, !dbg !65
}

define i64 @tier_gate_check(i64 %0, i64 %1) !dbg !66 {
entry:
  %module_path = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %module_path, align 8, !dbg !65
  %target = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %target, align 8, !dbg !65
  %module_path1 = load i64, ptr %module_path, align 8, !dbg !73, !tbaa !5
  %call = call i64 @module_tier(i64 %module_path1), !dbg !73
  %tier = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %tier, align 8, !dbg !73
    #dbg_declare(ptr %tier, !68, !DIExpression(), !74)
  %lt = icmp slt i64 %call, 0, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 1, ptr %field, align 8, !dbg !75
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  ret i64 %struct.i64, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call, 3, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond3, label %then4, label %else5, !dbg !75

then4:                                            ; preds = %merge
  %target7 = load i64, ptr %target, align 8, !dbg !75, !tbaa !5
  %call8 = call i64 @target_ffi_enabled(i64 %target7), !dbg !75
  %not.cmp = icmp eq i64 %call8, 0, !dbg !75
  %not = zext i1 %not.cmp to i64, !dbg !75
  %cond9 = trunc i64 %not to i1, !dbg !75
  br i1 %cond9, label %then10, label %else11, !dbg !75

else5:                                            ; preds = %merge
  br label %merge6, !dbg !76

merge6:                                           ; preds = %else5
  %target27 = load i64, ptr %target, align 8, !dbg !77, !tbaa !5
  %call28 = call i64 @target_max_tier(i64 %target27), !dbg !77
  %max = alloca i64, align 8, !dbg !77
  store i64 %call28, ptr %max, align 8, !dbg !77
    #dbg_declare(ptr %max, !70, !DIExpression(), !78)
  %gt = icmp sgt i64 %call, %call28, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !77
  br i1 %cond29, label %then30, label %else31, !dbg !77

then10:                                           ; preds = %then4
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !79
  store i64 0, ptr %field14, align 8, !dbg !79
  %module_path15 = load i64, ptr %module_path, align 8, !dbg !79, !tbaa !5
  %call16 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %module_path15), !dbg !79
  %target17 = load i64, ptr %target, align 8, !dbg !79, !tbaa !5
  %call18 = call i64 @__vela_string_concat(i64 %target17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !79
  %call19 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %call18), !dbg !79
  %call20 = call i64 @__vela_string_concat(i64 %call16, i64 %call19), !dbg !79
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !79
  store i64 %call20, ptr %field21, align 8, !dbg !79
  %struct.i6422 = ptrtoint ptr %struct13 to i64, !dbg !79
  ret i64 %struct.i6422, !dbg !79

else11:                                           ; preds = %then4
  br label %merge12, !dbg !79

merge12:                                          ; preds = %else11
  %struct23 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 0, !dbg !76
  store i64 1, ptr %field24, align 8, !dbg !76
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 1, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !76
  %struct.i6426 = ptrtoint ptr %struct23 to i64, !dbg !76
  ret i64 %struct.i6426, !dbg !76

then30:                                           ; preds = %merge6
  %call33 = call i64 @tier_name(i64 %call), !dbg !80
  %tier_str = alloca i64, align 8, !dbg !80
  store i64 %call33, ptr %tier_str, align 8, !dbg !80
    #dbg_declare(ptr %tier_str, !71, !DIExpression(), !81)
  %call34 = call i64 @tier_name(i64 %call28), !dbg !82
  %max_str = alloca i64, align 8, !dbg !82
  store i64 %call34, ptr %max_str, align 8, !dbg !82
    #dbg_declare(ptr %max_str, !72, !DIExpression(), !83)
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !84
  store i64 0, ptr %field36, align 8, !dbg !84
  %module_path37 = load i64, ptr %module_path, align 8, !dbg !84, !tbaa !5
  %call38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %module_path37), !dbg !84
  %call39 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %call33), !dbg !84
  %target40 = load i64, ptr %target, align 8, !dbg !84, !tbaa !5
  %call41 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %call34), !dbg !84
  %call42 = call i64 @__vela_string_concat(i64 %target40, i64 %call41), !dbg !84
  %call43 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %call42), !dbg !84
  %call44 = call i64 @__vela_string_concat(i64 %call39, i64 %call43), !dbg !84
  %call45 = call i64 @__vela_string_concat(i64 %call38, i64 %call44), !dbg !84
  %field46 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !84
  store i64 %call45, ptr %field46, align 8, !dbg !84
  %struct.i6447 = ptrtoint ptr %struct35 to i64, !dbg !84
  ret i64 %struct.i6447, !dbg !84

else31:                                           ; preds = %merge6
  br label %merge32, !dbg !84

merge32:                                          ; preds = %else31
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !85
  store i64 1, ptr %field49, align 8, !dbg !85
  %field50 = getelementptr inbounds nuw { i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), ptr %field50, align 8, !dbg !85
  %struct.i6451 = ptrtoint ptr %struct48 to i64, !dbg !85
  ret i64 %struct.i6451, !dbg !85
}

declare noalias ptr @malloc(i32)

define i64 @use_path_to_module(i64 %0) !dbg !86 {
entry:
  %path_parts = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %path_parts, align 8, !dbg !85
  %path_parts1 = load i64, ptr %path_parts, align 8, !dbg !91, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %path_parts1), !dbg !91
  %count = alloca i64, align 8, !dbg !91
  store i64 %tlen, ptr %count, align 8, !dbg !91
    #dbg_declare(ptr %count, !88, !DIExpression(), !92)
  %eq = icmp eq i64 %tlen, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !94
  %path_parts2 = load i64, ptr %path_parts, align 8, !dbg !94, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %path_parts2, i64 0), !dbg !94
  store i64 %tget, ptr %result, align 8, !dbg !94, !tbaa !5
    #dbg_declare(ptr %result, !89, !DIExpression(), !95)
  %i = alloca i64, align 8, !dbg !96
  store i64 1, ptr %i, align 8, !dbg !96, !tbaa !5
    #dbg_declare(ptr %i, !90, !DIExpression(), !97)
  br label %while.cond, !dbg !98

while.cond:                                       ; preds = %while.body, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %lt = icmp slt i64 %i3, %tlen, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond4, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %result5 = load i64, ptr %result, align 8, !dbg !99, !tbaa !5
  %path_parts6 = load i64, ptr %path_parts, align 8, !dbg !99, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !99, !tbaa !5
  %tget8 = call i64 @__typed_list_get_8(i64 %path_parts6, i64 %i7), !dbg !99
  %call = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 %tget8), !dbg !99
  %call9 = call i64 @__vela_string_concat(i64 %result5, i64 %call), !dbg !99
  store i64 %call9, ptr %result, align 8, !dbg !99, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !100, !tbaa !5
  %add = add i64 %i10, 1, !dbg !100
  store i64 %add, ptr %i, align 8, !dbg !100, !tbaa !5
  br label %while.cond, !dbg !100

while.end:                                        ; preds = %while.cond
  %result11 = load i64, ptr %result, align 8, !dbg !101, !tbaa !5
  ret i64 %result11, !dbg !101
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @triple_to_tier_target(i64 %0) !dbg !102 {
entry:
  %triple = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %triple, align 8, !dbg !101
  %triple1 = load i64, ptr %triple, align 8, !dbg !101, !tbaa !5
  %call = call i64 @str_eq(i64 %triple1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !101
  %eq = icmp eq i64 %call, 1, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %triple2 = load i64, ptr %triple, align 8, !dbg !108, !tbaa !5
  %call3 = call i64 @strlen(i64 %triple2), !dbg !108
  %len = alloca i64, align 8, !dbg !108
  store i64 %call3, ptr %len, align 8, !dbg !108
    #dbg_declare(ptr %len, !104, !DIExpression(), !109)
  %eq4 = icmp eq i64 %call3, 0, !dbg !108
  %eq.i645 = zext i1 %eq4 to i64, !dbg !108
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !108
  br i1 %cond6, label %then7, label %else8, !dbg !108

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !110

else8:                                            ; preds = %merge
  br label %merge9, !dbg !110

merge9:                                           ; preds = %else8
  %ge = icmp sge i64 %call3, 3, !dbg !110
  %ge.i64 = zext i1 %ge to i64, !dbg !110
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !110
  br i1 %cond10, label %then11, label %else12, !dbg !110

then11:                                           ; preds = %merge9
  %triple14 = load i64, ptr %triple, align 8, !dbg !110, !tbaa !5
  %call15 = call i64 @byte_at(i64 %triple14, i64 0), !dbg !110
  %eq16 = icmp eq i64 %call15, 97, !dbg !110
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !110
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !110
  br i1 %cond18, label %then19, label %else20, !dbg !110

else12:                                           ; preds = %merge9
  br label %merge13, !dbg !111

merge13:                                          ; preds = %else12, %merge21
  %ifval39 = phi i64 [ %ifval38, %merge21 ], [ 0, %else12 ], !dbg !111
  %ge40 = icmp sge i64 %call3, 6, !dbg !111
  %ge.i6441 = zext i1 %ge40 to i64, !dbg !111
  %cond42 = trunc i64 %ge.i6441 to i1, !dbg !111
  br i1 %cond42, label %then43, label %else44, !dbg !111

then19:                                           ; preds = %then11
  %triple22 = load i64, ptr %triple, align 8, !dbg !110, !tbaa !5
  %call23 = call i64 @byte_at(i64 %triple22, i64 1), !dbg !110
  %eq24 = icmp eq i64 %call23, 118, !dbg !110
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !110
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !110
  br i1 %cond26, label %then27, label %else28, !dbg !110

else20:                                           ; preds = %then11
  br label %merge21, !dbg !111

merge21:                                          ; preds = %else20, %merge29
  %ifval38 = phi i64 [ %ifval, %merge29 ], [ 0, %else20 ], !dbg !111
  br label %merge13, !dbg !111

then27:                                           ; preds = %then19
  %triple30 = load i64, ptr %triple, align 8, !dbg !110, !tbaa !5
  %call31 = call i64 @byte_at(i64 %triple30, i64 2), !dbg !110
  %eq32 = icmp eq i64 %call31, 114, !dbg !110
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !110
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !110
  br i1 %cond34, label %then35, label %else36, !dbg !110

else28:                                           ; preds = %then19
  br label %merge29, !dbg !111

merge29:                                          ; preds = %else28, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else28 ], !dbg !111
  br label %merge21, !dbg !111

then35:                                           ; preds = %then27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !111

else36:                                           ; preds = %then27
  br label %merge37, !dbg !111

merge37:                                          ; preds = %else36
  br label %merge29, !dbg !111

then43:                                           ; preds = %merge13
  %triple46 = load i64, ptr %triple, align 8, !dbg !111, !tbaa !5
  %call47 = call i64 @byte_at(i64 %triple46, i64 0), !dbg !111
  %eq48 = icmp eq i64 %call47, 119, !dbg !111
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !111
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !111
  br i1 %cond50, label %then51, label %else52, !dbg !111

else44:                                           ; preds = %merge13
  br label %merge45, !dbg !112

merge45:                                          ; preds = %else44, %merge53
  %ifval87 = phi i64 [ %ifval86, %merge53 ], [ 0, %else44 ], !dbg !112
  %triple88 = load i64, ptr %triple, align 8, !dbg !113, !tbaa !5
  %call89 = call i64 @str_contains_substr(i64 %triple88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !113
  %is_bare = alloca i64, align 8, !dbg !113
  store i64 %call89, ptr %is_bare, align 8, !dbg !113
    #dbg_declare(ptr %is_bare, !105, !DIExpression(), !114)
  %triple90 = load i64, ptr %triple, align 8, !dbg !115, !tbaa !5
  %call91 = call i64 @str_ends_with_elf(i64 %triple90), !dbg !115
  %is_elf_bare = alloca i64, align 8, !dbg !115
  store i64 %call91, ptr %is_elf_bare, align 8, !dbg !115
    #dbg_declare(ptr %is_elf_bare, !106, !DIExpression(), !116)
  %ge92 = icmp sge i64 %call3, 3, !dbg !115
  %ge.i6493 = zext i1 %ge92 to i64, !dbg !115
  %cond94 = trunc i64 %ge.i6493 to i1, !dbg !115
  br i1 %cond94, label %then95, label %else96, !dbg !115

then51:                                           ; preds = %then43
  %triple54 = load i64, ptr %triple, align 8, !dbg !111, !tbaa !5
  %call55 = call i64 @byte_at(i64 %triple54, i64 1), !dbg !111
  %eq56 = icmp eq i64 %call55, 97, !dbg !111
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !111
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !111
  br i1 %cond58, label %then59, label %else60, !dbg !111

else52:                                           ; preds = %then43
  br label %merge53, !dbg !112

merge53:                                          ; preds = %else52, %merge61
  %ifval86 = phi i64 [ %ifval85, %merge61 ], [ 0, %else52 ], !dbg !112
  br label %merge45, !dbg !112

then59:                                           ; preds = %then51
  %triple62 = load i64, ptr %triple, align 8, !dbg !111, !tbaa !5
  %call63 = call i64 @byte_at(i64 %triple62, i64 2), !dbg !111
  %eq64 = icmp eq i64 %call63, 115, !dbg !111
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !111
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !111
  br i1 %cond66, label %then67, label %else68, !dbg !111

else60:                                           ; preds = %then51
  br label %merge61, !dbg !112

merge61:                                          ; preds = %else60, %merge69
  %ifval85 = phi i64 [ %ifval84, %merge69 ], [ 0, %else60 ], !dbg !112
  br label %merge53, !dbg !112

then67:                                           ; preds = %then59
  %triple70 = load i64, ptr %triple, align 8, !dbg !111, !tbaa !5
  %call71 = call i64 @byte_at(i64 %triple70, i64 3), !dbg !111
  %eq72 = icmp eq i64 %call71, 109, !dbg !111
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !111
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !111
  br i1 %cond74, label %then75, label %else76, !dbg !111

else68:                                           ; preds = %then59
  br label %merge69, !dbg !112

merge69:                                          ; preds = %else68, %merge77
  %ifval84 = phi i64 [ 0, %merge77 ], [ 0, %else68 ], !dbg !112
  br label %merge61, !dbg !112

then75:                                           ; preds = %then67
  %triple78 = load i64, ptr %triple, align 8, !dbg !111, !tbaa !5
  %call79 = call i64 @str_contains_substr(i64 %triple78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !111
  %cond80 = trunc i64 %call79 to i1, !dbg !111
  br i1 %cond80, label %then81, label %else82, !dbg !111

else76:                                           ; preds = %then67
  br label %merge77, !dbg !112

merge77:                                          ; preds = %else76
  br label %merge69, !dbg !112

then81:                                           ; preds = %then75
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !117

else82:                                           ; preds = %then75
  br label %merge83, !dbg !117

merge83:                                          ; preds = %else82
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !112

then95:                                           ; preds = %merge45
  %triple98 = load i64, ptr %triple, align 8, !dbg !115, !tbaa !5
  %call99 = call i64 @byte_at(i64 %triple98, i64 0), !dbg !115
  %eq100 = icmp eq i64 %call99, 97, !dbg !115
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !115
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !115
  br i1 %cond102, label %then103, label %else104, !dbg !115

else96:                                           ; preds = %merge45
  br label %merge97, !dbg !118

merge97:                                          ; preds = %else96, %merge105
  %ifval133 = phi i64 [ %ifval132, %merge105 ], [ 0, %else96 ], !dbg !118
  %ge134 = icmp sge i64 %call3, 5, !dbg !118
  %ge.i64135 = zext i1 %ge134 to i64, !dbg !118
  %cond136 = trunc i64 %ge.i64135 to i1, !dbg !118
  br i1 %cond136, label %then137, label %else138, !dbg !118

then103:                                          ; preds = %then95
  %triple106 = load i64, ptr %triple, align 8, !dbg !115, !tbaa !5
  %call107 = call i64 @byte_at(i64 %triple106, i64 1), !dbg !115
  %eq108 = icmp eq i64 %call107, 114, !dbg !115
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !115
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !115
  br i1 %cond110, label %then111, label %else112, !dbg !115

else104:                                          ; preds = %then95
  br label %merge105, !dbg !118

merge105:                                         ; preds = %else104, %merge113
  %ifval132 = phi i64 [ %ifval131, %merge113 ], [ 0, %else104 ], !dbg !118
  br label %merge97, !dbg !118

then111:                                          ; preds = %then103
  %triple114 = load i64, ptr %triple, align 8, !dbg !115, !tbaa !5
  %call115 = call i64 @byte_at(i64 %triple114, i64 2), !dbg !115
  %eq116 = icmp eq i64 %call115, 109, !dbg !115
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !115
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !115
  br i1 %cond118, label %then119, label %else120, !dbg !115

else112:                                          ; preds = %then103
  br label %merge113, !dbg !118

merge113:                                         ; preds = %else112, %merge121
  %ifval131 = phi i64 [ %ifval130, %merge121 ], [ 0, %else112 ], !dbg !118
  br label %merge105, !dbg !118

then119:                                          ; preds = %then111
  %cond122 = trunc i64 %call89 to i1, !dbg !115
  br i1 %cond122, label %then123, label %else124, !dbg !115

else120:                                          ; preds = %then111
  br label %merge121, !dbg !118

merge121:                                         ; preds = %else120, %merge129
  %ifval130 = phi i64 [ 0, %merge129 ], [ 0, %else120 ], !dbg !118
  br label %merge113, !dbg !118

then123:                                          ; preds = %then119
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !119

else124:                                          ; preds = %then119
  br label %merge125, !dbg !119

merge125:                                         ; preds = %else124
  %cond126 = trunc i64 %call91 to i1, !dbg !119
  br i1 %cond126, label %then127, label %else128, !dbg !119

then127:                                          ; preds = %merge125
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !118

else128:                                          ; preds = %merge125
  br label %merge129, !dbg !118

merge129:                                         ; preds = %else128
  br label %merge121, !dbg !118

then137:                                          ; preds = %merge97
  %triple140 = load i64, ptr %triple, align 8, !dbg !118, !tbaa !5
  %call141 = call i64 @byte_at(i64 %triple140, i64 0), !dbg !118
  %eq142 = icmp eq i64 %call141, 116, !dbg !118
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !118
  %cond144 = trunc i64 %eq.i64143 to i1, !dbg !118
  br i1 %cond144, label %then145, label %else146, !dbg !118

else138:                                          ; preds = %merge97
  br label %merge139, !dbg !120

merge139:                                         ; preds = %else138, %merge147
  %ifval193 = phi i64 [ %ifval192, %merge147 ], [ 0, %else138 ], !dbg !120
  %ge194 = icmp sge i64 %call3, 6, !dbg !120
  %ge.i64195 = zext i1 %ge194 to i64, !dbg !120
  %cond196 = trunc i64 %ge.i64195 to i1, !dbg !120
  br i1 %cond196, label %then197, label %else198, !dbg !120

then145:                                          ; preds = %then137
  %triple148 = load i64, ptr %triple, align 8, !dbg !118, !tbaa !5
  %call149 = call i64 @byte_at(i64 %triple148, i64 1), !dbg !118
  %eq150 = icmp eq i64 %call149, 104, !dbg !118
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !118
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !118
  br i1 %cond152, label %then153, label %else154, !dbg !118

else146:                                          ; preds = %then137
  br label %merge147, !dbg !120

merge147:                                         ; preds = %else146, %merge155
  %ifval192 = phi i64 [ %ifval191, %merge155 ], [ 0, %else146 ], !dbg !120
  br label %merge139, !dbg !120

then153:                                          ; preds = %then145
  %triple156 = load i64, ptr %triple, align 8, !dbg !118, !tbaa !5
  %call157 = call i64 @byte_at(i64 %triple156, i64 2), !dbg !118
  %eq158 = icmp eq i64 %call157, 117, !dbg !118
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !118
  %cond160 = trunc i64 %eq.i64159 to i1, !dbg !118
  br i1 %cond160, label %then161, label %else162, !dbg !118

else154:                                          ; preds = %then145
  br label %merge155, !dbg !120

merge155:                                         ; preds = %else154, %merge163
  %ifval191 = phi i64 [ %ifval190, %merge163 ], [ 0, %else154 ], !dbg !120
  br label %merge147, !dbg !120

then161:                                          ; preds = %then153
  %triple164 = load i64, ptr %triple, align 8, !dbg !118, !tbaa !5
  %call165 = call i64 @byte_at(i64 %triple164, i64 3), !dbg !118
  %eq166 = icmp eq i64 %call165, 109, !dbg !118
  %eq.i64167 = zext i1 %eq166 to i64, !dbg !118
  %cond168 = trunc i64 %eq.i64167 to i1, !dbg !118
  br i1 %cond168, label %then169, label %else170, !dbg !118

else162:                                          ; preds = %then153
  br label %merge163, !dbg !120

merge163:                                         ; preds = %else162, %merge171
  %ifval190 = phi i64 [ %ifval189, %merge171 ], [ 0, %else162 ], !dbg !120
  br label %merge155, !dbg !120

then169:                                          ; preds = %then161
  %triple172 = load i64, ptr %triple, align 8, !dbg !118, !tbaa !5
  %call173 = call i64 @byte_at(i64 %triple172, i64 4), !dbg !118
  %eq174 = icmp eq i64 %call173, 98, !dbg !118
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !118
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !118
  br i1 %cond176, label %then177, label %else178, !dbg !118

else170:                                          ; preds = %then161
  br label %merge171, !dbg !120

merge171:                                         ; preds = %else170, %merge179
  %ifval189 = phi i64 [ %ifval188, %merge179 ], [ 0, %else170 ], !dbg !120
  br label %merge163, !dbg !120

then177:                                          ; preds = %then169
  %cond180 = trunc i64 %call89 to i1, !dbg !118
  br i1 %cond180, label %then181, label %else182, !dbg !118

else178:                                          ; preds = %then169
  br label %merge179, !dbg !120

merge179:                                         ; preds = %else178, %merge187
  %ifval188 = phi i64 [ 0, %merge187 ], [ 0, %else178 ], !dbg !120
  br label %merge171, !dbg !120

then181:                                          ; preds = %then177
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), !dbg !121

else182:                                          ; preds = %then177
  br label %merge183, !dbg !121

merge183:                                         ; preds = %else182
  %cond184 = trunc i64 %call91 to i1, !dbg !121
  br i1 %cond184, label %then185, label %else186, !dbg !121

then185:                                          ; preds = %merge183
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !120

else186:                                          ; preds = %merge183
  br label %merge187, !dbg !120

merge187:                                         ; preds = %else186
  br label %merge179, !dbg !120

then197:                                          ; preds = %merge139
  %triple200 = load i64, ptr %triple, align 8, !dbg !120, !tbaa !5
  %call201 = call i64 @byte_at(i64 %triple200, i64 0), !dbg !120
  %eq202 = icmp eq i64 %call201, 114, !dbg !120
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !120
  %cond204 = trunc i64 %eq.i64203 to i1, !dbg !120
  br i1 %cond204, label %then205, label %else206, !dbg !120

else198:                                          ; preds = %merge139
  br label %merge199, !dbg !122

merge199:                                         ; preds = %else198, %merge207
  %ifval253 = phi i64 [ %ifval252, %merge207 ], [ 0, %else198 ], !dbg !122
  %ge254 = icmp sge i64 %call3, 7, !dbg !122
  %ge.i64255 = zext i1 %ge254 to i64, !dbg !122
  %cond256 = trunc i64 %ge.i64255 to i1, !dbg !122
  br i1 %cond256, label %then257, label %else258, !dbg !122

then205:                                          ; preds = %then197
  %triple208 = load i64, ptr %triple, align 8, !dbg !120, !tbaa !5
  %call209 = call i64 @byte_at(i64 %triple208, i64 1), !dbg !120
  %eq210 = icmp eq i64 %call209, 105, !dbg !120
  %eq.i64211 = zext i1 %eq210 to i64, !dbg !120
  %cond212 = trunc i64 %eq.i64211 to i1, !dbg !120
  br i1 %cond212, label %then213, label %else214, !dbg !120

else206:                                          ; preds = %then197
  br label %merge207, !dbg !122

merge207:                                         ; preds = %else206, %merge215
  %ifval252 = phi i64 [ %ifval251, %merge215 ], [ 0, %else206 ], !dbg !122
  br label %merge199, !dbg !122

then213:                                          ; preds = %then205
  %triple216 = load i64, ptr %triple, align 8, !dbg !120, !tbaa !5
  %call217 = call i64 @byte_at(i64 %triple216, i64 2), !dbg !120
  %eq218 = icmp eq i64 %call217, 115, !dbg !120
  %eq.i64219 = zext i1 %eq218 to i64, !dbg !120
  %cond220 = trunc i64 %eq.i64219 to i1, !dbg !120
  br i1 %cond220, label %then221, label %else222, !dbg !120

else214:                                          ; preds = %then205
  br label %merge215, !dbg !122

merge215:                                         ; preds = %else214, %merge223
  %ifval251 = phi i64 [ %ifval250, %merge223 ], [ 0, %else214 ], !dbg !122
  br label %merge207, !dbg !122

then221:                                          ; preds = %then213
  %triple224 = load i64, ptr %triple, align 8, !dbg !120, !tbaa !5
  %call225 = call i64 @byte_at(i64 %triple224, i64 3), !dbg !120
  %eq226 = icmp eq i64 %call225, 99, !dbg !120
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !120
  %cond228 = trunc i64 %eq.i64227 to i1, !dbg !120
  br i1 %cond228, label %then229, label %else230, !dbg !120

else222:                                          ; preds = %then213
  br label %merge223, !dbg !122

merge223:                                         ; preds = %else222, %merge231
  %ifval250 = phi i64 [ %ifval249, %merge231 ], [ 0, %else222 ], !dbg !122
  br label %merge215, !dbg !122

then229:                                          ; preds = %then221
  %triple232 = load i64, ptr %triple, align 8, !dbg !120, !tbaa !5
  %call233 = call i64 @byte_at(i64 %triple232, i64 4), !dbg !120
  %eq234 = icmp eq i64 %call233, 118, !dbg !120
  %eq.i64235 = zext i1 %eq234 to i64, !dbg !120
  %cond236 = trunc i64 %eq.i64235 to i1, !dbg !120
  br i1 %cond236, label %then237, label %else238, !dbg !120

else230:                                          ; preds = %then221
  br label %merge231, !dbg !122

merge231:                                         ; preds = %else230, %merge239
  %ifval249 = phi i64 [ %ifval248, %merge239 ], [ 0, %else230 ], !dbg !122
  br label %merge223, !dbg !122

then237:                                          ; preds = %then229
  %cond240 = trunc i64 %call89 to i1, !dbg !120
  br i1 %cond240, label %then241, label %else242, !dbg !120

else238:                                          ; preds = %then229
  br label %merge239, !dbg !122

merge239:                                         ; preds = %else238, %merge247
  %ifval248 = phi i64 [ 0, %merge247 ], [ 0, %else238 ], !dbg !122
  br label %merge231, !dbg !122

then241:                                          ; preds = %then237
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !123

else242:                                          ; preds = %then237
  br label %merge243, !dbg !123

merge243:                                         ; preds = %else242
  %cond244 = trunc i64 %call91 to i1, !dbg !123
  br i1 %cond244, label %then245, label %else246, !dbg !123

then245:                                          ; preds = %merge243
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !122

else246:                                          ; preds = %merge243
  br label %merge247, !dbg !122

merge247:                                         ; preds = %else246
  br label %merge239, !dbg !122

then257:                                          ; preds = %merge199
  %triple260 = load i64, ptr %triple, align 8, !dbg !122, !tbaa !5
  %call261 = call i64 @byte_at(i64 %triple260, i64 0), !dbg !122
  %eq262 = icmp eq i64 %call261, 97, !dbg !122
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !122
  %cond264 = trunc i64 %eq.i64263 to i1, !dbg !122
  br i1 %cond264, label %then265, label %else266, !dbg !122

else258:                                          ; preds = %merge199
  br label %merge259, !dbg !124

merge259:                                         ; preds = %else258, %merge267
  %ifval313 = phi i64 [ %ifval312, %merge267 ], [ 0, %else258 ], !dbg !124
  %triple314 = load i64, ptr %triple, align 8, !dbg !124, !tbaa !5
  %call315 = call i64 @str_contains_substr(i64 %triple314, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !124
  %cond316 = trunc i64 %call315 to i1, !dbg !124
  br i1 %cond316, label %then317, label %else318, !dbg !124

then265:                                          ; preds = %then257
  %triple268 = load i64, ptr %triple, align 8, !dbg !122, !tbaa !5
  %call269 = call i64 @byte_at(i64 %triple268, i64 1), !dbg !122
  %eq270 = icmp eq i64 %call269, 97, !dbg !122
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !122
  %cond272 = trunc i64 %eq.i64271 to i1, !dbg !122
  br i1 %cond272, label %then273, label %else274, !dbg !122

else266:                                          ; preds = %then257
  br label %merge267, !dbg !124

merge267:                                         ; preds = %else266, %merge275
  %ifval312 = phi i64 [ %ifval311, %merge275 ], [ 0, %else266 ], !dbg !124
  br label %merge259, !dbg !124

then273:                                          ; preds = %then265
  %triple276 = load i64, ptr %triple, align 8, !dbg !122, !tbaa !5
  %call277 = call i64 @byte_at(i64 %triple276, i64 2), !dbg !122
  %eq278 = icmp eq i64 %call277, 114, !dbg !122
  %eq.i64279 = zext i1 %eq278 to i64, !dbg !122
  %cond280 = trunc i64 %eq.i64279 to i1, !dbg !122
  br i1 %cond280, label %then281, label %else282, !dbg !122

else274:                                          ; preds = %then265
  br label %merge275, !dbg !124

merge275:                                         ; preds = %else274, %merge283
  %ifval311 = phi i64 [ %ifval310, %merge283 ], [ 0, %else274 ], !dbg !124
  br label %merge267, !dbg !124

then281:                                          ; preds = %then273
  %triple284 = load i64, ptr %triple, align 8, !dbg !122, !tbaa !5
  %call285 = call i64 @byte_at(i64 %triple284, i64 3), !dbg !122
  %eq286 = icmp eq i64 %call285, 99, !dbg !122
  %eq.i64287 = zext i1 %eq286 to i64, !dbg !122
  %cond288 = trunc i64 %eq.i64287 to i1, !dbg !122
  br i1 %cond288, label %then289, label %else290, !dbg !122

else282:                                          ; preds = %then273
  br label %merge283, !dbg !124

merge283:                                         ; preds = %else282, %merge291
  %ifval310 = phi i64 [ %ifval309, %merge291 ], [ 0, %else282 ], !dbg !124
  br label %merge275, !dbg !124

then289:                                          ; preds = %then281
  %triple292 = load i64, ptr %triple, align 8, !dbg !122, !tbaa !5
  %call293 = call i64 @byte_at(i64 %triple292, i64 4), !dbg !122
  %eq294 = icmp eq i64 %call293, 104, !dbg !122
  %eq.i64295 = zext i1 %eq294 to i64, !dbg !122
  %cond296 = trunc i64 %eq.i64295 to i1, !dbg !122
  br i1 %cond296, label %then297, label %else298, !dbg !122

else290:                                          ; preds = %then281
  br label %merge291, !dbg !124

merge291:                                         ; preds = %else290, %merge299
  %ifval309 = phi i64 [ %ifval308, %merge299 ], [ 0, %else290 ], !dbg !124
  br label %merge283, !dbg !124

then297:                                          ; preds = %then289
  %cond300 = trunc i64 %call89 to i1, !dbg !122
  br i1 %cond300, label %then301, label %else302, !dbg !122

else298:                                          ; preds = %then289
  br label %merge299, !dbg !124

merge299:                                         ; preds = %else298, %merge307
  %ifval308 = phi i64 [ 0, %merge307 ], [ 0, %else298 ], !dbg !124
  br label %merge291, !dbg !124

then301:                                          ; preds = %then297
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !125

else302:                                          ; preds = %then297
  br label %merge303, !dbg !125

merge303:                                         ; preds = %else302
  %cond304 = trunc i64 %call91 to i1, !dbg !125
  br i1 %cond304, label %then305, label %else306, !dbg !125

then305:                                          ; preds = %merge303
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !124

else306:                                          ; preds = %merge303
  br label %merge307, !dbg !124

merge307:                                         ; preds = %else306
  br label %merge299, !dbg !124

then317:                                          ; preds = %merge259
  %triple320 = load i64, ptr %triple, align 8, !dbg !124, !tbaa !5
  %call321 = call i64 @str_contains_substr(i64 %triple320, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !124
  %cond322 = trunc i64 %call321 to i1, !dbg !124
  br i1 %cond322, label %then323, label %else324, !dbg !124

else318:                                          ; preds = %merge259
  br label %merge319, !dbg !126

merge319:                                         ; preds = %else318
  %triple332 = load i64, ptr %triple, align 8, !dbg !126, !tbaa !5
  %call333 = call i64 @str_contains_substr(i64 %triple332, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !126
  %cond334 = trunc i64 %call333 to i1, !dbg !126
  br i1 %cond334, label %then335, label %else336, !dbg !126

then323:                                          ; preds = %then317
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !127

else324:                                          ; preds = %then317
  br label %merge325, !dbg !127

merge325:                                         ; preds = %else324
  %triple326 = load i64, ptr %triple, align 8, !dbg !127, !tbaa !5
  %call327 = call i64 @str_contains_substr(i64 %triple326, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !127
  %cond328 = trunc i64 %call327 to i1, !dbg !127
  br i1 %cond328, label %then329, label %else330, !dbg !127

then329:                                          ; preds = %merge325
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !128

else330:                                          ; preds = %merge325
  br label %merge331, !dbg !128

merge331:                                         ; preds = %else330
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !126

then335:                                          ; preds = %merge319
  %triple338 = load i64, ptr %triple, align 8, !dbg !126, !tbaa !5
  %call339 = call i64 @str_contains_substr(i64 %triple338, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !126
  %cond340 = trunc i64 %call339 to i1, !dbg !126
  br i1 %cond340, label %then341, label %else342, !dbg !126

else336:                                          ; preds = %merge319
  br label %merge337, !dbg !129

merge337:                                         ; preds = %else336
  %triple344 = load i64, ptr %triple, align 8, !dbg !129, !tbaa !5
  %call345 = call i64 @str_contains_substr(i64 %triple344, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !129
  %cond346 = trunc i64 %call345 to i1, !dbg !129
  br i1 %cond346, label %then347, label %else348, !dbg !129

then341:                                          ; preds = %then335
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !130

else342:                                          ; preds = %then335
  br label %merge343, !dbg !130

merge343:                                         ; preds = %else342
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !129

then347:                                          ; preds = %merge337
  %triple350 = load i64, ptr %triple, align 8, !dbg !129, !tbaa !5
  %call351 = call i64 @str_contains_substr(i64 %triple350, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !129
  %cond352 = trunc i64 %call351 to i1, !dbg !129
  br i1 %cond352, label %then353, label %else354, !dbg !129

else348:                                          ; preds = %merge337
  br label %merge349, !dbg !131

merge349:                                         ; preds = %else348
  %triple356 = load i64, ptr %triple, align 8, !dbg !131, !tbaa !5
  %call357 = call i64 @str_contains_substr(i64 %triple356, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !131
  %cond358 = trunc i64 %call357 to i1, !dbg !131
  br i1 %cond358, label %then359, label %else360, !dbg !131

then353:                                          ; preds = %then347
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !132

else354:                                          ; preds = %then347
  br label %merge355, !dbg !132

merge355:                                         ; preds = %else354
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !131

then359:                                          ; preds = %merge349
  %triple362 = load i64, ptr %triple, align 8, !dbg !131, !tbaa !5
  %call363 = call i64 @str_contains_substr(i64 %triple362, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !131
  %cond364 = trunc i64 %call363 to i1, !dbg !131
  br i1 %cond364, label %then365, label %else366, !dbg !131

else360:                                          ; preds = %merge349
  br label %merge361, !dbg !133

merge361:                                         ; preds = %else360
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !134

then365:                                          ; preds = %then359
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !135

else366:                                          ; preds = %then359
  br label %merge367, !dbg !135

merge367:                                         ; preds = %else366
  %triple368 = load i64, ptr %triple, align 8, !dbg !135, !tbaa !5
  %call369 = call i64 @str_contains_substr(i64 %triple368, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !135
  %cond370 = trunc i64 %call369 to i1, !dbg !135
  br i1 %cond370, label %then371, label %else372, !dbg !135

then371:                                          ; preds = %merge367
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !136

else372:                                          ; preds = %merge367
  br label %merge373, !dbg !136

merge373:                                         ; preds = %else372
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !133
}

define internal i64 @str_contains_substr(i64 %0, i64 %1) !dbg !137 {
entry:
  %haystack = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %haystack, align 8, !dbg !134
  %needle = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %needle, align 8, !dbg !134
  %haystack1 = load i64, ptr %haystack, align 8, !dbg !146, !tbaa !5
  %call = call i64 @strlen(i64 %haystack1), !dbg !146
  %hlen = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %hlen, align 8, !dbg !146
    #dbg_declare(ptr %hlen, !139, !DIExpression(), !147)
  %needle2 = load i64, ptr %needle, align 8, !dbg !148, !tbaa !5
  %call3 = call i64 @strlen(i64 %needle2), !dbg !148
  %nlen = alloca i64, align 8, !dbg !148
  store i64 %call3, ptr %nlen, align 8, !dbg !148
    #dbg_declare(ptr %nlen, !140, !DIExpression(), !149)
  %gt = icmp sgt i64 %call3, %call, !dbg !148
  %gt.i64 = zext i1 %gt to i64, !dbg !148
  %cond = trunc i64 %gt.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  ret i64 0, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call3, 0, !dbg !150
  %eq.i64 = zext i1 %eq to i64, !dbg !150
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !150
  br i1 %cond4, label %then5, label %else6, !dbg !150

then5:                                            ; preds = %merge
  ret i64 1, !dbg !151

else6:                                            ; preds = %merge
  br label %merge7, !dbg !151

merge7:                                           ; preds = %else6
  %i = alloca i64, align 8, !dbg !152
  store i64 0, ptr %i, align 8, !dbg !152, !tbaa !5
    #dbg_declare(ptr %i, !141, !DIExpression(), !153)
  %sub = sub i64 %call, %call3, !dbg !154
  %add = add i64 %sub, 1, !dbg !154
  %limit = alloca i64, align 8, !dbg !154
  store i64 %add, ptr %limit, align 8, !dbg !154
    #dbg_declare(ptr %limit, !142, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %merge35, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !156, !tbaa !5
  %lt = icmp slt i64 %i8, %add, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond9, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !157
  store i64 0, ptr %j, align 8, !dbg !157, !tbaa !5
    #dbg_declare(ptr %j, !143, !DIExpression(), !158)
  %found = alloca i64, align 8, !dbg !159
  store i64 1, ptr %found, align 8, !dbg !159, !tbaa !5
    #dbg_declare(ptr %found, !144, !DIExpression(), !160)
  br label %while.cond10, !dbg !161

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !162

while.cond10:                                     ; preds = %merge28, %while.body
  %j13 = load i64, ptr %j, align 8, !dbg !161, !tbaa !5
  %lt14 = icmp slt i64 %j13, %call3, !dbg !161
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !161
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !161
  br i1 %cond16, label %while.body11, label %while.end12, !dbg !161

while.body11:                                     ; preds = %while.cond10
  %i17 = load i64, ptr %i, align 8, !dbg !163, !tbaa !5
  %j18 = load i64, ptr %j, align 8, !dbg !163, !tbaa !5
  %add19 = add i64 %i17, %j18, !dbg !163
  %hi = alloca i64, align 8, !dbg !163
  store i64 %add19, ptr %hi, align 8, !dbg !163
    #dbg_declare(ptr %hi, !145, !DIExpression(), !164)
  %haystack20 = load i64, ptr %haystack, align 8, !dbg !163, !tbaa !5
  %call21 = call i64 @byte_at(i64 %haystack20, i64 %add19), !dbg !163
  %needle22 = load i64, ptr %needle, align 8, !dbg !163, !tbaa !5
  %j23 = load i64, ptr %j, align 8, !dbg !163, !tbaa !5
  %call24 = call i64 @byte_at(i64 %needle22, i64 %j23), !dbg !163
  %ne = icmp ne i64 %call21, %call24, !dbg !163
  %ne.i64 = zext i1 %ne to i64, !dbg !163
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !163
  br i1 %cond25, label %then26, label %else27, !dbg !163

while.end12:                                      ; preds = %while.cond10
  %found31 = load i64, ptr %found, align 8, !dbg !165, !tbaa !5
  %cond32 = trunc i64 %found31 to i1, !dbg !165
  br i1 %cond32, label %then33, label %else34, !dbg !165

then26:                                           ; preds = %while.body11
  store i64 0, ptr %found, align 8, !dbg !166, !tbaa !5
  store i64 %call3, ptr %j, align 8, !dbg !167, !tbaa !5
  br label %merge28, !dbg !167

else27:                                           ; preds = %while.body11
  %j29 = load i64, ptr %j, align 8, !dbg !165, !tbaa !5
  %add30 = add i64 %j29, 1, !dbg !165
  store i64 %add30, ptr %j, align 8, !dbg !165, !tbaa !5
  br label %merge28, !dbg !165

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call3, %then26 ], [ %add30, %else27 ], !dbg !165
  br label %while.cond10, !dbg !165

then33:                                           ; preds = %while.end12
  ret i64 1, !dbg !168

else34:                                           ; preds = %while.end12
  br label %merge35, !dbg !168

merge35:                                          ; preds = %else34
  %i36 = load i64, ptr %i, align 8, !dbg !169, !tbaa !5
  %add37 = add i64 %i36, 1, !dbg !169
  store i64 %add37, ptr %i, align 8, !dbg !169, !tbaa !5
  br label %while.cond, !dbg !169
}

define internal i64 @str_ends_with_elf(i64 %0) !dbg !170 {
entry:
  %s = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %s, align 8, !dbg !162
  %s1 = load i64, ptr %s, align 8, !dbg !174, !tbaa !5
  %call = call i64 @strlen(i64 %s1), !dbg !174
  %len = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %len, align 8, !dbg !174
    #dbg_declare(ptr %len, !172, !DIExpression(), !175)
  %lt = icmp slt i64 %call, 4, !dbg !174
  %lt.i64 = zext i1 %lt to i64, !dbg !174
  %cond = trunc i64 %lt.i64 to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

then:                                             ; preds = %entry
  ret i64 0, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %sub = sub i64 %call, 4, !dbg !177
  %pos = alloca i64, align 8, !dbg !177
  store i64 %sub, ptr %pos, align 8, !dbg !177
    #dbg_declare(ptr %pos, !173, !DIExpression(), !178)
  %s2 = load i64, ptr %s, align 8, !dbg !177, !tbaa !5
  %call3 = call i64 @byte_at(i64 %s2, i64 %sub), !dbg !177
  %ne = icmp ne i64 %call3, 45, !dbg !177
  %ne.i64 = zext i1 %ne to i64, !dbg !177
  %cond4 = trunc i64 %ne.i64 to i1, !dbg !177
  br i1 %cond4, label %then5, label %else6, !dbg !177

then5:                                            ; preds = %merge
  ret i64 0, !dbg !179

else6:                                            ; preds = %merge
  br label %merge7, !dbg !179

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 8, !dbg !179, !tbaa !5
  %add = add i64 %sub, 1, !dbg !179
  %call9 = call i64 @byte_at(i64 %s8, i64 %add), !dbg !179
  %ne10 = icmp ne i64 %call9, 101, !dbg !179
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !179
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !179
  br i1 %cond12, label %then13, label %else14, !dbg !179

then13:                                           ; preds = %merge7
  ret i64 0, !dbg !180

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !180

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !180, !tbaa !5
  %add17 = add i64 %sub, 2, !dbg !180
  %call18 = call i64 @byte_at(i64 %s16, i64 %add17), !dbg !180
  %ne19 = icmp ne i64 %call18, 108, !dbg !180
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !180
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !180
  br i1 %cond21, label %then22, label %else23, !dbg !180

then22:                                           ; preds = %merge15
  ret i64 0, !dbg !181

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !181

merge24:                                          ; preds = %else23
  %s25 = load i64, ptr %s, align 8, !dbg !181, !tbaa !5
  %add26 = add i64 %sub, 3, !dbg !181
  %call27 = call i64 @byte_at(i64 %s25, i64 %add26), !dbg !181
  %ne28 = icmp ne i64 %call27, 102, !dbg !181
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !181
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !181
  br i1 %cond30, label %then31, label %else32, !dbg !181

then31:                                           ; preds = %merge24
  ret i64 0, !dbg !182

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !182

merge33:                                          ; preds = %else32
  ret i64 1, !dbg !183
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/tier_gate.vl", directory: ".")
!2 = distinct !DISubprogram(name: "module_tier", linkageName: "module_tier", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 36, column: 41, scope: !2)
!10 = !DILocation(line: 37, column: 40, scope: !2)
!11 = !DILocation(line: 38, column: 42, scope: !2)
!12 = !DILocation(line: 39, column: 40, scope: !2)
!13 = !DILocation(line: 40, column: 39, scope: !2)
!14 = !DILocation(line: 41, column: 47, scope: !2)
!15 = !DILocation(line: 42, column: 43, scope: !2)
!16 = !DILocation(line: 43, column: 41, scope: !2)
!17 = !DILocation(line: 44, column: 44, scope: !2)
!18 = !DILocation(line: 45, column: 40, scope: !2)
!19 = !DILocation(line: 48, column: 43, scope: !2)
!20 = !DILocation(line: 49, column: 46, scope: !2)
!21 = !DILocation(line: 50, column: 45, scope: !2)
!22 = !DILocation(line: 51, column: 42, scope: !2)
!23 = !DILocation(line: 52, column: 39, scope: !2)
!24 = !DILocation(line: 53, column: 47, scope: !2)
!25 = !DILocation(line: 54, column: 48, scope: !2)
!26 = !DILocation(line: 55, column: 47, scope: !2)
!27 = !DILocation(line: 56, column: 38, scope: !2)
!28 = !DILocation(line: 57, column: 38, scope: !2)
!29 = !DILocation(line: 60, column: 40, scope: !2)
!30 = !DILocation(line: 61, column: 40, scope: !2)
!31 = !DILocation(line: 62, column: 42, scope: !2)
!32 = !DILocation(line: 63, column: 41, scope: !2)
!33 = !DILocation(line: 64, column: 39, scope: !2)
!34 = !DILocation(line: 65, column: 43, scope: !2)
!35 = !DILocation(line: 66, column: 44, scope: !2)
!36 = !DILocation(line: 69, column: 39, scope: !2)
!37 = !DILocation(line: 70, column: 39, scope: !2)
!38 = !DILocation(line: 71, column: 42, scope: !2)
!39 = !DILocation(line: 73, column: 5, scope: !2)
!40 = distinct !DISubprogram(name: "tier_name", linkageName: "tier_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 78, column: 20, scope: !40)
!42 = !DILocation(line: 79, column: 20, scope: !40)
!43 = !DILocation(line: 80, column: 20, scope: !40)
!44 = !DILocation(line: 81, column: 20, scope: !40)
!45 = !DILocation(line: 82, column: 5, scope: !40)
!46 = distinct !DISubprogram(name: "target_max_tier", linkageName: "target_max_tier", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 92, column: 46, scope: !46)
!48 = !DILocation(line: 93, column: 45, scope: !46)
!49 = !DILocation(line: 94, column: 46, scope: !46)
!50 = !DILocation(line: 95, column: 47, scope: !46)
!51 = !DILocation(line: 97, column: 43, scope: !46)
!52 = !DILocation(line: 98, column: 46, scope: !46)
!53 = !DILocation(line: 100, column: 44, scope: !46)
!54 = !DILocation(line: 101, column: 44, scope: !46)
!55 = !DILocation(line: 102, column: 44, scope: !46)
!56 = !DILocation(line: 103, column: 37, scope: !46)
!57 = !DILocation(line: 105, column: 34, scope: !46)
!58 = !DILocation(line: 106, column: 40, scope: !46)
!59 = !DILocation(line: 107, column: 5, scope: !46)
!60 = distinct !DISubprogram(name: "target_ffi_enabled", linkageName: "target_ffi_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 115, column: 46, scope: !60)
!62 = !DILocation(line: 116, column: 45, scope: !60)
!63 = !DILocation(line: 117, column: 46, scope: !60)
!64 = !DILocation(line: 118, column: 47, scope: !60)
!65 = !DILocation(line: 120, column: 5, scope: !60)
!66 = distinct !DISubprogram(name: "tier_gate_check", linkageName: "tier_gate_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !70, !71, !72}
!68 = !DILocalVariable(name: "tier", scope: !66, file: !1, line: 130, type: !69)
!69 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!70 = !DILocalVariable(name: "max", scope: !66, file: !1, line: 153, type: !69)
!71 = !DILocalVariable(name: "tier_str", scope: !66, file: !1, line: 155, type: !69)
!72 = !DILocalVariable(name: "max_str", scope: !66, file: !1, line: 156, type: !69)
!73 = !DILocation(line: 130, column: 5, scope: !66)
!74 = !DILocation(line: 130, scope: !66)
!75 = !DILocation(line: 133, column: 9, scope: !66)
!76 = !DILocation(line: 149, column: 9, scope: !66)
!77 = !DILocation(line: 153, column: 5, scope: !66)
!78 = !DILocation(line: 153, scope: !66)
!79 = !DILocation(line: 139, column: 13, scope: !66)
!80 = !DILocation(line: 155, column: 9, scope: !66)
!81 = !DILocation(line: 155, scope: !66)
!82 = !DILocation(line: 156, column: 9, scope: !66)
!83 = !DILocation(line: 156, scope: !66)
!84 = !DILocation(line: 157, column: 9, scope: !66)
!85 = !DILocation(line: 173, column: 5, scope: !66)
!86 = distinct !DISubprogram(name: "use_path_to_module", linkageName: "use_path_to_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90}
!88 = !DILocalVariable(name: "count", scope: !86, file: !1, line: 179, type: !69)
!89 = !DILocalVariable(name: "result", scope: !86, file: !1, line: 181, type: !69)
!90 = !DILocalVariable(name: "i", scope: !86, file: !1, line: 182, type: !69)
!91 = !DILocation(line: 179, column: 5, scope: !86)
!92 = !DILocation(line: 179, scope: !86)
!93 = !DILocation(line: 180, column: 21, scope: !86)
!94 = !DILocation(line: 181, column: 5, scope: !86)
!95 = !DILocation(line: 181, scope: !86)
!96 = !DILocation(line: 182, column: 5, scope: !86)
!97 = !DILocation(line: 182, scope: !86)
!98 = !DILocation(line: 183, column: 5, scope: !86)
!99 = !DILocation(line: 184, column: 16, scope: !86)
!100 = !DILocation(line: 185, column: 11, scope: !86)
!101 = !DILocation(line: 187, column: 5, scope: !86)
!102 = distinct !DISubprogram(name: "triple_to_tier_target", linkageName: "triple_to_tier_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106}
!104 = !DILocalVariable(name: "len", scope: !102, file: !1, line: 196, type: !69)
!105 = !DILocalVariable(name: "is_bare", scope: !102, file: !1, line: 221, type: !69)
!106 = !DILocalVariable(name: "is_elf_bare", scope: !102, file: !1, line: 222, type: !69)
!107 = !DILocation(line: 195, column: 34, scope: !102)
!108 = !DILocation(line: 196, column: 5, scope: !102)
!109 = !DILocation(line: 196, scope: !102)
!110 = !DILocation(line: 197, column: 19, scope: !102)
!111 = !DILocation(line: 202, column: 48, scope: !102)
!112 = !DILocation(line: 214, column: 25, scope: !102)
!113 = !DILocation(line: 221, column: 5, scope: !102)
!114 = !DILocation(line: 221, scope: !102)
!115 = !DILocation(line: 222, column: 5, scope: !102)
!116 = !DILocation(line: 222, scope: !102)
!117 = !DILocation(line: 213, column: 66, scope: !102)
!118 = !DILocation(line: 229, column: 38, scope: !102)
!119 = !DILocation(line: 228, column: 34, scope: !102)
!120 = !DILocation(line: 242, column: 46, scope: !102)
!121 = !DILocation(line: 241, column: 42, scope: !102)
!122 = !DILocation(line: 257, column: 46, scope: !102)
!123 = !DILocation(line: 256, column: 42, scope: !102)
!124 = !DILocation(line: 272, column: 46, scope: !102)
!125 = !DILocation(line: 271, column: 42, scope: !102)
!126 = !DILocation(line: 283, column: 9, scope: !102)
!127 = !DILocation(line: 281, column: 53, scope: !102)
!128 = !DILocation(line: 282, column: 52, scope: !102)
!129 = !DILocation(line: 287, column: 9, scope: !102)
!130 = !DILocation(line: 286, column: 52, scope: !102)
!131 = !DILocation(line: 291, column: 9, scope: !102)
!132 = !DILocation(line: 290, column: 52, scope: !102)
!133 = !DILocation(line: 297, column: 9, scope: !102)
!134 = !DILocation(line: 299, column: 5, scope: !102)
!135 = !DILocation(line: 295, column: 53, scope: !102)
!136 = !DILocation(line: 296, column: 52, scope: !102)
!137 = distinct !DISubprogram(name: "str_contains_substr", linkageName: "str_contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143, !144, !145}
!139 = !DILocalVariable(name: "hlen", scope: !137, file: !1, line: 304, type: !69)
!140 = !DILocalVariable(name: "nlen", scope: !137, file: !1, line: 305, type: !69)
!141 = !DILocalVariable(name: "i", scope: !137, file: !1, line: 308, type: !69)
!142 = !DILocalVariable(name: "limit", scope: !137, file: !1, line: 309, type: !69)
!143 = !DILocalVariable(name: "j", scope: !137, file: !1, line: 311, type: !69)
!144 = !DILocalVariable(name: "found", scope: !137, file: !1, line: 312, type: !69)
!145 = !DILocalVariable(name: "hi", scope: !137, file: !1, line: 314, type: !69)
!146 = !DILocation(line: 304, column: 5, scope: !137)
!147 = !DILocation(line: 304, scope: !137)
!148 = !DILocation(line: 305, column: 5, scope: !137)
!149 = !DILocation(line: 305, scope: !137)
!150 = !DILocation(line: 306, column: 22, scope: !137)
!151 = !DILocation(line: 307, column: 20, scope: !137)
!152 = !DILocation(line: 308, column: 5, scope: !137)
!153 = !DILocation(line: 308, scope: !137)
!154 = !DILocation(line: 309, column: 5, scope: !137)
!155 = !DILocation(line: 309, scope: !137)
!156 = !DILocation(line: 310, column: 5, scope: !137)
!157 = !DILocation(line: 311, column: 9, scope: !137)
!158 = !DILocation(line: 311, scope: !137)
!159 = !DILocation(line: 312, column: 9, scope: !137)
!160 = !DILocation(line: 312, scope: !137)
!161 = !DILocation(line: 313, column: 9, scope: !137)
!162 = !DILocation(line: 325, column: 5, scope: !137)
!163 = !DILocation(line: 314, column: 13, scope: !137)
!164 = !DILocation(line: 314, scope: !137)
!165 = !DILocation(line: 319, column: 19, scope: !137)
!166 = !DILocation(line: 316, column: 23, scope: !137)
!167 = !DILocation(line: 317, column: 19, scope: !137)
!168 = !DILocation(line: 322, column: 20, scope: !137)
!169 = !DILocation(line: 323, column: 11, scope: !137)
!170 = distinct !DISubprogram(name: "str_ends_with_elf", linkageName: "str_ends_with_elf", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173}
!172 = !DILocalVariable(name: "len", scope: !170, file: !1, line: 330, type: !69)
!173 = !DILocalVariable(name: "pos", scope: !170, file: !1, line: 332, type: !69)
!174 = !DILocation(line: 330, column: 5, scope: !170)
!175 = !DILocation(line: 330, scope: !170)
!176 = !DILocation(line: 331, column: 18, scope: !170)
!177 = !DILocation(line: 332, column: 5, scope: !170)
!178 = !DILocation(line: 332, scope: !170)
!179 = !DILocation(line: 333, column: 32, scope: !170)
!180 = !DILocation(line: 334, column: 37, scope: !170)
!181 = !DILocation(line: 335, column: 37, scope: !170)
!182 = !DILocation(line: 336, column: 37, scope: !170)
!183 = !DILocation(line: 337, column: 5, scope: !170)

; ModuleID = 'bootstrap/stage2/src/runtime/async/executor_variants.vl'
source_filename = "bootstrap/stage2/src/runtime/async/executor_variants.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@DEFAULT_THREAD_COUNT = constant i64 4
@VARIANT_DEFAULT_MAX_TASKS = constant i64 1024
@VARIANT_DEFAULT_TIME_SLICE_US = constant i64 10000
@VARIANT_DEFAULT_STACK_SIZE = constant i64 65536
@BARE_METAL_MAX_TASKS = constant i64 32
@BARE_METAL_STACK_SIZE = constant i64 4096
@WASM_MAX_TASKS = constant i64 256
@WASM_STACK_SIZE = constant i64 16384
@.vstr = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"native.multi_thread\00" }>
@.vstr.1 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"native.single_thread\00" }>
@.vstr.2 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"wasm.event_loop\00" }>
@.vstr.3 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"bare_metal.interrupt\00" }>
@.vstr.4 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"bare_metal.poll_loop\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Threading\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Timer\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"IO\00" }>
@.vstr.8 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"WorkStealing\00" }>
@.vstr.9 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux-amd64\00" }>
@.vstr.10 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"linux-arm64\00" }>
@.vstr.11 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"macos-arm64\00" }>
@.vstr.12 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"macos-amd64\00" }>
@.vstr.13 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"wasm-browser\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"wasm-wasi\00" }>
@.vstr.15 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"bare_metal-arm\00" }>
@.vstr.16 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"bare_metal-riscv\00" }>
@.vstr.17 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"VariantConfig(max_tasks=\00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", preempt=\00" }>
@.vstr.19 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", slice_us=\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", stack=\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.22 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"ExecutorVariant(kind=\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", name=\00" }>
@.vstr.24 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", threads=\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", heap=\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c", os=\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.28 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"ExecutorRegistry(variants=\00" }>
@.vstr.29 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", default=\00" }>
@.vstr.30 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c", initialized=\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @ExecutorKind.NativeMultiThread() {
entry:
  ret i64 0
}

define i64 @ExecutorKind.NativeSingleThread() {
entry:
  ret i64 1
}

define i64 @ExecutorKind.WasmEventLoop() {
entry:
  ret i64 2
}

define i64 @ExecutorKind.BareMetalInterrupt() {
entry:
  ret i64 3
}

define i64 @ExecutorKind.BareMetalPollLoop() {
entry:
  ret i64 4
}

define ptr @executor_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i1 @executor_kind_eq(i64 %0, i64 %1) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !15
  %a.ptr = inttoptr i64 %a1 to ptr, !dbg !15
  %call = call ptr @executor_kind_name(ptr %a.ptr), !dbg !15
  %r.nat = ptrtoint ptr %call to i64, !dbg !15
  %a_name = alloca i64, align 8, !dbg !15
  store i64 %r.nat, ptr %a_name, align 8, !dbg !15
    #dbg_declare(ptr %a_name, !12, !DIExpression(), !16)
  %b2 = load i64, ptr %b, align 8, !dbg !17
  %a.ptr3 = inttoptr i64 %b2 to ptr, !dbg !17
  %call4 = call ptr @executor_kind_name(ptr %a.ptr3), !dbg !17
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !17
  %b_name = alloca i64, align 8, !dbg !17
  store i64 %r.nat5, ptr %b_name, align 8, !dbg !17
    #dbg_declare(ptr %b_name, !14, !DIExpression(), !18)
  %streq = call i64 @str_eq(i64 %r.nat, i64 %r.nat5), !dbg !19
  %r.i1 = trunc i64 %streq to i1, !dbg !19
  ret i1 %r.i1, !dbg !19
}

declare i64 @str_eq(ptr, ptr)

define i64 @ExecutorCapability.Threading() {
entry:
  ret i64 0, !dbg !19
}

define i64 @ExecutorCapability.Timer() {
entry:
  ret i64 1, !dbg !19
}

define i64 @ExecutorCapability.IO() {
entry:
  ret i64 2, !dbg !19
}

define i64 @ExecutorCapability.WorkStealing() {
entry:
  ret i64 3, !dbg !19
}

define ptr @capability_name(i64 %0) !dbg !20 {
entry:
  %cap = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %cap, align 8, !dbg !19
  %cap1 = load i64, ptr %cap, align 8, !dbg !19
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %cap1, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 0, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !21
}

define ptr @executor_capability_name(i64 %0) !dbg !25 {
entry:
  %cap = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %cap, align 8, !dbg !21
  %cap1 = load i64, ptr %cap, align 8, !dbg !26
  %a.ptr = inttoptr i64 %cap1 to ptr, !dbg !26
  %call = call ptr @capability_name(ptr %a.ptr), !dbg !26
  %r.nat = ptrtoint ptr %call to i64, !dbg !26
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

define i64 @PlatformTarget.LinuxAmd64() {
entry:
  ret i64 0, !dbg !26
}

define i64 @PlatformTarget.LinuxArm64() {
entry:
  ret i64 1, !dbg !26
}

define i64 @PlatformTarget.MacosArm64() {
entry:
  ret i64 2, !dbg !26
}

define i64 @PlatformTarget.MacosAmd64() {
entry:
  ret i64 3, !dbg !26
}

define i64 @PlatformTarget.WasmBrowser() {
entry:
  ret i64 4, !dbg !26
}

define i64 @PlatformTarget.WasmWasi() {
entry:
  ret i64 5, !dbg !26
}

define i64 @PlatformTarget.BareMetalArm() {
entry:
  ret i64 6, !dbg !26
}

define i64 @PlatformTarget.BareMetalRiscV() {
entry:
  ret i64 7, !dbg !26
}

define ptr @platform_target_name(i64 %0) !dbg !27 {
entry:
  %target = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %target, align 8, !dbg !26
  %target1 = load i64, ptr %target, align 8, !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %tag = and i64 %target1, 255, !dbg !26
  %match.cmp = icmp eq i64 %tag, 0, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !28
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !29

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !29
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !29

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !30
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !30

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !31
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !31

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !32

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !32
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !32

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !33
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !33

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !34
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !34

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !35
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !35

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !28
}

define i1 @platform_requires_os(i64 %0) !dbg !36 {
entry:
  %target = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %target, align 8, !dbg !28
  %target1 = load i64, ptr %target, align 8, !dbg !28
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %target1, 255, !dbg !28
  %match.cmp = icmp eq i64 %tag, 0, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  %r.i1 = trunc i64 %match.val to i1, !dbg !37
  ret i1 %r.i1, !dbg !37

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !38

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !39

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !39
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !39

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !40

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !40
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !40

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !41

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !41
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !41

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !42

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !42
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !42

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !43

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !43
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !43

match.arm17:                                      ; preds = %match.next16
  ret i1 false, !dbg !44

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !44
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !44

match.arm20:                                      ; preds = %match.next19
  ret i1 false, !dbg !37
}

define i1 @platform_supports_threads(i64 %0) !dbg !45 {
entry:
  %target = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %target, align 8, !dbg !37
  %target1 = load i64, ptr %target, align 8, !dbg !37
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %target1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !46
  %r.i1 = trunc i64 %match.val to i1, !dbg !46
  ret i1 %r.i1, !dbg !46

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !47

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !47
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !47

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !48

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !48
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !48

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !49

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !49
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !49

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !50

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !50
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !50

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !51

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !51
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !51

match.arm14:                                      ; preds = %match.next13
  ret i1 false, !dbg !52

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !52
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !52

match.arm17:                                      ; preds = %match.next16
  ret i1 false, !dbg !53

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !53
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !53

match.arm20:                                      ; preds = %match.next19
  ret i1 false, !dbg !46
}

define i64 @VariantConfig.__field_get_max_tasks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !46
  %max_tasks = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %max_tasks, !dbg !46
}

define i64 @VariantConfig.__field_set_max_tasks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define i64 @VariantConfig.__field_get_enable_preemption(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !46
  %enable_preemption = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %enable_preemption, !dbg !46
}

define i64 @VariantConfig.__field_set_enable_preemption(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define i64 @VariantConfig.__field_get_time_slice_us(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !46
  %time_slice_us = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %time_slice_us, !dbg !46
}

define i64 @VariantConfig.__field_set_time_slice_us(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define i64 @VariantConfig.__field_get_stack_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !46
  %stack_size = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %stack_size, !dbg !46
}

define i64 @VariantConfig.__field_set_stack_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define ptr @new_variant_config(i64 %0, i1 %1, i64 %2, i64 %3) !dbg !54 {
entry:
  %max_tasks = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %max_tasks, align 8, !dbg !46
  %enable_preemption = alloca i64, align 8, !dbg !46
  %p.nat = zext i1 %1 to i64, !dbg !46
  store i64 %p.nat, ptr %enable_preemption, align 8, !dbg !46
  %time_slice_us = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %time_slice_us, align 8, !dbg !46
  %stack_size = alloca i64, align 8, !dbg !46
  store i64 %3, ptr %stack_size, align 8, !dbg !46
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %max_tasks1 = load i64, ptr %max_tasks, align 8, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %max_tasks1, ptr %field, align 8, !dbg !55
  %enable_preemption2 = load i64, ptr %enable_preemption, align 8, !dbg !55
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %enable_preemption2, ptr %field3, align 8, !dbg !55
  %time_slice_us4 = load i64, ptr %time_slice_us, align 8, !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %time_slice_us4, ptr %field5, align 8, !dbg !55
  %stack_size6 = load i64, ptr %stack_size, align 8, !dbg !55
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %stack_size6, ptr %field7, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

declare noalias ptr @malloc(i32)

define ptr @variant_config_summary(ptr %0) !dbg !56 {
entry:
  %config = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %config, align 8, !dbg !55
  %config1 = load ptr, ptr %config, align 8, !dbg !57
  %field = call i64 @VariantConfig.__field_get_max_tasks(ptr %config1), !dbg !57
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !57
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !57
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !57
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !57
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !57
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !57
  %config4 = load ptr, ptr %config, align 8, !dbg !57
  %field5 = call i64 @VariantConfig.__field_get_enable_preemption(ptr %config4), !dbg !57
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !57
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !57
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !57
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !57
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !57
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !57
  %config12 = load ptr, ptr %config, align 8, !dbg !57
  %field13 = call i64 @VariantConfig.__field_get_time_slice_us(ptr %config12), !dbg !57
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !57
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !57
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !57
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !57
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !57
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !57
  %config20 = load ptr, ptr %config, align 8, !dbg !57
  %field21 = call i64 @VariantConfig.__field_get_stack_size(ptr %config20), !dbg !57
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !57
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !57
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !57
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !57
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !57
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !57
  %ret.ptr = inttoptr i64 %concat.i6427 to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @default_native_config() !dbg !58 {
entry:
  %call = call ptr @new_variant_config(i64 1024, i1 true, i64 10000, i64 65536), !dbg !59
  %r.nat = ptrtoint ptr %call to i64, !dbg !59
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define ptr @default_single_thread_config() !dbg !60 {
entry:
  %call = call ptr @new_variant_config(i64 1024, i1 false, i64 0, i64 65536), !dbg !61
  %r.nat = ptrtoint ptr %call to i64, !dbg !61
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !61
  ret ptr %ret.ptr, !dbg !61
}

define ptr @default_wasm_config() !dbg !62 {
entry:
  %call = call ptr @new_variant_config(i64 256, i1 false, i64 0, i64 16384), !dbg !63
  %r.nat = ptrtoint ptr %call to i64, !dbg !63
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63
}

define ptr @default_bare_metal_config() !dbg !64 {
entry:
  %call = call ptr @new_variant_config(i64 32, i1 false, i64 0, i64 4096), !dbg !65
  %r.nat = ptrtoint ptr %call to i64, !dbg !65
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !65
  ret ptr %ret.ptr, !dbg !65
}

define i64 @ExecutorVariant.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !65
  %kind = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %kind, !dbg !65
}

define i64 @ExecutorVariant.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !65
  %name = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %name, !dbg !65
}

define i64 @ExecutorVariant.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_max_threads(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !65
  %max_threads = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %max_threads, !dbg !65
}

define i64 @ExecutorVariant.__field_set_max_threads(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_requires_heap(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !65
  %requires_heap = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %requires_heap, !dbg !65
}

define i64 @ExecutorVariant.__field_set_requires_heap(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_requires_os(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !65
  %requires_os = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %requires_os, !dbg !65
}

define i64 @ExecutorVariant.__field_set_requires_os(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_supports_timer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !65
  %supports_timer = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %supports_timer, !dbg !65
}

define i64 @ExecutorVariant.__field_set_supports_timer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_supports_io(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !65
  %supports_io = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %supports_io, !dbg !65
}

define i64 @ExecutorVariant.__field_set_supports_io(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_supports_work_stealing(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !65
  %supports_work_stealing = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %supports_work_stealing, !dbg !65
}

define i64 @ExecutorVariant.__field_set_supports_work_stealing(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @ExecutorVariant.__field_get_default_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !65
  %default_config = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %default_config, !dbg !65
}

define i64 @ExecutorVariant.__field_set_default_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define ptr @new_executor_variant(i64 %0, ptr %1) !dbg !66 {
entry:
  %kind = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %kind, align 8, !dbg !65
  %name = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %name, align 8, !dbg !65
  %kind1 = load i64, ptr %kind, align 8, !dbg !65
  %match.res = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res, align 8, !dbg !65
  %tag = and i64 %kind1, 255, !dbg !65
  %match.cmp = icmp eq i64 %tag, 0, !dbg !65
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !65

match.end:                                        ; preds = %match.next54
  %match.val = load i64, ptr %match.res, align 8, !dbg !67
  %ret.ptr91 = inttoptr i64 %match.val to ptr, !dbg !67
  ret ptr %ret.ptr91, !dbg !67

match.arm:                                        ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %kind2 = load i64, ptr %kind, align 8, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !68
  store i64 %kind2, ptr %field, align 8, !dbg !68
  %name3 = load ptr, ptr %name, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !68
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !68
  store i64 %v.i64, ptr %field4, align 8, !dbg !68
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !68
  store i64 4, ptr %field5, align 8, !dbg !68
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !68
  store i64 1, ptr %field6, align 8, !dbg !68
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !68
  store i64 1, ptr %field7, align 8, !dbg !68
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !68
  store i64 1, ptr %field8, align 8, !dbg !68
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !68
  store i64 1, ptr %field9, align 8, !dbg !68
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !68
  store i64 1, ptr %field10, align 8, !dbg !68
  %call = call ptr @default_native_config(), !dbg !68
  %r.nat = ptrtoint ptr %call to i64, !dbg !68
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !68
  store i64 %r.nat, ptr %field11, align 8, !dbg !68
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !68
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !68
  ret ptr %ret.ptr, !dbg !68

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !68
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !68

match.arm12:                                      ; preds = %match.next
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %kind16 = load i64, ptr %kind, align 8, !dbg !69
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !69
  store i64 %kind16, ptr %field17, align 8, !dbg !69
  %name18 = load ptr, ptr %name, align 8, !dbg !69
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !69
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !69
  store i64 %v.i6419, ptr %field20, align 8, !dbg !69
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !69
  store i64 0, ptr %field21, align 8, !dbg !69
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !69
  store i64 1, ptr %field22, align 8, !dbg !69
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 4, !dbg !69
  store i64 1, ptr %field23, align 8, !dbg !69
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 5, !dbg !69
  store i64 1, ptr %field24, align 8, !dbg !69
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 6, !dbg !69
  store i64 1, ptr %field25, align 8, !dbg !69
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 7, !dbg !69
  store i64 0, ptr %field26, align 8, !dbg !69
  %call27 = call ptr @default_single_thread_config(), !dbg !69
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !69
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 8, !dbg !69
  store i64 %r.nat28, ptr %field29, align 8, !dbg !69
  %struct.i6430 = ptrtoint ptr %struct15 to i64, !dbg !69
  %ret.ptr31 = inttoptr i64 %struct.i6430 to ptr, !dbg !69
  ret ptr %ret.ptr31, !dbg !69

match.next14:                                     ; preds = %match.next
  %match.cmp33 = icmp eq i64 %tag, 2, !dbg !69
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !69

match.arm32:                                      ; preds = %match.next14
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %kind36 = load i64, ptr %kind, align 8, !dbg !70
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !70
  store i64 %kind36, ptr %field37, align 8, !dbg !70
  %name38 = load ptr, ptr %name, align 8, !dbg !70
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !70
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !70
  store i64 %v.i6439, ptr %field40, align 8, !dbg !70
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !70
  store i64 0, ptr %field41, align 8, !dbg !70
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 3, !dbg !70
  store i64 1, ptr %field42, align 8, !dbg !70
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 4, !dbg !70
  store i64 0, ptr %field43, align 8, !dbg !70
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 5, !dbg !70
  store i64 1, ptr %field44, align 8, !dbg !70
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 6, !dbg !70
  store i64 1, ptr %field45, align 8, !dbg !70
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 7, !dbg !70
  store i64 0, ptr %field46, align 8, !dbg !70
  %call47 = call ptr @default_wasm_config(), !dbg !70
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !70
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 8, !dbg !70
  store i64 %r.nat48, ptr %field49, align 8, !dbg !70
  %struct.i6450 = ptrtoint ptr %struct35 to i64, !dbg !70
  %ret.ptr51 = inttoptr i64 %struct.i6450 to ptr, !dbg !70
  ret ptr %ret.ptr51, !dbg !70

match.next34:                                     ; preds = %match.next14
  %match.cmp53 = icmp eq i64 %tag, 3, !dbg !70
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !70

match.arm52:                                      ; preds = %match.next34
  %struct55 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %kind56 = load i64, ptr %kind, align 8, !dbg !71
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 0, !dbg !71
  store i64 %kind56, ptr %field57, align 8, !dbg !71
  %name58 = load ptr, ptr %name, align 8, !dbg !71
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !71
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 1, !dbg !71
  store i64 %v.i6459, ptr %field60, align 8, !dbg !71
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 2, !dbg !71
  store i64 0, ptr %field61, align 8, !dbg !71
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 3, !dbg !71
  store i64 0, ptr %field62, align 8, !dbg !71
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 4, !dbg !71
  store i64 0, ptr %field63, align 8, !dbg !71
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 5, !dbg !71
  store i64 1, ptr %field64, align 8, !dbg !71
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 6, !dbg !71
  store i64 0, ptr %field65, align 8, !dbg !71
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 7, !dbg !71
  store i64 0, ptr %field66, align 8, !dbg !71
  %call67 = call ptr @default_bare_metal_config(), !dbg !71
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !71
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 8, !dbg !71
  store i64 %r.nat68, ptr %field69, align 8, !dbg !71
  %struct.i6470 = ptrtoint ptr %struct55 to i64, !dbg !71
  %ret.ptr71 = inttoptr i64 %struct.i6470 to ptr, !dbg !71
  ret ptr %ret.ptr71, !dbg !71

match.next54:                                     ; preds = %match.next34
  %match.cmp73 = icmp eq i64 %tag, 4, !dbg !71
  br i1 %match.cmp73, label %match.arm72, label %match.end, !dbg !71

match.arm72:                                      ; preds = %match.next54
  %struct74 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %kind75 = load i64, ptr %kind, align 8, !dbg !67
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 0, !dbg !67
  store i64 %kind75, ptr %field76, align 8, !dbg !67
  %name77 = load ptr, ptr %name, align 8, !dbg !67
  %v.i6478 = ptrtoint ptr %name77 to i64, !dbg !67
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 1, !dbg !67
  store i64 %v.i6478, ptr %field79, align 8, !dbg !67
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 2, !dbg !67
  store i64 0, ptr %field80, align 8, !dbg !67
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 3, !dbg !67
  store i64 0, ptr %field81, align 8, !dbg !67
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 4, !dbg !67
  store i64 0, ptr %field82, align 8, !dbg !67
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 5, !dbg !67
  store i64 1, ptr %field83, align 8, !dbg !67
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 6, !dbg !67
  store i64 0, ptr %field84, align 8, !dbg !67
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 7, !dbg !67
  store i64 0, ptr %field85, align 8, !dbg !67
  %call86 = call ptr @default_bare_metal_config(), !dbg !67
  %r.nat87 = ptrtoint ptr %call86 to i64, !dbg !67
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 8, !dbg !67
  store i64 %r.nat87, ptr %field88, align 8, !dbg !67
  %struct.i6489 = ptrtoint ptr %struct74 to i64, !dbg !67
  %ret.ptr90 = inttoptr i64 %struct.i6489 to ptr, !dbg !67
  ret ptr %ret.ptr90, !dbg !67
}

define i1 @variant_has_capability(ptr %0, i64 %1) !dbg !72 {
entry:
  %variant = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %variant, align 8, !dbg !67
  %cap = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %cap, align 8, !dbg !67
  %cap1 = load i64, ptr %cap, align 8, !dbg !67
  %match.res = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res, align 8, !dbg !67
  %tag = and i64 %cap1, 255, !dbg !67
  %match.cmp = icmp eq i64 %tag, 0, !dbg !67
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !67

match.end:                                        ; preds = %match.next12
  %match.val = load i64, ptr %match.res, align 8, !dbg !73
  %r.i125 = trunc i64 %match.val to i1, !dbg !73
  ret i1 %r.i125, !dbg !73

match.arm:                                        ; preds = %entry
  %variant2 = load ptr, ptr %variant, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %variant2 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !67
  %max_threads = load i64, ptr %field, align 8, !dbg !67
  %gt = icmp sgt i64 %max_threads, 0, !dbg !67
  %gt.i64 = zext i1 %gt to i64, !dbg !67
  %cond = trunc i64 %gt.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !74
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !74

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !75

else:                                             ; preds = %match.arm
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  ret i1 false, !dbg !74

match.arm3:                                       ; preds = %match.next
  %variant6 = load ptr, ptr %variant, align 8, !dbg !76
  %v.i647 = ptrtoint ptr %variant6 to i64, !dbg !76
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !76
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 5, !dbg !76
  %supports_timer = load i64, ptr %field9, align 8, !dbg !76
  %r.i1 = trunc i64 %supports_timer to i1, !dbg !76
  ret i1 %r.i1, !dbg !76

match.next5:                                      ; preds = %match.next
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !76
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !76

match.arm10:                                      ; preds = %match.next5
  %variant13 = load ptr, ptr %variant, align 8, !dbg !77
  %v.i6414 = ptrtoint ptr %variant13 to i64, !dbg !77
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !77
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 6, !dbg !77
  %supports_io = load i64, ptr %field16, align 8, !dbg !77
  %r.i117 = trunc i64 %supports_io to i1, !dbg !77
  ret i1 %r.i117, !dbg !77

match.next12:                                     ; preds = %match.next5
  %match.cmp19 = icmp eq i64 %tag, 3, !dbg !77
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !77

match.arm18:                                      ; preds = %match.next12
  %variant20 = load ptr, ptr %variant, align 8, !dbg !73
  %v.i6421 = ptrtoint ptr %variant20 to i64, !dbg !73
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !73
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 7, !dbg !73
  %supports_work_stealing = load i64, ptr %field23, align 8, !dbg !73
  %r.i124 = trunc i64 %supports_work_stealing to i1, !dbg !73
  ret i1 %r.i124, !dbg !73
}

define ptr @variant_summary(ptr %0) !dbg !78 {
entry:
  %variant = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %variant, align 8, !dbg !73
  %variant1 = load ptr, ptr %variant, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %variant1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %kind = load i64, ptr %field, align 8, !dbg !81
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !81
  %call = call ptr @executor_kind_name(ptr %a.ptr), !dbg !81
  %r.nat = ptrtoint ptr %call to i64, !dbg !81
  %kind_str = alloca i64, align 8, !dbg !81
  store i64 %r.nat, ptr %kind_str, align 8, !dbg !81
    #dbg_declare(ptr %kind_str, !80, !DIExpression(), !82)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %r.nat), !dbg !83
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !83
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !83
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !83
  %variant4 = load ptr, ptr %variant, align 8, !dbg !83
  %field5 = call i64 @ExecutorVariant.__field_get_name(ptr %variant4), !dbg !83
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %field5), !dbg !83
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !83
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !83
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !83
  %variant10 = load ptr, ptr %variant, align 8, !dbg !83
  %field11 = call i64 @ExecutorVariant.__field_get_max_threads(ptr %variant10), !dbg !83
  %istr = call ptr @__vela_i64_to_string(i64 %field11), !dbg !83
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !83
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i64), !dbg !83
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !83
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !83
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !83
  %variant16 = load ptr, ptr %variant, align 8, !dbg !83
  %field17 = call i64 @ExecutorVariant.__field_get_requires_heap(ptr %variant16), !dbg !83
  %istr18 = call ptr @__vela_i64_to_string(i64 %field17), !dbg !83
  %istr.i6419 = ptrtoint ptr %istr18 to i64, !dbg !83
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %istr.i6419), !dbg !83
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !83
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !83
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !83
  %variant24 = load ptr, ptr %variant, align 8, !dbg !83
  %field25 = call i64 @ExecutorVariant.__field_get_requires_os(ptr %variant24), !dbg !83
  %istr26 = call ptr @__vela_i64_to_string(i64 %field25), !dbg !83
  %istr.i6427 = ptrtoint ptr %istr26 to i64, !dbg !83
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %istr.i6427), !dbg !83
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !83
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !83
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !83
  %ret.ptr = inttoptr i64 %concat.i6431 to ptr, !dbg !83
  ret ptr %ret.ptr, !dbg !83
}

define i64 @ExecutorRegistry.__field_get_variants(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !83
  %variants = load i64, ptr %f.ptr, align 8, !dbg !83
  ret i64 %variants, !dbg !83
}

define i64 @ExecutorRegistry.__field_set_variants(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !83
  store i64 %1, ptr %f.ptr, align 8, !dbg !83
  ret i64 0, !dbg !83
}

define i64 @ExecutorRegistry.__field_get_default_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !83
  %default_kind = load i64, ptr %f.ptr, align 8, !dbg !83
  ret i64 %default_kind, !dbg !83
}

define i64 @ExecutorRegistry.__field_set_default_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !83
  store i64 %1, ptr %f.ptr, align 8, !dbg !83
  ret i64 0, !dbg !83
}

define i64 @ExecutorRegistry.__field_get_is_initialized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !83
  %is_initialized = load i64, ptr %f.ptr, align 8, !dbg !83
  ret i64 %is_initialized, !dbg !83
}

define i64 @ExecutorRegistry.__field_set_is_initialized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !83
  store i64 %1, ptr %f.ptr, align 8, !dbg !83
  ret i64 0, !dbg !83
}

define ptr @new_executor_registry() !dbg !84 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %call = call i64 @List.new(), !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %call, ptr %field, align 8, !dbg !85
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 0, ptr %field1, align 8, !dbg !85
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 1, ptr %field2, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !85
  ret ptr %ret.ptr, !dbg !85
}

declare i64 @List.new()

define i1 @registry_register(ptr %0, ptr %1) !dbg !86 {
entry:
  %reg = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %reg, align 8, !dbg !85
  %variant = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %variant, align 8, !dbg !85
  %reg1 = load ptr, ptr %reg, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !89
  %variant2 = load ptr, ptr %variant, align 8, !dbg !89
  %v.i643 = ptrtoint ptr %variant2 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !89
  %kind = load i64, ptr %field, align 8, !dbg !89
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %a.ptr4 = inttoptr i64 %kind to ptr, !dbg !89
  %call = call i64 @registry_find_by_kind(ptr %a.ptr, ptr %a.ptr4), !dbg !89
  %idx = alloca i64, align 8, !dbg !89
  store i64 %call, ptr %idx, align 8, !dbg !89
    #dbg_declare(ptr %idx, !88, !DIExpression(), !90)
  %ge = icmp sge i64 %call, 0, !dbg !89
  %ge.i64 = zext i1 %ge to i64, !dbg !89
  %cond = trunc i64 %ge.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i1 false, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %reg5 = load ptr, ptr %reg, align 8, !dbg !91
  %v.i646 = ptrtoint ptr %reg5 to i64, !dbg !91
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !91
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !91
  %variants = load i64, ptr %field8, align 8, !dbg !91
  %variant9 = load ptr, ptr %variant, align 8, !dbg !91
  %v.i6410 = ptrtoint ptr %variant9 to i64, !dbg !91
  %call11 = call i64 @List.push(i64 %variants, i64 %v.i6410), !dbg !91
  ret i1 true, !dbg !92
}

define i64 @registry_find_by_kind(ptr %0, i64 %1) !dbg !93 {
entry:
  %reg = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %reg, align 8, !dbg !92
  %kind = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %kind, align 8, !dbg !92
  %reg1 = load ptr, ptr %reg, align 8, !dbg !98
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !98
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !98
  %variants = load i64, ptr %field, align 8, !dbg !98
  %call = call i64 @List.len(i64 %variants), !dbg !98
  %len = alloca i64, align 8, !dbg !98
  store i64 %call, ptr %len, align 8, !dbg !98
    #dbg_declare(ptr %len, !95, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
    #dbg_declare(ptr %i, !96, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !102
  %lt = icmp slt i64 %i2, %call, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %reg3 = load ptr, ptr %reg, align 8, !dbg !103
  %v.i644 = ptrtoint ptr %reg3 to i64, !dbg !103
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !103
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !103
  %variants7 = load i64, ptr %field6, align 8, !dbg !103
  %i8 = load i64, ptr %i, align 8, !dbg !103
  %idx = call i64 @List.__index(i64 %variants7, i64 %i8), !dbg !103
  %v = alloca i64, align 8, !dbg !103
  store i64 %idx, ptr %v, align 8, !dbg !103
    #dbg_declare(ptr %v, !97, !DIExpression(), !104)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !103
  %fget = call i64 @ExecutorVariant.__field_get_kind(ptr %f.ptr), !dbg !103
  %kind9 = load i64, ptr %kind, align 8, !dbg !103
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !103
  %a.ptr10 = inttoptr i64 %kind9 to ptr, !dbg !103
  %call11 = call i1 @executor_kind_eq(ptr %a.ptr, ptr %a.ptr10), !dbg !103
  %p.nat = zext i1 %call11 to i64, !dbg !103
  %cond12 = trunc i64 %p.nat to i1, !dbg !103
  br i1 %cond12, label %then, label %else, !dbg !103

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !105

then:                                             ; preds = %while.body
  %i13 = load i64, ptr %i, align 8, !dbg !106
  ret i64 %i13, !dbg !106

else:                                             ; preds = %while.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !107
  %add = add i64 %i14, 1, !dbg !107
  store i64 %add, ptr %i, align 8, !dbg !107
  br label %while.cond, !dbg !107
}

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @registry_get_default(ptr %0) !dbg !108 {
entry:
  %reg = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %reg, align 8, !dbg !105
  %reg1 = load ptr, ptr %reg, align 8, !dbg !109
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !109
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !109
  %default_kind = load i64, ptr %field, align 8, !dbg !109
  ret i64 %default_kind, !dbg !109
}

define i1 @registry_set_default(ptr %0, i64 %1) !dbg !110 {
entry:
  %reg = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %reg, align 8, !dbg !109
  %kind = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %kind, align 8, !dbg !109
  %reg1 = load ptr, ptr %reg, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !113
  %kind2 = load i64, ptr %kind, align 8, !dbg !113
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %a.ptr3 = inttoptr i64 %kind2 to ptr, !dbg !113
  %call = call i64 @registry_find_by_kind(ptr %a.ptr, ptr %a.ptr3), !dbg !113
  %idx = alloca i64, align 8, !dbg !113
  store i64 %call, ptr %idx, align 8, !dbg !113
    #dbg_declare(ptr %idx, !112, !DIExpression(), !114)
  %lt = icmp slt i64 %call, 0, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i1 false, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %kind4 = load i64, ptr %kind, align 8, !dbg !116
  %reg5 = load ptr, ptr %reg, align 8, !dbg !116
  %v.i646 = ptrtoint ptr %reg5 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !116
  store i64 %kind4, ptr %field, align 8, !dbg !116
  ret i1 true, !dbg !117
}

define i64 @registry_select_for_platform(ptr %0, i64 %1) !dbg !118 {
entry:
  %reg = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %reg, align 8, !dbg !117
  %target = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %target, align 8, !dbg !117
  %target1 = load i64, ptr %target, align 8, !dbg !117
  %match.res = alloca i64, align 8, !dbg !117
  store i64 0, ptr %match.res, align 8, !dbg !117
  %tag = and i64 %target1, 255, !dbg !117
  %match.cmp = icmp eq i64 %tag, 0, !dbg !117
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !117

match.end:                                        ; preds = %match.next40
  %match.val = load i64, ptr %match.res, align 8, !dbg !119
  ret i64 %match.val, !dbg !119

match.arm:                                        ; preds = %entry
  %reg2 = load ptr, ptr %reg, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %reg2 to i64, !dbg !120
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %call = call i64 @registry_select_native(ptr %a.ptr), !dbg !120
  ret i64 %call, !dbg !120

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !120
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !120

match.arm3:                                       ; preds = %match.next
  %reg6 = load ptr, ptr %reg, align 8, !dbg !121
  %v.i647 = ptrtoint ptr %reg6 to i64, !dbg !121
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !121
  %call9 = call i64 @registry_select_native(ptr %a.ptr8), !dbg !121
  ret i64 %call9, !dbg !121

match.next5:                                      ; preds = %match.next
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !121
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !121

match.arm10:                                      ; preds = %match.next5
  %reg13 = load ptr, ptr %reg, align 8, !dbg !122
  %v.i6414 = ptrtoint ptr %reg13 to i64, !dbg !122
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !122
  %call16 = call i64 @registry_select_native(ptr %a.ptr15), !dbg !122
  ret i64 %call16, !dbg !122

match.next12:                                     ; preds = %match.next5
  %match.cmp18 = icmp eq i64 %tag, 3, !dbg !122
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !122

match.arm17:                                      ; preds = %match.next12
  %reg20 = load ptr, ptr %reg, align 8, !dbg !123
  %v.i6421 = ptrtoint ptr %reg20 to i64, !dbg !123
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !123
  %call23 = call i64 @registry_select_native(ptr %a.ptr22), !dbg !123
  ret i64 %call23, !dbg !123

match.next19:                                     ; preds = %match.next12
  %match.cmp25 = icmp eq i64 %tag, 4, !dbg !123
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !123

match.arm24:                                      ; preds = %match.next19
  %reg27 = load ptr, ptr %reg, align 8, !dbg !124
  %v.i6428 = ptrtoint ptr %reg27 to i64, !dbg !124
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !124
  %call30 = call i64 @registry_select_wasm(ptr %a.ptr29), !dbg !124
  ret i64 %call30, !dbg !124

match.next26:                                     ; preds = %match.next19
  %match.cmp32 = icmp eq i64 %tag, 5, !dbg !124
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !124

match.arm31:                                      ; preds = %match.next26
  %reg34 = load ptr, ptr %reg, align 8, !dbg !125
  %v.i6435 = ptrtoint ptr %reg34 to i64, !dbg !125
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !125
  %call37 = call i64 @registry_select_wasm(ptr %a.ptr36), !dbg !125
  ret i64 %call37, !dbg !125

match.next33:                                     ; preds = %match.next26
  %match.cmp39 = icmp eq i64 %tag, 6, !dbg !125
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !125

match.arm38:                                      ; preds = %match.next33
  %reg41 = load ptr, ptr %reg, align 8, !dbg !126
  %v.i6442 = ptrtoint ptr %reg41 to i64, !dbg !126
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !126
  %call44 = call i64 @registry_select_bare_metal(ptr %a.ptr43), !dbg !126
  ret i64 %call44, !dbg !126

match.next40:                                     ; preds = %match.next33
  %match.cmp46 = icmp eq i64 %tag, 7, !dbg !126
  br i1 %match.cmp46, label %match.arm45, label %match.end, !dbg !126

match.arm45:                                      ; preds = %match.next40
  %reg47 = load ptr, ptr %reg, align 8, !dbg !119
  %v.i6448 = ptrtoint ptr %reg47 to i64, !dbg !119
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !119
  %call50 = call i64 @registry_select_bare_metal(ptr %a.ptr49), !dbg !119
  ret i64 %call50, !dbg !119
}

define internal i64 @registry_select_native(ptr %0) !dbg !127 {
entry:
  %reg = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %reg, align 8, !dbg !119
  %reg1 = load ptr, ptr %reg, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !131
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %call = call i64 @registry_find_by_kind(ptr %a.ptr, ptr null), !dbg !131
  %mt_idx = alloca i64, align 8, !dbg !131
  store i64 %call, ptr %mt_idx, align 8, !dbg !131
    #dbg_declare(ptr %mt_idx, !129, !DIExpression(), !132)
  %ge = icmp sge i64 %call, 0, !dbg !131
  %ge.i64 = zext i1 %ge to i64, !dbg !131
  %cond = trunc i64 %ge.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  ret i64 0, !dbg !133

else:                                             ; preds = %entry
  br label %merge, !dbg !133

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !134
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !134
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !134
  %call5 = call i64 @registry_find_by_kind(ptr %a.ptr4, ptr inttoptr (i64 1 to ptr)), !dbg !134
  %st_idx = alloca i64, align 8, !dbg !134
  store i64 %call5, ptr %st_idx, align 8, !dbg !134
    #dbg_declare(ptr %st_idx, !130, !DIExpression(), !135)
  %ge6 = icmp sge i64 %call5, 0, !dbg !134
  %ge.i647 = zext i1 %ge6 to i64, !dbg !134
  %cond8 = trunc i64 %ge.i647 to i1, !dbg !134
  br i1 %cond8, label %then9, label %else10, !dbg !134

then9:                                            ; preds = %merge
  ret i64 1, !dbg !136

else10:                                           ; preds = %merge
  br label %merge11, !dbg !136

merge11:                                          ; preds = %else10
  %reg12 = load ptr, ptr %reg, align 8, !dbg !137
  %v.i6413 = ptrtoint ptr %reg12 to i64, !dbg !137
  %s.ptr = inttoptr i64 %v.i6413 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !137
  %default_kind = load i64, ptr %field, align 8, !dbg !137
  ret i64 %default_kind, !dbg !137
}

define internal i64 @registry_select_wasm(ptr %0) !dbg !138 {
entry:
  %reg = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %reg, align 8, !dbg !137
  %reg1 = load ptr, ptr %reg, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !141
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %call = call i64 @registry_find_by_kind(ptr %a.ptr, ptr inttoptr (i64 2 to ptr)), !dbg !141
  %wasm_idx = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %wasm_idx, align 8, !dbg !141
    #dbg_declare(ptr %wasm_idx, !140, !DIExpression(), !142)
  %ge = icmp sge i64 %call, 0, !dbg !141
  %ge.i64 = zext i1 %ge to i64, !dbg !141
  %cond = trunc i64 %ge.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret i64 2, !dbg !143

else:                                             ; preds = %entry
  br label %merge, !dbg !143

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !144
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !144
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !144
  %default_kind = load i64, ptr %field, align 8, !dbg !144
  ret i64 %default_kind, !dbg !144
}

define internal i64 @registry_select_bare_metal(ptr %0) !dbg !145 {
entry:
  %reg = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %reg, align 8, !dbg !144
  %reg1 = load ptr, ptr %reg, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !149
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %call = call i64 @registry_find_by_kind(ptr %a.ptr, ptr inttoptr (i64 3 to ptr)), !dbg !149
  %int_idx = alloca i64, align 8, !dbg !149
  store i64 %call, ptr %int_idx, align 8, !dbg !149
    #dbg_declare(ptr %int_idx, !147, !DIExpression(), !150)
  %ge = icmp sge i64 %call, 0, !dbg !149
  %ge.i64 = zext i1 %ge to i64, !dbg !149
  %cond = trunc i64 %ge.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  ret i64 3, !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !152
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !152
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !152
  %call5 = call i64 @registry_find_by_kind(ptr %a.ptr4, ptr inttoptr (i64 4 to ptr)), !dbg !152
  %poll_idx = alloca i64, align 8, !dbg !152
  store i64 %call5, ptr %poll_idx, align 8, !dbg !152
    #dbg_declare(ptr %poll_idx, !148, !DIExpression(), !153)
  %ge6 = icmp sge i64 %call5, 0, !dbg !152
  %ge.i647 = zext i1 %ge6 to i64, !dbg !152
  %cond8 = trunc i64 %ge.i647 to i1, !dbg !152
  br i1 %cond8, label %then9, label %else10, !dbg !152

then9:                                            ; preds = %merge
  ret i64 4, !dbg !154

else10:                                           ; preds = %merge
  br label %merge11, !dbg !154

merge11:                                          ; preds = %else10
  %reg12 = load ptr, ptr %reg, align 8, !dbg !155
  %v.i6413 = ptrtoint ptr %reg12 to i64, !dbg !155
  %s.ptr = inttoptr i64 %v.i6413 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !155
  %default_kind = load i64, ptr %field, align 8, !dbg !155
  ret i64 %default_kind, !dbg !155
}

define i64 @registry_variant_count(ptr %0) !dbg !156 {
entry:
  %reg = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %reg, align 8, !dbg !155
  %reg1 = load ptr, ptr %reg, align 8, !dbg !161
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !161
  %variants = load i64, ptr %field, align 8, !dbg !161
  %call = call i64 @List.len(i64 %variants), !dbg !161
  %len = alloca i64, align 8, !dbg !161
  store i64 %call, ptr %len, align 8, !dbg !161
    #dbg_declare(ptr %len, !158, !DIExpression(), !162)
  %result = alloca i64, align 8, !dbg !163
  store i64 0, ptr %result, align 8, !dbg !163
    #dbg_declare(ptr %result, !159, !DIExpression(), !164)
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165
    #dbg_declare(ptr %i, !160, !DIExpression(), !166)
  br label %while.cond, !dbg !167

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !167
  %lt = icmp slt i64 %i2, %call, !dbg !167
  %lt.i64 = zext i1 %lt to i64, !dbg !167
  %cond = trunc i64 %lt.i64 to i1, !dbg !167
  br i1 %cond, label %while.body, label %while.end, !dbg !167

while.body:                                       ; preds = %while.cond
  %result3 = load i64, ptr %result, align 8, !dbg !168
  %add = add i64 %result3, 1, !dbg !168
  store i64 %add, ptr %result, align 8, !dbg !168
  %i4 = load i64, ptr %i, align 8, !dbg !169
  %add5 = add i64 %i4, 1, !dbg !169
  store i64 %add5, ptr %i, align 8, !dbg !169
  br label %while.cond, !dbg !169

while.end:                                        ; preds = %while.cond
  %result6 = load i64, ptr %result, align 8, !dbg !170
  ret i64 %result6, !dbg !170
}

define ptr @registry_summary(ptr %0) !dbg !171 {
entry:
  %reg = alloca ptr, align 8, !dbg !170
  store ptr %0, ptr %reg, align 8, !dbg !170
  %reg1 = load ptr, ptr %reg, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !175
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %call = call i64 @registry_variant_count(ptr %a.ptr), !dbg !175
  %count = alloca i64, align 8, !dbg !175
  store i64 %call, ptr %count, align 8, !dbg !175
    #dbg_declare(ptr %count, !173, !DIExpression(), !176)
  %reg2 = load ptr, ptr %reg, align 8, !dbg !177
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !177
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !177
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !177
  %default_kind = load i64, ptr %field, align 8, !dbg !177
  %a.ptr4 = inttoptr i64 %default_kind to ptr, !dbg !177
  %call5 = call ptr @executor_kind_name(ptr %a.ptr4), !dbg !177
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !177
  %default_name = alloca i64, align 8, !dbg !177
  store i64 %r.nat, ptr %default_name, align 8, !dbg !177
    #dbg_declare(ptr %default_name, !174, !DIExpression(), !178)
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !179
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !179
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !179
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !179
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !179
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !179
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 %r.nat), !dbg !179
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !179
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !179
  %reg12 = load ptr, ptr %reg, align 8, !dbg !179
  %field13 = call i64 @ExecutorRegistry.__field_get_is_initialized(ptr %reg12), !dbg !179
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !179
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !179
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !179
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !179
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !179
  %ret.ptr = inttoptr i64 %concat.i6419 to ptr, !dbg !179
  ret ptr %ret.ptr, !dbg !179
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/executor_variants.vl", directory: ".")
!2 = distinct !DISubprogram(name: "executor_kind_name", linkageName: "executor_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 80, column: 45, scope: !2)
!6 = !DILocation(line: 76, column: 45, scope: !2)
!7 = !DILocation(line: 77, column: 46, scope: !2)
!8 = !DILocation(line: 78, column: 41, scope: !2)
!9 = !DILocation(line: 79, column: 46, scope: !2)
!10 = distinct !DISubprogram(name: "executor_kind_eq", linkageName: "executor_kind_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "a_name", scope: !10, file: !1, line: 86, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "b_name", scope: !10, file: !1, line: 87, type: !13)
!15 = !DILocation(line: 86, column: 5, scope: !10)
!16 = !DILocation(line: 86, scope: !10)
!17 = !DILocation(line: 87, column: 5, scope: !10)
!18 = !DILocation(line: 87, scope: !10)
!19 = !DILocation(line: 88, column: 5, scope: !10)
!20 = distinct !DISubprogram(name: "capability_name", linkageName: "capability_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 110, column: 46, scope: !20)
!22 = !DILocation(line: 107, column: 43, scope: !20)
!23 = !DILocation(line: 108, column: 39, scope: !20)
!24 = !DILocation(line: 109, column: 36, scope: !20)
!25 = distinct !DISubprogram(name: "executor_capability_name", linkageName: "executor_capability_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 116, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "platform_target_name", linkageName: "platform_target_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 146, column: 44, scope: !27)
!29 = !DILocation(line: 139, column: 40, scope: !27)
!30 = !DILocation(line: 140, column: 40, scope: !27)
!31 = !DILocation(line: 141, column: 40, scope: !27)
!32 = !DILocation(line: 142, column: 40, scope: !27)
!33 = !DILocation(line: 143, column: 41, scope: !27)
!34 = !DILocation(line: 144, column: 38, scope: !27)
!35 = !DILocation(line: 145, column: 42, scope: !27)
!36 = distinct !DISubprogram(name: "platform_requires_os", linkageName: "platform_requires_os", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 160, column: 44, scope: !36)
!38 = !DILocation(line: 153, column: 40, scope: !36)
!39 = !DILocation(line: 154, column: 40, scope: !36)
!40 = !DILocation(line: 155, column: 40, scope: !36)
!41 = !DILocation(line: 156, column: 40, scope: !36)
!42 = !DILocation(line: 157, column: 41, scope: !36)
!43 = !DILocation(line: 158, column: 38, scope: !36)
!44 = !DILocation(line: 159, column: 42, scope: !36)
!45 = distinct !DISubprogram(name: "platform_supports_threads", linkageName: "platform_supports_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 174, column: 44, scope: !45)
!47 = !DILocation(line: 167, column: 40, scope: !45)
!48 = !DILocation(line: 168, column: 40, scope: !45)
!49 = !DILocation(line: 169, column: 40, scope: !45)
!50 = !DILocation(line: 170, column: 40, scope: !45)
!51 = !DILocation(line: 171, column: 41, scope: !45)
!52 = !DILocation(line: 172, column: 38, scope: !45)
!53 = !DILocation(line: 173, column: 42, scope: !45)
!54 = distinct !DISubprogram(name: "new_variant_config", linkageName: "new_variant_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 194, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "variant_config_summary", linkageName: "variant_config_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 204, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "default_native_config", linkageName: "default_native_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 213, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "default_single_thread_config", linkageName: "default_single_thread_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 218, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "default_wasm_config", linkageName: "default_wasm_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 223, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "default_bare_metal_config", linkageName: "default_bare_metal_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 228, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "new_executor_variant", linkageName: "new_executor_variant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 306, column: 13, scope: !66)
!68 = !DILocation(line: 254, column: 13, scope: !66)
!69 = !DILocation(line: 267, column: 13, scope: !66)
!70 = !DILocation(line: 280, column: 13, scope: !66)
!71 = !DILocation(line: 293, column: 13, scope: !66)
!72 = distinct !DISubprogram(name: "variant_has_capability", linkageName: "variant_has_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 332, column: 46, scope: !72)
!74 = !DILocation(line: 328, column: 13, scope: !72)
!75 = !DILocation(line: 326, column: 17, scope: !72)
!76 = !DILocation(line: 330, column: 39, scope: !72)
!77 = !DILocation(line: 331, column: 36, scope: !72)
!78 = distinct !DISubprogram(name: "variant_summary", linkageName: "variant_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80}
!80 = !DILocalVariable(name: "kind_str", scope: !78, file: !1, line: 338, type: !13)
!81 = !DILocation(line: 338, column: 5, scope: !78)
!82 = !DILocation(line: 338, scope: !78)
!83 = !DILocation(line: 339, column: 5, scope: !78)
!84 = distinct !DISubprogram(name: "new_executor_registry", linkageName: "new_executor_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 357, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "registry_register", linkageName: "registry_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88}
!88 = !DILocalVariable(name: "idx", scope: !86, file: !1, line: 367, type: !13)
!89 = !DILocation(line: 367, column: 5, scope: !86)
!90 = !DILocation(line: 367, scope: !86)
!91 = !DILocation(line: 369, column: 9, scope: !86)
!92 = !DILocation(line: 372, column: 5, scope: !86)
!93 = distinct !DISubprogram(name: "registry_find_by_kind", linkageName: "registry_find_by_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97}
!95 = !DILocalVariable(name: "len", scope: !93, file: !1, line: 378, type: !13)
!96 = !DILocalVariable(name: "i", scope: !93, file: !1, line: 379, type: !13)
!97 = !DILocalVariable(name: "v", scope: !93, file: !1, line: 381, type: !13)
!98 = !DILocation(line: 378, column: 5, scope: !93)
!99 = !DILocation(line: 378, scope: !93)
!100 = !DILocation(line: 379, column: 5, scope: !93)
!101 = !DILocation(line: 379, scope: !93)
!102 = !DILocation(line: 380, column: 5, scope: !93)
!103 = !DILocation(line: 381, column: 9, scope: !93)
!104 = !DILocation(line: 381, scope: !93)
!105 = !DILocation(line: 387, column: 5, scope: !93)
!106 = !DILocation(line: 383, column: 13, scope: !93)
!107 = !DILocation(line: 385, column: 11, scope: !93)
!108 = distinct !DISubprogram(name: "registry_get_default", linkageName: "registry_get_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 392, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "registry_set_default", linkageName: "registry_set_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112}
!112 = !DILocalVariable(name: "idx", scope: !110, file: !1, line: 398, type: !13)
!113 = !DILocation(line: 398, column: 5, scope: !110)
!114 = !DILocation(line: 398, scope: !110)
!115 = !DILocation(line: 400, column: 9, scope: !110)
!116 = !DILocation(line: 402, column: 22, scope: !110)
!117 = !DILocation(line: 403, column: 5, scope: !110)
!118 = distinct !DISubprogram(name: "registry_select_for_platform", linkageName: "registry_select_for_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 432, column: 13, scope: !118)
!120 = !DILocation(line: 411, column: 13, scope: !118)
!121 = !DILocation(line: 414, column: 13, scope: !118)
!122 = !DILocation(line: 417, column: 13, scope: !118)
!123 = !DILocation(line: 420, column: 13, scope: !118)
!124 = !DILocation(line: 423, column: 13, scope: !118)
!125 = !DILocation(line: 426, column: 13, scope: !118)
!126 = !DILocation(line: 429, column: 13, scope: !118)
!127 = distinct !DISubprogram(name: "registry_select_native", linkageName: "registry_select_native", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130}
!129 = !DILocalVariable(name: "mt_idx", scope: !127, file: !1, line: 440, type: !13)
!130 = !DILocalVariable(name: "st_idx", scope: !127, file: !1, line: 444, type: !13)
!131 = !DILocation(line: 440, column: 5, scope: !127)
!132 = !DILocation(line: 440, scope: !127)
!133 = !DILocation(line: 442, column: 9, scope: !127)
!134 = !DILocation(line: 444, column: 5, scope: !127)
!135 = !DILocation(line: 444, scope: !127)
!136 = !DILocation(line: 446, column: 9, scope: !127)
!137 = !DILocation(line: 448, column: 5, scope: !127)
!138 = distinct !DISubprogram(name: "registry_select_wasm", linkageName: "registry_select_wasm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140}
!140 = !DILocalVariable(name: "wasm_idx", scope: !138, file: !1, line: 454, type: !13)
!141 = !DILocation(line: 454, column: 5, scope: !138)
!142 = !DILocation(line: 454, scope: !138)
!143 = !DILocation(line: 456, column: 9, scope: !138)
!144 = !DILocation(line: 458, column: 5, scope: !138)
!145 = distinct !DISubprogram(name: "registry_select_bare_metal", linkageName: "registry_select_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148}
!147 = !DILocalVariable(name: "int_idx", scope: !145, file: !1, line: 464, type: !13)
!148 = !DILocalVariable(name: "poll_idx", scope: !145, file: !1, line: 468, type: !13)
!149 = !DILocation(line: 464, column: 5, scope: !145)
!150 = !DILocation(line: 464, scope: !145)
!151 = !DILocation(line: 466, column: 9, scope: !145)
!152 = !DILocation(line: 468, column: 5, scope: !145)
!153 = !DILocation(line: 468, scope: !145)
!154 = !DILocation(line: 470, column: 9, scope: !145)
!155 = !DILocation(line: 472, column: 5, scope: !145)
!156 = distinct !DISubprogram(name: "registry_variant_count", linkageName: "registry_variant_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160}
!158 = !DILocalVariable(name: "len", scope: !156, file: !1, line: 477, type: !13)
!159 = !DILocalVariable(name: "result", scope: !156, file: !1, line: 478, type: !13)
!160 = !DILocalVariable(name: "i", scope: !156, file: !1, line: 479, type: !13)
!161 = !DILocation(line: 477, column: 5, scope: !156)
!162 = !DILocation(line: 477, scope: !156)
!163 = !DILocation(line: 478, column: 5, scope: !156)
!164 = !DILocation(line: 478, scope: !156)
!165 = !DILocation(line: 479, column: 5, scope: !156)
!166 = !DILocation(line: 479, scope: !156)
!167 = !DILocation(line: 480, column: 5, scope: !156)
!168 = !DILocation(line: 481, column: 16, scope: !156)
!169 = !DILocation(line: 482, column: 11, scope: !156)
!170 = !DILocation(line: 484, column: 5, scope: !156)
!171 = distinct !DISubprogram(name: "registry_summary", linkageName: "registry_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174}
!173 = !DILocalVariable(name: "count", scope: !171, file: !1, line: 489, type: !13)
!174 = !DILocalVariable(name: "default_name", scope: !171, file: !1, line: 490, type: !13)
!175 = !DILocation(line: 489, column: 5, scope: !171)
!176 = !DILocation(line: 489, scope: !171)
!177 = !DILocation(line: 490, column: 5, scope: !171)
!178 = !DILocation(line: 490, scope: !171)
!179 = !DILocation(line: 491, column: 5, scope: !171)

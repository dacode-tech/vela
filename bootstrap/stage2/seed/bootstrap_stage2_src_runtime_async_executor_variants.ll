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

define i64 @executor_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !9
}

define i64 @executor_kind_eq(i64 %0, i64 %1) !dbg !14 {
entry:
  %a = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %a, align 8, !dbg !9
  %b = alloca i64, align 8, !dbg !9
  store i64 %1, ptr %b, align 8, !dbg !9
  %a1 = load i64, ptr %a, align 8, !dbg !19, !tbaa !5
  %call = call i64 @executor_kind_name(i64 %a1), !dbg !19
  %a_name = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %a_name, align 8, !dbg !19
    #dbg_declare(ptr %a_name, !16, !DIExpression(), !20)
  %b2 = load i64, ptr %b, align 8, !dbg !21, !tbaa !5
  %call3 = call i64 @executor_kind_name(i64 %b2), !dbg !21
  %b_name = alloca i64, align 8, !dbg !21
  store i64 %call3, ptr %b_name, align 8, !dbg !21
    #dbg_declare(ptr %b_name, !18, !DIExpression(), !22)
  %streq = call i64 @str_eq(i64 %call, i64 %call3), !dbg !23
  ret i64 %streq, !dbg !23
}

declare i64 @str_eq(i64, i64)

define i64 @ExecutorCapability.Threading() {
entry:
  ret i64 0, !dbg !23
}

define i64 @ExecutorCapability.Timer() {
entry:
  ret i64 1, !dbg !23
}

define i64 @ExecutorCapability.IO() {
entry:
  ret i64 2, !dbg !23
}

define i64 @ExecutorCapability.WorkStealing() {
entry:
  ret i64 3, !dbg !23
}

define i64 @capability_name(i64 %0) !dbg !24 {
entry:
  %cap = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %cap, align 8, !dbg !23
  %cap1 = load i64, ptr %cap, align 8, !dbg !23, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %cap1, 255, !dbg !23
  %match.cmp = icmp eq i64 %tag, 0, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !28

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !28

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !25
}

define i64 @executor_capability_name(i64 %0) !dbg !29 {
entry:
  %cap = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %cap, align 8, !dbg !25
  %cap1 = load i64, ptr %cap, align 8, !dbg !30, !tbaa !5
  %call = call i64 @capability_name(i64 %cap1), !dbg !30
  ret i64 %call, !dbg !30
}

define i64 @PlatformTarget.LinuxAmd64() {
entry:
  ret i64 0, !dbg !30
}

define i64 @PlatformTarget.LinuxArm64() {
entry:
  ret i64 1, !dbg !30
}

define i64 @PlatformTarget.MacosArm64() {
entry:
  ret i64 2, !dbg !30
}

define i64 @PlatformTarget.MacosAmd64() {
entry:
  ret i64 3, !dbg !30
}

define i64 @PlatformTarget.WasmBrowser() {
entry:
  ret i64 4, !dbg !30
}

define i64 @PlatformTarget.WasmWasi() {
entry:
  ret i64 5, !dbg !30
}

define i64 @PlatformTarget.BareMetalArm() {
entry:
  ret i64 6, !dbg !30
}

define i64 @PlatformTarget.BareMetalRiscV() {
entry:
  ret i64 7, !dbg !30
}

define i64 @platform_target_name(i64 %0) !dbg !31 {
entry:
  %target = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %target, align 8, !dbg !30
  %target1 = load i64, ptr %target, align 8, !dbg !30, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %target1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  ret i64 %match.val, !dbg !32

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !33

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !33
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !33

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !34

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !34
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !34

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !35

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !35
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !35

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !36

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !36
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !36

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !37

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !37
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !37

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !38

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !38
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !38

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !39

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !39
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !39

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !32
}

define i64 @platform_requires_os(i64 %0) !dbg !40 {
entry:
  %target = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %target, align 8, !dbg !32
  %target1 = load i64, ptr %target, align 8, !dbg !32, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %target1, 255, !dbg !32
  %match.cmp = icmp eq i64 %tag, 0, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  ret i64 %match.val, !dbg !41

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !42

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !42
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !42

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !43

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !43
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !43

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !44

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !44
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !44

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !45

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !45
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !45

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !46

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !46
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !46

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !47

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !47
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !47

match.arm17:                                      ; preds = %match.next16
  ret i64 0, !dbg !48

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !48
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !48

match.arm20:                                      ; preds = %match.next19
  ret i64 0, !dbg !41
}

define i64 @platform_supports_threads(i64 %0) !dbg !49 {
entry:
  %target = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %target, align 8, !dbg !41
  %target1 = load i64, ptr %target, align 8, !dbg !41, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %target1, 255, !dbg !41
  %match.cmp = icmp eq i64 %tag, 0, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !50
  ret i64 %match.val, !dbg !50

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !51

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !51
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !51

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !52

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !52
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !52

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !53

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !53
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !53

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !54

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !54
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !54

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !55

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !55
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !55

match.arm14:                                      ; preds = %match.next13
  ret i64 0, !dbg !56

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !56
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !56

match.arm17:                                      ; preds = %match.next16
  ret i64 0, !dbg !57

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !57
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !57

match.arm20:                                      ; preds = %match.next19
  ret i64 0, !dbg !50
}

define i64 @VariantConfig.__field_get_max_tasks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %max_tasks = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %max_tasks, !dbg !50
}

define i64 @VariantConfig.__field_set_max_tasks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @VariantConfig.__field_get_enable_preemption(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !50
  %enable_preemption = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %enable_preemption, !dbg !50
}

define i64 @VariantConfig.__field_set_enable_preemption(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @VariantConfig.__field_get_time_slice_us(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !50
  %time_slice_us = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %time_slice_us, !dbg !50
}

define i64 @VariantConfig.__field_set_time_slice_us(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @VariantConfig.__field_get_stack_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !50
  %stack_size = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %stack_size, !dbg !50
}

define i64 @VariantConfig.__field_set_stack_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !50
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @new_variant_config(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !58 {
entry:
  %max_tasks = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %max_tasks, align 8, !dbg !50
  %enable_preemption = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %enable_preemption, align 8, !dbg !50
  %time_slice_us = alloca i64, align 8, !dbg !50
  store i64 %2, ptr %time_slice_us, align 8, !dbg !50
  %stack_size = alloca i64, align 8, !dbg !50
  store i64 %3, ptr %stack_size, align 8, !dbg !50
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %max_tasks1 = load i64, ptr %max_tasks, align 8, !dbg !59, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %max_tasks1, ptr %field, align 8, !dbg !59
  %enable_preemption2 = load i64, ptr %enable_preemption, align 8, !dbg !59, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %enable_preemption2, ptr %field3, align 8, !dbg !59
  %time_slice_us4 = load i64, ptr %time_slice_us, align 8, !dbg !59, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %time_slice_us4, ptr %field5, align 8, !dbg !59
  %stack_size6 = load i64, ptr %stack_size, align 8, !dbg !59, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %stack_size6, ptr %field7, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  ret i64 %struct.i64, !dbg !59
}

declare noalias ptr @malloc(i32)

define i64 @variant_config_summary(i64 %0) !dbg !60 {
entry:
  %config = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %config, align 8, !dbg !59
  %config1 = load i64, ptr %config, align 8, !dbg !61, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %max_tasks = load i64, ptr %field, align 8, !dbg !61
  %istr = call i64 @__vela_i64_to_string(i64 %max_tasks), !dbg !61
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %istr), !dbg !61
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !61
  %config3 = load i64, ptr %config, align 8, !dbg !61, !tbaa !5
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !61
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !61
  %enable_preemption = load i64, ptr %field5, align 8, !dbg !61
  %bval = trunc i64 %enable_preemption to i1, !dbg !61
  %bstr = call i64 @__vela_bool_to_string(i1 %bval), !dbg !61
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %bstr), !dbg !61
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !61
  %config8 = load i64, ptr %config, align 8, !dbg !61, !tbaa !5
  %s.ptr9 = inttoptr i64 %config8 to ptr, !dbg !61
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !61
  %time_slice_us = load i64, ptr %field10, align 8, !dbg !61
  %istr11 = call i64 @__vela_i64_to_string(i64 %time_slice_us), !dbg !61
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !61
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !61
  %config14 = load i64, ptr %config, align 8, !dbg !61, !tbaa !5
  %s.ptr15 = inttoptr i64 %config14 to ptr, !dbg !61
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !61
  %stack_size = load i64, ptr %field16, align 8, !dbg !61
  %istr17 = call i64 @__vela_i64_to_string(i64 %stack_size), !dbg !61
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !61
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !61
  ret i64 %concat19, !dbg !61
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_bool_to_string(i64)

define i64 @default_native_config() !dbg !62 {
entry:
  %call = call i64 @new_variant_config(i64 1024, i64 1, i64 10000, i64 65536), !dbg !63
  ret i64 %call, !dbg !63
}

define i64 @default_single_thread_config() !dbg !64 {
entry:
  %call = call i64 @new_variant_config(i64 1024, i64 0, i64 0, i64 65536), !dbg !65
  ret i64 %call, !dbg !65
}

define i64 @default_wasm_config() !dbg !66 {
entry:
  %call = call i64 @new_variant_config(i64 256, i64 0, i64 0, i64 16384), !dbg !67
  ret i64 %call, !dbg !67
}

define i64 @default_bare_metal_config() !dbg !68 {
entry:
  %call = call i64 @new_variant_config(i64 32, i64 0, i64 0, i64 4096), !dbg !69
  ret i64 %call, !dbg !69
}

define i64 @ExecutorVariant.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  %kind = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %kind, !dbg !69
}

define i64 @ExecutorVariant.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %name = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %name, !dbg !69
}

define i64 @ExecutorVariant.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_max_threads(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !69
  %max_threads = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %max_threads, !dbg !69
}

define i64 @ExecutorVariant.__field_set_max_threads(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_requires_heap(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !69
  %requires_heap = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %requires_heap, !dbg !69
}

define i64 @ExecutorVariant.__field_set_requires_heap(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_requires_os(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !69
  %requires_os = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %requires_os, !dbg !69
}

define i64 @ExecutorVariant.__field_set_requires_os(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_supports_timer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !69
  %supports_timer = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %supports_timer, !dbg !69
}

define i64 @ExecutorVariant.__field_set_supports_timer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_supports_io(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !69
  %supports_io = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %supports_io, !dbg !69
}

define i64 @ExecutorVariant.__field_set_supports_io(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_supports_work_stealing(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !69
  %supports_work_stealing = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %supports_work_stealing, !dbg !69
}

define i64 @ExecutorVariant.__field_set_supports_work_stealing(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @ExecutorVariant.__field_get_default_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !69
  %default_config = load i64, ptr %f.ptr, align 8, !dbg !69
  ret i64 %default_config, !dbg !69
}

define i64 @ExecutorVariant.__field_set_default_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !69
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !69
  store i64 %1, ptr %f.ptr, align 8, !dbg !69
  ret i64 0, !dbg !69
}

define i64 @new_executor_variant(i64 %0, i64 %1) !dbg !70 {
entry:
  %kind = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %kind, align 8, !dbg !69
  %name = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %name, align 8, !dbg !69
  %kind1 = load i64, ptr %kind, align 8, !dbg !69, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !69
  store i64 0, ptr %match.res, align 8, !dbg !69
  %tag = and i64 %kind1, 255, !dbg !69
  %match.cmp = icmp eq i64 %tag, 0, !dbg !69
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !69

match.end:                                        ; preds = %match.next48
  %match.val = load i64, ptr %match.res, align 8, !dbg !71
  ret i64 %match.val, !dbg !71

match.arm:                                        ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %kind2 = load i64, ptr %kind, align 8, !dbg !72, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !72
  store i64 %kind2, ptr %field, align 8, !dbg !72
  %name3 = load i64, ptr %name, align 8, !dbg !72, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !72
  store i64 %name3, ptr %field4, align 8, !dbg !72
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !72
  store i64 4, ptr %field5, align 8, !dbg !72
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !72
  store i64 1, ptr %field6, align 8, !dbg !72
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !72
  store i64 1, ptr %field7, align 8, !dbg !72
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !72
  store i64 1, ptr %field8, align 8, !dbg !72
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !72
  store i64 1, ptr %field9, align 8, !dbg !72
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !72
  store i64 1, ptr %field10, align 8, !dbg !72
  %call = call i64 @default_native_config(), !dbg !72
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !72
  store i64 %call, ptr %field11, align 8, !dbg !72
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !72
  ret i64 %struct.i64, !dbg !72

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !72
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !72

match.arm12:                                      ; preds = %match.next
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %kind16 = load i64, ptr %kind, align 8, !dbg !73, !tbaa !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !73
  store i64 %kind16, ptr %field17, align 8, !dbg !73
  %name18 = load i64, ptr %name, align 8, !dbg !73, !tbaa !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !73
  store i64 %name18, ptr %field19, align 8, !dbg !73
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !73
  store i64 0, ptr %field20, align 8, !dbg !73
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !73
  store i64 1, ptr %field21, align 8, !dbg !73
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 4, !dbg !73
  store i64 1, ptr %field22, align 8, !dbg !73
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 5, !dbg !73
  store i64 1, ptr %field23, align 8, !dbg !73
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 6, !dbg !73
  store i64 1, ptr %field24, align 8, !dbg !73
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 7, !dbg !73
  store i64 0, ptr %field25, align 8, !dbg !73
  %call26 = call i64 @default_single_thread_config(), !dbg !73
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 8, !dbg !73
  store i64 %call26, ptr %field27, align 8, !dbg !73
  %struct.i6428 = ptrtoint ptr %struct15 to i64, !dbg !73
  ret i64 %struct.i6428, !dbg !73

match.next14:                                     ; preds = %match.next
  %match.cmp30 = icmp eq i64 %tag, 2, !dbg !73
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !73

match.arm29:                                      ; preds = %match.next14
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %kind33 = load i64, ptr %kind, align 8, !dbg !74, !tbaa !5
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !74
  store i64 %kind33, ptr %field34, align 8, !dbg !74
  %name35 = load i64, ptr %name, align 8, !dbg !74, !tbaa !5
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !74
  store i64 %name35, ptr %field36, align 8, !dbg !74
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !74
  store i64 0, ptr %field37, align 8, !dbg !74
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !74
  store i64 1, ptr %field38, align 8, !dbg !74
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 4, !dbg !74
  store i64 0, ptr %field39, align 8, !dbg !74
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 5, !dbg !74
  store i64 1, ptr %field40, align 8, !dbg !74
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 6, !dbg !74
  store i64 1, ptr %field41, align 8, !dbg !74
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 7, !dbg !74
  store i64 0, ptr %field42, align 8, !dbg !74
  %call43 = call i64 @default_wasm_config(), !dbg !74
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 8, !dbg !74
  store i64 %call43, ptr %field44, align 8, !dbg !74
  %struct.i6445 = ptrtoint ptr %struct32 to i64, !dbg !74
  ret i64 %struct.i6445, !dbg !74

match.next31:                                     ; preds = %match.next14
  %match.cmp47 = icmp eq i64 %tag, 3, !dbg !74
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !74

match.arm46:                                      ; preds = %match.next31
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %kind50 = load i64, ptr %kind, align 8, !dbg !75, !tbaa !5
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !75
  store i64 %kind50, ptr %field51, align 8, !dbg !75
  %name52 = load i64, ptr %name, align 8, !dbg !75, !tbaa !5
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !75
  store i64 %name52, ptr %field53, align 8, !dbg !75
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !75
  store i64 0, ptr %field54, align 8, !dbg !75
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !75
  store i64 0, ptr %field55, align 8, !dbg !75
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 4, !dbg !75
  store i64 0, ptr %field56, align 8, !dbg !75
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 5, !dbg !75
  store i64 1, ptr %field57, align 8, !dbg !75
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 6, !dbg !75
  store i64 0, ptr %field58, align 8, !dbg !75
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 7, !dbg !75
  store i64 0, ptr %field59, align 8, !dbg !75
  %call60 = call i64 @default_bare_metal_config(), !dbg !75
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 8, !dbg !75
  store i64 %call60, ptr %field61, align 8, !dbg !75
  %struct.i6462 = ptrtoint ptr %struct49 to i64, !dbg !75
  ret i64 %struct.i6462, !dbg !75

match.next48:                                     ; preds = %match.next31
  %match.cmp64 = icmp eq i64 %tag, 4, !dbg !75
  br i1 %match.cmp64, label %match.arm63, label %match.end, !dbg !75

match.arm63:                                      ; preds = %match.next48
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %kind66 = load i64, ptr %kind, align 8, !dbg !71, !tbaa !5
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !71
  store i64 %kind66, ptr %field67, align 8, !dbg !71
  %name68 = load i64, ptr %name, align 8, !dbg !71, !tbaa !5
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !71
  store i64 %name68, ptr %field69, align 8, !dbg !71
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !71
  store i64 0, ptr %field70, align 8, !dbg !71
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !71
  store i64 0, ptr %field71, align 8, !dbg !71
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 4, !dbg !71
  store i64 0, ptr %field72, align 8, !dbg !71
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 5, !dbg !71
  store i64 1, ptr %field73, align 8, !dbg !71
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 6, !dbg !71
  store i64 0, ptr %field74, align 8, !dbg !71
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 7, !dbg !71
  store i64 0, ptr %field75, align 8, !dbg !71
  %call76 = call i64 @default_bare_metal_config(), !dbg !71
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 8, !dbg !71
  store i64 %call76, ptr %field77, align 8, !dbg !71
  %struct.i6478 = ptrtoint ptr %struct65 to i64, !dbg !71
  ret i64 %struct.i6478, !dbg !71
}

define i64 @variant_has_capability(i64 %0, i64 %1) !dbg !76 {
entry:
  %variant = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %variant, align 8, !dbg !71
  %cap = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %cap, align 8, !dbg !71
  %cap1 = load i64, ptr %cap, align 8, !dbg !71, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %cap1, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 0, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; preds = %match.next11
  %match.val = load i64, ptr %match.res, align 8, !dbg !77
  ret i64 %match.val, !dbg !77

match.arm:                                        ; preds = %entry
  %variant2 = load i64, ptr %variant, align 8, !dbg !71, !tbaa !5
  %s.ptr = inttoptr i64 %variant2 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  %max_threads = load i64, ptr %field, align 8, !dbg !71
  %gt = icmp sgt i64 %max_threads, 0, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %cond = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !78
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !78

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !79

else:                                             ; preds = %match.arm
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  ret i64 0, !dbg !78

match.arm3:                                       ; preds = %match.next
  %variant6 = load i64, ptr %variant, align 8, !dbg !80, !tbaa !5
  %s.ptr7 = inttoptr i64 %variant6 to ptr, !dbg !80
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !80
  %supports_timer = load i64, ptr %field8, align 8, !dbg !80
  ret i64 %supports_timer, !dbg !80

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !80
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !80

match.arm9:                                       ; preds = %match.next5
  %variant12 = load i64, ptr %variant, align 8, !dbg !81, !tbaa !5
  %s.ptr13 = inttoptr i64 %variant12 to ptr, !dbg !81
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !81
  %supports_io = load i64, ptr %field14, align 8, !dbg !81
  ret i64 %supports_io, !dbg !81

match.next11:                                     ; preds = %match.next5
  %match.cmp16 = icmp eq i64 %tag, 3, !dbg !81
  br i1 %match.cmp16, label %match.arm15, label %match.end, !dbg !81

match.arm15:                                      ; preds = %match.next11
  %variant17 = load i64, ptr %variant, align 8, !dbg !77, !tbaa !5
  %s.ptr18 = inttoptr i64 %variant17 to ptr, !dbg !77
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 7, !dbg !77
  %supports_work_stealing = load i64, ptr %field19, align 8, !dbg !77
  ret i64 %supports_work_stealing, !dbg !77
}

define i64 @variant_summary(i64 %0) !dbg !82 {
entry:
  %variant = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %variant, align 8, !dbg !77
  %variant1 = load i64, ptr %variant, align 8, !dbg !85, !tbaa !5
  %s.ptr = inttoptr i64 %variant1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !85
  %kind = load i64, ptr %field, align 8, !dbg !85
  %call = call i64 @executor_kind_name(i64 %kind), !dbg !85
  %kind_str = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %kind_str, align 8, !dbg !85
    #dbg_declare(ptr %kind_str, !84, !DIExpression(), !86)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call), !dbg !87
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !87
  %variant3 = load i64, ptr %variant, align 8, !dbg !87, !tbaa !5
  %s.ptr4 = inttoptr i64 %variant3 to ptr, !dbg !87
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !87
  %name = load i64, ptr %field5, align 8, !dbg !87
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %name), !dbg !87
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !87
  %variant8 = load i64, ptr %variant, align 8, !dbg !87, !tbaa !5
  %s.ptr9 = inttoptr i64 %variant8 to ptr, !dbg !87
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !87
  %max_threads = load i64, ptr %field10, align 8, !dbg !87
  %istr = call i64 @__vela_i64_to_string(i64 %max_threads), !dbg !87
  %concat11 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr), !dbg !87
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !87
  %variant13 = load i64, ptr %variant, align 8, !dbg !87, !tbaa !5
  %s.ptr14 = inttoptr i64 %variant13 to ptr, !dbg !87
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !87
  %requires_heap = load i64, ptr %field15, align 8, !dbg !87
  %bval = trunc i64 %requires_heap to i1, !dbg !87
  %bstr = call i64 @__vela_bool_to_string(i1 %bval), !dbg !87
  %concat16 = call i64 @__vela_string_concat(i64 %concat12, i64 %bstr), !dbg !87
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !87
  %variant18 = load i64, ptr %variant, align 8, !dbg !87, !tbaa !5
  %s.ptr19 = inttoptr i64 %variant18 to ptr, !dbg !87
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !87
  %requires_os = load i64, ptr %field20, align 8, !dbg !87
  %bval21 = trunc i64 %requires_os to i1, !dbg !87
  %bstr22 = call i64 @__vela_bool_to_string(i1 %bval21), !dbg !87
  %concat23 = call i64 @__vela_string_concat(i64 %concat17, i64 %bstr22), !dbg !87
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !87
  ret i64 %concat24, !dbg !87
}

define i64 @ExecutorRegistry.__field_get_variants(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !87
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %variants = load i64, ptr %f.ptr, align 8, !dbg !87
  ret i64 %variants, !dbg !87
}

define i64 @ExecutorRegistry.__field_set_variants(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !87
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  store i64 %1, ptr %f.ptr, align 8, !dbg !87
  ret i64 0, !dbg !87
}

define i64 @ExecutorRegistry.__field_get_default_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !87
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %default_kind = load i64, ptr %f.ptr, align 8, !dbg !87
  ret i64 %default_kind, !dbg !87
}

define i64 @ExecutorRegistry.__field_set_default_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !87
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  store i64 %1, ptr %f.ptr, align 8, !dbg !87
  ret i64 0, !dbg !87
}

define i64 @ExecutorRegistry.__field_get_is_initialized(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !87
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !87
  %is_initialized = load i64, ptr %f.ptr, align 8, !dbg !87
  ret i64 %is_initialized, !dbg !87
}

define i64 @ExecutorRegistry.__field_set_is_initialized(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !87
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !87
  store i64 %1, ptr %f.ptr, align 8, !dbg !87
  ret i64 0, !dbg !87
}

define i64 @new_executor_registry() !dbg !88 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %call = call i64 @List.new(), !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !89
  store i64 %call, ptr %field, align 8, !dbg !89
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !89
  store i64 0, ptr %field1, align 8, !dbg !89
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !89
  store i64 1, ptr %field2, align 8, !dbg !89
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !89
  ret i64 %struct.i64, !dbg !89
}

declare i64 @List.new()

define i64 @registry_register(i64 %0, i64 %1) !dbg !90 {
entry:
  %reg = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %reg, align 8, !dbg !89
  %variant = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %variant, align 8, !dbg !89
  %reg1 = load i64, ptr %reg, align 8, !dbg !93, !tbaa !5
  %variant2 = load i64, ptr %variant, align 8, !dbg !93, !tbaa !5
  %s.ptr = inttoptr i64 %variant2 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !93
  %kind = load i64, ptr %field, align 8, !dbg !93
  %call = call i64 @registry_find_by_kind(i64 %reg1, i64 %kind), !dbg !93
  %idx = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %idx, align 8, !dbg !93
    #dbg_declare(ptr %idx, !92, !DIExpression(), !94)
  %ge = icmp sge i64 %call, 0, !dbg !93
  %ge.i64 = zext i1 %ge to i64, !dbg !93
  %cond = trunc i64 %ge.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i64 0, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %reg3 = load i64, ptr %reg, align 8, !dbg !95, !tbaa !5
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !95
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !95
  %variants = load i64, ptr %field5, align 8, !dbg !95
  %variant6 = load i64, ptr %variant, align 8, !dbg !95, !tbaa !5
  %call7 = call i64 @List.push(i64 %variants, i64 %variant6), !dbg !95
  ret i64 1, !dbg !96
}

define i64 @registry_find_by_kind(i64 %0, i64 %1) !dbg !97 {
entry:
  %reg = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %reg, align 8, !dbg !96
  %kind = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %kind, align 8, !dbg !96
  %reg1 = load i64, ptr %reg, align 8, !dbg !102, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !102
  %variants = load i64, ptr %field, align 8, !dbg !102
  %call = call i64 @List.len(i64 %variants), !dbg !102
  %len = alloca i64, align 8, !dbg !102
  store i64 %call, ptr %len, align 8, !dbg !102
    #dbg_declare(ptr %len, !99, !DIExpression(), !103)
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104, !tbaa !5
    #dbg_declare(ptr %i, !100, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !106, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !107, !tbaa !5
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !107
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !107
  %variants6 = load i64, ptr %field5, align 8, !dbg !107
  %i7 = load i64, ptr %i, align 8, !dbg !107, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %variants6, i64 %i7), !dbg !107
  %v = alloca i64, align 8, !dbg !107
  store i64 %tget, ptr %v, align 8, !dbg !107
    #dbg_declare(ptr %v, !101, !DIExpression(), !108)
  %fget = call i64 @ExecutorVariant.__field_get_kind(i64 %tget), !dbg !107
  %kind8 = load i64, ptr %kind, align 8, !dbg !107, !tbaa !5
  %call9 = call i64 @executor_kind_eq(i64 %fget, i64 %kind8), !dbg !107
  %cond10 = trunc i64 %call9 to i1, !dbg !107
  br i1 %cond10, label %then, label %else, !dbg !107

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !109

then:                                             ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !110, !tbaa !5
  ret i64 %i11, !dbg !110

else:                                             ; preds = %while.body
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !111, !tbaa !5
  %add = add i64 %i12, 1, !dbg !111
  store i64 %add, ptr %i, align 8, !dbg !111, !tbaa !5
  br label %while.cond, !dbg !111
}

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @registry_get_default(i64 %0) !dbg !112 {
entry:
  %reg = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %reg, align 8, !dbg !109
  %reg1 = load i64, ptr %reg, align 8, !dbg !113, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !113
  %default_kind = load i64, ptr %field, align 8, !dbg !113
  ret i64 %default_kind, !dbg !113
}

define i64 @registry_set_default(i64 %0, i64 %1) !dbg !114 {
entry:
  %reg = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %reg, align 8, !dbg !113
  %kind = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %kind, align 8, !dbg !113
  %reg1 = load i64, ptr %reg, align 8, !dbg !117, !tbaa !5
  %kind2 = load i64, ptr %kind, align 8, !dbg !117, !tbaa !5
  %call = call i64 @registry_find_by_kind(i64 %reg1, i64 %kind2), !dbg !117
  %idx = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %idx, align 8, !dbg !117
    #dbg_declare(ptr %idx, !116, !DIExpression(), !118)
  %lt = icmp slt i64 %call, 0, !dbg !117
  %lt.i64 = zext i1 %lt to i64, !dbg !117
  %cond = trunc i64 %lt.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i64 0, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %kind3 = load i64, ptr %kind, align 8, !dbg !120, !tbaa !5
  %reg4 = load i64, ptr %reg, align 8, !dbg !120, !tbaa !5
  %s.ptr = inttoptr i64 %reg4 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !120
  store i64 %kind3, ptr %field, align 8, !dbg !120
  ret i64 1, !dbg !121
}

define i64 @registry_select_for_platform(i64 %0, i64 %1) !dbg !122 {
entry:
  %reg = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %reg, align 8, !dbg !121
  %target = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %target, align 8, !dbg !121
  %target1 = load i64, ptr %target, align 8, !dbg !121, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !121
  store i64 0, ptr %match.res, align 8, !dbg !121
  %tag = and i64 %target1, 255, !dbg !121
  %match.cmp = icmp eq i64 %tag, 0, !dbg !121
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !121

match.end:                                        ; preds = %match.next30
  %match.val = load i64, ptr %match.res, align 8, !dbg !123
  ret i64 %match.val, !dbg !123

match.arm:                                        ; preds = %entry
  %reg2 = load i64, ptr %reg, align 8, !dbg !124, !tbaa !5
  %call = call i64 @registry_select_native(i64 %reg2), !dbg !124
  ret i64 %call, !dbg !124

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !124
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !124

match.arm3:                                       ; preds = %match.next
  %reg6 = load i64, ptr %reg, align 8, !dbg !125, !tbaa !5
  %call7 = call i64 @registry_select_native(i64 %reg6), !dbg !125
  ret i64 %call7, !dbg !125

match.next5:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !125
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !125

match.arm8:                                       ; preds = %match.next5
  %reg11 = load i64, ptr %reg, align 8, !dbg !126, !tbaa !5
  %call12 = call i64 @registry_select_native(i64 %reg11), !dbg !126
  ret i64 %call12, !dbg !126

match.next10:                                     ; preds = %match.next5
  %match.cmp14 = icmp eq i64 %tag, 3, !dbg !126
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !126

match.arm13:                                      ; preds = %match.next10
  %reg16 = load i64, ptr %reg, align 8, !dbg !127, !tbaa !5
  %call17 = call i64 @registry_select_native(i64 %reg16), !dbg !127
  ret i64 %call17, !dbg !127

match.next15:                                     ; preds = %match.next10
  %match.cmp19 = icmp eq i64 %tag, 4, !dbg !127
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !127

match.arm18:                                      ; preds = %match.next15
  %reg21 = load i64, ptr %reg, align 8, !dbg !128, !tbaa !5
  %call22 = call i64 @registry_select_wasm(i64 %reg21), !dbg !128
  ret i64 %call22, !dbg !128

match.next20:                                     ; preds = %match.next15
  %match.cmp24 = icmp eq i64 %tag, 5, !dbg !128
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !128

match.arm23:                                      ; preds = %match.next20
  %reg26 = load i64, ptr %reg, align 8, !dbg !129, !tbaa !5
  %call27 = call i64 @registry_select_wasm(i64 %reg26), !dbg !129
  ret i64 %call27, !dbg !129

match.next25:                                     ; preds = %match.next20
  %match.cmp29 = icmp eq i64 %tag, 6, !dbg !129
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !129

match.arm28:                                      ; preds = %match.next25
  %reg31 = load i64, ptr %reg, align 8, !dbg !130, !tbaa !5
  %call32 = call i64 @registry_select_bare_metal(i64 %reg31), !dbg !130
  ret i64 %call32, !dbg !130

match.next30:                                     ; preds = %match.next25
  %match.cmp34 = icmp eq i64 %tag, 7, !dbg !130
  br i1 %match.cmp34, label %match.arm33, label %match.end, !dbg !130

match.arm33:                                      ; preds = %match.next30
  %reg35 = load i64, ptr %reg, align 8, !dbg !123, !tbaa !5
  %call36 = call i64 @registry_select_bare_metal(i64 %reg35), !dbg !123
  ret i64 %call36, !dbg !123
}

define internal i64 @registry_select_native(i64 %0) !dbg !131 {
entry:
  %reg = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %reg, align 8, !dbg !123
  %reg1 = load i64, ptr %reg, align 8, !dbg !135, !tbaa !5
  %call = call i64 @registry_find_by_kind(i64 %reg1, i64 0), !dbg !135
  %mt_idx = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %mt_idx, align 8, !dbg !135
    #dbg_declare(ptr %mt_idx, !133, !DIExpression(), !136)
  %ge = icmp sge i64 %call, 0, !dbg !135
  %ge.i64 = zext i1 %ge to i64, !dbg !135
  %cond = trunc i64 %ge.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %entry
  ret i64 0, !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !138, !tbaa !5
  %call3 = call i64 @registry_find_by_kind(i64 %reg2, i64 1), !dbg !138
  %st_idx = alloca i64, align 8, !dbg !138
  store i64 %call3, ptr %st_idx, align 8, !dbg !138
    #dbg_declare(ptr %st_idx, !134, !DIExpression(), !139)
  %ge4 = icmp sge i64 %call3, 0, !dbg !138
  %ge.i645 = zext i1 %ge4 to i64, !dbg !138
  %cond6 = trunc i64 %ge.i645 to i1, !dbg !138
  br i1 %cond6, label %then7, label %else8, !dbg !138

then7:                                            ; preds = %merge
  ret i64 1, !dbg !140

else8:                                            ; preds = %merge
  br label %merge9, !dbg !140

merge9:                                           ; preds = %else8
  %reg10 = load i64, ptr %reg, align 8, !dbg !141, !tbaa !5
  %s.ptr = inttoptr i64 %reg10 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
  %default_kind = load i64, ptr %field, align 8, !dbg !141
  ret i64 %default_kind, !dbg !141
}

define internal i64 @registry_select_wasm(i64 %0) !dbg !142 {
entry:
  %reg = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %reg, align 8, !dbg !141
  %reg1 = load i64, ptr %reg, align 8, !dbg !145, !tbaa !5
  %call = call i64 @registry_find_by_kind(i64 %reg1, i64 2), !dbg !145
  %wasm_idx = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %wasm_idx, align 8, !dbg !145
    #dbg_declare(ptr %wasm_idx, !144, !DIExpression(), !146)
  %ge = icmp sge i64 %call, 0, !dbg !145
  %ge.i64 = zext i1 %ge to i64, !dbg !145
  %cond = trunc i64 %ge.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  ret i64 2, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !148, !tbaa !5
  %s.ptr = inttoptr i64 %reg2 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !148
  %default_kind = load i64, ptr %field, align 8, !dbg !148
  ret i64 %default_kind, !dbg !148
}

define internal i64 @registry_select_bare_metal(i64 %0) !dbg !149 {
entry:
  %reg = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %reg, align 8, !dbg !148
  %reg1 = load i64, ptr %reg, align 8, !dbg !153, !tbaa !5
  %call = call i64 @registry_find_by_kind(i64 %reg1, i64 3), !dbg !153
  %int_idx = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %int_idx, align 8, !dbg !153
    #dbg_declare(ptr %int_idx, !151, !DIExpression(), !154)
  %ge = icmp sge i64 %call, 0, !dbg !153
  %ge.i64 = zext i1 %ge to i64, !dbg !153
  %cond = trunc i64 %ge.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret i64 3, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !156, !tbaa !5
  %call3 = call i64 @registry_find_by_kind(i64 %reg2, i64 4), !dbg !156
  %poll_idx = alloca i64, align 8, !dbg !156
  store i64 %call3, ptr %poll_idx, align 8, !dbg !156
    #dbg_declare(ptr %poll_idx, !152, !DIExpression(), !157)
  %ge4 = icmp sge i64 %call3, 0, !dbg !156
  %ge.i645 = zext i1 %ge4 to i64, !dbg !156
  %cond6 = trunc i64 %ge.i645 to i1, !dbg !156
  br i1 %cond6, label %then7, label %else8, !dbg !156

then7:                                            ; preds = %merge
  ret i64 4, !dbg !158

else8:                                            ; preds = %merge
  br label %merge9, !dbg !158

merge9:                                           ; preds = %else8
  %reg10 = load i64, ptr %reg, align 8, !dbg !159, !tbaa !5
  %s.ptr = inttoptr i64 %reg10 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !159
  %default_kind = load i64, ptr %field, align 8, !dbg !159
  ret i64 %default_kind, !dbg !159
}

define i64 @registry_variant_count(i64 %0) !dbg !160 {
entry:
  %reg = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %reg, align 8, !dbg !159
  %reg1 = load i64, ptr %reg, align 8, !dbg !165, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !165
  %variants = load i64, ptr %field, align 8, !dbg !165
  %call = call i64 @List.len(i64 %variants), !dbg !165
  %len = alloca i64, align 8, !dbg !165
  store i64 %call, ptr %len, align 8, !dbg !165
    #dbg_declare(ptr %len, !162, !DIExpression(), !166)
  %result = alloca i64, align 8, !dbg !167
  store i64 0, ptr %result, align 8, !dbg !167, !tbaa !5
    #dbg_declare(ptr %result, !163, !DIExpression(), !168)
  %i = alloca i64, align 8, !dbg !169
  store i64 0, ptr %i, align 8, !dbg !169, !tbaa !5
    #dbg_declare(ptr %i, !164, !DIExpression(), !170)
  br label %while.cond, !dbg !171

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !171, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !171
  %lt.i64 = zext i1 %lt to i64, !dbg !171
  %cond = trunc i64 %lt.i64 to i1, !dbg !171
  br i1 %cond, label %while.body, label %while.end, !dbg !171

while.body:                                       ; preds = %while.cond
  %result3 = load i64, ptr %result, align 8, !dbg !172, !tbaa !5
  %add = add i64 %result3, 1, !dbg !172
  store i64 %add, ptr %result, align 8, !dbg !172, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %add5 = add i64 %i4, 1, !dbg !173
  store i64 %add5, ptr %i, align 8, !dbg !173, !tbaa !5
  br label %while.cond, !dbg !173

while.end:                                        ; preds = %while.cond
  %result6 = load i64, ptr %result, align 8, !dbg !174, !tbaa !5
  ret i64 %result6, !dbg !174
}

define i64 @registry_summary(i64 %0) !dbg !175 {
entry:
  %reg = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %reg, align 8, !dbg !174
  %reg1 = load i64, ptr %reg, align 8, !dbg !179, !tbaa !5
  %call = call i64 @registry_variant_count(i64 %reg1), !dbg !179
  %count = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %count, align 8, !dbg !179
    #dbg_declare(ptr %count, !177, !DIExpression(), !180)
  %reg2 = load i64, ptr %reg, align 8, !dbg !181, !tbaa !5
  %s.ptr = inttoptr i64 %reg2 to ptr, !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !181
  %default_kind = load i64, ptr %field, align 8, !dbg !181
  %call3 = call i64 @executor_kind_name(i64 %default_kind), !dbg !181
  %default_name = alloca i64, align 8, !dbg !181
  store i64 %call3, ptr %default_name, align 8, !dbg !181
    #dbg_declare(ptr %default_name, !178, !DIExpression(), !182)
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !183
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %istr), !dbg !183
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !183
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 %call3), !dbg !183
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !183
  %reg7 = load i64, ptr %reg, align 8, !dbg !183, !tbaa !5
  %s.ptr8 = inttoptr i64 %reg7 to ptr, !dbg !183
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !183
  %is_initialized = load i64, ptr %field9, align 8, !dbg !183
  %bval = trunc i64 %is_initialized to i1, !dbg !183
  %bstr = call i64 @__vela_bool_to_string(i1 %bval), !dbg !183
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %bstr), !dbg !183
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !183
  ret i64 %concat11, !dbg !183
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/executor_variants.vl", directory: ".")
!2 = distinct !DISubprogram(name: "executor_kind_name", linkageName: "executor_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 80, column: 45, scope: !2)
!10 = !DILocation(line: 76, column: 45, scope: !2)
!11 = !DILocation(line: 77, column: 46, scope: !2)
!12 = !DILocation(line: 78, column: 41, scope: !2)
!13 = !DILocation(line: 79, column: 46, scope: !2)
!14 = distinct !DISubprogram(name: "executor_kind_eq", linkageName: "executor_kind_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !18}
!16 = !DILocalVariable(name: "a_name", scope: !14, file: !1, line: 86, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "b_name", scope: !14, file: !1, line: 87, type: !17)
!19 = !DILocation(line: 86, column: 5, scope: !14)
!20 = !DILocation(line: 86, scope: !14)
!21 = !DILocation(line: 87, column: 5, scope: !14)
!22 = !DILocation(line: 87, scope: !14)
!23 = !DILocation(line: 88, column: 5, scope: !14)
!24 = distinct !DISubprogram(name: "capability_name", linkageName: "capability_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 110, column: 46, scope: !24)
!26 = !DILocation(line: 107, column: 43, scope: !24)
!27 = !DILocation(line: 108, column: 39, scope: !24)
!28 = !DILocation(line: 109, column: 36, scope: !24)
!29 = distinct !DISubprogram(name: "executor_capability_name", linkageName: "executor_capability_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 116, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "platform_target_name", linkageName: "platform_target_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 146, column: 44, scope: !31)
!33 = !DILocation(line: 139, column: 40, scope: !31)
!34 = !DILocation(line: 140, column: 40, scope: !31)
!35 = !DILocation(line: 141, column: 40, scope: !31)
!36 = !DILocation(line: 142, column: 40, scope: !31)
!37 = !DILocation(line: 143, column: 41, scope: !31)
!38 = !DILocation(line: 144, column: 38, scope: !31)
!39 = !DILocation(line: 145, column: 42, scope: !31)
!40 = distinct !DISubprogram(name: "platform_requires_os", linkageName: "platform_requires_os", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 160, column: 44, scope: !40)
!42 = !DILocation(line: 153, column: 40, scope: !40)
!43 = !DILocation(line: 154, column: 40, scope: !40)
!44 = !DILocation(line: 155, column: 40, scope: !40)
!45 = !DILocation(line: 156, column: 40, scope: !40)
!46 = !DILocation(line: 157, column: 41, scope: !40)
!47 = !DILocation(line: 158, column: 38, scope: !40)
!48 = !DILocation(line: 159, column: 42, scope: !40)
!49 = distinct !DISubprogram(name: "platform_supports_threads", linkageName: "platform_supports_threads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 174, column: 44, scope: !49)
!51 = !DILocation(line: 167, column: 40, scope: !49)
!52 = !DILocation(line: 168, column: 40, scope: !49)
!53 = !DILocation(line: 169, column: 40, scope: !49)
!54 = !DILocation(line: 170, column: 40, scope: !49)
!55 = !DILocation(line: 171, column: 41, scope: !49)
!56 = !DILocation(line: 172, column: 38, scope: !49)
!57 = !DILocation(line: 173, column: 42, scope: !49)
!58 = distinct !DISubprogram(name: "new_variant_config", linkageName: "new_variant_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 194, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "variant_config_summary", linkageName: "variant_config_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 204, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "default_native_config", linkageName: "default_native_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 213, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "default_single_thread_config", linkageName: "default_single_thread_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 218, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "default_wasm_config", linkageName: "default_wasm_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 223, column: 5, scope: !66)
!68 = distinct !DISubprogram(name: "default_bare_metal_config", linkageName: "default_bare_metal_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 228, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "new_executor_variant", linkageName: "new_executor_variant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 306, column: 13, scope: !70)
!72 = !DILocation(line: 254, column: 13, scope: !70)
!73 = !DILocation(line: 267, column: 13, scope: !70)
!74 = !DILocation(line: 280, column: 13, scope: !70)
!75 = !DILocation(line: 293, column: 13, scope: !70)
!76 = distinct !DISubprogram(name: "variant_has_capability", linkageName: "variant_has_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 332, column: 46, scope: !76)
!78 = !DILocation(line: 328, column: 13, scope: !76)
!79 = !DILocation(line: 326, column: 17, scope: !76)
!80 = !DILocation(line: 330, column: 39, scope: !76)
!81 = !DILocation(line: 331, column: 36, scope: !76)
!82 = distinct !DISubprogram(name: "variant_summary", linkageName: "variant_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "kind_str", scope: !82, file: !1, line: 338, type: !17)
!85 = !DILocation(line: 338, column: 5, scope: !82)
!86 = !DILocation(line: 338, scope: !82)
!87 = !DILocation(line: 339, column: 5, scope: !82)
!88 = distinct !DISubprogram(name: "new_executor_registry", linkageName: "new_executor_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 357, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "registry_register", linkageName: "registry_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92}
!92 = !DILocalVariable(name: "idx", scope: !90, file: !1, line: 367, type: !17)
!93 = !DILocation(line: 367, column: 5, scope: !90)
!94 = !DILocation(line: 367, scope: !90)
!95 = !DILocation(line: 369, column: 9, scope: !90)
!96 = !DILocation(line: 372, column: 5, scope: !90)
!97 = distinct !DISubprogram(name: "registry_find_by_kind", linkageName: "registry_find_by_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101}
!99 = !DILocalVariable(name: "len", scope: !97, file: !1, line: 378, type: !17)
!100 = !DILocalVariable(name: "i", scope: !97, file: !1, line: 379, type: !17)
!101 = !DILocalVariable(name: "v", scope: !97, file: !1, line: 381, type: !17)
!102 = !DILocation(line: 378, column: 5, scope: !97)
!103 = !DILocation(line: 378, scope: !97)
!104 = !DILocation(line: 379, column: 5, scope: !97)
!105 = !DILocation(line: 379, scope: !97)
!106 = !DILocation(line: 380, column: 5, scope: !97)
!107 = !DILocation(line: 381, column: 9, scope: !97)
!108 = !DILocation(line: 381, scope: !97)
!109 = !DILocation(line: 387, column: 5, scope: !97)
!110 = !DILocation(line: 383, column: 13, scope: !97)
!111 = !DILocation(line: 385, column: 11, scope: !97)
!112 = distinct !DISubprogram(name: "registry_get_default", linkageName: "registry_get_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 392, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "registry_set_default", linkageName: "registry_set_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "idx", scope: !114, file: !1, line: 398, type: !17)
!117 = !DILocation(line: 398, column: 5, scope: !114)
!118 = !DILocation(line: 398, scope: !114)
!119 = !DILocation(line: 400, column: 9, scope: !114)
!120 = !DILocation(line: 402, column: 22, scope: !114)
!121 = !DILocation(line: 403, column: 5, scope: !114)
!122 = distinct !DISubprogram(name: "registry_select_for_platform", linkageName: "registry_select_for_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 432, column: 13, scope: !122)
!124 = !DILocation(line: 411, column: 13, scope: !122)
!125 = !DILocation(line: 414, column: 13, scope: !122)
!126 = !DILocation(line: 417, column: 13, scope: !122)
!127 = !DILocation(line: 420, column: 13, scope: !122)
!128 = !DILocation(line: 423, column: 13, scope: !122)
!129 = !DILocation(line: 426, column: 13, scope: !122)
!130 = !DILocation(line: 429, column: 13, scope: !122)
!131 = distinct !DISubprogram(name: "registry_select_native", linkageName: "registry_select_native", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134}
!133 = !DILocalVariable(name: "mt_idx", scope: !131, file: !1, line: 440, type: !17)
!134 = !DILocalVariable(name: "st_idx", scope: !131, file: !1, line: 444, type: !17)
!135 = !DILocation(line: 440, column: 5, scope: !131)
!136 = !DILocation(line: 440, scope: !131)
!137 = !DILocation(line: 442, column: 9, scope: !131)
!138 = !DILocation(line: 444, column: 5, scope: !131)
!139 = !DILocation(line: 444, scope: !131)
!140 = !DILocation(line: 446, column: 9, scope: !131)
!141 = !DILocation(line: 448, column: 5, scope: !131)
!142 = distinct !DISubprogram(name: "registry_select_wasm", linkageName: "registry_select_wasm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144}
!144 = !DILocalVariable(name: "wasm_idx", scope: !142, file: !1, line: 454, type: !17)
!145 = !DILocation(line: 454, column: 5, scope: !142)
!146 = !DILocation(line: 454, scope: !142)
!147 = !DILocation(line: 456, column: 9, scope: !142)
!148 = !DILocation(line: 458, column: 5, scope: !142)
!149 = distinct !DISubprogram(name: "registry_select_bare_metal", linkageName: "registry_select_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152}
!151 = !DILocalVariable(name: "int_idx", scope: !149, file: !1, line: 464, type: !17)
!152 = !DILocalVariable(name: "poll_idx", scope: !149, file: !1, line: 468, type: !17)
!153 = !DILocation(line: 464, column: 5, scope: !149)
!154 = !DILocation(line: 464, scope: !149)
!155 = !DILocation(line: 466, column: 9, scope: !149)
!156 = !DILocation(line: 468, column: 5, scope: !149)
!157 = !DILocation(line: 468, scope: !149)
!158 = !DILocation(line: 470, column: 9, scope: !149)
!159 = !DILocation(line: 472, column: 5, scope: !149)
!160 = distinct !DISubprogram(name: "registry_variant_count", linkageName: "registry_variant_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164}
!162 = !DILocalVariable(name: "len", scope: !160, file: !1, line: 477, type: !17)
!163 = !DILocalVariable(name: "result", scope: !160, file: !1, line: 478, type: !17)
!164 = !DILocalVariable(name: "i", scope: !160, file: !1, line: 479, type: !17)
!165 = !DILocation(line: 477, column: 5, scope: !160)
!166 = !DILocation(line: 477, scope: !160)
!167 = !DILocation(line: 478, column: 5, scope: !160)
!168 = !DILocation(line: 478, scope: !160)
!169 = !DILocation(line: 479, column: 5, scope: !160)
!170 = !DILocation(line: 479, scope: !160)
!171 = !DILocation(line: 480, column: 5, scope: !160)
!172 = !DILocation(line: 481, column: 16, scope: !160)
!173 = !DILocation(line: 482, column: 11, scope: !160)
!174 = !DILocation(line: 484, column: 5, scope: !160)
!175 = distinct !DISubprogram(name: "registry_summary", linkageName: "registry_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "count", scope: !175, file: !1, line: 489, type: !17)
!178 = !DILocalVariable(name: "default_name", scope: !175, file: !1, line: 490, type: !17)
!179 = !DILocation(line: 489, column: 5, scope: !175)
!180 = !DILocation(line: 489, scope: !175)
!181 = !DILocation(line: 490, column: 5, scope: !175)
!182 = !DILocation(line: 490, scope: !175)
!183 = !DILocation(line: 491, column: 5, scope: !175)

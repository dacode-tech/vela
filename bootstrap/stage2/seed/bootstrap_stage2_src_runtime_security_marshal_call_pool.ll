; ModuleID = 'bootstrap/stage2/src/runtime/security/marshal_call_pool.vl'
source_filename = "bootstrap/stage2/src/runtime/security/marshal_call_pool.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@PFM_ERR_NO_WORKER = constant i64 7
@PFM_ERR_BAD_MODULE_ID = constant i64 12
@__PFM_MAX_SLOTS = constant i64 8
@__PFM_SLOT_0 = global i64 0
@__PFM_SLOT_1 = global i64 0
@__PFM_SLOT_2 = global i64 0
@__PFM_SLOT_3 = global i64 0
@__PFM_SLOT_4 = global i64 0
@__PFM_SLOT_5 = global i64 0
@__PFM_SLOT_6 = global i64 0
@__PFM_SLOT_7 = global i64 0
@__PFM_SLOT_USED = global i64 0
@__PFM_MIDS = global i64 0
@__PFM_INITIALIZED = global i64 0
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.9 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.10 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.11 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.12 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.13 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.14 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.15 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"isolated_module\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"__SELF__\00" }>

define internal void @__pfm_ensure_init() !dbg !2 {
entry:
  %__PFM_INITIALIZED = load i64, ptr @__PFM_INITIALIZED, align 8
  %ne = icmp ne i64 %__PFM_INITIALIZED, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret void, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else
  %call = call i64 @worker_config_default(), !dbg !9
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call), !dbg !9
  store i64 %call1, ptr @__PFM_SLOT_0, align 8, !dbg !9
  %call2 = call i64 @worker_config_default(), !dbg !10
  %call3 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call2), !dbg !10
  store i64 %call3, ptr @__PFM_SLOT_1, align 8, !dbg !10
  %call4 = call i64 @worker_config_default(), !dbg !11
  %call5 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call4), !dbg !11
  store i64 %call5, ptr @__PFM_SLOT_2, align 8, !dbg !11
  %call6 = call i64 @worker_config_default(), !dbg !12
  %call7 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call6), !dbg !12
  store i64 %call7, ptr @__PFM_SLOT_3, align 8, !dbg !12
  %call8 = call i64 @worker_config_default(), !dbg !13
  %call9 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call8), !dbg !13
  store i64 %call9, ptr @__PFM_SLOT_4, align 8, !dbg !13
  %call10 = call i64 @worker_config_default(), !dbg !14
  %call11 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call10), !dbg !14
  store i64 %call11, ptr @__PFM_SLOT_5, align 8, !dbg !14
  %call12 = call i64 @worker_config_default(), !dbg !15
  %call13 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call12), !dbg !15
  store i64 %call13, ptr @__PFM_SLOT_6, align 8, !dbg !15
  %call14 = call i64 @worker_config_default(), !dbg !16
  %call15 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call14), !dbg !16
  store i64 %call15, ptr @__PFM_SLOT_7, align 8, !dbg !16
  %call16 = call i64 @List.new(), !dbg !17
  store i64 %call16, ptr @__PFM_SLOT_USED, align 8, !dbg !17
  %call17 = call i64 @List.new(), !dbg !18
  store i64 %call17, ptr @__PFM_MIDS, align 8, !dbg !18
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19
    #dbg_declare(ptr %i, !6, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %while.body, %merge
  %i18 = load i64, ptr %i, align 8, !dbg !21
  %lt = icmp slt i64 %i18, 8, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond19, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !21
  %call20 = call i64 @List.push(i64 %__PFM_SLOT_USED, i64 0), !dbg !21
  %__PFM_MIDS = load i64, ptr @__PFM_MIDS, align 8, !dbg !21
  %call21 = call i64 @List.push(i64 %__PFM_MIDS, i64 0), !dbg !21
  %i22 = load i64, ptr %i, align 8, !dbg !22
  %add = add i64 %i22, 1, !dbg !22
  store i64 %add, ptr %i, align 8, !dbg !22
  br label %while.cond, !dbg !22

while.end:                                        ; preds = %while.cond
  store i64 1, ptr @__PFM_INITIALIZED, align 8, !dbg !23
  ret void, !dbg !23
}

declare i64 @process_ffi_manager_new(i64, i64)

declare i64 @worker_config_default()

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal ptr @__pfm_list_set_u64(ptr %0, i64 %1, i64 %2) !dbg !24 {
entry:
  %lst = alloca i64, align 8, !dbg !23
  store ptr %0, ptr %lst, align 8, !dbg !23
  %idx = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %idx, align 8, !dbg !23
  %val = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %val, align 8, !dbg !23
  %out = alloca i64, align 8, !dbg !29
  %call = call i64 @List.new(), !dbg !29
  store i64 %call, ptr %out, align 8, !dbg !29
    #dbg_declare(ptr %out, !26, !DIExpression(), !30)
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
    #dbg_declare(ptr %i, !27, !DIExpression(), !32)
  %lst1 = load i64, ptr %lst, align 8, !dbg !33
  %call2 = call i64 @List.len(i64 %lst1), !dbg !33
  %n = alloca i64, align 8, !dbg !33
  store i64 %call2, ptr %n, align 8, !dbg !33
    #dbg_declare(ptr %n, !28, !DIExpression(), !34)
  br label %while.cond, !dbg !35

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !35
  %lt = icmp slt i64 %i3, %call2, !dbg !35
  %lt.i64 = zext i1 %lt to i64, !dbg !35
  %cond = trunc i64 %lt.i64 to i1, !dbg !35
  br i1 %cond, label %while.body, label %while.end, !dbg !35

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !35
  %idx5 = load i64, ptr %idx, align 8, !dbg !35
  %eq = icmp eq i64 %i4, %idx5, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond6, label %then, label %else, !dbg !35

while.end:                                        ; preds = %while.cond
  %out16 = load i64, ptr %out, align 8, !dbg !36
  %ret.ptr = inttoptr i64 %out16 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36

then:                                             ; preds = %while.body
  %out7 = load i64, ptr %out, align 8, !dbg !35
  %val8 = load i64, ptr %val, align 8, !dbg !35
  %call9 = call i64 @List.push(i64 %out7, i64 %val8), !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %while.body
  %out10 = load i64, ptr %out, align 8, !dbg !35
  %lst11 = load i64, ptr %lst, align 8, !dbg !35
  %i12 = load i64, ptr %i, align 8, !dbg !35
  %idx13 = call i64 @List.__index(i64 %lst11, i64 %i12), !dbg !35
  %call14 = call i64 @List.push(i64 %out10, i64 %idx13), !dbg !35
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ %call14, %else ], !dbg !35
  %i15 = load i64, ptr %i, align 8, !dbg !37
  %add = add i64 %i15, 1, !dbg !37
  store i64 %add, ptr %i, align 8, !dbg !37
  br label %while.cond, !dbg !37
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @__pfm_find_slot(i64 %0) !dbg !38 {
entry:
  %mid = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %mid, align 8, !dbg !36
  call void @__pfm_ensure_init(), !dbg !36
  %i = alloca i64, align 8, !dbg !41
  store i64 0, ptr %i, align 8, !dbg !41
    #dbg_declare(ptr %i, !40, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !43
  %lt = icmp slt i64 %i1, 8, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !43
  %i2 = load i64, ptr %i, align 8, !dbg !43
  %idx = call i64 @List.__index(i64 %__PFM_SLOT_USED, i64 %i2), !dbg !43
  %ne = icmp ne i64 %idx, 0, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !43
  br i1 %cond3, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  ret i64 8, !dbg !44

then:                                             ; preds = %while.body
  %__PFM_MIDS = load i64, ptr @__PFM_MIDS, align 8, !dbg !43
  %i4 = load i64, ptr %i, align 8, !dbg !43
  %idx5 = call i64 @List.__index(i64 %__PFM_MIDS, i64 %i4), !dbg !43
  %mid6 = load i64, ptr %mid, align 8, !dbg !43
  %eq = icmp eq i64 %idx5, %mid6, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond7, label %then8, label %else9, !dbg !43

else:                                             ; preds = %while.body
  br label %merge, !dbg !45

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !45
  %i12 = load i64, ptr %i, align 8, !dbg !46
  %add = add i64 %i12, 1, !dbg !46
  store i64 %add, ptr %i, align 8, !dbg !46
  br label %while.cond, !dbg !46

then8:                                            ; preds = %then
  %i11 = load i64, ptr %i, align 8, !dbg !45
  ret i64 %i11, !dbg !45

else9:                                            ; preds = %then
  br label %merge10, !dbg !45

merge10:                                          ; preds = %else9
  br label %merge, !dbg !45
}

define internal i1 @__pfm_init_slot(i64 %0, i64 %1) !dbg !47 {
entry:
  %idx = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %idx, align 8, !dbg !44
  %cfg = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %cfg, align 8, !dbg !44
  %idx1 = load i64, ptr %idx, align 8, !dbg !44
  %eq = icmp eq i64 %idx1, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !48
  %call = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %cfg2), !dbg !48
  store i64 %call, ptr @__PFM_SLOT_0, align 8, !dbg !48
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %cfg3 to ptr, !dbg !49
  %fget = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr), !dbg !49
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !49
  %xm.ptr4 = inttoptr i64 %__PFM_SLOT_0 to ptr, !dbg !49
  %fset = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr4, i64 %fget), !dbg !49
  %__PFM_SLOT_05 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !50
  %call6 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_05), !dbg !50
  %r.i1 = trunc i64 %call6 to i1, !dbg !50
  ret i1 %r.i1, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %idx7 = load i64, ptr %idx, align 8, !dbg !50
  %eq8 = icmp eq i64 %idx7, 1, !dbg !50
  %eq.i649 = zext i1 %eq8 to i64, !dbg !50
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !50
  br i1 %cond10, label %then11, label %else12, !dbg !50

then11:                                           ; preds = %merge
  %cfg14 = load i64, ptr %cfg, align 8, !dbg !51
  %call15 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %cfg14), !dbg !51
  store i64 %call15, ptr @__PFM_SLOT_1, align 8, !dbg !51
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !52
  %xm.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !52
  %fget18 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr17), !dbg !52
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !52
  %xm.ptr19 = inttoptr i64 %__PFM_SLOT_1 to ptr, !dbg !52
  %fset20 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr19, i64 %fget18), !dbg !52
  %__PFM_SLOT_121 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !53
  %call22 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_121), !dbg !53
  %r.i123 = trunc i64 %call22 to i1, !dbg !53
  ret i1 %r.i123, !dbg !53

else12:                                           ; preds = %merge
  br label %merge13, !dbg !53

merge13:                                          ; preds = %else12
  %idx24 = load i64, ptr %idx, align 8, !dbg !53
  %eq25 = icmp eq i64 %idx24, 2, !dbg !53
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !53
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !53
  br i1 %cond27, label %then28, label %else29, !dbg !53

then28:                                           ; preds = %merge13
  %cfg31 = load i64, ptr %cfg, align 8, !dbg !54
  %call32 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %cfg31), !dbg !54
  store i64 %call32, ptr @__PFM_SLOT_2, align 8, !dbg !54
  %cfg33 = load i64, ptr %cfg, align 8, !dbg !55
  %xm.ptr34 = inttoptr i64 %cfg33 to ptr, !dbg !55
  %fget35 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr34), !dbg !55
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !55
  %xm.ptr36 = inttoptr i64 %__PFM_SLOT_2 to ptr, !dbg !55
  %fset37 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr36, i64 %fget35), !dbg !55
  %__PFM_SLOT_238 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !56
  %call39 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_238), !dbg !56
  %r.i140 = trunc i64 %call39 to i1, !dbg !56
  ret i1 %r.i140, !dbg !56

else29:                                           ; preds = %merge13
  br label %merge30, !dbg !56

merge30:                                          ; preds = %else29
  %idx41 = load i64, ptr %idx, align 8, !dbg !56
  %eq42 = icmp eq i64 %idx41, 3, !dbg !56
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !56
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !56
  br i1 %cond44, label %then45, label %else46, !dbg !56

then45:                                           ; preds = %merge30
  %cfg48 = load i64, ptr %cfg, align 8, !dbg !57
  %call49 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %cfg48), !dbg !57
  store i64 %call49, ptr @__PFM_SLOT_3, align 8, !dbg !57
  %cfg50 = load i64, ptr %cfg, align 8, !dbg !58
  %xm.ptr51 = inttoptr i64 %cfg50 to ptr, !dbg !58
  %fget52 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr51), !dbg !58
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !58
  %xm.ptr53 = inttoptr i64 %__PFM_SLOT_3 to ptr, !dbg !58
  %fset54 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr53, i64 %fget52), !dbg !58
  %__PFM_SLOT_355 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !59
  %call56 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_355), !dbg !59
  %r.i157 = trunc i64 %call56 to i1, !dbg !59
  ret i1 %r.i157, !dbg !59

else46:                                           ; preds = %merge30
  br label %merge47, !dbg !59

merge47:                                          ; preds = %else46
  %idx58 = load i64, ptr %idx, align 8, !dbg !59
  %eq59 = icmp eq i64 %idx58, 4, !dbg !59
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !59
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !59
  br i1 %cond61, label %then62, label %else63, !dbg !59

then62:                                           ; preds = %merge47
  %cfg65 = load i64, ptr %cfg, align 8, !dbg !60
  %call66 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %cfg65), !dbg !60
  store i64 %call66, ptr @__PFM_SLOT_4, align 8, !dbg !60
  %cfg67 = load i64, ptr %cfg, align 8, !dbg !61
  %xm.ptr68 = inttoptr i64 %cfg67 to ptr, !dbg !61
  %fget69 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr68), !dbg !61
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !61
  %xm.ptr70 = inttoptr i64 %__PFM_SLOT_4 to ptr, !dbg !61
  %fset71 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr70, i64 %fget69), !dbg !61
  %__PFM_SLOT_472 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !62
  %call73 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_472), !dbg !62
  %r.i174 = trunc i64 %call73 to i1, !dbg !62
  ret i1 %r.i174, !dbg !62

else63:                                           ; preds = %merge47
  br label %merge64, !dbg !62

merge64:                                          ; preds = %else63
  %idx75 = load i64, ptr %idx, align 8, !dbg !62
  %eq76 = icmp eq i64 %idx75, 5, !dbg !62
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !62
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !62
  br i1 %cond78, label %then79, label %else80, !dbg !62

then79:                                           ; preds = %merge64
  %cfg82 = load i64, ptr %cfg, align 8, !dbg !63
  %call83 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %cfg82), !dbg !63
  store i64 %call83, ptr @__PFM_SLOT_5, align 8, !dbg !63
  %cfg84 = load i64, ptr %cfg, align 8, !dbg !64
  %xm.ptr85 = inttoptr i64 %cfg84 to ptr, !dbg !64
  %fget86 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr85), !dbg !64
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !64
  %xm.ptr87 = inttoptr i64 %__PFM_SLOT_5 to ptr, !dbg !64
  %fset88 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr87, i64 %fget86), !dbg !64
  %__PFM_SLOT_589 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !65
  %call90 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_589), !dbg !65
  %r.i191 = trunc i64 %call90 to i1, !dbg !65
  ret i1 %r.i191, !dbg !65

else80:                                           ; preds = %merge64
  br label %merge81, !dbg !65

merge81:                                          ; preds = %else80
  %idx92 = load i64, ptr %idx, align 8, !dbg !65
  %eq93 = icmp eq i64 %idx92, 6, !dbg !65
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !65
  %cond95 = trunc i64 %eq.i6494 to i1, !dbg !65
  br i1 %cond95, label %then96, label %else97, !dbg !65

then96:                                           ; preds = %merge81
  %cfg99 = load i64, ptr %cfg, align 8, !dbg !66
  %call100 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %cfg99), !dbg !66
  store i64 %call100, ptr @__PFM_SLOT_6, align 8, !dbg !66
  %cfg101 = load i64, ptr %cfg, align 8, !dbg !67
  %xm.ptr102 = inttoptr i64 %cfg101 to ptr, !dbg !67
  %fget103 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr102), !dbg !67
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !67
  %xm.ptr104 = inttoptr i64 %__PFM_SLOT_6 to ptr, !dbg !67
  %fset105 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr104, i64 %fget103), !dbg !67
  %__PFM_SLOT_6106 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !68
  %call107 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_6106), !dbg !68
  %r.i1108 = trunc i64 %call107 to i1, !dbg !68
  ret i1 %r.i1108, !dbg !68

else97:                                           ; preds = %merge81
  br label %merge98, !dbg !68

merge98:                                          ; preds = %else97
  %idx109 = load i64, ptr %idx, align 8, !dbg !68
  %eq110 = icmp eq i64 %idx109, 7, !dbg !68
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !68
  %cond112 = trunc i64 %eq.i64111 to i1, !dbg !68
  br i1 %cond112, label %then113, label %else114, !dbg !68

then113:                                          ; preds = %merge98
  %cfg116 = load i64, ptr %cfg, align 8, !dbg !69
  %call117 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %cfg116), !dbg !69
  store i64 %call117, ptr @__PFM_SLOT_7, align 8, !dbg !69
  %cfg118 = load i64, ptr %cfg, align 8, !dbg !70
  %xm.ptr119 = inttoptr i64 %cfg118 to ptr, !dbg !70
  %fget120 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr119), !dbg !70
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !70
  %xm.ptr121 = inttoptr i64 %__PFM_SLOT_7 to ptr, !dbg !70
  %fset122 = call i64 @ProcessFfiManager.__field_set_module_id(ptr %xm.ptr121, i64 %fget120), !dbg !70
  %__PFM_SLOT_7123 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !71
  %call124 = call i64 @process_ffi_init_pool(i64 %__PFM_SLOT_7123), !dbg !71
  %r.i1125 = trunc i64 %call124 to i1, !dbg !71
  ret i1 %r.i1125, !dbg !71

else114:                                          ; preds = %merge98
  br label %merge115, !dbg !71

merge115:                                         ; preds = %else114
  ret i1 false, !dbg !72
}

declare i64 @WorkerConfig.__field_get_module_id(i64)

declare i64 @ProcessFfiManager.__field_set_module_id(i64, i64)

declare i64 @process_ffi_init_pool(i64)

define internal i1 @__pfm_is_initialized_in_slot(i64 %0) !dbg !73 {
entry:
  %idx = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %idx, align 8, !dbg !72
  %idx1 = load i64, ptr %idx, align 8, !dbg !72
  %eq = icmp eq i64 %idx1, 0, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !74
  %call = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_0), !dbg !74
  %r.i1 = trunc i64 %call to i1, !dbg !74
  ret i1 %r.i1, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 8, !dbg !74
  %eq3 = icmp eq i64 %idx2, 1, !dbg !74
  %eq.i644 = zext i1 %eq3 to i64, !dbg !74
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !74
  br i1 %cond5, label %then6, label %else7, !dbg !74

then6:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !75
  %call9 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_1), !dbg !75
  %r.i110 = trunc i64 %call9 to i1, !dbg !75
  ret i1 %r.i110, !dbg !75

else7:                                            ; preds = %merge
  br label %merge8, !dbg !75

merge8:                                           ; preds = %else7
  %idx11 = load i64, ptr %idx, align 8, !dbg !75
  %eq12 = icmp eq i64 %idx11, 2, !dbg !75
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !75
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !75
  br i1 %cond14, label %then15, label %else16, !dbg !75

then15:                                           ; preds = %merge8
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !76
  %call18 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_2), !dbg !76
  %r.i119 = trunc i64 %call18 to i1, !dbg !76
  ret i1 %r.i119, !dbg !76

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !76

merge17:                                          ; preds = %else16
  %idx20 = load i64, ptr %idx, align 8, !dbg !76
  %eq21 = icmp eq i64 %idx20, 3, !dbg !76
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !76
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !76
  br i1 %cond23, label %then24, label %else25, !dbg !76

then24:                                           ; preds = %merge17
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !77
  %call27 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_3), !dbg !77
  %r.i128 = trunc i64 %call27 to i1, !dbg !77
  ret i1 %r.i128, !dbg !77

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !77

merge26:                                          ; preds = %else25
  %idx29 = load i64, ptr %idx, align 8, !dbg !77
  %eq30 = icmp eq i64 %idx29, 4, !dbg !77
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !77
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !77
  br i1 %cond32, label %then33, label %else34, !dbg !77

then33:                                           ; preds = %merge26
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !78
  %call36 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_4), !dbg !78
  %r.i137 = trunc i64 %call36 to i1, !dbg !78
  ret i1 %r.i137, !dbg !78

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !78

merge35:                                          ; preds = %else34
  %idx38 = load i64, ptr %idx, align 8, !dbg !78
  %eq39 = icmp eq i64 %idx38, 5, !dbg !78
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !78
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !78
  br i1 %cond41, label %then42, label %else43, !dbg !78

then42:                                           ; preds = %merge35
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !79
  %call45 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_5), !dbg !79
  %r.i146 = trunc i64 %call45 to i1, !dbg !79
  ret i1 %r.i146, !dbg !79

else43:                                           ; preds = %merge35
  br label %merge44, !dbg !79

merge44:                                          ; preds = %else43
  %idx47 = load i64, ptr %idx, align 8, !dbg !79
  %eq48 = icmp eq i64 %idx47, 6, !dbg !79
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !79
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !79
  br i1 %cond50, label %then51, label %else52, !dbg !79

then51:                                           ; preds = %merge44
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !80
  %call54 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_6), !dbg !80
  %r.i155 = trunc i64 %call54 to i1, !dbg !80
  ret i1 %r.i155, !dbg !80

else52:                                           ; preds = %merge44
  br label %merge53, !dbg !80

merge53:                                          ; preds = %else52
  %idx56 = load i64, ptr %idx, align 8, !dbg !80
  %eq57 = icmp eq i64 %idx56, 7, !dbg !80
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !80
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !80
  br i1 %cond59, label %then60, label %else61, !dbg !80

then60:                                           ; preds = %merge53
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !81
  %call63 = call i64 @ProcessFfiManager.__field_get_is_initialized(i64 %__PFM_SLOT_7), !dbg !81
  %r.i164 = trunc i64 %call63 to i1, !dbg !81
  ret i1 %r.i164, !dbg !81

else61:                                           ; preds = %merge53
  br label %merge62, !dbg !81

merge62:                                          ; preds = %else61
  ret i1 false, !dbg !82
}

declare i64 @ProcessFfiManager.__field_get_is_initialized(i64)

define internal i64 @__pfm_pool_size_in_slot(i64 %0) !dbg !83 {
entry:
  %idx = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %idx, align 8, !dbg !82
  %idx1 = load i64, ptr %idx, align 8, !dbg !82
  %eq = icmp eq i64 %idx1, 0, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !84
  %call = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_0), !dbg !84
  %call2 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call), !dbg !84
  ret i64 %call2, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !84
  %eq4 = icmp eq i64 %idx3, 1, !dbg !84
  %eq.i645 = zext i1 %eq4 to i64, !dbg !84
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !84
  br i1 %cond6, label %then7, label %else8, !dbg !84

then7:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !85
  %call10 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_1), !dbg !85
  %call11 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call10), !dbg !85
  ret i64 %call11, !dbg !85

else8:                                            ; preds = %merge
  br label %merge9, !dbg !85

merge9:                                           ; preds = %else8
  %idx12 = load i64, ptr %idx, align 8, !dbg !85
  %eq13 = icmp eq i64 %idx12, 2, !dbg !85
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !85
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !85
  br i1 %cond15, label %then16, label %else17, !dbg !85

then16:                                           ; preds = %merge9
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !86
  %call19 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_2), !dbg !86
  %call20 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call19), !dbg !86
  ret i64 %call20, !dbg !86

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !86

merge18:                                          ; preds = %else17
  %idx21 = load i64, ptr %idx, align 8, !dbg !86
  %eq22 = icmp eq i64 %idx21, 3, !dbg !86
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !86
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !86
  br i1 %cond24, label %then25, label %else26, !dbg !86

then25:                                           ; preds = %merge18
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !87
  %call28 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_3), !dbg !87
  %call29 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call28), !dbg !87
  ret i64 %call29, !dbg !87

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !87

merge27:                                          ; preds = %else26
  %idx30 = load i64, ptr %idx, align 8, !dbg !87
  %eq31 = icmp eq i64 %idx30, 4, !dbg !87
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !87
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !87
  br i1 %cond33, label %then34, label %else35, !dbg !87

then34:                                           ; preds = %merge27
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !88
  %call37 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_4), !dbg !88
  %call38 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call37), !dbg !88
  ret i64 %call38, !dbg !88

else35:                                           ; preds = %merge27
  br label %merge36, !dbg !88

merge36:                                          ; preds = %else35
  %idx39 = load i64, ptr %idx, align 8, !dbg !88
  %eq40 = icmp eq i64 %idx39, 5, !dbg !88
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !88
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !88
  br i1 %cond42, label %then43, label %else44, !dbg !88

then43:                                           ; preds = %merge36
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !89
  %call46 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_5), !dbg !89
  %call47 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call46), !dbg !89
  ret i64 %call47, !dbg !89

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !89

merge45:                                          ; preds = %else44
  %idx48 = load i64, ptr %idx, align 8, !dbg !89
  %eq49 = icmp eq i64 %idx48, 6, !dbg !89
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !89
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !89
  br i1 %cond51, label %then52, label %else53, !dbg !89

then52:                                           ; preds = %merge45
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !90
  %call55 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_6), !dbg !90
  %call56 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call55), !dbg !90
  ret i64 %call56, !dbg !90

else53:                                           ; preds = %merge45
  br label %merge54, !dbg !90

merge54:                                          ; preds = %else53
  %idx57 = load i64, ptr %idx, align 8, !dbg !90
  %eq58 = icmp eq i64 %idx57, 7, !dbg !90
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !90
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !90
  br i1 %cond60, label %then61, label %else62, !dbg !90

then61:                                           ; preds = %merge54
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !91
  %call64 = call i64 @ProcessFfiManager.__field_get_config(i64 %__PFM_SLOT_7), !dbg !91
  %call65 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call64), !dbg !91
  ret i64 %call65, !dbg !91

else62:                                           ; preds = %merge54
  br label %merge63, !dbg !91

merge63:                                          ; preds = %else62
  ret i64 0, !dbg !92
}

declare i64 @WorkerConfig.__field_get_pool_size(i64)

declare i64 @ProcessFfiManager.__field_get_config(i64)

define internal i64 @__pfm_find_idle_worker_in_slot(i64 %0) !dbg !93 {
entry:
  %idx = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %idx, align 8, !dbg !92
  %idx1 = load i64, ptr %idx, align 8, !dbg !92
  %eq = icmp eq i64 %idx1, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !94
  %call = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_0), !dbg !94
  ret i64 %call, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 8, !dbg !94
  %eq3 = icmp eq i64 %idx2, 1, !dbg !94
  %eq.i644 = zext i1 %eq3 to i64, !dbg !94
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !94
  br i1 %cond5, label %then6, label %else7, !dbg !94

then6:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !95
  %call9 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_1), !dbg !95
  ret i64 %call9, !dbg !95

else7:                                            ; preds = %merge
  br label %merge8, !dbg !95

merge8:                                           ; preds = %else7
  %idx10 = load i64, ptr %idx, align 8, !dbg !95
  %eq11 = icmp eq i64 %idx10, 2, !dbg !95
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !95
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !95
  br i1 %cond13, label %then14, label %else15, !dbg !95

then14:                                           ; preds = %merge8
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !96
  %call17 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_2), !dbg !96
  ret i64 %call17, !dbg !96

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !96

merge16:                                          ; preds = %else15
  %idx18 = load i64, ptr %idx, align 8, !dbg !96
  %eq19 = icmp eq i64 %idx18, 3, !dbg !96
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !96
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !96
  br i1 %cond21, label %then22, label %else23, !dbg !96

then22:                                           ; preds = %merge16
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !97
  %call25 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_3), !dbg !97
  ret i64 %call25, !dbg !97

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !97

merge24:                                          ; preds = %else23
  %idx26 = load i64, ptr %idx, align 8, !dbg !97
  %eq27 = icmp eq i64 %idx26, 4, !dbg !97
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !97
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !97
  br i1 %cond29, label %then30, label %else31, !dbg !97

then30:                                           ; preds = %merge24
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !98
  %call33 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_4), !dbg !98
  ret i64 %call33, !dbg !98

else31:                                           ; preds = %merge24
  br label %merge32, !dbg !98

merge32:                                          ; preds = %else31
  %idx34 = load i64, ptr %idx, align 8, !dbg !98
  %eq35 = icmp eq i64 %idx34, 5, !dbg !98
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !98
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !98
  br i1 %cond37, label %then38, label %else39, !dbg !98

then38:                                           ; preds = %merge32
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !99
  %call41 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_5), !dbg !99
  ret i64 %call41, !dbg !99

else39:                                           ; preds = %merge32
  br label %merge40, !dbg !99

merge40:                                          ; preds = %else39
  %idx42 = load i64, ptr %idx, align 8, !dbg !99
  %eq43 = icmp eq i64 %idx42, 6, !dbg !99
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !99
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !99
  br i1 %cond45, label %then46, label %else47, !dbg !99

then46:                                           ; preds = %merge40
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !100
  %call49 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_6), !dbg !100
  ret i64 %call49, !dbg !100

else47:                                           ; preds = %merge40
  br label %merge48, !dbg !100

merge48:                                          ; preds = %else47
  %idx50 = load i64, ptr %idx, align 8, !dbg !100
  %eq51 = icmp eq i64 %idx50, 7, !dbg !100
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !100
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !100
  br i1 %cond53, label %then54, label %else55, !dbg !100

then54:                                           ; preds = %merge48
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !101
  %call57 = call i64 @process_ffi_find_idle_worker(i64 %__PFM_SLOT_7), !dbg !101
  ret i64 %call57, !dbg !101

else55:                                           ; preds = %merge48
  br label %merge56, !dbg !101

merge56:                                          ; preds = %else55
  ret i64 0, !dbg !102
}

declare i64 @process_ffi_find_idle_worker(i64)

define internal i1 @__pfm_mark_busy_in_slot(i64 %0, i64 %1) !dbg !103 {
entry:
  %idx = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %idx, align 8, !dbg !102
  %wid = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %wid, align 8, !dbg !102
  %idx1 = load i64, ptr %idx, align 8, !dbg !102
  %eq = icmp eq i64 %idx1, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !104
  %wid2 = load i64, ptr %wid, align 8, !dbg !104
  %call = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_0, i64 %wid2), !dbg !104
  %r.i1 = trunc i64 %call to i1, !dbg !104
  ret i1 %r.i1, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !104
  %eq4 = icmp eq i64 %idx3, 1, !dbg !104
  %eq.i645 = zext i1 %eq4 to i64, !dbg !104
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !104
  br i1 %cond6, label %then7, label %else8, !dbg !104

then7:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !105
  %wid10 = load i64, ptr %wid, align 8, !dbg !105
  %call11 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_1, i64 %wid10), !dbg !105
  %r.i112 = trunc i64 %call11 to i1, !dbg !105
  ret i1 %r.i112, !dbg !105

else8:                                            ; preds = %merge
  br label %merge9, !dbg !105

merge9:                                           ; preds = %else8
  %idx13 = load i64, ptr %idx, align 8, !dbg !105
  %eq14 = icmp eq i64 %idx13, 2, !dbg !105
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !105
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !105
  br i1 %cond16, label %then17, label %else18, !dbg !105

then17:                                           ; preds = %merge9
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !106
  %wid20 = load i64, ptr %wid, align 8, !dbg !106
  %call21 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_2, i64 %wid20), !dbg !106
  %r.i122 = trunc i64 %call21 to i1, !dbg !106
  ret i1 %r.i122, !dbg !106

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !106

merge19:                                          ; preds = %else18
  %idx23 = load i64, ptr %idx, align 8, !dbg !106
  %eq24 = icmp eq i64 %idx23, 3, !dbg !106
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !106
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !106
  br i1 %cond26, label %then27, label %else28, !dbg !106

then27:                                           ; preds = %merge19
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !107
  %wid30 = load i64, ptr %wid, align 8, !dbg !107
  %call31 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_3, i64 %wid30), !dbg !107
  %r.i132 = trunc i64 %call31 to i1, !dbg !107
  ret i1 %r.i132, !dbg !107

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !107

merge29:                                          ; preds = %else28
  %idx33 = load i64, ptr %idx, align 8, !dbg !107
  %eq34 = icmp eq i64 %idx33, 4, !dbg !107
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !107
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !107
  br i1 %cond36, label %then37, label %else38, !dbg !107

then37:                                           ; preds = %merge29
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !108
  %wid40 = load i64, ptr %wid, align 8, !dbg !108
  %call41 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_4, i64 %wid40), !dbg !108
  %r.i142 = trunc i64 %call41 to i1, !dbg !108
  ret i1 %r.i142, !dbg !108

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !108

merge39:                                          ; preds = %else38
  %idx43 = load i64, ptr %idx, align 8, !dbg !108
  %eq44 = icmp eq i64 %idx43, 5, !dbg !108
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !108
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !108
  br i1 %cond46, label %then47, label %else48, !dbg !108

then47:                                           ; preds = %merge39
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !109
  %wid50 = load i64, ptr %wid, align 8, !dbg !109
  %call51 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_5, i64 %wid50), !dbg !109
  %r.i152 = trunc i64 %call51 to i1, !dbg !109
  ret i1 %r.i152, !dbg !109

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !109

merge49:                                          ; preds = %else48
  %idx53 = load i64, ptr %idx, align 8, !dbg !109
  %eq54 = icmp eq i64 %idx53, 6, !dbg !109
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !109
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !109
  br i1 %cond56, label %then57, label %else58, !dbg !109

then57:                                           ; preds = %merge49
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !110
  %wid60 = load i64, ptr %wid, align 8, !dbg !110
  %call61 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_6, i64 %wid60), !dbg !110
  %r.i162 = trunc i64 %call61 to i1, !dbg !110
  ret i1 %r.i162, !dbg !110

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !110

merge59:                                          ; preds = %else58
  %idx63 = load i64, ptr %idx, align 8, !dbg !110
  %eq64 = icmp eq i64 %idx63, 7, !dbg !110
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !110
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !110
  br i1 %cond66, label %then67, label %else68, !dbg !110

then67:                                           ; preds = %merge59
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !111
  %wid70 = load i64, ptr %wid, align 8, !dbg !111
  %call71 = call i64 @process_ffi_mark_busy(i64 %__PFM_SLOT_7, i64 %wid70), !dbg !111
  %r.i172 = trunc i64 %call71 to i1, !dbg !111
  ret i1 %r.i172, !dbg !111

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !111

merge69:                                          ; preds = %else68
  ret i1 false, !dbg !112
}

declare i64 @process_ffi_mark_busy(i64, i64)

define internal i1 @__pfm_mark_idle_in_slot(i64 %0, i64 %1) !dbg !113 {
entry:
  %idx = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %idx, align 8, !dbg !112
  %wid = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %wid, align 8, !dbg !112
  %idx1 = load i64, ptr %idx, align 8, !dbg !112
  %eq = icmp eq i64 %idx1, 0, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !114
  %wid2 = load i64, ptr %wid, align 8, !dbg !114
  %call = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_0, i64 %wid2), !dbg !114
  %r.i1 = trunc i64 %call to i1, !dbg !114
  ret i1 %r.i1, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !114
  %eq4 = icmp eq i64 %idx3, 1, !dbg !114
  %eq.i645 = zext i1 %eq4 to i64, !dbg !114
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !114
  br i1 %cond6, label %then7, label %else8, !dbg !114

then7:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !115
  %wid10 = load i64, ptr %wid, align 8, !dbg !115
  %call11 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_1, i64 %wid10), !dbg !115
  %r.i112 = trunc i64 %call11 to i1, !dbg !115
  ret i1 %r.i112, !dbg !115

else8:                                            ; preds = %merge
  br label %merge9, !dbg !115

merge9:                                           ; preds = %else8
  %idx13 = load i64, ptr %idx, align 8, !dbg !115
  %eq14 = icmp eq i64 %idx13, 2, !dbg !115
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !115
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !115
  br i1 %cond16, label %then17, label %else18, !dbg !115

then17:                                           ; preds = %merge9
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !116
  %wid20 = load i64, ptr %wid, align 8, !dbg !116
  %call21 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_2, i64 %wid20), !dbg !116
  %r.i122 = trunc i64 %call21 to i1, !dbg !116
  ret i1 %r.i122, !dbg !116

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !116

merge19:                                          ; preds = %else18
  %idx23 = load i64, ptr %idx, align 8, !dbg !116
  %eq24 = icmp eq i64 %idx23, 3, !dbg !116
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !116
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !116
  br i1 %cond26, label %then27, label %else28, !dbg !116

then27:                                           ; preds = %merge19
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !117
  %wid30 = load i64, ptr %wid, align 8, !dbg !117
  %call31 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_3, i64 %wid30), !dbg !117
  %r.i132 = trunc i64 %call31 to i1, !dbg !117
  ret i1 %r.i132, !dbg !117

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !117

merge29:                                          ; preds = %else28
  %idx33 = load i64, ptr %idx, align 8, !dbg !117
  %eq34 = icmp eq i64 %idx33, 4, !dbg !117
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !117
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !117
  br i1 %cond36, label %then37, label %else38, !dbg !117

then37:                                           ; preds = %merge29
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !118
  %wid40 = load i64, ptr %wid, align 8, !dbg !118
  %call41 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_4, i64 %wid40), !dbg !118
  %r.i142 = trunc i64 %call41 to i1, !dbg !118
  ret i1 %r.i142, !dbg !118

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !118

merge39:                                          ; preds = %else38
  %idx43 = load i64, ptr %idx, align 8, !dbg !118
  %eq44 = icmp eq i64 %idx43, 5, !dbg !118
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !118
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !118
  br i1 %cond46, label %then47, label %else48, !dbg !118

then47:                                           ; preds = %merge39
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !119
  %wid50 = load i64, ptr %wid, align 8, !dbg !119
  %call51 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_5, i64 %wid50), !dbg !119
  %r.i152 = trunc i64 %call51 to i1, !dbg !119
  ret i1 %r.i152, !dbg !119

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !119

merge49:                                          ; preds = %else48
  %idx53 = load i64, ptr %idx, align 8, !dbg !119
  %eq54 = icmp eq i64 %idx53, 6, !dbg !119
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !119
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !119
  br i1 %cond56, label %then57, label %else58, !dbg !119

then57:                                           ; preds = %merge49
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !120
  %wid60 = load i64, ptr %wid, align 8, !dbg !120
  %call61 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_6, i64 %wid60), !dbg !120
  %r.i162 = trunc i64 %call61 to i1, !dbg !120
  ret i1 %r.i162, !dbg !120

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !120

merge59:                                          ; preds = %else58
  %idx63 = load i64, ptr %idx, align 8, !dbg !120
  %eq64 = icmp eq i64 %idx63, 7, !dbg !120
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !120
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !120
  br i1 %cond66, label %then67, label %else68, !dbg !120

then67:                                           ; preds = %merge59
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !121
  %wid70 = load i64, ptr %wid, align 8, !dbg !121
  %call71 = call i64 @process_ffi_mark_idle(i64 %__PFM_SLOT_7, i64 %wid70), !dbg !121
  %r.i172 = trunc i64 %call71 to i1, !dbg !121
  ret i1 %r.i172, !dbg !121

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !121

merge69:                                          ; preds = %else68
  ret i1 false, !dbg !122
}

declare i64 @process_ffi_mark_idle(i64, i64)

define internal i64 @__pfm_marshal_call_in_slot(i64 %0, i64 %1, i64 %2, ptr %3) !dbg !123 {
entry:
  %idx = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %idx, align 8, !dbg !122
  %wid = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %wid, align 8, !dbg !122
  %fn_id = alloca i64, align 8, !dbg !122
  store i64 %2, ptr %fn_id, align 8, !dbg !122
  %args = alloca ptr, align 8, !dbg !122
  store ptr %3, ptr %args, align 8, !dbg !122
  %idx1 = load i64, ptr %idx, align 8, !dbg !122
  %eq = icmp eq i64 %idx1, 0, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !124
  %wid2 = load i64, ptr %wid, align 8, !dbg !124
  %fn_id3 = load i64, ptr %fn_id, align 8, !dbg !124
  %args4 = load i64, ptr %args, align 8, !dbg !124
  %a.ptr = inttoptr i64 %__PFM_SLOT_0 to ptr, !dbg !124
  %a.ptr5 = inttoptr i64 %args4 to ptr, !dbg !124
  %call = call i64 @__pfm_marshal_call_inline(ptr %a.ptr, i64 %wid2, i64 %fn_id3, ptr %a.ptr5), !dbg !124
  ret i64 %call, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %idx6 = load i64, ptr %idx, align 8, !dbg !124
  %eq7 = icmp eq i64 %idx6, 1, !dbg !124
  %eq.i648 = zext i1 %eq7 to i64, !dbg !124
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !124
  br i1 %cond9, label %then10, label %else11, !dbg !124

then10:                                           ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !125
  %wid13 = load i64, ptr %wid, align 8, !dbg !125
  %fn_id14 = load i64, ptr %fn_id, align 8, !dbg !125
  %args15 = load i64, ptr %args, align 8, !dbg !125
  %a.ptr16 = inttoptr i64 %__PFM_SLOT_1 to ptr, !dbg !125
  %a.ptr17 = inttoptr i64 %args15 to ptr, !dbg !125
  %call18 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr16, i64 %wid13, i64 %fn_id14, ptr %a.ptr17), !dbg !125
  ret i64 %call18, !dbg !125

else11:                                           ; preds = %merge
  br label %merge12, !dbg !125

merge12:                                          ; preds = %else11
  %idx19 = load i64, ptr %idx, align 8, !dbg !125
  %eq20 = icmp eq i64 %idx19, 2, !dbg !125
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !125
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !125
  br i1 %cond22, label %then23, label %else24, !dbg !125

then23:                                           ; preds = %merge12
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !126
  %wid26 = load i64, ptr %wid, align 8, !dbg !126
  %fn_id27 = load i64, ptr %fn_id, align 8, !dbg !126
  %args28 = load i64, ptr %args, align 8, !dbg !126
  %a.ptr29 = inttoptr i64 %__PFM_SLOT_2 to ptr, !dbg !126
  %a.ptr30 = inttoptr i64 %args28 to ptr, !dbg !126
  %call31 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr29, i64 %wid26, i64 %fn_id27, ptr %a.ptr30), !dbg !126
  ret i64 %call31, !dbg !126

else24:                                           ; preds = %merge12
  br label %merge25, !dbg !126

merge25:                                          ; preds = %else24
  %idx32 = load i64, ptr %idx, align 8, !dbg !126
  %eq33 = icmp eq i64 %idx32, 3, !dbg !126
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !126
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !126
  br i1 %cond35, label %then36, label %else37, !dbg !126

then36:                                           ; preds = %merge25
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !127
  %wid39 = load i64, ptr %wid, align 8, !dbg !127
  %fn_id40 = load i64, ptr %fn_id, align 8, !dbg !127
  %args41 = load i64, ptr %args, align 8, !dbg !127
  %a.ptr42 = inttoptr i64 %__PFM_SLOT_3 to ptr, !dbg !127
  %a.ptr43 = inttoptr i64 %args41 to ptr, !dbg !127
  %call44 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr42, i64 %wid39, i64 %fn_id40, ptr %a.ptr43), !dbg !127
  ret i64 %call44, !dbg !127

else37:                                           ; preds = %merge25
  br label %merge38, !dbg !127

merge38:                                          ; preds = %else37
  %idx45 = load i64, ptr %idx, align 8, !dbg !127
  %eq46 = icmp eq i64 %idx45, 4, !dbg !127
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !127
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !127
  br i1 %cond48, label %then49, label %else50, !dbg !127

then49:                                           ; preds = %merge38
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !128
  %wid52 = load i64, ptr %wid, align 8, !dbg !128
  %fn_id53 = load i64, ptr %fn_id, align 8, !dbg !128
  %args54 = load i64, ptr %args, align 8, !dbg !128
  %a.ptr55 = inttoptr i64 %__PFM_SLOT_4 to ptr, !dbg !128
  %a.ptr56 = inttoptr i64 %args54 to ptr, !dbg !128
  %call57 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr55, i64 %wid52, i64 %fn_id53, ptr %a.ptr56), !dbg !128
  ret i64 %call57, !dbg !128

else50:                                           ; preds = %merge38
  br label %merge51, !dbg !128

merge51:                                          ; preds = %else50
  %idx58 = load i64, ptr %idx, align 8, !dbg !128
  %eq59 = icmp eq i64 %idx58, 5, !dbg !128
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !128
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !128
  br i1 %cond61, label %then62, label %else63, !dbg !128

then62:                                           ; preds = %merge51
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !129
  %wid65 = load i64, ptr %wid, align 8, !dbg !129
  %fn_id66 = load i64, ptr %fn_id, align 8, !dbg !129
  %args67 = load i64, ptr %args, align 8, !dbg !129
  %a.ptr68 = inttoptr i64 %__PFM_SLOT_5 to ptr, !dbg !129
  %a.ptr69 = inttoptr i64 %args67 to ptr, !dbg !129
  %call70 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr68, i64 %wid65, i64 %fn_id66, ptr %a.ptr69), !dbg !129
  ret i64 %call70, !dbg !129

else63:                                           ; preds = %merge51
  br label %merge64, !dbg !129

merge64:                                          ; preds = %else63
  %idx71 = load i64, ptr %idx, align 8, !dbg !129
  %eq72 = icmp eq i64 %idx71, 6, !dbg !129
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !129
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !129
  br i1 %cond74, label %then75, label %else76, !dbg !129

then75:                                           ; preds = %merge64
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !130
  %wid78 = load i64, ptr %wid, align 8, !dbg !130
  %fn_id79 = load i64, ptr %fn_id, align 8, !dbg !130
  %args80 = load i64, ptr %args, align 8, !dbg !130
  %a.ptr81 = inttoptr i64 %__PFM_SLOT_6 to ptr, !dbg !130
  %a.ptr82 = inttoptr i64 %args80 to ptr, !dbg !130
  %call83 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr81, i64 %wid78, i64 %fn_id79, ptr %a.ptr82), !dbg !130
  ret i64 %call83, !dbg !130

else76:                                           ; preds = %merge64
  br label %merge77, !dbg !130

merge77:                                          ; preds = %else76
  %idx84 = load i64, ptr %idx, align 8, !dbg !130
  %eq85 = icmp eq i64 %idx84, 7, !dbg !130
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !130
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !130
  br i1 %cond87, label %then88, label %else89, !dbg !130

then88:                                           ; preds = %merge77
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !131
  %wid91 = load i64, ptr %wid, align 8, !dbg !131
  %fn_id92 = load i64, ptr %fn_id, align 8, !dbg !131
  %args93 = load i64, ptr %args, align 8, !dbg !131
  %a.ptr94 = inttoptr i64 %__PFM_SLOT_7 to ptr, !dbg !131
  %a.ptr95 = inttoptr i64 %args93 to ptr, !dbg !131
  %call96 = call i64 @__pfm_marshal_call_inline(ptr %a.ptr94, i64 %wid91, i64 %fn_id92, ptr %a.ptr95), !dbg !131
  ret i64 %call96, !dbg !131

else89:                                           ; preds = %merge77
  br label %merge90, !dbg !131

merge90:                                          ; preds = %else89
  %call97 = call i64 @__pfm_marshal_err(i64 -7), !dbg !132
  ret i64 %call97, !dbg !132
}

define i64 @__pfm_marshal_call_inline(ptr %0, i64 %1, i64 %2, ptr %3) !dbg !133 {
entry:
  %mgr = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %mgr, align 8, !dbg !146
  %worker_id = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %worker_id, align 8, !dbg !146
  %fn_id = alloca i64, align 8, !dbg !146
  store i64 %2, ptr %fn_id, align 8, !dbg !146
  %args = alloca ptr, align 8, !dbg !146
  store ptr %3, ptr %args, align 8, !dbg !146
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !151
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !151
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !151
  %call = call i64 @__pfm_handle_index(ptr %a.ptr, i64 %worker_id2), !dbg !151
  %idx = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %idx, align 8, !dbg !151
    #dbg_declare(ptr %idx, !135, !DIExpression(), !152)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !151
  %xm.ptr = inttoptr i64 %mgr3 to ptr, !dbg !151
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !151
  %call4 = call i64 @List.len(i64 %fget), !dbg !151
  %ge = icmp sge i64 %call, %call4, !dbg !151
  %ge.i64 = zext i1 %ge to i64, !dbg !151
  %cond = trunc i64 %ge.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  %call5 = call i64 @__pfm_marshal_err(i64 -7), !dbg !153
  ret i64 %call5, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !154
  %xm.ptr7 = inttoptr i64 %mgr6 to ptr, !dbg !154
  %fget8 = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr7), !dbg !154
  %idx9 = call i64 @List.__index(i64 %fget8, i64 %call), !dbg !154
  %handle = alloca i64, align 8, !dbg !154
  store i64 %idx9, ptr %handle, align 8, !dbg !154
    #dbg_declare(ptr %handle, !136, !DIExpression(), !155)
  %call10 = call i64 @worker_handle_shmem_addr(i64 %idx9), !dbg !156
  %shmem_addr = alloca i64, align 8, !dbg !156
  store i64 %call10, ptr %shmem_addr, align 8, !dbg !156
    #dbg_declare(ptr %shmem_addr, !137, !DIExpression(), !157)
  %eq = icmp eq i64 %call10, 0, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond11, label %then12, label %else13, !dbg !156

then12:                                           ; preds = %merge
  %call15 = call i64 @__pfm_marshal_err(i64 -6), !dbg !158
  ret i64 %call15, !dbg !158

else13:                                           ; preds = %merge
  br label %merge14, !dbg !158

merge14:                                          ; preds = %else13
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !159
  %call17 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr16), !dbg !159
  %call18 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call17), !dbg !159
  %shmem_size = alloca i64, align 8, !dbg !159
  store i64 %call18, ptr %shmem_size, align 8, !dbg !159
    #dbg_declare(ptr %shmem_size, !138, !DIExpression(), !160)
  %fn_id19 = load i64, ptr %fn_id, align 8, !dbg !161
  %args20 = load i64, ptr %args, align 8, !dbg !161
  %call21 = call i64 @marshal_encode(i64 %call10, i64 %call18, i64 %fn_id19, i64 %args20), !dbg !161
  %enc_rc = alloca i64, align 8, !dbg !161
  store i64 %call21, ptr %enc_rc, align 8, !dbg !161
    #dbg_declare(ptr %enc_rc, !139, !DIExpression(), !162)
  %ne = icmp ne i64 %call21, 0, !dbg !161
  %ne.i64 = zext i1 %ne to i64, !dbg !161
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !161
  br i1 %cond22, label %then23, label %else24, !dbg !161

then23:                                           ; preds = %merge14
  %call26 = call i64 @__pfm_marshal_err(i64 %call21), !dbg !163
  ret i64 %call26, !dbg !163

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !163

merge25:                                          ; preds = %else24
  %mgr27 = load i64, ptr %mgr, align 8, !dbg !164
  %xm.ptr28 = inttoptr i64 %mgr27 to ptr, !dbg !164
  %fget29 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr28), !dbg !164
  %call30 = call i64 @worker_spawner_signal_worker(i64 %fget29, i64 %idx9, i64 1), !dbg !164
  %signaled = alloca i64, align 8, !dbg !164
  store i64 %call30, ptr %signaled, align 8, !dbg !164
    #dbg_declare(ptr %signaled, !140, !DIExpression(), !165)
  %eq31 = icmp eq i64 %call30, 0, !dbg !164
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !164
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !164
  br i1 %cond33, label %then34, label %else35, !dbg !164

then34:                                           ; preds = %merge25
  %call37 = call i64 @__pfm_marshal_err(i64 -8), !dbg !166
  ret i64 %call37, !dbg !166

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !166

merge36:                                          ; preds = %else35
  %mgr38 = load i64, ptr %mgr, align 8, !dbg !167
  %xm.ptr39 = inttoptr i64 %mgr38 to ptr, !dbg !167
  %fget40 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr39), !dbg !167
  %call41 = call i64 @worker_spawner_wait_for_worker(i64 %fget40, i64 %idx9), !dbg !167
  %wait_rc = alloca i64, align 8, !dbg !167
  store i64 %call41, ptr %wait_rc, align 8, !dbg !167
    #dbg_declare(ptr %wait_rc, !141, !DIExpression(), !168)
  %lt = icmp slt i64 %call41, 0, !dbg !167
  %lt.i64 = zext i1 %lt to i64, !dbg !167
  %cond42 = trunc i64 %lt.i64 to i1, !dbg !167
  br i1 %cond42, label %then43, label %else44, !dbg !167

then43:                                           ; preds = %merge36
  %call46 = call i64 @worker_handle_pid(i64 %idx9), !dbg !169
  %dead_pid = alloca i64, align 8, !dbg !169
  store i64 %call46, ptr %dead_pid, align 8, !dbg !169
    #dbg_declare(ptr %dead_pid, !142, !DIExpression(), !170)
  %call47 = call i64 @__vela_proc_waitpid(i64 %call46, i64 1), !dbg !171
  %packed = alloca i64, align 8, !dbg !171
  store i64 %call47, ptr %packed, align 8, !dbg !171
    #dbg_declare(ptr %packed, !143, !DIExpression(), !172)
  %and = and i64 %call47, 4294967295, !dbg !173
  %lo32 = alloca i64, align 8, !dbg !173
  store i64 %and, ptr %lo32, align 8, !dbg !173
    #dbg_declare(ptr %lo32, !144, !DIExpression(), !174)
  %reaped_neg1 = alloca i64, align 8, !dbg !175
  store i64 4294967295, ptr %reaped_neg1, align 8, !dbg !175
    #dbg_declare(ptr %reaped_neg1, !145, !DIExpression(), !176)
  %eq48 = icmp eq i64 %and, %call46, !dbg !175
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !175
  %or.l = trunc i64 %eq.i6449 to i1, !dbg !175
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !175

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !177

merge45:                                          ; preds = %else44
  %call71 = call i64 @__pfm_decode_result_inline(i64 %call10, i64 %call18), !dbg !178
  ret i64 %call71, !dbg !178

or.rhs:                                           ; preds = %then43
  %eq50 = icmp eq i64 %and, 4294967295, !dbg !175
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !175
  br label %or.merge, !dbg !175

or.merge:                                         ; preds = %or.rhs, %then43
  %or = phi i64 [ 1, %then43 ], [ %eq.i6451, %or.rhs ], !dbg !175
  %cond52 = trunc i64 %or to i1, !dbg !175
  br i1 %cond52, label %then53, label %else54, !dbg !175

then53:                                           ; preds = %or.merge
  %mgr56 = load i64, ptr %mgr, align 8, !dbg !175
  %worker_id57 = load i64, ptr %worker_id, align 8, !dbg !175
  %call58 = call i64 @process_ffi_handle_crash_void(i64 %mgr56, i64 %worker_id57, i64 0), !dbg !175
  %mgr59 = load i64, ptr %mgr, align 8, !dbg !175
  %call60 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr59), !dbg !175
  %call61 = call i64 @WorkerConfig.__field_get_restart_on_crash(i64 %call60), !dbg !175
  %cond62 = trunc i64 %call61 to i1, !dbg !175
  br i1 %cond62, label %then63, label %else64, !dbg !175

else54:                                           ; preds = %or.merge
  br label %merge55, !dbg !175

merge55:                                          ; preds = %else54, %merge65
  %ifval69 = phi i64 [ %ifval, %merge65 ], [ 0, %else54 ], !dbg !175
  %call70 = call i64 @__pfm_marshal_err(i64 -9), !dbg !177
  ret i64 %call70, !dbg !177

then63:                                           ; preds = %then53
  %mgr66 = load i64, ptr %mgr, align 8, !dbg !175
  %worker_id67 = load i64, ptr %worker_id, align 8, !dbg !175
  %call68 = call i64 @process_ffi_restart_worker(i64 %mgr66, i64 %worker_id67), !dbg !175
  br label %merge65, !dbg !175

else64:                                           ; preds = %then53
  br label %merge65, !dbg !175

merge65:                                          ; preds = %else64, %then63
  %ifval = phi i64 [ %call68, %then63 ], [ 0, %else64 ], !dbg !175
  br label %merge55, !dbg !175
}

define internal i64 @__pfm_marshal_err(i64 %0) !dbg !179 {
entry:
  %code = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %code, align 8, !dbg !180
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %code1 = load i64, ptr %code, align 8, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !203
  store i64 %code1, ptr %field, align 8, !dbg !203
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !203
  store i64 3, ptr %field2, align 8, !dbg !203
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !203
  store i64 0, ptr %field3, align 8, !dbg !203
  %call = call i64 @List.new(), !dbg !203
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !203
  store i64 %call, ptr %field4, align 8, !dbg !203
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !203
  ret i64 %struct.i64, !dbg !203
}

define internal i64 @__pfm_handle_index(ptr %0, i64 %1) !dbg !147 {
entry:
  %mgr = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %mgr, align 8, !dbg !132
  %worker_id = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %worker_id, align 8, !dbg !132
  %i = alloca i64, align 8, !dbg !204
  store i64 0, ptr %i, align 8, !dbg !204
    #dbg_declare(ptr %i, !149, !DIExpression(), !205)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !206
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !206
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !206
  %call = call i64 @List.len(i64 %fget), !dbg !206
  %n = alloca i64, align 8, !dbg !206
  store i64 %call, ptr %n, align 8, !dbg !206
    #dbg_declare(ptr %n, !150, !DIExpression(), !207)
  br label %while.cond, !dbg !208

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !208
  %lt = icmp slt i64 %i2, %call, !dbg !208
  %lt.i64 = zext i1 %lt to i64, !dbg !208
  %cond = trunc i64 %lt.i64 to i1, !dbg !208
  br i1 %cond, label %while.body, label %while.end, !dbg !208

while.body:                                       ; preds = %while.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !208
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !208
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !208
  %i6 = load i64, ptr %i, align 8, !dbg !208
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !208
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !208
  %eq = icmp eq i64 %idx, %worker_id7, !dbg !208
  %eq.i64 = zext i1 %eq to i64, !dbg !208
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !208
  br i1 %cond8, label %then, label %else, !dbg !208

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !146

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !209
  ret i64 %i9, !dbg !209

else:                                             ; preds = %while.body
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !210
  %add = add i64 %i10, 1, !dbg !210
  store i64 %add, ptr %i, align 8, !dbg !210
  br label %while.cond, !dbg !210
}

declare i64 @ProcessFfiManager.__field_get_worker_ids(i64)

declare i64 @ProcessFfiManager.__field_get_worker_handles(i64)

declare i64 @worker_handle_shmem_addr(i64)

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

declare i64 @marshal_encode(i64, i64, i64, i64)

declare i64 @worker_spawner_signal_worker(i64, i64, i64)

declare i64 @ProcessFfiManager.__field_get_spawner(i64)

declare i64 @worker_spawner_wait_for_worker(i64, i64)

declare i64 @worker_handle_pid(i64)

declare i64 @__vela_proc_waitpid(i64, i64)

declare i64 @process_ffi_handle_crash_void(i64, i64, i64)

declare i64 @WorkerConfig.__field_get_restart_on_crash(i64)

declare i64 @process_ffi_restart_worker(i64, i64)

define internal i64 @__pfm_decode_result_inline(i64 %0, i64 %1) !dbg !181 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %shmem_addr, align 8, !dbg !178
  %shmem_size = alloca i64, align 8, !dbg !178
  store i64 %1, ptr %shmem_size, align 8, !dbg !178
  %REPLY_MAGIC = alloca i64, align 8, !dbg !211
  store i64 6216458703890629444, ptr %REPLY_MAGIC, align 8, !dbg !211
    #dbg_declare(ptr %REPLY_MAGIC, !183, !DIExpression(), !212)
  %RESULTS_OFF = alloca i64, align 8, !dbg !213
  store i64 2048, ptr %RESULTS_OFF, align 8, !dbg !213
    #dbg_declare(ptr %RESULTS_OFF, !184, !DIExpression(), !214)
  %T_U64 = alloca i64, align 8, !dbg !215
  store i64 0, ptr %T_U64, align 8, !dbg !215
    #dbg_declare(ptr %T_U64, !185, !DIExpression(), !216)
  %T_I64 = alloca i64, align 8, !dbg !217
  store i64 1, ptr %T_I64, align 8, !dbg !217
    #dbg_declare(ptr %T_I64, !186, !DIExpression(), !218)
  %T_BYTES = alloca i64, align 8, !dbg !219
  store i64 2, ptr %T_BYTES, align 8, !dbg !219
    #dbg_declare(ptr %T_BYTES, !187, !DIExpression(), !220)
  %T_VOID = alloca i64, align 8, !dbg !221
  store i64 3, ptr %T_VOID, align 8, !dbg !221
    #dbg_declare(ptr %T_VOID, !188, !DIExpression(), !222)
  %E_SHMEM_TOO_SMALL = alloca i64, align 8, !dbg !223
  store i64 1, ptr %E_SHMEM_TOO_SMALL, align 8, !dbg !223
    #dbg_declare(ptr %E_SHMEM_TOO_SMALL, !189, !DIExpression(), !224)
  %E_BAD_RESULT_TAG = alloca i64, align 8, !dbg !225
  store i64 3, ptr %E_BAD_RESULT_TAG, align 8, !dbg !225
    #dbg_declare(ptr %E_BAD_RESULT_TAG, !190, !DIExpression(), !226)
  %E_WORKER_ERR = alloca i64, align 8, !dbg !227
  store i64 4, ptr %E_WORKER_ERR, align 8, !dbg !227
    #dbg_declare(ptr %E_WORKER_ERR, !191, !DIExpression(), !228)
  %E_MAGIC_MISMATCH = alloca i64, align 8, !dbg !229
  store i64 5, ptr %E_MAGIC_MISMATCH, align 8, !dbg !229
    #dbg_declare(ptr %E_MAGIC_MISMATCH, !192, !DIExpression(), !230)
  %E_NULL_SHMEM = alloca i64, align 8, !dbg !231
  store i64 6, ptr %E_NULL_SHMEM, align 8, !dbg !231
    #dbg_declare(ptr %E_NULL_SHMEM, !193, !DIExpression(), !232)
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !231
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond, label %then, label %else, !dbg !231

then:                                             ; preds = %entry
  %call = call i64 @__pfm_marshal_err(i64 -6), !dbg !233
  ret i64 %call, !dbg !233

else:                                             ; preds = %entry
  br label %merge, !dbg !233

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !233
  %lt = icmp slt i64 %shmem_size2, 2072, !dbg !233
  %lt.i64 = zext i1 %lt to i64, !dbg !233
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !233
  br i1 %cond3, label %then4, label %else5, !dbg !233

then4:                                            ; preds = %merge
  %call7 = call i64 @__pfm_marshal_err(i64 -1), !dbg !234
  ret i64 %call7, !dbg !234

else5:                                            ; preds = %merge
  br label %merge6, !dbg !234

merge6:                                           ; preds = %else5
  %shmem_addr8 = load i64, ptr %shmem_addr, align 8, !dbg !235
  %add = add i64 %shmem_addr8, 24, !dbg !235
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !235
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !235
  %status = alloca i64, align 8, !dbg !235
  store i64 %vload, ptr %status, align 8, !dbg !235
    #dbg_declare(ptr %status, !194, !DIExpression(), !236)
  %ne = icmp ne i64 %vload, 0, !dbg !235
  %ne.i64 = zext i1 %ne to i64, !dbg !235
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !235
  br i1 %cond9, label %then10, label %else11, !dbg !235

then10:                                           ; preds = %merge6
  %call13 = call i64 @__pfm_marshal_err(i64 -4), !dbg !237
  ret i64 %call13, !dbg !237

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !237

merge12:                                          ; preds = %else11
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !238
  %add15 = add i64 %shmem_addr14, 2048, !dbg !238
  %vload.ptr16 = inttoptr i64 %add15 to ptr, !dbg !238
  %vload17 = load volatile i64, ptr %vload.ptr16, align 8, !dbg !238
  %reply_magic = alloca i64, align 8, !dbg !238
  store i64 %vload17, ptr %reply_magic, align 8, !dbg !238
    #dbg_declare(ptr %reply_magic, !195, !DIExpression(), !239)
  %ne18 = icmp ne i64 %vload17, 6216458703890629444, !dbg !238
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !238
  %cond20 = trunc i64 %ne.i6419 to i1, !dbg !238
  br i1 %cond20, label %then21, label %else22, !dbg !238

then21:                                           ; preds = %merge12
  %call24 = call i64 @__pfm_marshal_err(i64 -5), !dbg !240
  ret i64 %call24, !dbg !240

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !240

merge23:                                          ; preds = %else22
  %shmem_addr25 = load i64, ptr %shmem_addr, align 8, !dbg !241
  %add26 = add i64 %shmem_addr25, 2048, !dbg !241
  %add27 = add i64 %add26, 8, !dbg !241
  %vload.ptr28 = inttoptr i64 %add27 to ptr, !dbg !241
  %vload29 = load volatile i64, ptr %vload.ptr28, align 8, !dbg !241
  %result_count = alloca i64, align 8, !dbg !241
  store i64 %vload29, ptr %result_count, align 8, !dbg !241
    #dbg_declare(ptr %result_count, !196, !DIExpression(), !242)
  %eq30 = icmp eq i64 %vload29, 0, !dbg !241
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !241
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !241
  br i1 %cond32, label %then33, label %else34, !dbg !241

then33:                                           ; preds = %merge23
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !243
  store i64 0, ptr %field, align 8, !dbg !243
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !243
  store i64 3, ptr %field36, align 8, !dbg !243
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !243
  store i64 0, ptr %field37, align 8, !dbg !243
  %call38 = call i64 @List.new(), !dbg !243
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !243
  store i64 %call38, ptr %field39, align 8, !dbg !243
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !243
  ret i64 %struct.i64, !dbg !243

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !243

merge35:                                          ; preds = %else34
  %off = alloca i64, align 8, !dbg !244
  store i64 2064, ptr %off, align 8, !dbg !244
    #dbg_declare(ptr %off, !197, !DIExpression(), !245)
  %off40 = load i64, ptr %off, align 8, !dbg !244
  %add41 = add i64 %off40, 8, !dbg !244
  %shmem_size42 = load i64, ptr %shmem_size, align 8, !dbg !244
  %gt = icmp sgt i64 %add41, %shmem_size42, !dbg !244
  %gt.i64 = zext i1 %gt to i64, !dbg !244
  %cond43 = trunc i64 %gt.i64 to i1, !dbg !244
  br i1 %cond43, label %then44, label %else45, !dbg !244

then44:                                           ; preds = %merge35
  %call47 = call i64 @__pfm_marshal_err(i64 -1), !dbg !246
  ret i64 %call47, !dbg !246

else45:                                           ; preds = %merge35
  br label %merge46, !dbg !246

merge46:                                          ; preds = %else45
  %shmem_addr48 = load i64, ptr %shmem_addr, align 8, !dbg !247
  %off49 = load i64, ptr %off, align 8, !dbg !247
  %add50 = add i64 %shmem_addr48, %off49, !dbg !247
  %vload.ptr51 = inttoptr i64 %add50 to ptr, !dbg !247
  %vload52 = load volatile i64, ptr %vload.ptr51, align 8, !dbg !247
  %tag = alloca i64, align 8, !dbg !247
  store i64 %vload52, ptr %tag, align 8, !dbg !247
    #dbg_declare(ptr %tag, !198, !DIExpression(), !248)
  %off53 = load i64, ptr %off, align 8, !dbg !249
  %add54 = add i64 %off53, 8, !dbg !249
  store i64 %add54, ptr %off, align 8, !dbg !249
  %eq55 = icmp eq i64 %vload52, 3, !dbg !249
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !249
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !249
  br i1 %cond57, label %then58, label %else59, !dbg !249

then58:                                           ; preds = %merge46
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !250
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !250
  store i64 0, ptr %field62, align 8, !dbg !250
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !250
  store i64 3, ptr %field63, align 8, !dbg !250
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !250
  store i64 0, ptr %field64, align 8, !dbg !250
  %call65 = call i64 @List.new(), !dbg !250
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !250
  store i64 %call65, ptr %field66, align 8, !dbg !250
  %struct.i6467 = ptrtoint ptr %struct61 to i64, !dbg !250
  ret i64 %struct.i6467, !dbg !250

else59:                                           ; preds = %merge46
  br label %merge60, !dbg !250

merge60:                                          ; preds = %else59
  %ne68 = icmp ne i64 %vload52, 0, !dbg !250
  %ne.i6469 = zext i1 %ne68 to i64, !dbg !250
  %and.l = trunc i64 %ne.i6469 to i1, !dbg !250
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !250

and.rhs:                                          ; preds = %merge60
  %ne70 = icmp ne i64 %vload52, 1, !dbg !250
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !250
  %and.r = trunc i64 %ne.i6471 to i1, !dbg !250
  br label %and.merge, !dbg !250

and.merge:                                        ; preds = %and.rhs, %merge60
  %and = phi i64 [ 0, %merge60 ], [ %ne.i6471, %and.rhs ], !dbg !250
  %and.l72 = trunc i64 %and to i1, !dbg !250
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !250

and.rhs73:                                        ; preds = %and.merge
  %ne75 = icmp ne i64 %vload52, 2, !dbg !250
  %ne.i6476 = zext i1 %ne75 to i64, !dbg !250
  %and.r77 = trunc i64 %ne.i6476 to i1, !dbg !250
  br label %and.merge74, !dbg !250

and.merge74:                                      ; preds = %and.rhs73, %and.merge
  %and78 = phi i64 [ 0, %and.merge ], [ %ne.i6476, %and.rhs73 ], !dbg !250
  %cond79 = trunc i64 %and78 to i1, !dbg !250
  br i1 %cond79, label %then80, label %else81, !dbg !250

then80:                                           ; preds = %and.merge74
  %call83 = call i64 @__pfm_marshal_err(i64 -3), !dbg !251
  ret i64 %call83, !dbg !251

else81:                                           ; preds = %and.merge74
  br label %merge82, !dbg !251

merge82:                                          ; preds = %else81
  %off84 = load i64, ptr %off, align 8, !dbg !251
  %add85 = add i64 %off84, 8, !dbg !251
  %shmem_size86 = load i64, ptr %shmem_size, align 8, !dbg !251
  %gt87 = icmp sgt i64 %add85, %shmem_size86, !dbg !251
  %gt.i6488 = zext i1 %gt87 to i64, !dbg !251
  %cond89 = trunc i64 %gt.i6488 to i1, !dbg !251
  br i1 %cond89, label %then90, label %else91, !dbg !251

then90:                                           ; preds = %merge82
  %call93 = call i64 @__pfm_marshal_err(i64 -1), !dbg !252
  ret i64 %call93, !dbg !252

else91:                                           ; preds = %merge82
  br label %merge92, !dbg !252

merge92:                                          ; preds = %else91
  %shmem_addr94 = load i64, ptr %shmem_addr, align 8, !dbg !253
  %off95 = load i64, ptr %off, align 8, !dbg !253
  %add96 = add i64 %shmem_addr94, %off95, !dbg !253
  %vload.ptr97 = inttoptr i64 %add96 to ptr, !dbg !253
  %vload98 = load volatile i64, ptr %vload.ptr97, align 8, !dbg !253
  %value = alloca i64, align 8, !dbg !253
  store i64 %vload98, ptr %value, align 8, !dbg !253
    #dbg_declare(ptr %value, !199, !DIExpression(), !254)
  %off99 = load i64, ptr %off, align 8, !dbg !255
  %add100 = add i64 %off99, 8, !dbg !255
  store i64 %add100, ptr %off, align 8, !dbg !255
  %data = alloca i64, align 8, !dbg !256
  %call101 = call i64 @List.new(), !dbg !256
  store i64 %call101, ptr %data, align 8, !dbg !256
    #dbg_declare(ptr %data, !200, !DIExpression(), !257)
  %eq102 = icmp eq i64 %vload52, 2, !dbg !256
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !256
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !256
  br i1 %cond104, label %then105, label %else106, !dbg !256

then105:                                          ; preds = %merge92
  %shmem_size108 = load i64, ptr %shmem_size, align 8, !dbg !258
  %off109 = load i64, ptr %off, align 8, !dbg !258
  %sub = sub i64 %shmem_size108, %off109, !dbg !258
  %remaining = alloca i64, align 8, !dbg !258
  store i64 %sub, ptr %remaining, align 8, !dbg !258
    #dbg_declare(ptr %remaining, !201, !DIExpression(), !259)
  %call110 = call i64 @safe_padded_bytes(i64 %vload98, i64 %sub), !dbg !260
  %pad_i = alloca i64, align 8, !dbg !260
  store i64 %call110, ptr %pad_i, align 8, !dbg !260
    #dbg_declare(ptr %pad_i, !202, !DIExpression(), !261)
  %lt111 = icmp slt i64 %call110, 0, !dbg !260
  %lt.i64112 = zext i1 %lt111 to i64, !dbg !260
  %cond113 = trunc i64 %lt.i64112 to i1, !dbg !260
  br i1 %cond113, label %then114, label %else115, !dbg !260

else106:                                          ; preds = %merge92
  br label %merge107, !dbg !262

merge107:                                         ; preds = %else106, %merge116
  %ifval = phi i64 [ %call120, %merge116 ], [ 0, %else106 ], !dbg !262
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !180
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !180
  store i64 0, ptr %field122, align 8, !dbg !180
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !180
  store i64 %vload52, ptr %field123, align 8, !dbg !180
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !180
  store i64 %vload98, ptr %field124, align 8, !dbg !180
  %data125 = load i64, ptr %data, align 8, !dbg !180
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !180
  store i64 %data125, ptr %field126, align 8, !dbg !180
  %struct.i64127 = ptrtoint ptr %struct121 to i64, !dbg !180
  ret i64 %struct.i64127, !dbg !180

then114:                                          ; preds = %then105
  %call117 = call i64 @__pfm_marshal_err(i64 %call110), !dbg !263
  ret i64 %call117, !dbg !263

else115:                                          ; preds = %then105
  br label %merge116, !dbg !263

merge116:                                         ; preds = %else115
  %shmem_addr118 = load i64, ptr %shmem_addr, align 8, !dbg !262
  %off119 = load i64, ptr %off, align 8, !dbg !262
  %call120 = call i64 @read_bytes(i64 %shmem_addr118, i64 %off119, i64 %vload98), !dbg !262
  store i64 %call120, ptr %data, align 8, !dbg !262
  br label %merge107, !dbg !262
}

declare noalias ptr @malloc(i32)

declare i64 @safe_padded_bytes(i64, i64)

declare i64 @read_bytes(i64, i64, i64)

define internal i64 @__pfm_u64_max() !dbg !264 {
entry:
  ret i64 -1, !dbg !265
}

define internal i64 @__pfm_marshal_arg(i64 %0, i64 %1) !dbg !266 {
entry:
  %tag = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %tag, align 8, !dbg !265
  %value = alloca i64, align 8, !dbg !265
  store i64 %1, ptr %value, align 8, !dbg !265
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !267
  %tag1 = load i64, ptr %tag, align 8, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !267
  store i64 %tag1, ptr %field, align 8, !dbg !267
  %value2 = load i64, ptr %value, align 8, !dbg !267
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !267
  store i64 %value2, ptr %field3, align 8, !dbg !267
  %call = call i64 @List.new(), !dbg !267
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !267
  store i64 %call, ptr %field4, align 8, !dbg !267
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !267
  ret i64 %struct.i64, !dbg !267
}

define internal i64 @__pfm_worker_config(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, ptr %5) !dbg !268 {
entry:
  %pool_size = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %pool_size, align 8, !dbg !267
  %shmem_bytes = alloca i64, align 8, !dbg !267
  store i64 %1, ptr %shmem_bytes, align 8, !dbg !267
  %timeout_secs = alloca i64, align 8, !dbg !267
  store i64 %2, ptr %timeout_secs, align 8, !dbg !267
  %restart_on_crash = alloca i64, align 8, !dbg !267
  store i64 %3, ptr %restart_on_crash, align 8, !dbg !267
  %max_mem_bytes = alloca i64, align 8, !dbg !267
  store i64 %4, ptr %max_mem_bytes, align 8, !dbg !267
  %profile_name = alloca ptr, align 8, !dbg !267
  store ptr %5, ptr %profile_name, align 8, !dbg !267
  %restart = alloca i64, align 8, !dbg !271
  store i64 0, ptr %restart, align 8, !dbg !271
    #dbg_declare(ptr %restart, !270, !DIExpression(), !272)
  %restart_on_crash1 = load i64, ptr %restart_on_crash, align 8, !dbg !271
  %ne = icmp ne i64 %restart_on_crash1, 0, !dbg !271
  %ne.i64 = zext i1 %ne to i64, !dbg !271
  %cond = trunc i64 %ne.i64 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  store i64 1, ptr %restart, align 8, !dbg !273
  br label %merge, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !273
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !274
  %pool_size2 = load i64, ptr %pool_size, align 8, !dbg !274
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !274
  store i64 %pool_size2, ptr %field, align 8, !dbg !274
  %etag = call i64 @TransportKind.SharedMemory(), !dbg !274
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !274
  store i64 %etag, ptr %field3, align 8, !dbg !274
  %timeout_secs4 = load i64, ptr %timeout_secs, align 8, !dbg !274
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !274
  store i64 %timeout_secs4, ptr %field5, align 8, !dbg !274
  %max_mem_bytes6 = load i64, ptr %max_mem_bytes, align 8, !dbg !274
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !274
  store i64 %max_mem_bytes6, ptr %field7, align 8, !dbg !274
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !274
  store i64 60, ptr %field8, align 8, !dbg !274
  %restart9 = load i64, ptr %restart, align 8, !dbg !274
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !274
  store i64 %restart9, ptr %field10, align 8, !dbg !274
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !274
  store i64 5, ptr %field11, align 8, !dbg !274
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !274
  store i64 1, ptr %field12, align 8, !dbg !274
  %profile_name13 = load ptr, ptr %profile_name, align 8, !dbg !274
  %v.i64 = ptrtoint ptr %profile_name13 to i64, !dbg !274
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !274
  store i64 %v.i64, ptr %field14, align 8, !dbg !274
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !274
  store i64 1, ptr %field15, align 8, !dbg !274
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !274
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field16, align 8, !dbg !274
  %shmem_bytes17 = load i64, ptr %shmem_bytes, align 8, !dbg !274
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !274
  store i64 %shmem_bytes17, ptr %field18, align 8, !dbg !274
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !274
  store i64 0, ptr %field19, align 8, !dbg !274
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !274
  ret i64 %struct.i64, !dbg !274
}

declare i64 @TransportKind.SharedMemory()

define internal i64 @__pfm_get_or_init(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, ptr %6) !dbg !275 {
entry:
  %module_id = alloca i64, align 8, !dbg !274
  store i64 %0, ptr %module_id, align 8, !dbg !274
  %pool_size = alloca i64, align 8, !dbg !274
  store i64 %1, ptr %pool_size, align 8, !dbg !274
  %shmem_bytes = alloca i64, align 8, !dbg !274
  store i64 %2, ptr %shmem_bytes, align 8, !dbg !274
  %timeout_secs = alloca i64, align 8, !dbg !274
  store i64 %3, ptr %timeout_secs, align 8, !dbg !274
  %restart_on_crash = alloca i64, align 8, !dbg !274
  store i64 %4, ptr %restart_on_crash, align 8, !dbg !274
  %max_mem_bytes = alloca i64, align 8, !dbg !274
  store i64 %5, ptr %max_mem_bytes, align 8, !dbg !274
  %profile_name = alloca ptr, align 8, !dbg !274
  store ptr %6, ptr %profile_name, align 8, !dbg !274
  call void @__pfm_ensure_init(), !dbg !274
  %module_id1 = load i64, ptr %module_id, align 8, !dbg !282
  %call = call i64 @__pfm_find_slot(i64 %module_id1), !dbg !282
  %found = alloca i64, align 8, !dbg !282
  store i64 %call, ptr %found, align 8, !dbg !282
    #dbg_declare(ptr %found, !277, !DIExpression(), !283)
  %lt = icmp slt i64 %call, 8, !dbg !282
  %lt.i64 = zext i1 %lt to i64, !dbg !282
  %cond = trunc i64 %lt.i64 to i1, !dbg !282
  br i1 %cond, label %then, label %else, !dbg !282

then:                                             ; preds = %entry
  ret i64 %call, !dbg !284

else:                                             ; preds = %entry
  br label %merge, !dbg !284

merge:                                            ; preds = %else
  %free_idx = alloca i64, align 8, !dbg !285
  store i64 8, ptr %free_idx, align 8, !dbg !285
    #dbg_declare(ptr %free_idx, !278, !DIExpression(), !286)
  %si = alloca i64, align 8, !dbg !287
  store i64 0, ptr %si, align 8, !dbg !287
    #dbg_declare(ptr %si, !279, !DIExpression(), !288)
  br label %while.cond, !dbg !289

while.cond:                                       ; preds = %merge10, %merge
  %si2 = load i64, ptr %si, align 8, !dbg !289
  %lt3 = icmp slt i64 %si2, 8, !dbg !289
  %lt.i644 = zext i1 %lt3 to i64, !dbg !289
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !289
  br i1 %cond5, label %while.body, label %while.end, !dbg !289

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !289
  %si6 = load i64, ptr %si, align 8, !dbg !289
  %idx = call i64 @List.__index(i64 %__PFM_SLOT_USED, i64 %si6), !dbg !289
  %eq = icmp eq i64 %idx, 0, !dbg !289
  %eq.i64 = zext i1 %eq to i64, !dbg !289
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !289
  br i1 %cond7, label %then8, label %else9, !dbg !289

while.end:                                        ; preds = %while.cond
  %free_idx13 = load i64, ptr %free_idx, align 8, !dbg !290
  %ge = icmp sge i64 %free_idx13, 8, !dbg !290
  %ge.i64 = zext i1 %ge to i64, !dbg !290
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !290
  br i1 %cond14, label %then15, label %else16, !dbg !290

then8:                                            ; preds = %while.body
  %si11 = load i64, ptr %si, align 8, !dbg !291
  store i64 %si11, ptr %free_idx, align 8, !dbg !291
  store i64 8, ptr %si, align 8, !dbg !292
  br label %merge10, !dbg !292

else9:                                            ; preds = %while.body
  %si12 = load i64, ptr %si, align 8, !dbg !290
  %add = add i64 %si12, 1, !dbg !290
  store i64 %add, ptr %si, align 8, !dbg !290
  br label %merge10, !dbg !290

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ 8, %then8 ], [ %add, %else9 ], !dbg !290
  br label %while.cond, !dbg !290

then15:                                           ; preds = %while.end
  %call18 = call i64 @__pfm_u64_max(), !dbg !293
  ret i64 %call18, !dbg !293

else16:                                           ; preds = %while.end
  br label %merge17, !dbg !293

merge17:                                          ; preds = %else16
  %__PFM_SLOT_USED19 = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !294
  %free_idx20 = load i64, ptr %free_idx, align 8, !dbg !294
  %a.ptr = inttoptr i64 %__PFM_SLOT_USED19 to ptr, !dbg !294
  %call21 = call ptr @__pfm_list_set_u64(ptr %a.ptr, i64 %free_idx20, i64 1), !dbg !294
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !294
  store i64 %r.nat, ptr @__PFM_SLOT_USED, align 8, !dbg !294
  %__PFM_MIDS = load i64, ptr @__PFM_MIDS, align 8, !dbg !295
  %free_idx22 = load i64, ptr %free_idx, align 8, !dbg !295
  %module_id23 = load i64, ptr %module_id, align 8, !dbg !295
  %a.ptr24 = inttoptr i64 %__PFM_MIDS to ptr, !dbg !295
  %call25 = call ptr @__pfm_list_set_u64(ptr %a.ptr24, i64 %free_idx22, i64 %module_id23), !dbg !295
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !295
  store i64 %r.nat26, ptr @__PFM_MIDS, align 8, !dbg !295
  %cfg = alloca i64, align 8, !dbg !296
  %pool_size27 = load i64, ptr %pool_size, align 8, !dbg !296
  %shmem_bytes28 = load i64, ptr %shmem_bytes, align 8, !dbg !296
  %timeout_secs29 = load i64, ptr %timeout_secs, align 8, !dbg !296
  %restart_on_crash30 = load i64, ptr %restart_on_crash, align 8, !dbg !296
  %max_mem_bytes31 = load i64, ptr %max_mem_bytes, align 8, !dbg !296
  %profile_name32 = load ptr, ptr %profile_name, align 8, !dbg !296
  %v.i64 = ptrtoint ptr %profile_name32 to i64, !dbg !296
  %a.ptr33 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %call34 = call i64 @__pfm_worker_config(i64 %pool_size27, i64 %shmem_bytes28, i64 %timeout_secs29, i64 %restart_on_crash30, i64 %max_mem_bytes31, ptr %a.ptr33), !dbg !296
  store i64 %call34, ptr %cfg, align 8, !dbg !296
    #dbg_declare(ptr %cfg, !280, !DIExpression(), !297)
  %module_id35 = load i64, ptr %module_id, align 8, !dbg !298
  %cfg36 = load i64, ptr %cfg, align 8, !dbg !298
  %s.ptr = inttoptr i64 %cfg36 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !298
  store i64 %module_id35, ptr %field, align 8, !dbg !298
  %free_idx37 = load i64, ptr %free_idx, align 8, !dbg !299
  %cfg38 = load i64, ptr %cfg, align 8, !dbg !299
  %a.ptr39 = inttoptr i64 %cfg38 to ptr, !dbg !299
  %call40 = call i1 @__pfm_init_slot(i64 %free_idx37, ptr %a.ptr39), !dbg !299
  %p.nat = zext i1 %call40 to i64, !dbg !299
  %ok = alloca i64, align 8, !dbg !299
  store i64 %p.nat, ptr %ok, align 8, !dbg !299
    #dbg_declare(ptr %ok, !281, !DIExpression(), !300)
  %eq41 = icmp eq i64 %p.nat, 0, !dbg !299
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !299
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !299
  br i1 %cond43, label %then44, label %else45, !dbg !299

then44:                                           ; preds = %merge17
  %__PFM_SLOT_USED47 = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !301
  %free_idx48 = load i64, ptr %free_idx, align 8, !dbg !301
  %a.ptr49 = inttoptr i64 %__PFM_SLOT_USED47 to ptr, !dbg !301
  %call50 = call ptr @__pfm_list_set_u64(ptr %a.ptr49, i64 %free_idx48, i64 0), !dbg !301
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !301
  store i64 %r.nat51, ptr @__PFM_SLOT_USED, align 8, !dbg !301
  %__PFM_MIDS52 = load i64, ptr @__PFM_MIDS, align 8, !dbg !302
  %free_idx53 = load i64, ptr %free_idx, align 8, !dbg !302
  %a.ptr54 = inttoptr i64 %__PFM_MIDS52 to ptr, !dbg !302
  %call55 = call ptr @__pfm_list_set_u64(ptr %a.ptr54, i64 %free_idx53, i64 0), !dbg !302
  %r.nat56 = ptrtoint ptr %call55 to i64, !dbg !302
  store i64 %r.nat56, ptr @__PFM_MIDS, align 8, !dbg !302
  %call57 = call i64 @__pfm_u64_max(), !dbg !303
  ret i64 %call57, !dbg !303

else45:                                           ; preds = %merge17
  br label %merge46, !dbg !303

merge46:                                          ; preds = %else45
  %free_idx58 = load i64, ptr %free_idx, align 8, !dbg !304
  ret i64 %free_idx58, !dbg !304
}

define i64 @process_ffi_module_dispatch_scalar(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, ptr %6, i64 %7, i64 %8, i64 %9, i64 %10) !dbg !305 {
entry:
  %module_id = alloca i64, align 8, !dbg !304
  store i64 %0, ptr %module_id, align 8, !dbg !304
  %pool_size = alloca i64, align 8, !dbg !304
  store i64 %1, ptr %pool_size, align 8, !dbg !304
  %shmem_bytes = alloca i64, align 8, !dbg !304
  store i64 %2, ptr %shmem_bytes, align 8, !dbg !304
  %timeout_secs = alloca i64, align 8, !dbg !304
  store i64 %3, ptr %timeout_secs, align 8, !dbg !304
  %restart_on_crash = alloca i64, align 8, !dbg !304
  store i64 %4, ptr %restart_on_crash, align 8, !dbg !304
  %max_mem_bytes = alloca i64, align 8, !dbg !304
  store i64 %5, ptr %max_mem_bytes, align 8, !dbg !304
  %profile_name = alloca ptr, align 8, !dbg !304
  store ptr %6, ptr %profile_name, align 8, !dbg !304
  %fn_id = alloca i64, align 8, !dbg !304
  store i64 %7, ptr %fn_id, align 8, !dbg !304
  %args_count = alloca i64, align 8, !dbg !304
  store i64 %8, ptr %args_count, align 8, !dbg !304
  %args_packed_addr = alloca i64, align 8, !dbg !304
  store i64 %9, ptr %args_packed_addr, align 8, !dbg !304
  %out_value_addr = alloca i64, align 8, !dbg !304
  store i64 %10, ptr %out_value_addr, align 8, !dbg !304
  call void @__pfm_ensure_init(), !dbg !304
  %args = alloca i64, align 8, !dbg !315
  %call = call i64 @List.new(), !dbg !315
  store i64 %call, ptr %args, align 8, !dbg !315
    #dbg_declare(ptr %args, !307, !DIExpression(), !316)
  %i = alloca i64, align 8, !dbg !317
  store i64 0, ptr %i, align 8, !dbg !317
    #dbg_declare(ptr %i, !308, !DIExpression(), !318)
  br label %while.cond, !dbg !319

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !319
  %args_count2 = load i64, ptr %args_count, align 8, !dbg !319
  %lt = icmp slt i64 %i1, %args_count2, !dbg !319
  %lt.i64 = zext i1 %lt to i64, !dbg !319
  %cond = trunc i64 %lt.i64 to i1, !dbg !319
  br i1 %cond, label %while.body, label %while.end, !dbg !319

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !320
  %mul = mul i64 %i3, 16, !dbg !320
  %off = alloca i64, align 8, !dbg !320
  store i64 %mul, ptr %off, align 8, !dbg !320
    #dbg_declare(ptr %off, !309, !DIExpression(), !321)
  %args_packed_addr4 = load i64, ptr %args_packed_addr, align 8, !dbg !322
  %add = add i64 %args_packed_addr4, %mul, !dbg !322
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !322
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !322
  %tag = alloca i64, align 8, !dbg !322
  store i64 %vload, ptr %tag, align 8, !dbg !322
    #dbg_declare(ptr %tag, !310, !DIExpression(), !323)
  %args_packed_addr5 = load i64, ptr %args_packed_addr, align 8, !dbg !324
  %add6 = add i64 %args_packed_addr5, %mul, !dbg !324
  %add7 = add i64 %add6, 8, !dbg !324
  %vload.ptr8 = inttoptr i64 %add7 to ptr, !dbg !324
  %vload9 = load volatile i64, ptr %vload.ptr8, align 8, !dbg !324
  %val = alloca i64, align 8, !dbg !324
  store i64 %vload9, ptr %val, align 8, !dbg !324
    #dbg_declare(ptr %val, !311, !DIExpression(), !325)
  %args10 = load i64, ptr %args, align 8, !dbg !324
  %call11 = call i64 @__pfm_marshal_arg(i64 %vload, i64 %vload9), !dbg !324
  %call12 = call i64 @List.push(i64 %args10, i64 %call11), !dbg !324
  %i13 = load i64, ptr %i, align 8, !dbg !326
  %add14 = add i64 %i13, 1, !dbg !326
  store i64 %add14, ptr %i, align 8, !dbg !326
  br label %while.cond, !dbg !326

while.end:                                        ; preds = %while.cond
  %module_id15 = load i64, ptr %module_id, align 8, !dbg !327
  %pool_size16 = load i64, ptr %pool_size, align 8, !dbg !327
  %shmem_bytes17 = load i64, ptr %shmem_bytes, align 8, !dbg !327
  %timeout_secs18 = load i64, ptr %timeout_secs, align 8, !dbg !327
  %restart_on_crash19 = load i64, ptr %restart_on_crash, align 8, !dbg !327
  %max_mem_bytes20 = load i64, ptr %max_mem_bytes, align 8, !dbg !327
  %profile_name21 = load ptr, ptr %profile_name, align 8, !dbg !327
  %v.i64 = ptrtoint ptr %profile_name21 to i64, !dbg !327
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !327
  %call22 = call i64 @__pfm_get_or_init(i64 %module_id15, i64 %pool_size16, i64 %shmem_bytes17, i64 %timeout_secs18, i64 %restart_on_crash19, i64 %max_mem_bytes20, ptr %a.ptr), !dbg !327
  %slot = alloca i64, align 8, !dbg !327
  store i64 %call22, ptr %slot, align 8, !dbg !327
    #dbg_declare(ptr %slot, !312, !DIExpression(), !328)
  %call23 = call i64 @__pfm_u64_max(), !dbg !327
  %eq = icmp eq i64 %call22, %call23, !dbg !327
  %eq.i64 = zext i1 %eq to i64, !dbg !327
  %cond24 = trunc i64 %eq.i64 to i1, !dbg !327
  br i1 %cond24, label %then, label %else, !dbg !327

then:                                             ; preds = %while.end
  ret i64 -7, !dbg !329

else:                                             ; preds = %while.end
  br label %merge, !dbg !329

merge:                                            ; preds = %else
  %call25 = call i1 @__pfm_is_initialized_in_slot(i64 %call22), !dbg !329
  %p.nat = zext i1 %call25 to i64, !dbg !329
  %eq26 = icmp eq i64 %p.nat, 0, !dbg !329
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !329
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !329
  br i1 %cond28, label %then29, label %else30, !dbg !329

then29:                                           ; preds = %merge
  ret i64 -7, !dbg !330

else30:                                           ; preds = %merge
  br label %merge31, !dbg !330

merge31:                                          ; preds = %else30
  %call32 = call i64 @__pfm_find_idle_worker_in_slot(i64 %call22), !dbg !331
  %wid = alloca i64, align 8, !dbg !331
  store i64 %call32, ptr %wid, align 8, !dbg !331
    #dbg_declare(ptr %wid, !313, !DIExpression(), !332)
  %call33 = call i64 @__pfm_pool_size_in_slot(i64 %call22), !dbg !331
  %ge = icmp sge i64 %call32, %call33, !dbg !331
  %ge.i64 = zext i1 %ge to i64, !dbg !331
  %cond34 = trunc i64 %ge.i64 to i1, !dbg !331
  br i1 %cond34, label %then35, label %else36, !dbg !331

then35:                                           ; preds = %merge31
  ret i64 -7, !dbg !333

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !333

merge37:                                          ; preds = %else36
  %call38 = call i1 @__pfm_mark_busy_in_slot(i64 %call22, i64 %call32), !dbg !333
  %p.nat39 = zext i1 %call38 to i64, !dbg !333
  %fn_id40 = load i64, ptr %fn_id, align 8, !dbg !334
  %args41 = load i64, ptr %args, align 8, !dbg !334
  %a.ptr42 = inttoptr i64 %args41 to ptr, !dbg !334
  %call43 = call i64 @__pfm_marshal_call_in_slot(i64 %call22, i64 %call32, i64 %fn_id40, ptr %a.ptr42), !dbg !334
  %r = alloca i64, align 8, !dbg !334
  store i64 %call43, ptr %r, align 8, !dbg !334
    #dbg_declare(ptr %r, !314, !DIExpression(), !335)
  %call44 = call i1 @__pfm_mark_idle_in_slot(i64 %call22, i64 %call32), !dbg !334
  %p.nat45 = zext i1 %call44 to i64, !dbg !334
  %s.ptr = inttoptr i64 %call43 to ptr, !dbg !334
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !334
  %error_code = load i64, ptr %field, align 8, !dbg !334
  %ne = icmp ne i64 %error_code, 0, !dbg !334
  %ne.i64 = zext i1 %ne to i64, !dbg !334
  %cond46 = trunc i64 %ne.i64 to i1, !dbg !334
  br i1 %cond46, label %then47, label %else48, !dbg !334

then47:                                           ; preds = %merge37
  %s.ptr50 = inttoptr i64 %call43 to ptr, !dbg !336
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !336
  %error_code52 = load i64, ptr %field51, align 8, !dbg !336
  ret i64 %error_code52, !dbg !336

else48:                                           ; preds = %merge37
  br label %merge49, !dbg !336

merge49:                                          ; preds = %else48
  %out_value_addr53 = load i64, ptr %out_value_addr, align 8, !dbg !336
  %ne54 = icmp ne i64 %out_value_addr53, 0, !dbg !336
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !336
  %cond56 = trunc i64 %ne.i6455 to i1, !dbg !336
  br i1 %cond56, label %then57, label %else58, !dbg !336

then57:                                           ; preds = %merge49
  %out_value_addr60 = load i64, ptr %out_value_addr, align 8, !dbg !336
  %s.ptr61 = inttoptr i64 %call43 to ptr, !dbg !336
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 2, !dbg !336
  %value = load i64, ptr %field62, align 8, !dbg !336
  %vstore.ptr = inttoptr i64 %out_value_addr60 to ptr, !dbg !336
  store volatile i64 %value, ptr %vstore.ptr, align 8, !dbg !336
  br label %merge59, !dbg !336

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !336

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ 0, %then57 ], [ 0, %else58 ], !dbg !336
  ret i64 0, !dbg !337
}

define i64 @__pfm_pool_len() !dbg !338 {
entry:
  call void @__pfm_ensure_init(), !dbg !337
  %count = alloca i64, align 8, !dbg !342
  store i64 0, ptr %count, align 8, !dbg !342
    #dbg_declare(ptr %count, !340, !DIExpression(), !343)
  %i = alloca i64, align 8, !dbg !344
  store i64 0, ptr %i, align 8, !dbg !344
    #dbg_declare(ptr %i, !341, !DIExpression(), !345)
  br label %while.cond, !dbg !346

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !346
  %lt = icmp slt i64 %i1, 8, !dbg !346
  %lt.i64 = zext i1 %lt to i64, !dbg !346
  %cond = trunc i64 %lt.i64 to i1, !dbg !346
  br i1 %cond, label %while.body, label %while.end, !dbg !346

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !346
  %i2 = load i64, ptr %i, align 8, !dbg !346
  %idx = call i64 @List.__index(i64 %__PFM_SLOT_USED, i64 %i2), !dbg !346
  %ne = icmp ne i64 %idx, 0, !dbg !346
  %ne.i64 = zext i1 %ne to i64, !dbg !346
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !346
  br i1 %cond3, label %then, label %else, !dbg !346

while.end:                                        ; preds = %while.cond
  %count7 = load i64, ptr %count, align 8, !dbg !347
  ret i64 %count7, !dbg !347

then:                                             ; preds = %while.body
  %count4 = load i64, ptr %count, align 8, !dbg !348
  %add = add i64 %count4, 1, !dbg !348
  store i64 %add, ptr %count, align 8, !dbg !348
  br label %merge, !dbg !348

else:                                             ; preds = %while.body
  br label %merge, !dbg !348

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !348
  %i5 = load i64, ptr %i, align 8, !dbg !349
  %add6 = add i64 %i5, 1, !dbg !349
  store i64 %add6, ptr %i, align 8, !dbg !349
  br label %while.cond, !dbg !349
}

define i64 @__pfm_pool_has_mid(i64 %0) !dbg !350 {
entry:
  %mid = alloca i64, align 8, !dbg !347
  store i64 %0, ptr %mid, align 8, !dbg !347
  call void @__pfm_ensure_init(), !dbg !347
  %mid1 = load i64, ptr %mid, align 8, !dbg !353
  %call = call i64 @__pfm_find_slot(i64 %mid1), !dbg !353
  %idx = alloca i64, align 8, !dbg !353
  store i64 %call, ptr %idx, align 8, !dbg !353
    #dbg_declare(ptr %idx, !352, !DIExpression(), !354)
  %lt = icmp slt i64 %call, 8, !dbg !353
  %lt.i64 = zext i1 %lt to i64, !dbg !353
  %cond = trunc i64 %lt.i64 to i1, !dbg !353
  br i1 %cond, label %then, label %else, !dbg !353

then:                                             ; preds = %entry
  ret i64 1, !dbg !355

else:                                             ; preds = %entry
  br label %merge, !dbg !355

merge:                                            ; preds = %else
  ret i64 0, !dbg !356
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/marshal_call_pool.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__pfm_ensure_init", linkageName: "__pfm_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 67, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 56, column: 33, scope: !2)
!9 = !DILocation(line: 57, column: 18, scope: !2)
!10 = !DILocation(line: 58, column: 18, scope: !2)
!11 = !DILocation(line: 59, column: 18, scope: !2)
!12 = !DILocation(line: 60, column: 18, scope: !2)
!13 = !DILocation(line: 61, column: 18, scope: !2)
!14 = !DILocation(line: 62, column: 18, scope: !2)
!15 = !DILocation(line: 63, column: 18, scope: !2)
!16 = !DILocation(line: 64, column: 18, scope: !2)
!17 = !DILocation(line: 65, column: 21, scope: !2)
!18 = !DILocation(line: 66, column: 16, scope: !2)
!19 = !DILocation(line: 67, column: 5, scope: !2)
!20 = !DILocation(line: 67, scope: !2)
!21 = !DILocation(line: 68, column: 5, scope: !2)
!22 = !DILocation(line: 71, column: 11, scope: !2)
!23 = !DILocation(line: 73, column: 23, scope: !2)
!24 = distinct !DISubprogram(name: "__pfm_list_set_u64", linkageName: "__pfm_list_set_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28}
!26 = !DILocalVariable(name: "out", scope: !24, file: !1, line: 79, type: !7)
!27 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 80, type: !7)
!28 = !DILocalVariable(name: "n", scope: !24, file: !1, line: 81, type: !7)
!29 = !DILocation(line: 79, column: 5, scope: !24)
!30 = !DILocation(line: 79, scope: !24)
!31 = !DILocation(line: 80, column: 5, scope: !24)
!32 = !DILocation(line: 80, scope: !24)
!33 = !DILocation(line: 81, column: 5, scope: !24)
!34 = !DILocation(line: 81, scope: !24)
!35 = !DILocation(line: 82, column: 5, scope: !24)
!36 = !DILocation(line: 86, column: 5, scope: !24)
!37 = !DILocation(line: 84, column: 11, scope: !24)
!38 = distinct !DISubprogram(name: "__pfm_find_slot", linkageName: "__pfm_find_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40}
!40 = !DILocalVariable(name: "i", scope: !38, file: !1, line: 91, type: !7)
!41 = !DILocation(line: 91, column: 5, scope: !38)
!42 = !DILocation(line: 91, scope: !38)
!43 = !DILocation(line: 92, column: 5, scope: !38)
!44 = !DILocation(line: 98, column: 5, scope: !38)
!45 = !DILocation(line: 94, column: 39, scope: !38)
!46 = !DILocation(line: 96, column: 11, scope: !38)
!47 = distinct !DISubprogram(name: "__pfm_init_slot", linkageName: "__pfm_init_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 104, column: 22, scope: !47)
!49 = !DILocation(line: 105, column: 32, scope: !47)
!50 = !DILocation(line: 106, column: 9, scope: !47)
!51 = !DILocation(line: 109, column: 22, scope: !47)
!52 = !DILocation(line: 110, column: 32, scope: !47)
!53 = !DILocation(line: 111, column: 9, scope: !47)
!54 = !DILocation(line: 114, column: 22, scope: !47)
!55 = !DILocation(line: 115, column: 32, scope: !47)
!56 = !DILocation(line: 116, column: 9, scope: !47)
!57 = !DILocation(line: 119, column: 22, scope: !47)
!58 = !DILocation(line: 120, column: 32, scope: !47)
!59 = !DILocation(line: 121, column: 9, scope: !47)
!60 = !DILocation(line: 124, column: 22, scope: !47)
!61 = !DILocation(line: 125, column: 32, scope: !47)
!62 = !DILocation(line: 126, column: 9, scope: !47)
!63 = !DILocation(line: 129, column: 22, scope: !47)
!64 = !DILocation(line: 130, column: 32, scope: !47)
!65 = !DILocation(line: 131, column: 9, scope: !47)
!66 = !DILocation(line: 134, column: 22, scope: !47)
!67 = !DILocation(line: 135, column: 32, scope: !47)
!68 = !DILocation(line: 136, column: 9, scope: !47)
!69 = !DILocation(line: 139, column: 22, scope: !47)
!70 = !DILocation(line: 140, column: 32, scope: !47)
!71 = !DILocation(line: 141, column: 9, scope: !47)
!72 = !DILocation(line: 143, column: 5, scope: !47)
!73 = distinct !DISubprogram(name: "__pfm_is_initialized_in_slot", linkageName: "__pfm_is_initialized_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 147, column: 19, scope: !73)
!75 = !DILocation(line: 148, column: 19, scope: !73)
!76 = !DILocation(line: 149, column: 19, scope: !73)
!77 = !DILocation(line: 150, column: 19, scope: !73)
!78 = !DILocation(line: 151, column: 19, scope: !73)
!79 = !DILocation(line: 152, column: 19, scope: !73)
!80 = !DILocation(line: 153, column: 19, scope: !73)
!81 = !DILocation(line: 154, column: 19, scope: !73)
!82 = !DILocation(line: 155, column: 5, scope: !73)
!83 = distinct !DISubprogram(name: "__pfm_pool_size_in_slot", linkageName: "__pfm_pool_size_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 160, column: 19, scope: !83)
!85 = !DILocation(line: 161, column: 19, scope: !83)
!86 = !DILocation(line: 162, column: 19, scope: !83)
!87 = !DILocation(line: 163, column: 19, scope: !83)
!88 = !DILocation(line: 164, column: 19, scope: !83)
!89 = !DILocation(line: 165, column: 19, scope: !83)
!90 = !DILocation(line: 166, column: 19, scope: !83)
!91 = !DILocation(line: 167, column: 19, scope: !83)
!92 = !DILocation(line: 168, column: 5, scope: !83)
!93 = distinct !DISubprogram(name: "__pfm_find_idle_worker_in_slot", linkageName: "__pfm_find_idle_worker_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 172, column: 19, scope: !93)
!95 = !DILocation(line: 173, column: 19, scope: !93)
!96 = !DILocation(line: 174, column: 19, scope: !93)
!97 = !DILocation(line: 175, column: 19, scope: !93)
!98 = !DILocation(line: 176, column: 19, scope: !93)
!99 = !DILocation(line: 177, column: 19, scope: !93)
!100 = !DILocation(line: 178, column: 19, scope: !93)
!101 = !DILocation(line: 179, column: 19, scope: !93)
!102 = !DILocation(line: 180, column: 5, scope: !93)
!103 = distinct !DISubprogram(name: "__pfm_mark_busy_in_slot", linkageName: "__pfm_mark_busy_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 184, column: 19, scope: !103)
!105 = !DILocation(line: 185, column: 19, scope: !103)
!106 = !DILocation(line: 186, column: 19, scope: !103)
!107 = !DILocation(line: 187, column: 19, scope: !103)
!108 = !DILocation(line: 188, column: 19, scope: !103)
!109 = !DILocation(line: 189, column: 19, scope: !103)
!110 = !DILocation(line: 190, column: 19, scope: !103)
!111 = !DILocation(line: 191, column: 19, scope: !103)
!112 = !DILocation(line: 192, column: 5, scope: !103)
!113 = distinct !DISubprogram(name: "__pfm_mark_idle_in_slot", linkageName: "__pfm_mark_idle_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 196, column: 19, scope: !113)
!115 = !DILocation(line: 197, column: 19, scope: !113)
!116 = !DILocation(line: 198, column: 19, scope: !113)
!117 = !DILocation(line: 199, column: 19, scope: !113)
!118 = !DILocation(line: 200, column: 19, scope: !113)
!119 = !DILocation(line: 201, column: 19, scope: !113)
!120 = !DILocation(line: 202, column: 19, scope: !113)
!121 = !DILocation(line: 203, column: 19, scope: !113)
!122 = !DILocation(line: 204, column: 5, scope: !113)
!123 = distinct !DISubprogram(name: "__pfm_marshal_call_in_slot", linkageName: "__pfm_marshal_call_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = !DILocation(line: 209, column: 19, scope: !123)
!125 = !DILocation(line: 210, column: 19, scope: !123)
!126 = !DILocation(line: 211, column: 19, scope: !123)
!127 = !DILocation(line: 212, column: 19, scope: !123)
!128 = !DILocation(line: 213, column: 19, scope: !123)
!129 = !DILocation(line: 214, column: 19, scope: !123)
!130 = !DILocation(line: 215, column: 19, scope: !123)
!131 = !DILocation(line: 216, column: 19, scope: !123)
!132 = !DILocation(line: 217, column: 5, scope: !123)
!133 = distinct !DISubprogram(name: "__pfm_marshal_call_inline", linkageName: "__pfm_marshal_call_inline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145}
!135 = !DILocalVariable(name: "idx", scope: !133, file: !1, line: 239, type: !7)
!136 = !DILocalVariable(name: "handle", scope: !133, file: !1, line: 243, type: !7)
!137 = !DILocalVariable(name: "shmem_addr", scope: !133, file: !1, line: 244, type: !7)
!138 = !DILocalVariable(name: "shmem_size", scope: !133, file: !1, line: 248, type: !7)
!139 = !DILocalVariable(name: "enc_rc", scope: !133, file: !1, line: 250, type: !7)
!140 = !DILocalVariable(name: "signaled", scope: !133, file: !1, line: 255, type: !7)
!141 = !DILocalVariable(name: "wait_rc", scope: !133, file: !1, line: 260, type: !7)
!142 = !DILocalVariable(name: "dead_pid", scope: !133, file: !1, line: 270, type: !7)
!143 = !DILocalVariable(name: "packed", scope: !133, file: !1, line: 271, type: !7)
!144 = !DILocalVariable(name: "lo32", scope: !133, file: !1, line: 272, type: !7)
!145 = !DILocalVariable(name: "reaped_neg1", scope: !133, file: !1, line: 273, type: !7)
!146 = !DILocation(line: 230, column: 5, scope: !147)
!147 = distinct !DISubprogram(name: "__pfm_handle_index", linkageName: "__pfm_handle_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150}
!149 = !DILocalVariable(name: "i", scope: !147, file: !1, line: 224, type: !7)
!150 = !DILocalVariable(name: "n", scope: !147, file: !1, line: 225, type: !7)
!151 = !DILocation(line: 239, column: 5, scope: !133)
!152 = !DILocation(line: 239, scope: !133)
!153 = !DILocation(line: 241, column: 9, scope: !133)
!154 = !DILocation(line: 243, column: 5, scope: !133)
!155 = !DILocation(line: 243, scope: !133)
!156 = !DILocation(line: 244, column: 5, scope: !133)
!157 = !DILocation(line: 244, scope: !133)
!158 = !DILocation(line: 246, column: 9, scope: !133)
!159 = !DILocation(line: 248, column: 5, scope: !133)
!160 = !DILocation(line: 248, scope: !133)
!161 = !DILocation(line: 250, column: 5, scope: !133)
!162 = !DILocation(line: 250, scope: !133)
!163 = !DILocation(line: 252, column: 9, scope: !133)
!164 = !DILocation(line: 255, column: 5, scope: !133)
!165 = !DILocation(line: 255, scope: !133)
!166 = !DILocation(line: 257, column: 9, scope: !133)
!167 = !DILocation(line: 260, column: 5, scope: !133)
!168 = !DILocation(line: 260, scope: !133)
!169 = !DILocation(line: 270, column: 9, scope: !133)
!170 = !DILocation(line: 270, scope: !133)
!171 = !DILocation(line: 271, column: 9, scope: !133)
!172 = !DILocation(line: 271, scope: !133)
!173 = !DILocation(line: 272, column: 9, scope: !133)
!174 = !DILocation(line: 272, scope: !133)
!175 = !DILocation(line: 273, column: 9, scope: !133)
!176 = !DILocation(line: 273, scope: !133)
!177 = !DILocation(line: 280, column: 9, scope: !133)
!178 = !DILocation(line: 283, column: 5, scope: !133)
!179 = distinct !DISubprogram(name: "__pfm_marshal_err", linkageName: "__pfm_marshal_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!180 = !DILocation(line: 350, column: 5, scope: !181)
!181 = distinct !DISubprogram(name: "__pfm_decode_result_inline", linkageName: "__pfm_decode_result_inline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202}
!183 = !DILocalVariable(name: "REPLY_MAGIC", scope: !181, file: !1, line: 295, type: !7)
!184 = !DILocalVariable(name: "RESULTS_OFF", scope: !181, file: !1, line: 296, type: !7)
!185 = !DILocalVariable(name: "T_U64", scope: !181, file: !1, line: 297, type: !7)
!186 = !DILocalVariable(name: "T_I64", scope: !181, file: !1, line: 298, type: !7)
!187 = !DILocalVariable(name: "T_BYTES", scope: !181, file: !1, line: 299, type: !7)
!188 = !DILocalVariable(name: "T_VOID", scope: !181, file: !1, line: 300, type: !7)
!189 = !DILocalVariable(name: "E_SHMEM_TOO_SMALL", scope: !181, file: !1, line: 301, type: !7)
!190 = !DILocalVariable(name: "E_BAD_RESULT_TAG", scope: !181, file: !1, line: 302, type: !7)
!191 = !DILocalVariable(name: "E_WORKER_ERR", scope: !181, file: !1, line: 303, type: !7)
!192 = !DILocalVariable(name: "E_MAGIC_MISMATCH", scope: !181, file: !1, line: 304, type: !7)
!193 = !DILocalVariable(name: "E_NULL_SHMEM", scope: !181, file: !1, line: 305, type: !7)
!194 = !DILocalVariable(name: "status", scope: !181, file: !1, line: 312, type: !7)
!195 = !DILocalVariable(name: "reply_magic", scope: !181, file: !1, line: 315, type: !7)
!196 = !DILocalVariable(name: "result_count", scope: !181, file: !1, line: 320, type: !7)
!197 = !DILocalVariable(name: "off", scope: !181, file: !1, line: 326, type: !7)
!198 = !DILocalVariable(name: "tag", scope: !181, file: !1, line: 328, type: !7)
!199 = !DILocalVariable(name: "value", scope: !181, file: !1, line: 340, type: !7)
!200 = !DILocalVariable(name: "data", scope: !181, file: !1, line: 343, type: !7)
!201 = !DILocalVariable(name: "remaining", scope: !181, file: !1, line: 345, type: !7)
!202 = !DILocalVariable(name: "pad_i", scope: !181, file: !1, line: 346, type: !7)
!203 = !DILocation(line: 354, column: 5, scope: !179)
!204 = !DILocation(line: 224, column: 5, scope: !147)
!205 = !DILocation(line: 224, scope: !147)
!206 = !DILocation(line: 225, column: 5, scope: !147)
!207 = !DILocation(line: 225, scope: !147)
!208 = !DILocation(line: 226, column: 5, scope: !147)
!209 = !DILocation(line: 227, column: 45, scope: !147)
!210 = !DILocation(line: 228, column: 11, scope: !147)
!211 = !DILocation(line: 295, column: 5, scope: !181)
!212 = !DILocation(line: 295, scope: !181)
!213 = !DILocation(line: 296, column: 5, scope: !181)
!214 = !DILocation(line: 296, scope: !181)
!215 = !DILocation(line: 297, column: 5, scope: !181)
!216 = !DILocation(line: 297, scope: !181)
!217 = !DILocation(line: 298, column: 5, scope: !181)
!218 = !DILocation(line: 298, scope: !181)
!219 = !DILocation(line: 299, column: 5, scope: !181)
!220 = !DILocation(line: 299, scope: !181)
!221 = !DILocation(line: 300, column: 5, scope: !181)
!222 = !DILocation(line: 300, scope: !181)
!223 = !DILocation(line: 301, column: 5, scope: !181)
!224 = !DILocation(line: 301, scope: !181)
!225 = !DILocation(line: 302, column: 5, scope: !181)
!226 = !DILocation(line: 302, scope: !181)
!227 = !DILocation(line: 303, column: 5, scope: !181)
!228 = !DILocation(line: 303, scope: !181)
!229 = !DILocation(line: 304, column: 5, scope: !181)
!230 = !DILocation(line: 304, scope: !181)
!231 = !DILocation(line: 305, column: 5, scope: !181)
!232 = !DILocation(line: 305, scope: !181)
!233 = !DILocation(line: 307, column: 26, scope: !181)
!234 = !DILocation(line: 309, column: 9, scope: !181)
!235 = !DILocation(line: 312, column: 5, scope: !181)
!236 = !DILocation(line: 312, scope: !181)
!237 = !DILocation(line: 313, column: 22, scope: !181)
!238 = !DILocation(line: 315, column: 5, scope: !181)
!239 = !DILocation(line: 315, scope: !181)
!240 = !DILocation(line: 317, column: 9, scope: !181)
!241 = !DILocation(line: 320, column: 5, scope: !181)
!242 = !DILocation(line: 320, scope: !181)
!243 = !DILocation(line: 322, column: 9, scope: !181)
!244 = !DILocation(line: 326, column: 5, scope: !181)
!245 = !DILocation(line: 326, scope: !181)
!246 = !DILocation(line: 327, column: 31, scope: !181)
!247 = !DILocation(line: 328, column: 5, scope: !181)
!248 = !DILocation(line: 328, scope: !181)
!249 = !DILocation(line: 329, column: 9, scope: !181)
!250 = !DILocation(line: 332, column: 9, scope: !181)
!251 = !DILocation(line: 336, column: 9, scope: !181)
!252 = !DILocation(line: 339, column: 31, scope: !181)
!253 = !DILocation(line: 340, column: 5, scope: !181)
!254 = !DILocation(line: 340, scope: !181)
!255 = !DILocation(line: 341, column: 9, scope: !181)
!256 = !DILocation(line: 343, column: 5, scope: !181)
!257 = !DILocation(line: 343, scope: !181)
!258 = !DILocation(line: 345, column: 9, scope: !181)
!259 = !DILocation(line: 345, scope: !181)
!260 = !DILocation(line: 346, column: 9, scope: !181)
!261 = !DILocation(line: 346, scope: !181)
!262 = !DILocation(line: 348, column: 14, scope: !181)
!263 = !DILocation(line: 347, column: 24, scope: !181)
!264 = distinct !DISubprogram(name: "__pfm_u64_max", linkageName: "__pfm_u64_max", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 359, column: 5, scope: !264)
!266 = distinct !DISubprogram(name: "__pfm_marshal_arg", linkageName: "__pfm_marshal_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!267 = !DILocation(line: 366, column: 5, scope: !266)
!268 = distinct !DISubprogram(name: "__pfm_worker_config", linkageName: "__pfm_worker_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270}
!270 = !DILocalVariable(name: "restart", scope: !268, file: !1, line: 377, type: !7)
!271 = !DILocation(line: 377, column: 5, scope: !268)
!272 = !DILocation(line: 377, scope: !268)
!273 = !DILocation(line: 378, column: 40, scope: !268)
!274 = !DILocation(line: 379, column: 5, scope: !268)
!275 = distinct !DISubprogram(name: "__pfm_get_or_init", linkageName: "__pfm_get_or_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !276)
!276 = !{!277, !278, !279, !280, !281}
!277 = !DILocalVariable(name: "found", scope: !275, file: !1, line: 397, type: !7)
!278 = !DILocalVariable(name: "free_idx", scope: !275, file: !1, line: 401, type: !7)
!279 = !DILocalVariable(name: "si", scope: !275, file: !1, line: 402, type: !7)
!280 = !DILocalVariable(name: "cfg", scope: !275, file: !1, line: 417, type: !7)
!281 = !DILocalVariable(name: "ok", scope: !275, file: !1, line: 421, type: !7)
!282 = !DILocation(line: 397, column: 5, scope: !275)
!283 = !DILocation(line: 397, scope: !275)
!284 = !DILocation(line: 398, column: 34, scope: !275)
!285 = !DILocation(line: 401, column: 5, scope: !275)
!286 = !DILocation(line: 401, scope: !275)
!287 = !DILocation(line: 402, column: 5, scope: !275)
!288 = !DILocation(line: 402, scope: !275)
!289 = !DILocation(line: 403, column: 5, scope: !275)
!290 = !DILocation(line: 408, column: 16, scope: !275)
!291 = !DILocation(line: 405, column: 22, scope: !275)
!292 = !DILocation(line: 406, column: 16, scope: !275)
!293 = !DILocation(line: 411, column: 38, scope: !275)
!294 = !DILocation(line: 414, column: 21, scope: !275)
!295 = !DILocation(line: 415, column: 16, scope: !275)
!296 = !DILocation(line: 417, column: 5, scope: !275)
!297 = !DILocation(line: 417, scope: !275)
!298 = !DILocation(line: 419, column: 19, scope: !275)
!299 = !DILocation(line: 421, column: 5, scope: !275)
!300 = !DILocation(line: 421, scope: !275)
!301 = !DILocation(line: 424, column: 25, scope: !275)
!302 = !DILocation(line: 425, column: 20, scope: !275)
!303 = !DILocation(line: 426, column: 9, scope: !275)
!304 = !DILocation(line: 428, column: 5, scope: !275)
!305 = distinct !DISubprogram(name: "process_ffi_module_dispatch_scalar", linkageName: "process_ffi_module_dispatch_scalar", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !306)
!306 = !{!307, !308, !309, !310, !311, !312, !313, !314}
!307 = !DILocalVariable(name: "args", scope: !305, file: !1, line: 454, type: !7)
!308 = !DILocalVariable(name: "i", scope: !305, file: !1, line: 455, type: !7)
!309 = !DILocalVariable(name: "off", scope: !305, file: !1, line: 457, type: !7)
!310 = !DILocalVariable(name: "tag", scope: !305, file: !1, line: 458, type: !7)
!311 = !DILocalVariable(name: "val", scope: !305, file: !1, line: 459, type: !7)
!312 = !DILocalVariable(name: "slot", scope: !305, file: !1, line: 464, type: !7)
!313 = !DILocalVariable(name: "wid", scope: !305, file: !1, line: 473, type: !7)
!314 = !DILocalVariable(name: "r", scope: !305, file: !1, line: 483, type: !7)
!315 = !DILocation(line: 454, column: 5, scope: !305)
!316 = !DILocation(line: 454, scope: !305)
!317 = !DILocation(line: 455, column: 5, scope: !305)
!318 = !DILocation(line: 455, scope: !305)
!319 = !DILocation(line: 456, column: 5, scope: !305)
!320 = !DILocation(line: 457, column: 9, scope: !305)
!321 = !DILocation(line: 457, scope: !305)
!322 = !DILocation(line: 458, column: 9, scope: !305)
!323 = !DILocation(line: 458, scope: !305)
!324 = !DILocation(line: 459, column: 9, scope: !305)
!325 = !DILocation(line: 459, scope: !305)
!326 = !DILocation(line: 461, column: 11, scope: !305)
!327 = !DILocation(line: 464, column: 5, scope: !305)
!328 = !DILocation(line: 464, scope: !305)
!329 = !DILocation(line: 467, column: 9, scope: !305)
!330 = !DILocation(line: 471, column: 9, scope: !305)
!331 = !DILocation(line: 473, column: 5, scope: !305)
!332 = !DILocation(line: 473, scope: !305)
!333 = !DILocation(line: 475, column: 9, scope: !305)
!334 = !DILocation(line: 483, column: 5, scope: !305)
!335 = !DILocation(line: 483, scope: !305)
!336 = !DILocation(line: 492, column: 28, scope: !305)
!337 = !DILocation(line: 496, column: 5, scope: !305)
!338 = distinct !DISubprogram(name: "__pfm_pool_len", linkageName: "__pfm_pool_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !339)
!339 = !{!340, !341}
!340 = !DILocalVariable(name: "count", scope: !338, file: !1, line: 503, type: !7)
!341 = !DILocalVariable(name: "i", scope: !338, file: !1, line: 504, type: !7)
!342 = !DILocation(line: 503, column: 5, scope: !338)
!343 = !DILocation(line: 503, scope: !338)
!344 = !DILocation(line: 504, column: 5, scope: !338)
!345 = !DILocation(line: 504, scope: !338)
!346 = !DILocation(line: 505, column: 5, scope: !338)
!347 = !DILocation(line: 509, column: 5, scope: !338)
!348 = !DILocation(line: 506, column: 44, scope: !338)
!349 = !DILocation(line: 507, column: 11, scope: !338)
!350 = distinct !DISubprogram(name: "__pfm_pool_has_mid", linkageName: "__pfm_pool_has_mid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !351)
!351 = !{!352}
!352 = !DILocalVariable(name: "idx", scope: !350, file: !1, line: 514, type: !7)
!353 = !DILocation(line: 514, column: 5, scope: !350)
!354 = !DILocation(line: 514, scope: !350)
!355 = !DILocation(line: 515, column: 32, scope: !350)
!356 = !DILocation(line: 516, column: 5, scope: !350)

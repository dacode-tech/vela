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

define internal i64 @__pfm_ensure_init() !dbg !2 {
entry:
  %__PFM_INITIALIZED = load i64, ptr @__PFM_INITIALIZED, align 8, !tbaa !8
  %ne = icmp ne i64 %__PFM_INITIALIZED, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %call = call i64 @worker_config_default(), !dbg !13
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call), !dbg !13
  store i64 %call1, ptr @__PFM_SLOT_0, align 8, !dbg !13, !tbaa !8
  %call2 = call i64 @worker_config_default(), !dbg !14
  %call3 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call2), !dbg !14
  store i64 %call3, ptr @__PFM_SLOT_1, align 8, !dbg !14, !tbaa !8
  %call4 = call i64 @worker_config_default(), !dbg !15
  %call5 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call4), !dbg !15
  store i64 %call5, ptr @__PFM_SLOT_2, align 8, !dbg !15, !tbaa !8
  %call6 = call i64 @worker_config_default(), !dbg !16
  %call7 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call6), !dbg !16
  store i64 %call7, ptr @__PFM_SLOT_3, align 8, !dbg !16, !tbaa !8
  %call8 = call i64 @worker_config_default(), !dbg !17
  %call9 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call8), !dbg !17
  store i64 %call9, ptr @__PFM_SLOT_4, align 8, !dbg !17, !tbaa !8
  %call10 = call i64 @worker_config_default(), !dbg !18
  %call11 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call10), !dbg !18
  store i64 %call11, ptr @__PFM_SLOT_5, align 8, !dbg !18, !tbaa !8
  %call12 = call i64 @worker_config_default(), !dbg !19
  %call13 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call12), !dbg !19
  store i64 %call13, ptr @__PFM_SLOT_6, align 8, !dbg !19, !tbaa !8
  %call14 = call i64 @worker_config_default(), !dbg !20
  %call15 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call14), !dbg !20
  store i64 %call15, ptr @__PFM_SLOT_7, align 8, !dbg !20, !tbaa !8
  %call16 = call i64 @List.new(), !dbg !21
  store i64 %call16, ptr @__PFM_SLOT_USED, align 8, !dbg !21, !tbaa !8
  %call17 = call i64 @List.new(), !dbg !22
  store i64 %call17, ptr @__PFM_MIDS, align 8, !dbg !22, !tbaa !8
  %i = alloca i64, align 8, !dbg !23
  store i64 0, ptr %i, align 8, !dbg !23, !tbaa !8
    #dbg_declare(ptr %i, !6, !DIExpression(), !24)
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %while.body, %merge
  %i18 = load i64, ptr %i, align 8, !dbg !25, !tbaa !8
  %lt = icmp slt i64 %i18, 8, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond19, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !25, !tbaa !8
  %call20 = call i64 @List.push(i64 %__PFM_SLOT_USED, i64 0), !dbg !25
  %__PFM_MIDS = load i64, ptr @__PFM_MIDS, align 8, !dbg !25, !tbaa !8
  %call21 = call i64 @List.push(i64 %__PFM_MIDS, i64 0), !dbg !25
  %i22 = load i64, ptr %i, align 8, !dbg !26, !tbaa !8
  %add = add i64 %i22, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !8
  br label %while.cond, !dbg !26

while.end:                                        ; preds = %while.cond
  store i64 1, ptr @__PFM_INITIALIZED, align 8, !dbg !27, !tbaa !8
  ret i64 1, !dbg !27
}

declare i64 @process_ffi_manager_new(i64, i64)

declare i64 @worker_config_default()

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @__pfm_list_set_u64(i64 %0, i64 %1, i64 %2) !dbg !28 {
entry:
  %lst = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %lst, align 8, !dbg !27
  %idx = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %idx, align 8, !dbg !27
  %val = alloca i64, align 8, !dbg !27
  store i64 %2, ptr %val, align 8, !dbg !27
  %out = alloca i64, align 8, !dbg !33
  %call = call i64 @List.new(), !dbg !33
  store i64 %call, ptr %out, align 8, !dbg !33, !tbaa !8
    #dbg_declare(ptr %out, !30, !DIExpression(), !34)
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35, !tbaa !8
    #dbg_declare(ptr %i, !31, !DIExpression(), !36)
  %lst1 = load i64, ptr %lst, align 8, !dbg !37, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %lst1), !dbg !37
  %n = alloca i64, align 8, !dbg !37
  store i64 %tlen, ptr %n, align 8, !dbg !37
    #dbg_declare(ptr %n, !32, !DIExpression(), !38)
  br label %while.cond, !dbg !39

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !39, !tbaa !8
  %lt = icmp slt i64 %i2, %tlen, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %while.body, label %while.end, !dbg !39

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !39, !tbaa !8
  %idx4 = load i64, ptr %idx, align 8, !dbg !39, !tbaa !8
  %eq = icmp eq i64 %i3, %idx4, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond5, label %then, label %else, !dbg !39

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !40, !tbaa !8
  ret i64 %out14, !dbg !40

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !39, !tbaa !8
  %val7 = load i64, ptr %val, align 8, !dbg !39, !tbaa !8
  %call8 = call i64 @List.push(i64 %out6, i64 %val7), !dbg !39
  br label %merge, !dbg !39

else:                                             ; preds = %while.body
  %out9 = load i64, ptr %out, align 8, !dbg !39, !tbaa !8
  %lst10 = load i64, ptr %lst, align 8, !dbg !39, !tbaa !8
  %i11 = load i64, ptr %i, align 8, !dbg !39, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %lst10, i64 %i11), !dbg !39
  %call12 = call i64 @List.push(i64 %out9, i64 %tget), !dbg !39
  br label %merge, !dbg !39

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !39
  %i13 = load i64, ptr %i, align 8, !dbg !41, !tbaa !8
  %add = add i64 %i13, 1, !dbg !41
  store i64 %add, ptr %i, align 8, !dbg !41, !tbaa !8
  br label %while.cond, !dbg !41
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @__pfm_find_slot(i64 %0) !dbg !42 {
entry:
  %mid = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %mid, align 8, !dbg !40
  %call = call i64 @__pfm_ensure_init(), !dbg !40
  %i = alloca i64, align 8, !dbg !45
  store i64 0, ptr %i, align 8, !dbg !45, !tbaa !8
    #dbg_declare(ptr %i, !44, !DIExpression(), !46)
  br label %while.cond, !dbg !47

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !47, !tbaa !8
  %lt = icmp slt i64 %i1, 8, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !47, !tbaa !8
  %i2 = load i64, ptr %i, align 8, !dbg !47, !tbaa !8
  %idx = call i64 @List.__index(i64 %__PFM_SLOT_USED, i64 %i2), !dbg !47
  %ne = icmp ne i64 %idx, 0, !dbg !47
  %ne.i64 = zext i1 %ne to i64, !dbg !47
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !47
  br i1 %cond3, label %then, label %else, !dbg !47

while.end:                                        ; preds = %while.cond
  ret i64 8, !dbg !48

then:                                             ; preds = %while.body
  %__PFM_MIDS = load i64, ptr @__PFM_MIDS, align 8, !dbg !47, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !47, !tbaa !8
  %idx5 = call i64 @List.__index(i64 %__PFM_MIDS, i64 %i4), !dbg !47
  %mid6 = load i64, ptr %mid, align 8, !dbg !47, !tbaa !8
  %eq = icmp eq i64 %idx5, %mid6, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond7, label %then8, label %else9, !dbg !47

else:                                             ; preds = %while.body
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !49
  %i12 = load i64, ptr %i, align 8, !dbg !50, !tbaa !8
  %add = add i64 %i12, 1, !dbg !50
  store i64 %add, ptr %i, align 8, !dbg !50, !tbaa !8
  br label %while.cond, !dbg !50

then8:                                            ; preds = %then
  %i11 = load i64, ptr %i, align 8, !dbg !49, !tbaa !8
  ret i64 %i11, !dbg !49

else9:                                            ; preds = %then
  br label %merge10, !dbg !49

merge10:                                          ; preds = %else9
  br label %merge, !dbg !49
}

declare i64 @List.__index(i64, i64)

define internal i64 @__pfm_init_slot(i64 %0, i64 %1) !dbg !51 {
entry:
  %idx = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %idx, align 8, !dbg !48
  %cfg = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %cfg, align 8, !dbg !48
  %idx1 = load i64, ptr %idx, align 8, !dbg !48, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !52, !tbaa !8
  %call = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %cfg2), !dbg !52
  store i64 %call, ptr @__PFM_SLOT_0, align 8, !dbg !52, !tbaa !8
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !53, !tbaa !8
  %s.ptr = inttoptr i64 %cfg3 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !53
  %module_id = load i64, ptr %field, align 8, !dbg !53
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !53, !tbaa !8
  %s.ptr4 = inttoptr i64 %__PFM_SLOT_0 to ptr, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 16, !dbg !53
  store i64 %module_id, ptr %field5, align 8, !dbg !53
  %__PFM_SLOT_06 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !54, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !54, !tbaa !55
  %call7 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !54
  ret i64 %call7, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %idx8 = load i64, ptr %idx, align 8, !dbg !54, !tbaa !8
  %eq9 = icmp eq i64 %idx8, 1, !dbg !54
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !54
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !54
  br i1 %cond11, label %then12, label %else13, !dbg !54

then12:                                           ; preds = %merge
  %cfg15 = load i64, ptr %cfg, align 8, !dbg !57, !tbaa !8
  %call16 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %cfg15), !dbg !57
  store i64 %call16, ptr @__PFM_SLOT_1, align 8, !dbg !57, !tbaa !8
  %cfg17 = load i64, ptr %cfg, align 8, !dbg !58, !tbaa !8
  %s.ptr18 = inttoptr i64 %cfg17 to ptr, !dbg !58
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 12, !dbg !58
  %module_id20 = load i64, ptr %field19, align 8, !dbg !58
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !58, !tbaa !8
  %s.ptr21 = inttoptr i64 %__PFM_SLOT_1 to ptr, !dbg !58
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 16, !dbg !58
  store i64 %module_id20, ptr %field22, align 8, !dbg !58
  %__PFM_SLOT_123 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !59, !tbaa !8
  %ref24 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !59, !tbaa !55
  %call25 = call i64 @process_ffi_init_pool(ptr %ref24), !dbg !59
  ret i64 %call25, !dbg !59

else13:                                           ; preds = %merge
  br label %merge14, !dbg !59

merge14:                                          ; preds = %else13
  %idx26 = load i64, ptr %idx, align 8, !dbg !59, !tbaa !8
  %eq27 = icmp eq i64 %idx26, 2, !dbg !59
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !59
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !59
  br i1 %cond29, label %then30, label %else31, !dbg !59

then30:                                           ; preds = %merge14
  %cfg33 = load i64, ptr %cfg, align 8, !dbg !60, !tbaa !8
  %call34 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %cfg33), !dbg !60
  store i64 %call34, ptr @__PFM_SLOT_2, align 8, !dbg !60, !tbaa !8
  %cfg35 = load i64, ptr %cfg, align 8, !dbg !61, !tbaa !8
  %s.ptr36 = inttoptr i64 %cfg35 to ptr, !dbg !61
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 12, !dbg !61
  %module_id38 = load i64, ptr %field37, align 8, !dbg !61
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !61, !tbaa !8
  %s.ptr39 = inttoptr i64 %__PFM_SLOT_2 to ptr, !dbg !61
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !61
  store i64 %module_id38, ptr %field40, align 8, !dbg !61
  %__PFM_SLOT_241 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !62, !tbaa !8
  %ref42 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !62, !tbaa !55
  %call43 = call i64 @process_ffi_init_pool(ptr %ref42), !dbg !62
  ret i64 %call43, !dbg !62

else31:                                           ; preds = %merge14
  br label %merge32, !dbg !62

merge32:                                          ; preds = %else31
  %idx44 = load i64, ptr %idx, align 8, !dbg !62, !tbaa !8
  %eq45 = icmp eq i64 %idx44, 3, !dbg !62
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !62
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !62
  br i1 %cond47, label %then48, label %else49, !dbg !62

then48:                                           ; preds = %merge32
  %cfg51 = load i64, ptr %cfg, align 8, !dbg !63, !tbaa !8
  %call52 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %cfg51), !dbg !63
  store i64 %call52, ptr @__PFM_SLOT_3, align 8, !dbg !63, !tbaa !8
  %cfg53 = load i64, ptr %cfg, align 8, !dbg !64, !tbaa !8
  %s.ptr54 = inttoptr i64 %cfg53 to ptr, !dbg !64
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 12, !dbg !64
  %module_id56 = load i64, ptr %field55, align 8, !dbg !64
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !64, !tbaa !8
  %s.ptr57 = inttoptr i64 %__PFM_SLOT_3 to ptr, !dbg !64
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 16, !dbg !64
  store i64 %module_id56, ptr %field58, align 8, !dbg !64
  %__PFM_SLOT_359 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !65, !tbaa !8
  %ref60 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !65, !tbaa !55
  %call61 = call i64 @process_ffi_init_pool(ptr %ref60), !dbg !65
  ret i64 %call61, !dbg !65

else49:                                           ; preds = %merge32
  br label %merge50, !dbg !65

merge50:                                          ; preds = %else49
  %idx62 = load i64, ptr %idx, align 8, !dbg !65, !tbaa !8
  %eq63 = icmp eq i64 %idx62, 4, !dbg !65
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !65
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !65
  br i1 %cond65, label %then66, label %else67, !dbg !65

then66:                                           ; preds = %merge50
  %cfg69 = load i64, ptr %cfg, align 8, !dbg !66, !tbaa !8
  %call70 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %cfg69), !dbg !66
  store i64 %call70, ptr @__PFM_SLOT_4, align 8, !dbg !66, !tbaa !8
  %cfg71 = load i64, ptr %cfg, align 8, !dbg !67, !tbaa !8
  %s.ptr72 = inttoptr i64 %cfg71 to ptr, !dbg !67
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 12, !dbg !67
  %module_id74 = load i64, ptr %field73, align 8, !dbg !67
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !67, !tbaa !8
  %s.ptr75 = inttoptr i64 %__PFM_SLOT_4 to ptr, !dbg !67
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 16, !dbg !67
  store i64 %module_id74, ptr %field76, align 8, !dbg !67
  %__PFM_SLOT_477 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !68, !tbaa !8
  %ref78 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !68, !tbaa !55
  %call79 = call i64 @process_ffi_init_pool(ptr %ref78), !dbg !68
  ret i64 %call79, !dbg !68

else67:                                           ; preds = %merge50
  br label %merge68, !dbg !68

merge68:                                          ; preds = %else67
  %idx80 = load i64, ptr %idx, align 8, !dbg !68, !tbaa !8
  %eq81 = icmp eq i64 %idx80, 5, !dbg !68
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !68
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !68
  br i1 %cond83, label %then84, label %else85, !dbg !68

then84:                                           ; preds = %merge68
  %cfg87 = load i64, ptr %cfg, align 8, !dbg !69, !tbaa !8
  %call88 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %cfg87), !dbg !69
  store i64 %call88, ptr @__PFM_SLOT_5, align 8, !dbg !69, !tbaa !8
  %cfg89 = load i64, ptr %cfg, align 8, !dbg !70, !tbaa !8
  %s.ptr90 = inttoptr i64 %cfg89 to ptr, !dbg !70
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 12, !dbg !70
  %module_id92 = load i64, ptr %field91, align 8, !dbg !70
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !70, !tbaa !8
  %s.ptr93 = inttoptr i64 %__PFM_SLOT_5 to ptr, !dbg !70
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 16, !dbg !70
  store i64 %module_id92, ptr %field94, align 8, !dbg !70
  %__PFM_SLOT_595 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !71, !tbaa !8
  %ref96 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !71, !tbaa !55
  %call97 = call i64 @process_ffi_init_pool(ptr %ref96), !dbg !71
  ret i64 %call97, !dbg !71

else85:                                           ; preds = %merge68
  br label %merge86, !dbg !71

merge86:                                          ; preds = %else85
  %idx98 = load i64, ptr %idx, align 8, !dbg !71, !tbaa !8
  %eq99 = icmp eq i64 %idx98, 6, !dbg !71
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !71
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !71
  br i1 %cond101, label %then102, label %else103, !dbg !71

then102:                                          ; preds = %merge86
  %cfg105 = load i64, ptr %cfg, align 8, !dbg !72, !tbaa !8
  %call106 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %cfg105), !dbg !72
  store i64 %call106, ptr @__PFM_SLOT_6, align 8, !dbg !72, !tbaa !8
  %cfg107 = load i64, ptr %cfg, align 8, !dbg !73, !tbaa !8
  %s.ptr108 = inttoptr i64 %cfg107 to ptr, !dbg !73
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 12, !dbg !73
  %module_id110 = load i64, ptr %field109, align 8, !dbg !73
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !73, !tbaa !8
  %s.ptr111 = inttoptr i64 %__PFM_SLOT_6 to ptr, !dbg !73
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 16, !dbg !73
  store i64 %module_id110, ptr %field112, align 8, !dbg !73
  %__PFM_SLOT_6113 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !74, !tbaa !8
  %ref114 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !74, !tbaa !55
  %call115 = call i64 @process_ffi_init_pool(ptr %ref114), !dbg !74
  ret i64 %call115, !dbg !74

else103:                                          ; preds = %merge86
  br label %merge104, !dbg !74

merge104:                                         ; preds = %else103
  %idx116 = load i64, ptr %idx, align 8, !dbg !74, !tbaa !8
  %eq117 = icmp eq i64 %idx116, 7, !dbg !74
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !74
  %cond119 = trunc i64 %eq.i64118 to i1, !dbg !74
  br i1 %cond119, label %then120, label %else121, !dbg !74

then120:                                          ; preds = %merge104
  %cfg123 = load i64, ptr %cfg, align 8, !dbg !75, !tbaa !8
  %call124 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %cfg123), !dbg !75
  store i64 %call124, ptr @__PFM_SLOT_7, align 8, !dbg !75, !tbaa !8
  %cfg125 = load i64, ptr %cfg, align 8, !dbg !76, !tbaa !8
  %s.ptr126 = inttoptr i64 %cfg125 to ptr, !dbg !76
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 12, !dbg !76
  %module_id128 = load i64, ptr %field127, align 8, !dbg !76
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !76, !tbaa !8
  %s.ptr129 = inttoptr i64 %__PFM_SLOT_7 to ptr, !dbg !76
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 16, !dbg !76
  store i64 %module_id128, ptr %field130, align 8, !dbg !76
  %__PFM_SLOT_7131 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !77, !tbaa !8
  %ref132 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !77, !tbaa !55
  %call133 = call i64 @process_ffi_init_pool(ptr %ref132), !dbg !77
  ret i64 %call133, !dbg !77

else121:                                          ; preds = %merge104
  br label %merge122, !dbg !77

merge122:                                         ; preds = %else121
  ret i64 0, !dbg !78
}

declare i64 @process_ffi_init_pool(i64)

define internal i64 @__pfm_is_initialized_in_slot(i64 %0) !dbg !79 {
entry:
  %idx = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %idx, align 8, !dbg !78
  %idx1 = load i64, ptr %idx, align 8, !dbg !78, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !80, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !80, !tbaa !55
  %call = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref), !dbg !80
  ret i64 %call, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 8, !dbg !80, !tbaa !8
  %eq3 = icmp eq i64 %idx2, 1, !dbg !80
  %eq.i644 = zext i1 %eq3 to i64, !dbg !80
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !80
  br i1 %cond5, label %then6, label %else7, !dbg !80

then6:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !81, !tbaa !8
  %ref9 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !81, !tbaa !55
  %call10 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref9), !dbg !81
  ret i64 %call10, !dbg !81

else7:                                            ; preds = %merge
  br label %merge8, !dbg !81

merge8:                                           ; preds = %else7
  %idx11 = load i64, ptr %idx, align 8, !dbg !81, !tbaa !8
  %eq12 = icmp eq i64 %idx11, 2, !dbg !81
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !81
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !81
  br i1 %cond14, label %then15, label %else16, !dbg !81

then15:                                           ; preds = %merge8
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !82, !tbaa !8
  %ref18 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !82, !tbaa !55
  %call19 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref18), !dbg !82
  ret i64 %call19, !dbg !82

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !82

merge17:                                          ; preds = %else16
  %idx20 = load i64, ptr %idx, align 8, !dbg !82, !tbaa !8
  %eq21 = icmp eq i64 %idx20, 3, !dbg !82
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !82
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !82
  br i1 %cond23, label %then24, label %else25, !dbg !82

then24:                                           ; preds = %merge17
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !83, !tbaa !8
  %ref27 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !83, !tbaa !55
  %call28 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref27), !dbg !83
  ret i64 %call28, !dbg !83

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !83

merge26:                                          ; preds = %else25
  %idx29 = load i64, ptr %idx, align 8, !dbg !83, !tbaa !8
  %eq30 = icmp eq i64 %idx29, 4, !dbg !83
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !83
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !83
  br i1 %cond32, label %then33, label %else34, !dbg !83

then33:                                           ; preds = %merge26
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !84, !tbaa !8
  %ref36 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !84, !tbaa !55
  %call37 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref36), !dbg !84
  ret i64 %call37, !dbg !84

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !84

merge35:                                          ; preds = %else34
  %idx38 = load i64, ptr %idx, align 8, !dbg !84, !tbaa !8
  %eq39 = icmp eq i64 %idx38, 5, !dbg !84
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !84
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !84
  br i1 %cond41, label %then42, label %else43, !dbg !84

then42:                                           ; preds = %merge35
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !85, !tbaa !8
  %ref45 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !85, !tbaa !55
  %call46 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref45), !dbg !85
  ret i64 %call46, !dbg !85

else43:                                           ; preds = %merge35
  br label %merge44, !dbg !85

merge44:                                          ; preds = %else43
  %idx47 = load i64, ptr %idx, align 8, !dbg !85, !tbaa !8
  %eq48 = icmp eq i64 %idx47, 6, !dbg !85
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !85
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !85
  br i1 %cond50, label %then51, label %else52, !dbg !85

then51:                                           ; preds = %merge44
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !86, !tbaa !8
  %ref54 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !86, !tbaa !55
  %call55 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref54), !dbg !86
  ret i64 %call55, !dbg !86

else52:                                           ; preds = %merge44
  br label %merge53, !dbg !86

merge53:                                          ; preds = %else52
  %idx56 = load i64, ptr %idx, align 8, !dbg !86, !tbaa !8
  %eq57 = icmp eq i64 %idx56, 7, !dbg !86
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !86
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !86
  br i1 %cond59, label %then60, label %else61, !dbg !86

then60:                                           ; preds = %merge53
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !87, !tbaa !8
  %ref63 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !87, !tbaa !55
  %call64 = call i64 @ProcessFfiManager.__field_get_is_initialized(ptr %ref63), !dbg !87
  ret i64 %call64, !dbg !87

else61:                                           ; preds = %merge53
  br label %merge62, !dbg !87

merge62:                                          ; preds = %else61
  ret i64 0, !dbg !88
}

declare i64 @ProcessFfiManager.__field_get_is_initialized(i64)

define internal i64 @__pfm_pool_size_in_slot(i64 %0) !dbg !89 {
entry:
  %idx = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %idx, align 8, !dbg !88
  %idx1 = load i64, ptr %idx, align 8, !dbg !88, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !90, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !90, !tbaa !55
  %call = call i64 @ProcessFfiManager.__field_get_config(ptr %ref), !dbg !90
  %call2 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call), !dbg !90
  ret i64 %call2, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !90, !tbaa !8
  %eq4 = icmp eq i64 %idx3, 1, !dbg !90
  %eq.i645 = zext i1 %eq4 to i64, !dbg !90
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !90
  br i1 %cond6, label %then7, label %else8, !dbg !90

then7:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !91, !tbaa !8
  %ref10 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !91, !tbaa !55
  %call11 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref10), !dbg !91
  %call12 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call11), !dbg !91
  ret i64 %call12, !dbg !91

else8:                                            ; preds = %merge
  br label %merge9, !dbg !91

merge9:                                           ; preds = %else8
  %idx13 = load i64, ptr %idx, align 8, !dbg !91, !tbaa !8
  %eq14 = icmp eq i64 %idx13, 2, !dbg !91
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !91
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !91
  br i1 %cond16, label %then17, label %else18, !dbg !91

then17:                                           ; preds = %merge9
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !92, !tbaa !8
  %ref20 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !92, !tbaa !55
  %call21 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref20), !dbg !92
  %call22 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call21), !dbg !92
  ret i64 %call22, !dbg !92

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !92

merge19:                                          ; preds = %else18
  %idx23 = load i64, ptr %idx, align 8, !dbg !92, !tbaa !8
  %eq24 = icmp eq i64 %idx23, 3, !dbg !92
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !92
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !92
  br i1 %cond26, label %then27, label %else28, !dbg !92

then27:                                           ; preds = %merge19
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !93, !tbaa !8
  %ref30 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !93, !tbaa !55
  %call31 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref30), !dbg !93
  %call32 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call31), !dbg !93
  ret i64 %call32, !dbg !93

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !93

merge29:                                          ; preds = %else28
  %idx33 = load i64, ptr %idx, align 8, !dbg !93, !tbaa !8
  %eq34 = icmp eq i64 %idx33, 4, !dbg !93
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !93
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !93
  br i1 %cond36, label %then37, label %else38, !dbg !93

then37:                                           ; preds = %merge29
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !94, !tbaa !8
  %ref40 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !94, !tbaa !55
  %call41 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref40), !dbg !94
  %call42 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call41), !dbg !94
  ret i64 %call42, !dbg !94

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !94

merge39:                                          ; preds = %else38
  %idx43 = load i64, ptr %idx, align 8, !dbg !94, !tbaa !8
  %eq44 = icmp eq i64 %idx43, 5, !dbg !94
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !94
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !94
  br i1 %cond46, label %then47, label %else48, !dbg !94

then47:                                           ; preds = %merge39
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !95, !tbaa !8
  %ref50 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !95, !tbaa !55
  %call51 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref50), !dbg !95
  %call52 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call51), !dbg !95
  ret i64 %call52, !dbg !95

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !95

merge49:                                          ; preds = %else48
  %idx53 = load i64, ptr %idx, align 8, !dbg !95, !tbaa !8
  %eq54 = icmp eq i64 %idx53, 6, !dbg !95
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !95
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !95
  br i1 %cond56, label %then57, label %else58, !dbg !95

then57:                                           ; preds = %merge49
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !96, !tbaa !8
  %ref60 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !96, !tbaa !55
  %call61 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref60), !dbg !96
  %call62 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call61), !dbg !96
  ret i64 %call62, !dbg !96

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !96

merge59:                                          ; preds = %else58
  %idx63 = load i64, ptr %idx, align 8, !dbg !96, !tbaa !8
  %eq64 = icmp eq i64 %idx63, 7, !dbg !96
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !96
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !96
  br i1 %cond66, label %then67, label %else68, !dbg !96

then67:                                           ; preds = %merge59
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !97, !tbaa !8
  %ref70 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !97, !tbaa !55
  %call71 = call i64 @ProcessFfiManager.__field_get_config(ptr %ref70), !dbg !97
  %call72 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call71), !dbg !97
  ret i64 %call72, !dbg !97

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !97

merge69:                                          ; preds = %else68
  ret i64 0, !dbg !98
}

declare i64 @WorkerConfig.__field_get_pool_size(i64)

declare i64 @ProcessFfiManager.__field_get_config(i64)

define internal i64 @__pfm_find_idle_worker_in_slot(i64 %0) !dbg !99 {
entry:
  %idx = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %idx, align 8, !dbg !98
  %idx1 = load i64, ptr %idx, align 8, !dbg !98, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !100, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !100, !tbaa !55
  %call = call i64 @process_ffi_find_idle_worker(ptr %ref), !dbg !100
  ret i64 %call, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 8, !dbg !100, !tbaa !8
  %eq3 = icmp eq i64 %idx2, 1, !dbg !100
  %eq.i644 = zext i1 %eq3 to i64, !dbg !100
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !100
  br i1 %cond5, label %then6, label %else7, !dbg !100

then6:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !101, !tbaa !8
  %ref9 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !101, !tbaa !55
  %call10 = call i64 @process_ffi_find_idle_worker(ptr %ref9), !dbg !101
  ret i64 %call10, !dbg !101

else7:                                            ; preds = %merge
  br label %merge8, !dbg !101

merge8:                                           ; preds = %else7
  %idx11 = load i64, ptr %idx, align 8, !dbg !101, !tbaa !8
  %eq12 = icmp eq i64 %idx11, 2, !dbg !101
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !101
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !101
  br i1 %cond14, label %then15, label %else16, !dbg !101

then15:                                           ; preds = %merge8
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !102, !tbaa !8
  %ref18 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !102, !tbaa !55
  %call19 = call i64 @process_ffi_find_idle_worker(ptr %ref18), !dbg !102
  ret i64 %call19, !dbg !102

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !102

merge17:                                          ; preds = %else16
  %idx20 = load i64, ptr %idx, align 8, !dbg !102, !tbaa !8
  %eq21 = icmp eq i64 %idx20, 3, !dbg !102
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !102
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !102
  br i1 %cond23, label %then24, label %else25, !dbg !102

then24:                                           ; preds = %merge17
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !103, !tbaa !8
  %ref27 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !103, !tbaa !55
  %call28 = call i64 @process_ffi_find_idle_worker(ptr %ref27), !dbg !103
  ret i64 %call28, !dbg !103

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !103

merge26:                                          ; preds = %else25
  %idx29 = load i64, ptr %idx, align 8, !dbg !103, !tbaa !8
  %eq30 = icmp eq i64 %idx29, 4, !dbg !103
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !103
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !103
  br i1 %cond32, label %then33, label %else34, !dbg !103

then33:                                           ; preds = %merge26
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !104, !tbaa !8
  %ref36 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !104, !tbaa !55
  %call37 = call i64 @process_ffi_find_idle_worker(ptr %ref36), !dbg !104
  ret i64 %call37, !dbg !104

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !104

merge35:                                          ; preds = %else34
  %idx38 = load i64, ptr %idx, align 8, !dbg !104, !tbaa !8
  %eq39 = icmp eq i64 %idx38, 5, !dbg !104
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !104
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !104
  br i1 %cond41, label %then42, label %else43, !dbg !104

then42:                                           ; preds = %merge35
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !105, !tbaa !8
  %ref45 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !105, !tbaa !55
  %call46 = call i64 @process_ffi_find_idle_worker(ptr %ref45), !dbg !105
  ret i64 %call46, !dbg !105

else43:                                           ; preds = %merge35
  br label %merge44, !dbg !105

merge44:                                          ; preds = %else43
  %idx47 = load i64, ptr %idx, align 8, !dbg !105, !tbaa !8
  %eq48 = icmp eq i64 %idx47, 6, !dbg !105
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !105
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !105
  br i1 %cond50, label %then51, label %else52, !dbg !105

then51:                                           ; preds = %merge44
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !106, !tbaa !8
  %ref54 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !106, !tbaa !55
  %call55 = call i64 @process_ffi_find_idle_worker(ptr %ref54), !dbg !106
  ret i64 %call55, !dbg !106

else52:                                           ; preds = %merge44
  br label %merge53, !dbg !106

merge53:                                          ; preds = %else52
  %idx56 = load i64, ptr %idx, align 8, !dbg !106, !tbaa !8
  %eq57 = icmp eq i64 %idx56, 7, !dbg !106
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !106
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !106
  br i1 %cond59, label %then60, label %else61, !dbg !106

then60:                                           ; preds = %merge53
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !107, !tbaa !8
  %ref63 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !107, !tbaa !55
  %call64 = call i64 @process_ffi_find_idle_worker(ptr %ref63), !dbg !107
  ret i64 %call64, !dbg !107

else61:                                           ; preds = %merge53
  br label %merge62, !dbg !107

merge62:                                          ; preds = %else61
  ret i64 0, !dbg !108
}

declare i64 @process_ffi_find_idle_worker(i64)

define internal i64 @__pfm_mark_busy_in_slot(i64 %0, i64 %1) !dbg !109 {
entry:
  %idx = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %idx, align 8, !dbg !108
  %wid = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %wid, align 8, !dbg !108
  %idx1 = load i64, ptr %idx, align 8, !dbg !108, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !110, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !110, !tbaa !55
  %wid2 = load i64, ptr %wid, align 8, !dbg !110, !tbaa !8
  %call = call i64 @process_ffi_mark_busy(ptr %ref, i64 %wid2), !dbg !110
  ret i64 %call, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !110, !tbaa !8
  %eq4 = icmp eq i64 %idx3, 1, !dbg !110
  %eq.i645 = zext i1 %eq4 to i64, !dbg !110
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !110
  br i1 %cond6, label %then7, label %else8, !dbg !110

then7:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !111, !tbaa !8
  %ref10 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !111, !tbaa !55
  %wid11 = load i64, ptr %wid, align 8, !dbg !111, !tbaa !8
  %call12 = call i64 @process_ffi_mark_busy(ptr %ref10, i64 %wid11), !dbg !111
  ret i64 %call12, !dbg !111

else8:                                            ; preds = %merge
  br label %merge9, !dbg !111

merge9:                                           ; preds = %else8
  %idx13 = load i64, ptr %idx, align 8, !dbg !111, !tbaa !8
  %eq14 = icmp eq i64 %idx13, 2, !dbg !111
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !111
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !111
  br i1 %cond16, label %then17, label %else18, !dbg !111

then17:                                           ; preds = %merge9
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !112, !tbaa !8
  %ref20 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !112, !tbaa !55
  %wid21 = load i64, ptr %wid, align 8, !dbg !112, !tbaa !8
  %call22 = call i64 @process_ffi_mark_busy(ptr %ref20, i64 %wid21), !dbg !112
  ret i64 %call22, !dbg !112

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !112

merge19:                                          ; preds = %else18
  %idx23 = load i64, ptr %idx, align 8, !dbg !112, !tbaa !8
  %eq24 = icmp eq i64 %idx23, 3, !dbg !112
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !112
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !112
  br i1 %cond26, label %then27, label %else28, !dbg !112

then27:                                           ; preds = %merge19
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !113, !tbaa !8
  %ref30 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !113, !tbaa !55
  %wid31 = load i64, ptr %wid, align 8, !dbg !113, !tbaa !8
  %call32 = call i64 @process_ffi_mark_busy(ptr %ref30, i64 %wid31), !dbg !113
  ret i64 %call32, !dbg !113

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !113

merge29:                                          ; preds = %else28
  %idx33 = load i64, ptr %idx, align 8, !dbg !113, !tbaa !8
  %eq34 = icmp eq i64 %idx33, 4, !dbg !113
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !113
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !113
  br i1 %cond36, label %then37, label %else38, !dbg !113

then37:                                           ; preds = %merge29
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !114, !tbaa !8
  %ref40 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !114, !tbaa !55
  %wid41 = load i64, ptr %wid, align 8, !dbg !114, !tbaa !8
  %call42 = call i64 @process_ffi_mark_busy(ptr %ref40, i64 %wid41), !dbg !114
  ret i64 %call42, !dbg !114

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !114

merge39:                                          ; preds = %else38
  %idx43 = load i64, ptr %idx, align 8, !dbg !114, !tbaa !8
  %eq44 = icmp eq i64 %idx43, 5, !dbg !114
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !114
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !114
  br i1 %cond46, label %then47, label %else48, !dbg !114

then47:                                           ; preds = %merge39
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !115, !tbaa !8
  %ref50 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !115, !tbaa !55
  %wid51 = load i64, ptr %wid, align 8, !dbg !115, !tbaa !8
  %call52 = call i64 @process_ffi_mark_busy(ptr %ref50, i64 %wid51), !dbg !115
  ret i64 %call52, !dbg !115

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !115

merge49:                                          ; preds = %else48
  %idx53 = load i64, ptr %idx, align 8, !dbg !115, !tbaa !8
  %eq54 = icmp eq i64 %idx53, 6, !dbg !115
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !115
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !115
  br i1 %cond56, label %then57, label %else58, !dbg !115

then57:                                           ; preds = %merge49
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !116, !tbaa !8
  %ref60 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !116, !tbaa !55
  %wid61 = load i64, ptr %wid, align 8, !dbg !116, !tbaa !8
  %call62 = call i64 @process_ffi_mark_busy(ptr %ref60, i64 %wid61), !dbg !116
  ret i64 %call62, !dbg !116

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !116

merge59:                                          ; preds = %else58
  %idx63 = load i64, ptr %idx, align 8, !dbg !116, !tbaa !8
  %eq64 = icmp eq i64 %idx63, 7, !dbg !116
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !116
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !116
  br i1 %cond66, label %then67, label %else68, !dbg !116

then67:                                           ; preds = %merge59
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !117, !tbaa !8
  %ref70 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !117, !tbaa !55
  %wid71 = load i64, ptr %wid, align 8, !dbg !117, !tbaa !8
  %call72 = call i64 @process_ffi_mark_busy(ptr %ref70, i64 %wid71), !dbg !117
  ret i64 %call72, !dbg !117

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !117

merge69:                                          ; preds = %else68
  ret i64 0, !dbg !118
}

declare i64 @process_ffi_mark_busy(i64, i64)

define internal i64 @__pfm_mark_idle_in_slot(i64 %0, i64 %1) !dbg !119 {
entry:
  %idx = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %idx, align 8, !dbg !118
  %wid = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %wid, align 8, !dbg !118
  %idx1 = load i64, ptr %idx, align 8, !dbg !118, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !120, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !120, !tbaa !55
  %wid2 = load i64, ptr %wid, align 8, !dbg !120, !tbaa !8
  %call = call i64 @process_ffi_mark_idle(ptr %ref, i64 %wid2), !dbg !120
  ret i64 %call, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !120, !tbaa !8
  %eq4 = icmp eq i64 %idx3, 1, !dbg !120
  %eq.i645 = zext i1 %eq4 to i64, !dbg !120
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !120
  br i1 %cond6, label %then7, label %else8, !dbg !120

then7:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !121, !tbaa !8
  %ref10 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !121, !tbaa !55
  %wid11 = load i64, ptr %wid, align 8, !dbg !121, !tbaa !8
  %call12 = call i64 @process_ffi_mark_idle(ptr %ref10, i64 %wid11), !dbg !121
  ret i64 %call12, !dbg !121

else8:                                            ; preds = %merge
  br label %merge9, !dbg !121

merge9:                                           ; preds = %else8
  %idx13 = load i64, ptr %idx, align 8, !dbg !121, !tbaa !8
  %eq14 = icmp eq i64 %idx13, 2, !dbg !121
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !121
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !121
  br i1 %cond16, label %then17, label %else18, !dbg !121

then17:                                           ; preds = %merge9
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !122, !tbaa !8
  %ref20 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !122, !tbaa !55
  %wid21 = load i64, ptr %wid, align 8, !dbg !122, !tbaa !8
  %call22 = call i64 @process_ffi_mark_idle(ptr %ref20, i64 %wid21), !dbg !122
  ret i64 %call22, !dbg !122

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !122

merge19:                                          ; preds = %else18
  %idx23 = load i64, ptr %idx, align 8, !dbg !122, !tbaa !8
  %eq24 = icmp eq i64 %idx23, 3, !dbg !122
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !122
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !122
  br i1 %cond26, label %then27, label %else28, !dbg !122

then27:                                           ; preds = %merge19
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !123, !tbaa !8
  %ref30 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !123, !tbaa !55
  %wid31 = load i64, ptr %wid, align 8, !dbg !123, !tbaa !8
  %call32 = call i64 @process_ffi_mark_idle(ptr %ref30, i64 %wid31), !dbg !123
  ret i64 %call32, !dbg !123

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !123

merge29:                                          ; preds = %else28
  %idx33 = load i64, ptr %idx, align 8, !dbg !123, !tbaa !8
  %eq34 = icmp eq i64 %idx33, 4, !dbg !123
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !123
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !123
  br i1 %cond36, label %then37, label %else38, !dbg !123

then37:                                           ; preds = %merge29
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !124, !tbaa !8
  %ref40 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !124, !tbaa !55
  %wid41 = load i64, ptr %wid, align 8, !dbg !124, !tbaa !8
  %call42 = call i64 @process_ffi_mark_idle(ptr %ref40, i64 %wid41), !dbg !124
  ret i64 %call42, !dbg !124

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !124

merge39:                                          ; preds = %else38
  %idx43 = load i64, ptr %idx, align 8, !dbg !124, !tbaa !8
  %eq44 = icmp eq i64 %idx43, 5, !dbg !124
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !124
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !124
  br i1 %cond46, label %then47, label %else48, !dbg !124

then47:                                           ; preds = %merge39
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !125, !tbaa !8
  %ref50 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !125, !tbaa !55
  %wid51 = load i64, ptr %wid, align 8, !dbg !125, !tbaa !8
  %call52 = call i64 @process_ffi_mark_idle(ptr %ref50, i64 %wid51), !dbg !125
  ret i64 %call52, !dbg !125

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !125

merge49:                                          ; preds = %else48
  %idx53 = load i64, ptr %idx, align 8, !dbg !125, !tbaa !8
  %eq54 = icmp eq i64 %idx53, 6, !dbg !125
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !125
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !125
  br i1 %cond56, label %then57, label %else58, !dbg !125

then57:                                           ; preds = %merge49
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !126, !tbaa !8
  %ref60 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !126, !tbaa !55
  %wid61 = load i64, ptr %wid, align 8, !dbg !126, !tbaa !8
  %call62 = call i64 @process_ffi_mark_idle(ptr %ref60, i64 %wid61), !dbg !126
  ret i64 %call62, !dbg !126

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !126

merge59:                                          ; preds = %else58
  %idx63 = load i64, ptr %idx, align 8, !dbg !126, !tbaa !8
  %eq64 = icmp eq i64 %idx63, 7, !dbg !126
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !126
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !126
  br i1 %cond66, label %then67, label %else68, !dbg !126

then67:                                           ; preds = %merge59
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !127, !tbaa !8
  %ref70 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !127, !tbaa !55
  %wid71 = load i64, ptr %wid, align 8, !dbg !127, !tbaa !8
  %call72 = call i64 @process_ffi_mark_idle(ptr %ref70, i64 %wid71), !dbg !127
  ret i64 %call72, !dbg !127

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !127

merge69:                                          ; preds = %else68
  ret i64 0, !dbg !128
}

declare i64 @process_ffi_mark_idle(i64, i64)

define internal i64 @__pfm_marshal_call_in_slot(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !129 {
entry:
  %idx = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %idx, align 8, !dbg !128
  %wid = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %wid, align 8, !dbg !128
  %fn_id = alloca i64, align 8, !dbg !128
  store i64 %2, ptr %fn_id, align 8, !dbg !128
  %args = alloca i64, align 8, !dbg !128
  store i64 %3, ptr %args, align 8, !dbg !128
  %idx1 = load i64, ptr %idx, align 8, !dbg !128, !tbaa !8
  %eq = icmp eq i64 %idx1, 0, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %cond = trunc i64 %eq.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  %__PFM_SLOT_0 = load i64, ptr @__PFM_SLOT_0, align 8, !dbg !130, !tbaa !8
  %ref = load ptr, ptr @__PFM_SLOT_0, align 8, !dbg !130, !tbaa !55
  %wid2 = load i64, ptr %wid, align 8, !dbg !130, !tbaa !8
  %fn_id3 = load i64, ptr %fn_id, align 8, !dbg !130, !tbaa !8
  %args4 = load i64, ptr %args, align 8, !dbg !130, !tbaa !8
  %call = call i64 @__pfm_marshal_call_inline(ptr %ref, i64 %wid2, i64 %fn_id3, i64 %args4), !dbg !130
  ret i64 %call, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %idx5 = load i64, ptr %idx, align 8, !dbg !130, !tbaa !8
  %eq6 = icmp eq i64 %idx5, 1, !dbg !130
  %eq.i647 = zext i1 %eq6 to i64, !dbg !130
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !130
  br i1 %cond8, label %then9, label %else10, !dbg !130

then9:                                            ; preds = %merge
  %__PFM_SLOT_1 = load i64, ptr @__PFM_SLOT_1, align 8, !dbg !131, !tbaa !8
  %ref12 = load ptr, ptr @__PFM_SLOT_1, align 8, !dbg !131, !tbaa !55
  %wid13 = load i64, ptr %wid, align 8, !dbg !131, !tbaa !8
  %fn_id14 = load i64, ptr %fn_id, align 8, !dbg !131, !tbaa !8
  %args15 = load i64, ptr %args, align 8, !dbg !131, !tbaa !8
  %call16 = call i64 @__pfm_marshal_call_inline(ptr %ref12, i64 %wid13, i64 %fn_id14, i64 %args15), !dbg !131
  ret i64 %call16, !dbg !131

else10:                                           ; preds = %merge
  br label %merge11, !dbg !131

merge11:                                          ; preds = %else10
  %idx17 = load i64, ptr %idx, align 8, !dbg !131, !tbaa !8
  %eq18 = icmp eq i64 %idx17, 2, !dbg !131
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !131
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !131
  br i1 %cond20, label %then21, label %else22, !dbg !131

then21:                                           ; preds = %merge11
  %__PFM_SLOT_2 = load i64, ptr @__PFM_SLOT_2, align 8, !dbg !132, !tbaa !8
  %ref24 = load ptr, ptr @__PFM_SLOT_2, align 8, !dbg !132, !tbaa !55
  %wid25 = load i64, ptr %wid, align 8, !dbg !132, !tbaa !8
  %fn_id26 = load i64, ptr %fn_id, align 8, !dbg !132, !tbaa !8
  %args27 = load i64, ptr %args, align 8, !dbg !132, !tbaa !8
  %call28 = call i64 @__pfm_marshal_call_inline(ptr %ref24, i64 %wid25, i64 %fn_id26, i64 %args27), !dbg !132
  ret i64 %call28, !dbg !132

else22:                                           ; preds = %merge11
  br label %merge23, !dbg !132

merge23:                                          ; preds = %else22
  %idx29 = load i64, ptr %idx, align 8, !dbg !132, !tbaa !8
  %eq30 = icmp eq i64 %idx29, 3, !dbg !132
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !132
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !132
  br i1 %cond32, label %then33, label %else34, !dbg !132

then33:                                           ; preds = %merge23
  %__PFM_SLOT_3 = load i64, ptr @__PFM_SLOT_3, align 8, !dbg !133, !tbaa !8
  %ref36 = load ptr, ptr @__PFM_SLOT_3, align 8, !dbg !133, !tbaa !55
  %wid37 = load i64, ptr %wid, align 8, !dbg !133, !tbaa !8
  %fn_id38 = load i64, ptr %fn_id, align 8, !dbg !133, !tbaa !8
  %args39 = load i64, ptr %args, align 8, !dbg !133, !tbaa !8
  %call40 = call i64 @__pfm_marshal_call_inline(ptr %ref36, i64 %wid37, i64 %fn_id38, i64 %args39), !dbg !133
  ret i64 %call40, !dbg !133

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !133

merge35:                                          ; preds = %else34
  %idx41 = load i64, ptr %idx, align 8, !dbg !133, !tbaa !8
  %eq42 = icmp eq i64 %idx41, 4, !dbg !133
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !133
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !133
  br i1 %cond44, label %then45, label %else46, !dbg !133

then45:                                           ; preds = %merge35
  %__PFM_SLOT_4 = load i64, ptr @__PFM_SLOT_4, align 8, !dbg !134, !tbaa !8
  %ref48 = load ptr, ptr @__PFM_SLOT_4, align 8, !dbg !134, !tbaa !55
  %wid49 = load i64, ptr %wid, align 8, !dbg !134, !tbaa !8
  %fn_id50 = load i64, ptr %fn_id, align 8, !dbg !134, !tbaa !8
  %args51 = load i64, ptr %args, align 8, !dbg !134, !tbaa !8
  %call52 = call i64 @__pfm_marshal_call_inline(ptr %ref48, i64 %wid49, i64 %fn_id50, i64 %args51), !dbg !134
  ret i64 %call52, !dbg !134

else46:                                           ; preds = %merge35
  br label %merge47, !dbg !134

merge47:                                          ; preds = %else46
  %idx53 = load i64, ptr %idx, align 8, !dbg !134, !tbaa !8
  %eq54 = icmp eq i64 %idx53, 5, !dbg !134
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !134
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !134
  br i1 %cond56, label %then57, label %else58, !dbg !134

then57:                                           ; preds = %merge47
  %__PFM_SLOT_5 = load i64, ptr @__PFM_SLOT_5, align 8, !dbg !135, !tbaa !8
  %ref60 = load ptr, ptr @__PFM_SLOT_5, align 8, !dbg !135, !tbaa !55
  %wid61 = load i64, ptr %wid, align 8, !dbg !135, !tbaa !8
  %fn_id62 = load i64, ptr %fn_id, align 8, !dbg !135, !tbaa !8
  %args63 = load i64, ptr %args, align 8, !dbg !135, !tbaa !8
  %call64 = call i64 @__pfm_marshal_call_inline(ptr %ref60, i64 %wid61, i64 %fn_id62, i64 %args63), !dbg !135
  ret i64 %call64, !dbg !135

else58:                                           ; preds = %merge47
  br label %merge59, !dbg !135

merge59:                                          ; preds = %else58
  %idx65 = load i64, ptr %idx, align 8, !dbg !135, !tbaa !8
  %eq66 = icmp eq i64 %idx65, 6, !dbg !135
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !135
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !135
  br i1 %cond68, label %then69, label %else70, !dbg !135

then69:                                           ; preds = %merge59
  %__PFM_SLOT_6 = load i64, ptr @__PFM_SLOT_6, align 8, !dbg !136, !tbaa !8
  %ref72 = load ptr, ptr @__PFM_SLOT_6, align 8, !dbg !136, !tbaa !55
  %wid73 = load i64, ptr %wid, align 8, !dbg !136, !tbaa !8
  %fn_id74 = load i64, ptr %fn_id, align 8, !dbg !136, !tbaa !8
  %args75 = load i64, ptr %args, align 8, !dbg !136, !tbaa !8
  %call76 = call i64 @__pfm_marshal_call_inline(ptr %ref72, i64 %wid73, i64 %fn_id74, i64 %args75), !dbg !136
  ret i64 %call76, !dbg !136

else70:                                           ; preds = %merge59
  br label %merge71, !dbg !136

merge71:                                          ; preds = %else70
  %idx77 = load i64, ptr %idx, align 8, !dbg !136, !tbaa !8
  %eq78 = icmp eq i64 %idx77, 7, !dbg !136
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !136
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !136
  br i1 %cond80, label %then81, label %else82, !dbg !136

then81:                                           ; preds = %merge71
  %__PFM_SLOT_7 = load i64, ptr @__PFM_SLOT_7, align 8, !dbg !137, !tbaa !8
  %ref84 = load ptr, ptr @__PFM_SLOT_7, align 8, !dbg !137, !tbaa !55
  %wid85 = load i64, ptr %wid, align 8, !dbg !137, !tbaa !8
  %fn_id86 = load i64, ptr %fn_id, align 8, !dbg !137, !tbaa !8
  %args87 = load i64, ptr %args, align 8, !dbg !137, !tbaa !8
  %call88 = call i64 @__pfm_marshal_call_inline(ptr %ref84, i64 %wid85, i64 %fn_id86, i64 %args87), !dbg !137
  ret i64 %call88, !dbg !137

else82:                                           ; preds = %merge71
  br label %merge83, !dbg !137

merge83:                                          ; preds = %else82
  %call89 = call i64 @__pfm_marshal_err(i64 -7), !dbg !138
  ret i64 %call89, !dbg !138
}

define i64 @__pfm_marshal_call_inline(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !139 {
entry:
  %mgr = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %mgr, align 8, !dbg !152
  %worker_id = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %worker_id, align 8, !dbg !152
  %fn_id = alloca i64, align 8, !dbg !152
  store i64 %2, ptr %fn_id, align 8, !dbg !152
  %args = alloca i64, align 8, !dbg !152
  store i64 %3, ptr %args, align 8, !dbg !152
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !157, !tbaa !8
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !157, !tbaa !8
  %call = call i64 @__pfm_handle_index(i64 %mgr1, i64 %worker_id2), !dbg !157
  %idx = alloca i64, align 8, !dbg !157
  store i64 %call, ptr %idx, align 8, !dbg !157
    #dbg_declare(ptr %idx, !141, !DIExpression(), !158)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !157, !tbaa !8
  %s.ptr = inttoptr i64 %mgr3 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !157
  %worker_ids = load i64, ptr %field, align 8, !dbg !157
  %call4 = call i64 @List.len(i64 %worker_ids), !dbg !157
  %ge = icmp sge i64 %call, %call4, !dbg !157
  %ge.i64 = zext i1 %ge to i64, !dbg !157
  %cond = trunc i64 %ge.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  %call5 = call i64 @__pfm_marshal_err(i64 -7), !dbg !159
  ret i64 %call5, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !160, !tbaa !8
  %s.ptr7 = inttoptr i64 %mgr6 to ptr, !dbg !160
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !160
  %worker_handles = load i64, ptr %field8, align 8, !dbg !160
  %idx9 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !160
  %handle = alloca i64, align 8, !dbg !160
  store i64 %idx9, ptr %handle, align 8, !dbg !160
    #dbg_declare(ptr %handle, !142, !DIExpression(), !161)
  %call10 = call i64 @worker_handle_shmem_addr(i64 %idx9), !dbg !162
  %shmem_addr = alloca i64, align 8, !dbg !162
  store i64 %call10, ptr %shmem_addr, align 8, !dbg !162
    #dbg_declare(ptr %shmem_addr, !143, !DIExpression(), !163)
  %eq = icmp eq i64 %call10, 0, !dbg !162
  %eq.i64 = zext i1 %eq to i64, !dbg !162
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !162
  br i1 %cond11, label %then12, label %else13, !dbg !162

then12:                                           ; preds = %merge
  %call15 = call i64 @__pfm_marshal_err(i64 -6), !dbg !164
  ret i64 %call15, !dbg !164

else13:                                           ; preds = %merge
  br label %merge14, !dbg !164

merge14:                                          ; preds = %else13
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !165, !tbaa !8
  %call17 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr16), !dbg !165
  %call18 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call17), !dbg !165
  %shmem_size = alloca i64, align 8, !dbg !165
  store i64 %call18, ptr %shmem_size, align 8, !dbg !165
    #dbg_declare(ptr %shmem_size, !144, !DIExpression(), !166)
  %fn_id19 = load i64, ptr %fn_id, align 8, !dbg !167, !tbaa !8
  %args20 = load i64, ptr %args, align 8, !dbg !167, !tbaa !8
  %call21 = call i64 @marshal_encode(i64 %call10, i64 %call18, i64 %fn_id19, i64 %args20), !dbg !167
  %enc_rc = alloca i64, align 8, !dbg !167
  store i64 %call21, ptr %enc_rc, align 8, !dbg !167
    #dbg_declare(ptr %enc_rc, !145, !DIExpression(), !168)
  %ne = icmp ne i64 %call21, 0, !dbg !167
  %ne.i64 = zext i1 %ne to i64, !dbg !167
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !167
  br i1 %cond22, label %then23, label %else24, !dbg !167

then23:                                           ; preds = %merge14
  %call26 = call i64 @__pfm_marshal_err(i64 %call21), !dbg !169
  ret i64 %call26, !dbg !169

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !169

merge25:                                          ; preds = %else24
  %mgr27 = load i64, ptr %mgr, align 8, !dbg !170, !tbaa !8
  %s.ptr28 = inttoptr i64 %mgr27 to ptr, !dbg !170
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 7, !dbg !170
  %spawner = load i64, ptr %field29, align 8, !dbg !170
  %call30 = call i64 @worker_spawner_signal_worker(i64 %spawner, i64 %idx9, i64 1), !dbg !170
  %signaled = alloca i64, align 8, !dbg !170
  store i64 %call30, ptr %signaled, align 8, !dbg !170
    #dbg_declare(ptr %signaled, !146, !DIExpression(), !171)
  %eq31 = icmp eq i64 %call30, 0, !dbg !170
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !170
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !170
  br i1 %cond33, label %then34, label %else35, !dbg !170

then34:                                           ; preds = %merge25
  %call37 = call i64 @__pfm_marshal_err(i64 -8), !dbg !172
  ret i64 %call37, !dbg !172

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !172

merge36:                                          ; preds = %else35
  %mgr38 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !8
  %s.ptr39 = inttoptr i64 %mgr38 to ptr, !dbg !173
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 7, !dbg !173
  %spawner41 = load i64, ptr %field40, align 8, !dbg !173
  %call42 = call i64 @worker_spawner_wait_for_worker(i64 %spawner41, i64 %idx9), !dbg !173
  %wait_rc = alloca i64, align 8, !dbg !173
  store i64 %call42, ptr %wait_rc, align 8, !dbg !173
    #dbg_declare(ptr %wait_rc, !147, !DIExpression(), !174)
  %lt = icmp slt i64 %call42, 0, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond43, label %then44, label %else45, !dbg !173

then44:                                           ; preds = %merge36
  %call47 = call i64 @worker_handle_pid(i64 %idx9), !dbg !175
  %dead_pid = alloca i64, align 8, !dbg !175
  store i64 %call47, ptr %dead_pid, align 8, !dbg !175
    #dbg_declare(ptr %dead_pid, !148, !DIExpression(), !176)
  %call48 = call i64 @__vela_proc_waitpid(i64 %call47, i64 1), !dbg !177
  %packed = alloca i64, align 8, !dbg !177
  store i64 %call48, ptr %packed, align 8, !dbg !177
    #dbg_declare(ptr %packed, !149, !DIExpression(), !178)
  %and = and i64 %call48, 4294967295, !dbg !179
  %lo32 = alloca i64, align 8, !dbg !179
  store i64 %and, ptr %lo32, align 8, !dbg !179
    #dbg_declare(ptr %lo32, !150, !DIExpression(), !180)
  %reaped_neg1 = alloca i64, align 8, !dbg !181
  store i64 4294967295, ptr %reaped_neg1, align 8, !dbg !181
    #dbg_declare(ptr %reaped_neg1, !151, !DIExpression(), !182)
  %eq49 = icmp eq i64 %and, %call47, !dbg !181
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !181
  %or.l = trunc i64 %eq.i6450 to i1, !dbg !181
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !181

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !183

merge46:                                          ; preds = %else45
  %call72 = call i64 @__pfm_decode_result_inline(i64 %call10, i64 %call18), !dbg !184
  ret i64 %call72, !dbg !184

or.rhs:                                           ; preds = %then44
  %eq51 = icmp eq i64 %and, 4294967295, !dbg !181
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !181
  br label %or.merge, !dbg !181

or.merge:                                         ; preds = %or.rhs, %then44
  %or = phi i64 [ 1, %then44 ], [ %eq.i6452, %or.rhs ], !dbg !181
  %cond53 = trunc i64 %or to i1, !dbg !181
  br i1 %cond53, label %then54, label %else55, !dbg !181

then54:                                           ; preds = %or.merge
  %mgr57 = load i64, ptr %mgr, align 8, !dbg !181, !tbaa !8
  %worker_id58 = load i64, ptr %worker_id, align 8, !dbg !181, !tbaa !8
  %call59 = call i64 @process_ffi_handle_crash_void(i64 %mgr57, i64 %worker_id58, i64 0), !dbg !181
  %mgr60 = load i64, ptr %mgr, align 8, !dbg !181, !tbaa !8
  %call61 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr60), !dbg !181
  %call62 = call i64 @WorkerConfig.__field_get_restart_on_crash(i64 %call61), !dbg !181
  %cond63 = trunc i64 %call62 to i1, !dbg !181
  br i1 %cond63, label %then64, label %else65, !dbg !181

else55:                                           ; preds = %or.merge
  br label %merge56, !dbg !181

merge56:                                          ; preds = %else55, %merge66
  %ifval70 = phi i64 [ %ifval, %merge66 ], [ 0, %else55 ], !dbg !181
  %call71 = call i64 @__pfm_marshal_err(i64 -9), !dbg !183
  ret i64 %call71, !dbg !183

then64:                                           ; preds = %then54
  %mgr67 = load i64, ptr %mgr, align 8, !dbg !181, !tbaa !8
  %worker_id68 = load i64, ptr %worker_id, align 8, !dbg !181, !tbaa !8
  %call69 = call i64 @process_ffi_restart_worker(i64 %mgr67, i64 %worker_id68), !dbg !181
  br label %merge66, !dbg !181

else65:                                           ; preds = %then54
  br label %merge66, !dbg !181

merge66:                                          ; preds = %else65, %then64
  %ifval = phi i64 [ %call69, %then64 ], [ 0, %else65 ], !dbg !181
  br label %merge56, !dbg !181
}

define internal i64 @__pfm_marshal_err(i64 %0) !dbg !185 {
entry:
  %code = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %code, align 8, !dbg !186
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %code1 = load i64, ptr %code, align 8, !dbg !209, !tbaa !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !209
  store i64 %code1, ptr %field, align 8, !dbg !209
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !209
  store i64 3, ptr %field2, align 8, !dbg !209
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !209
  store i64 0, ptr %field3, align 8, !dbg !209
  %call = call i64 @List.new(), !dbg !209
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !209
  store i64 %call, ptr %field4, align 8, !dbg !209
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !209
  ret i64 %struct.i64, !dbg !209
}

define internal i64 @__pfm_handle_index(i64 %0, i64 %1) !dbg !153 {
entry:
  %mgr = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %mgr, align 8, !dbg !138
  %worker_id = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %worker_id, align 8, !dbg !138
  %i = alloca i64, align 8, !dbg !210
  store i64 0, ptr %i, align 8, !dbg !210, !tbaa !8
    #dbg_declare(ptr %i, !155, !DIExpression(), !211)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !212, !tbaa !8
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !212
  %worker_ids = load i64, ptr %field, align 8, !dbg !212
  %call = call i64 @List.len(i64 %worker_ids), !dbg !212
  %n = alloca i64, align 8, !dbg !212
  store i64 %call, ptr %n, align 8, !dbg !212
    #dbg_declare(ptr %n, !156, !DIExpression(), !213)
  br label %while.cond, !dbg !214

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !214, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !214
  %lt.i64 = zext i1 %lt to i64, !dbg !214
  %cond = trunc i64 %lt.i64 to i1, !dbg !214
  br i1 %cond, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !214, !tbaa !8
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !214
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !214
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !214
  %i7 = load i64, ptr %i, align 8, !dbg !214, !tbaa !8
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !214
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !214, !tbaa !8
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !214
  %eq.i64 = zext i1 %eq to i64, !dbg !214
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !214
  br i1 %cond9, label %then, label %else, !dbg !214

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !152

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !215, !tbaa !8
  ret i64 %i10, !dbg !215

else:                                             ; preds = %while.body
  br label %merge, !dbg !215

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !216, !tbaa !8
  %add = add i64 %i11, 1, !dbg !216
  store i64 %add, ptr %i, align 8, !dbg !216, !tbaa !8
  br label %while.cond, !dbg !216
}

declare i64 @List.len(i64)

declare i64 @worker_handle_shmem_addr(i64)

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

declare i64 @marshal_encode(i64, i64, i64, i64)

declare i64 @worker_spawner_signal_worker(i64, i64, i64)

declare i64 @worker_spawner_wait_for_worker(i64, i64)

declare i64 @worker_handle_pid(i64)

declare i64 @__vela_proc_waitpid(i64, i64)

declare i64 @process_ffi_handle_crash_void(i64, i64, i64)

declare i64 @WorkerConfig.__field_get_restart_on_crash(i64)

declare i64 @process_ffi_restart_worker(i64, i64)

define internal i64 @__pfm_decode_result_inline(i64 %0, i64 %1) !dbg !187 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %shmem_addr, align 8, !dbg !184
  %shmem_size = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %shmem_size, align 8, !dbg !184
  %REPLY_MAGIC = alloca i64, align 8, !dbg !217
  store i64 6216458703890629444, ptr %REPLY_MAGIC, align 8, !dbg !217
    #dbg_declare(ptr %REPLY_MAGIC, !189, !DIExpression(), !218)
  %RESULTS_OFF = alloca i64, align 8, !dbg !219
  store i64 2048, ptr %RESULTS_OFF, align 8, !dbg !219
    #dbg_declare(ptr %RESULTS_OFF, !190, !DIExpression(), !220)
  %T_U64 = alloca i64, align 8, !dbg !221
  store i64 0, ptr %T_U64, align 8, !dbg !221
    #dbg_declare(ptr %T_U64, !191, !DIExpression(), !222)
  %T_I64 = alloca i64, align 8, !dbg !223
  store i64 1, ptr %T_I64, align 8, !dbg !223
    #dbg_declare(ptr %T_I64, !192, !DIExpression(), !224)
  %T_BYTES = alloca i64, align 8, !dbg !225
  store i64 2, ptr %T_BYTES, align 8, !dbg !225
    #dbg_declare(ptr %T_BYTES, !193, !DIExpression(), !226)
  %T_VOID = alloca i64, align 8, !dbg !227
  store i64 3, ptr %T_VOID, align 8, !dbg !227
    #dbg_declare(ptr %T_VOID, !194, !DIExpression(), !228)
  %E_SHMEM_TOO_SMALL = alloca i64, align 8, !dbg !229
  store i64 1, ptr %E_SHMEM_TOO_SMALL, align 8, !dbg !229
    #dbg_declare(ptr %E_SHMEM_TOO_SMALL, !195, !DIExpression(), !230)
  %E_BAD_RESULT_TAG = alloca i64, align 8, !dbg !231
  store i64 3, ptr %E_BAD_RESULT_TAG, align 8, !dbg !231
    #dbg_declare(ptr %E_BAD_RESULT_TAG, !196, !DIExpression(), !232)
  %E_WORKER_ERR = alloca i64, align 8, !dbg !233
  store i64 4, ptr %E_WORKER_ERR, align 8, !dbg !233
    #dbg_declare(ptr %E_WORKER_ERR, !197, !DIExpression(), !234)
  %E_MAGIC_MISMATCH = alloca i64, align 8, !dbg !235
  store i64 5, ptr %E_MAGIC_MISMATCH, align 8, !dbg !235
    #dbg_declare(ptr %E_MAGIC_MISMATCH, !198, !DIExpression(), !236)
  %E_NULL_SHMEM = alloca i64, align 8, !dbg !237
  store i64 6, ptr %E_NULL_SHMEM, align 8, !dbg !237
    #dbg_declare(ptr %E_NULL_SHMEM, !199, !DIExpression(), !238)
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !237, !tbaa !8
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !237
  %eq.i64 = zext i1 %eq to i64, !dbg !237
  %cond = trunc i64 %eq.i64 to i1, !dbg !237
  br i1 %cond, label %then, label %else, !dbg !237

then:                                             ; preds = %entry
  %call = call i64 @__pfm_marshal_err(i64 -6), !dbg !239
  ret i64 %call, !dbg !239

else:                                             ; preds = %entry
  br label %merge, !dbg !239

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !239, !tbaa !8
  %lt = icmp slt i64 %shmem_size2, 2072, !dbg !239
  %lt.i64 = zext i1 %lt to i64, !dbg !239
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !239
  br i1 %cond3, label %then4, label %else5, !dbg !239

then4:                                            ; preds = %merge
  %call7 = call i64 @__pfm_marshal_err(i64 -1), !dbg !240
  ret i64 %call7, !dbg !240

else5:                                            ; preds = %merge
  br label %merge6, !dbg !240

merge6:                                           ; preds = %else5
  %shmem_addr8 = load i64, ptr %shmem_addr, align 8, !dbg !241, !tbaa !8
  %add = add i64 %shmem_addr8, 24, !dbg !241
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !241
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !241
  %status = alloca i64, align 8, !dbg !241
  store i64 %vload, ptr %status, align 8, !dbg !241
    #dbg_declare(ptr %status, !200, !DIExpression(), !242)
  %ne = icmp ne i64 %vload, 0, !dbg !241
  %ne.i64 = zext i1 %ne to i64, !dbg !241
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !241
  br i1 %cond9, label %then10, label %else11, !dbg !241

then10:                                           ; preds = %merge6
  %call13 = call i64 @__pfm_marshal_err(i64 -4), !dbg !243
  ret i64 %call13, !dbg !243

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !243

merge12:                                          ; preds = %else11
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !244, !tbaa !8
  %add15 = add i64 %shmem_addr14, 2048, !dbg !244
  %vload.ptr16 = inttoptr i64 %add15 to ptr, !dbg !244
  %vload17 = load volatile i64, ptr %vload.ptr16, align 8, !dbg !244
  %reply_magic = alloca i64, align 8, !dbg !244
  store i64 %vload17, ptr %reply_magic, align 8, !dbg !244
    #dbg_declare(ptr %reply_magic, !201, !DIExpression(), !245)
  %ne18 = icmp ne i64 %vload17, 6216458703890629444, !dbg !244
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !244
  %cond20 = trunc i64 %ne.i6419 to i1, !dbg !244
  br i1 %cond20, label %then21, label %else22, !dbg !244

then21:                                           ; preds = %merge12
  %call24 = call i64 @__pfm_marshal_err(i64 -5), !dbg !246
  ret i64 %call24, !dbg !246

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !246

merge23:                                          ; preds = %else22
  %shmem_addr25 = load i64, ptr %shmem_addr, align 8, !dbg !247, !tbaa !8
  %add26 = add i64 %shmem_addr25, 2048, !dbg !247
  %add27 = add i64 %add26, 8, !dbg !247
  %vload.ptr28 = inttoptr i64 %add27 to ptr, !dbg !247
  %vload29 = load volatile i64, ptr %vload.ptr28, align 8, !dbg !247
  %result_count = alloca i64, align 8, !dbg !247
  store i64 %vload29, ptr %result_count, align 8, !dbg !247
    #dbg_declare(ptr %result_count, !202, !DIExpression(), !248)
  %eq30 = icmp eq i64 %vload29, 0, !dbg !247
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !247
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !247
  br i1 %cond32, label %then33, label %else34, !dbg !247

then33:                                           ; preds = %merge23
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !249
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !249
  store i64 0, ptr %field, align 8, !dbg !249
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !249
  store i64 3, ptr %field36, align 8, !dbg !249
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !249
  store i64 0, ptr %field37, align 8, !dbg !249
  %call38 = call i64 @List.new(), !dbg !249
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !249
  store i64 %call38, ptr %field39, align 8, !dbg !249
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !249
  ret i64 %struct.i64, !dbg !249

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !249

merge35:                                          ; preds = %else34
  %off = alloca i64, align 8, !dbg !250
  store i64 2064, ptr %off, align 8, !dbg !250, !tbaa !8
    #dbg_declare(ptr %off, !203, !DIExpression(), !251)
  %off40 = load i64, ptr %off, align 8, !dbg !250, !tbaa !8
  %add41 = add i64 %off40, 8, !dbg !250
  %shmem_size42 = load i64, ptr %shmem_size, align 8, !dbg !250, !tbaa !8
  %gt = icmp sgt i64 %add41, %shmem_size42, !dbg !250
  %gt.i64 = zext i1 %gt to i64, !dbg !250
  %cond43 = trunc i64 %gt.i64 to i1, !dbg !250
  br i1 %cond43, label %then44, label %else45, !dbg !250

then44:                                           ; preds = %merge35
  %call47 = call i64 @__pfm_marshal_err(i64 -1), !dbg !252
  ret i64 %call47, !dbg !252

else45:                                           ; preds = %merge35
  br label %merge46, !dbg !252

merge46:                                          ; preds = %else45
  %shmem_addr48 = load i64, ptr %shmem_addr, align 8, !dbg !253, !tbaa !8
  %off49 = load i64, ptr %off, align 8, !dbg !253, !tbaa !8
  %add50 = add i64 %shmem_addr48, %off49, !dbg !253
  %vload.ptr51 = inttoptr i64 %add50 to ptr, !dbg !253
  %vload52 = load volatile i64, ptr %vload.ptr51, align 8, !dbg !253
  %tag = alloca i64, align 8, !dbg !253
  store i64 %vload52, ptr %tag, align 8, !dbg !253
    #dbg_declare(ptr %tag, !204, !DIExpression(), !254)
  %off53 = load i64, ptr %off, align 8, !dbg !255, !tbaa !8
  %add54 = add i64 %off53, 8, !dbg !255
  store i64 %add54, ptr %off, align 8, !dbg !255, !tbaa !8
  %eq55 = icmp eq i64 %vload52, 3, !dbg !255
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !255
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !255
  br i1 %cond57, label %then58, label %else59, !dbg !255

then58:                                           ; preds = %merge46
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !256
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !256
  store i64 0, ptr %field62, align 8, !dbg !256
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !256
  store i64 3, ptr %field63, align 8, !dbg !256
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !256
  store i64 0, ptr %field64, align 8, !dbg !256
  %call65 = call i64 @List.new(), !dbg !256
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !256
  store i64 %call65, ptr %field66, align 8, !dbg !256
  %struct.i6467 = ptrtoint ptr %struct61 to i64, !dbg !256
  ret i64 %struct.i6467, !dbg !256

else59:                                           ; preds = %merge46
  br label %merge60, !dbg !256

merge60:                                          ; preds = %else59
  %ne68 = icmp ne i64 %vload52, 0, !dbg !256
  %ne.i6469 = zext i1 %ne68 to i64, !dbg !256
  %and.l = trunc i64 %ne.i6469 to i1, !dbg !256
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !256

and.rhs:                                          ; preds = %merge60
  %ne70 = icmp ne i64 %vload52, 1, !dbg !256
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !256
  %and.r = trunc i64 %ne.i6471 to i1, !dbg !256
  br label %and.merge, !dbg !256

and.merge:                                        ; preds = %and.rhs, %merge60
  %and = phi i64 [ 0, %merge60 ], [ %ne.i6471, %and.rhs ], !dbg !256
  %and.l72 = trunc i64 %and to i1, !dbg !256
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !256

and.rhs73:                                        ; preds = %and.merge
  %ne75 = icmp ne i64 %vload52, 2, !dbg !256
  %ne.i6476 = zext i1 %ne75 to i64, !dbg !256
  %and.r77 = trunc i64 %ne.i6476 to i1, !dbg !256
  br label %and.merge74, !dbg !256

and.merge74:                                      ; preds = %and.rhs73, %and.merge
  %and78 = phi i64 [ 0, %and.merge ], [ %ne.i6476, %and.rhs73 ], !dbg !256
  %cond79 = trunc i64 %and78 to i1, !dbg !256
  br i1 %cond79, label %then80, label %else81, !dbg !256

then80:                                           ; preds = %and.merge74
  %call83 = call i64 @__pfm_marshal_err(i64 -3), !dbg !257
  ret i64 %call83, !dbg !257

else81:                                           ; preds = %and.merge74
  br label %merge82, !dbg !257

merge82:                                          ; preds = %else81
  %off84 = load i64, ptr %off, align 8, !dbg !257, !tbaa !8
  %add85 = add i64 %off84, 8, !dbg !257
  %shmem_size86 = load i64, ptr %shmem_size, align 8, !dbg !257, !tbaa !8
  %gt87 = icmp sgt i64 %add85, %shmem_size86, !dbg !257
  %gt.i6488 = zext i1 %gt87 to i64, !dbg !257
  %cond89 = trunc i64 %gt.i6488 to i1, !dbg !257
  br i1 %cond89, label %then90, label %else91, !dbg !257

then90:                                           ; preds = %merge82
  %call93 = call i64 @__pfm_marshal_err(i64 -1), !dbg !258
  ret i64 %call93, !dbg !258

else91:                                           ; preds = %merge82
  br label %merge92, !dbg !258

merge92:                                          ; preds = %else91
  %shmem_addr94 = load i64, ptr %shmem_addr, align 8, !dbg !259, !tbaa !8
  %off95 = load i64, ptr %off, align 8, !dbg !259, !tbaa !8
  %add96 = add i64 %shmem_addr94, %off95, !dbg !259
  %vload.ptr97 = inttoptr i64 %add96 to ptr, !dbg !259
  %vload98 = load volatile i64, ptr %vload.ptr97, align 8, !dbg !259
  %value = alloca i64, align 8, !dbg !259
  store i64 %vload98, ptr %value, align 8, !dbg !259
    #dbg_declare(ptr %value, !205, !DIExpression(), !260)
  %off99 = load i64, ptr %off, align 8, !dbg !261, !tbaa !8
  %add100 = add i64 %off99, 8, !dbg !261
  store i64 %add100, ptr %off, align 8, !dbg !261, !tbaa !8
  %data = alloca i64, align 8, !dbg !262
  %call101 = call i64 @List.new(), !dbg !262
  store i64 %call101, ptr %data, align 8, !dbg !262, !tbaa !8
    #dbg_declare(ptr %data, !206, !DIExpression(), !263)
  %eq102 = icmp eq i64 %vload52, 2, !dbg !262
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !262
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !262
  br i1 %cond104, label %then105, label %else106, !dbg !262

then105:                                          ; preds = %merge92
  %shmem_size108 = load i64, ptr %shmem_size, align 8, !dbg !264, !tbaa !8
  %off109 = load i64, ptr %off, align 8, !dbg !264, !tbaa !8
  %sub = sub i64 %shmem_size108, %off109, !dbg !264
  %remaining = alloca i64, align 8, !dbg !264
  store i64 %sub, ptr %remaining, align 8, !dbg !264
    #dbg_declare(ptr %remaining, !207, !DIExpression(), !265)
  %call110 = call i64 @safe_padded_bytes(i64 %vload98, i64 %sub), !dbg !266
  %pad_i = alloca i64, align 8, !dbg !266
  store i64 %call110, ptr %pad_i, align 8, !dbg !266
    #dbg_declare(ptr %pad_i, !208, !DIExpression(), !267)
  %lt111 = icmp slt i64 %call110, 0, !dbg !266
  %lt.i64112 = zext i1 %lt111 to i64, !dbg !266
  %cond113 = trunc i64 %lt.i64112 to i1, !dbg !266
  br i1 %cond113, label %then114, label %else115, !dbg !266

else106:                                          ; preds = %merge92
  br label %merge107, !dbg !268

merge107:                                         ; preds = %else106, %merge116
  %ifval = phi i64 [ %call120, %merge116 ], [ 0, %else106 ], !dbg !268
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !186
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !186
  store i64 0, ptr %field122, align 8, !dbg !186
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !186
  store i64 %vload52, ptr %field123, align 8, !dbg !186
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !186
  store i64 %vload98, ptr %field124, align 8, !dbg !186
  %data125 = load i64, ptr %data, align 8, !dbg !186, !tbaa !8
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !186
  store i64 %data125, ptr %field126, align 8, !dbg !186
  %struct.i64127 = ptrtoint ptr %struct121 to i64, !dbg !186
  ret i64 %struct.i64127, !dbg !186

then114:                                          ; preds = %then105
  %call117 = call i64 @__pfm_marshal_err(i64 %call110), !dbg !269
  ret i64 %call117, !dbg !269

else115:                                          ; preds = %then105
  br label %merge116, !dbg !269

merge116:                                         ; preds = %else115
  %shmem_addr118 = load i64, ptr %shmem_addr, align 8, !dbg !268, !tbaa !8
  %off119 = load i64, ptr %off, align 8, !dbg !268, !tbaa !8
  %call120 = call i64 @read_bytes(i64 %shmem_addr118, i64 %off119, i64 %vload98), !dbg !268
  store i64 %call120, ptr %data, align 8, !dbg !268, !tbaa !8
  br label %merge107, !dbg !268
}

declare noalias ptr @malloc(i32)

declare i64 @safe_padded_bytes(i64, i64)

declare i64 @read_bytes(i64, i64, i64)

define internal i64 @__pfm_u64_max() !dbg !270 {
entry:
  ret i64 -1, !dbg !271
}

define internal i64 @__pfm_marshal_arg(i64 %0, i64 %1) !dbg !272 {
entry:
  %tag = alloca i64, align 8, !dbg !271
  store i64 %0, ptr %tag, align 8, !dbg !271
  %value = alloca i64, align 8, !dbg !271
  store i64 %1, ptr %value, align 8, !dbg !271
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !273
  %tag1 = load i64, ptr %tag, align 8, !dbg !273, !tbaa !8
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !273
  store i64 %tag1, ptr %field, align 8, !dbg !273
  %value2 = load i64, ptr %value, align 8, !dbg !273, !tbaa !8
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !273
  store i64 %value2, ptr %field3, align 8, !dbg !273
  %call = call i64 @List.new(), !dbg !273
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !273
  store i64 %call, ptr %field4, align 8, !dbg !273
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !273
  ret i64 %struct.i64, !dbg !273
}

define internal i64 @__pfm_worker_config(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !274 {
entry:
  %pool_size = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %pool_size, align 8, !dbg !273
  %shmem_bytes = alloca i64, align 8, !dbg !273
  store i64 %1, ptr %shmem_bytes, align 8, !dbg !273
  %timeout_secs = alloca i64, align 8, !dbg !273
  store i64 %2, ptr %timeout_secs, align 8, !dbg !273
  %restart_on_crash = alloca i64, align 8, !dbg !273
  store i64 %3, ptr %restart_on_crash, align 8, !dbg !273
  %max_mem_bytes = alloca i64, align 8, !dbg !273
  store i64 %4, ptr %max_mem_bytes, align 8, !dbg !273
  %profile_name = alloca i64, align 8, !dbg !273
  store i64 %5, ptr %profile_name, align 8, !dbg !273
  %restart = alloca i64, align 8, !dbg !277
  store i64 0, ptr %restart, align 8, !dbg !277, !tbaa !8
    #dbg_declare(ptr %restart, !276, !DIExpression(), !278)
  %restart_on_crash1 = load i64, ptr %restart_on_crash, align 8, !dbg !277, !tbaa !8
  %ne = icmp ne i64 %restart_on_crash1, 0, !dbg !277
  %ne.i64 = zext i1 %ne to i64, !dbg !277
  %cond = trunc i64 %ne.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  store i64 1, ptr %restart, align 8, !dbg !279, !tbaa !8
  br label %merge, !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !279
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !280
  %pool_size2 = load i64, ptr %pool_size, align 8, !dbg !280, !tbaa !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !280
  store i64 %pool_size2, ptr %field, align 8, !dbg !280
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !280
  store i64 0, ptr %field3, align 8, !dbg !280
  %timeout_secs4 = load i64, ptr %timeout_secs, align 8, !dbg !280, !tbaa !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !280
  store i64 %timeout_secs4, ptr %field5, align 8, !dbg !280
  %max_mem_bytes6 = load i64, ptr %max_mem_bytes, align 8, !dbg !280, !tbaa !8
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !280
  store i64 %max_mem_bytes6, ptr %field7, align 8, !dbg !280
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !280
  store i64 60, ptr %field8, align 8, !dbg !280
  %restart9 = load i64, ptr %restart, align 8, !dbg !280, !tbaa !8
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !280
  store i64 %restart9, ptr %field10, align 8, !dbg !280
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !280
  store i64 5, ptr %field11, align 8, !dbg !280
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !280
  store i64 1, ptr %field12, align 8, !dbg !280
  %profile_name13 = load i64, ptr %profile_name, align 8, !dbg !280, !tbaa !8
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !280
  store i64 %profile_name13, ptr %field14, align 8, !dbg !280
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !280
  store i64 1, ptr %field15, align 8, !dbg !280
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !280
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field16, align 8, !dbg !280
  %shmem_bytes17 = load i64, ptr %shmem_bytes, align 8, !dbg !280, !tbaa !8
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !280
  store i64 %shmem_bytes17, ptr %field18, align 8, !dbg !280
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !280
  store i64 0, ptr %field19, align 8, !dbg !280
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !280
  ret i64 %struct.i64, !dbg !280
}

define internal i64 @__pfm_get_or_init(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !281 {
entry:
  %module_id = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %module_id, align 8, !dbg !280
  %pool_size = alloca i64, align 8, !dbg !280
  store i64 %1, ptr %pool_size, align 8, !dbg !280
  %shmem_bytes = alloca i64, align 8, !dbg !280
  store i64 %2, ptr %shmem_bytes, align 8, !dbg !280
  %timeout_secs = alloca i64, align 8, !dbg !280
  store i64 %3, ptr %timeout_secs, align 8, !dbg !280
  %restart_on_crash = alloca i64, align 8, !dbg !280
  store i64 %4, ptr %restart_on_crash, align 8, !dbg !280
  %max_mem_bytes = alloca i64, align 8, !dbg !280
  store i64 %5, ptr %max_mem_bytes, align 8, !dbg !280
  %profile_name = alloca i64, align 8, !dbg !280
  store i64 %6, ptr %profile_name, align 8, !dbg !280
  %call = call i64 @__pfm_ensure_init(), !dbg !280
  %module_id1 = load i64, ptr %module_id, align 8, !dbg !288, !tbaa !8
  %call2 = call i64 @__pfm_find_slot(i64 %module_id1), !dbg !288
  %found = alloca i64, align 8, !dbg !288
  store i64 %call2, ptr %found, align 8, !dbg !288
    #dbg_declare(ptr %found, !283, !DIExpression(), !289)
  %lt = icmp slt i64 %call2, 8, !dbg !288
  %lt.i64 = zext i1 %lt to i64, !dbg !288
  %cond = trunc i64 %lt.i64 to i1, !dbg !288
  br i1 %cond, label %then, label %else, !dbg !288

then:                                             ; preds = %entry
  ret i64 %call2, !dbg !290

else:                                             ; preds = %entry
  br label %merge, !dbg !290

merge:                                            ; preds = %else
  %free_idx = alloca i64, align 8, !dbg !291
  store i64 8, ptr %free_idx, align 8, !dbg !291, !tbaa !8
    #dbg_declare(ptr %free_idx, !284, !DIExpression(), !292)
  %si = alloca i64, align 8, !dbg !293
  store i64 0, ptr %si, align 8, !dbg !293, !tbaa !8
    #dbg_declare(ptr %si, !285, !DIExpression(), !294)
  br label %while.cond, !dbg !295

while.cond:                                       ; preds = %merge11, %merge
  %si3 = load i64, ptr %si, align 8, !dbg !295, !tbaa !8
  %lt4 = icmp slt i64 %si3, 8, !dbg !295
  %lt.i645 = zext i1 %lt4 to i64, !dbg !295
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !295
  br i1 %cond6, label %while.body, label %while.end, !dbg !295

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !295, !tbaa !8
  %si7 = load i64, ptr %si, align 8, !dbg !295, !tbaa !8
  %idx = call i64 @List.__index(i64 %__PFM_SLOT_USED, i64 %si7), !dbg !295
  %eq = icmp eq i64 %idx, 0, !dbg !295
  %eq.i64 = zext i1 %eq to i64, !dbg !295
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !295
  br i1 %cond8, label %then9, label %else10, !dbg !295

while.end:                                        ; preds = %while.cond
  %free_idx14 = load i64, ptr %free_idx, align 8, !dbg !296, !tbaa !8
  %ge = icmp sge i64 %free_idx14, 8, !dbg !296
  %ge.i64 = zext i1 %ge to i64, !dbg !296
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !296
  br i1 %cond15, label %then16, label %else17, !dbg !296

then9:                                            ; preds = %while.body
  %si12 = load i64, ptr %si, align 8, !dbg !297, !tbaa !8
  store i64 %si12, ptr %free_idx, align 8, !dbg !297, !tbaa !8
  store i64 8, ptr %si, align 8, !dbg !298, !tbaa !8
  br label %merge11, !dbg !298

else10:                                           ; preds = %while.body
  %si13 = load i64, ptr %si, align 8, !dbg !296, !tbaa !8
  %add = add i64 %si13, 1, !dbg !296
  store i64 %add, ptr %si, align 8, !dbg !296, !tbaa !8
  br label %merge11, !dbg !296

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 8, %then9 ], [ %add, %else10 ], !dbg !296
  br label %while.cond, !dbg !296

then16:                                           ; preds = %while.end
  %call19 = call i64 @__pfm_u64_max(), !dbg !299
  ret i64 %call19, !dbg !299

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !299

merge18:                                          ; preds = %else17
  %__PFM_SLOT_USED20 = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !300, !tbaa !8
  %free_idx21 = load i64, ptr %free_idx, align 8, !dbg !300, !tbaa !8
  %call22 = call i64 @__pfm_list_set_u64(i64 %__PFM_SLOT_USED20, i64 %free_idx21, i64 1), !dbg !300
  store i64 %call22, ptr @__PFM_SLOT_USED, align 8, !dbg !300, !tbaa !8
  %__PFM_MIDS = load i64, ptr @__PFM_MIDS, align 8, !dbg !301, !tbaa !8
  %free_idx23 = load i64, ptr %free_idx, align 8, !dbg !301, !tbaa !8
  %module_id24 = load i64, ptr %module_id, align 8, !dbg !301, !tbaa !8
  %call25 = call i64 @__pfm_list_set_u64(i64 %__PFM_MIDS, i64 %free_idx23, i64 %module_id24), !dbg !301
  store i64 %call25, ptr @__PFM_MIDS, align 8, !dbg !301, !tbaa !8
  %cfg = alloca i64, align 8, !dbg !302
  %pool_size26 = load i64, ptr %pool_size, align 8, !dbg !302, !tbaa !8
  %shmem_bytes27 = load i64, ptr %shmem_bytes, align 8, !dbg !302, !tbaa !8
  %timeout_secs28 = load i64, ptr %timeout_secs, align 8, !dbg !302, !tbaa !8
  %restart_on_crash29 = load i64, ptr %restart_on_crash, align 8, !dbg !302, !tbaa !8
  %max_mem_bytes30 = load i64, ptr %max_mem_bytes, align 8, !dbg !302, !tbaa !8
  %profile_name31 = load i64, ptr %profile_name, align 8, !dbg !302, !tbaa !8
  %call32 = call i64 @__pfm_worker_config(i64 %pool_size26, i64 %shmem_bytes27, i64 %timeout_secs28, i64 %restart_on_crash29, i64 %max_mem_bytes30, i64 %profile_name31), !dbg !302
  store i64 %call32, ptr %cfg, align 8, !dbg !302, !tbaa !8
    #dbg_declare(ptr %cfg, !286, !DIExpression(), !303)
  %module_id33 = load i64, ptr %module_id, align 8, !dbg !304, !tbaa !8
  %cfg34 = load i64, ptr %cfg, align 8, !dbg !304, !tbaa !8
  %s.ptr = inttoptr i64 %cfg34 to ptr, !dbg !304
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !304
  store i64 %module_id33, ptr %field, align 8, !dbg !304
  %free_idx35 = load i64, ptr %free_idx, align 8, !dbg !305, !tbaa !8
  %cfg36 = load i64, ptr %cfg, align 8, !dbg !305, !tbaa !8
  %call37 = call i64 @__pfm_init_slot(i64 %free_idx35, i64 %cfg36), !dbg !305
  %ok = alloca i64, align 8, !dbg !305
  store i64 %call37, ptr %ok, align 8, !dbg !305
    #dbg_declare(ptr %ok, !287, !DIExpression(), !306)
  %eq38 = icmp eq i64 %call37, 0, !dbg !305
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !305
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !305
  br i1 %cond40, label %then41, label %else42, !dbg !305

then41:                                           ; preds = %merge18
  %__PFM_SLOT_USED44 = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !307, !tbaa !8
  %free_idx45 = load i64, ptr %free_idx, align 8, !dbg !307, !tbaa !8
  %call46 = call i64 @__pfm_list_set_u64(i64 %__PFM_SLOT_USED44, i64 %free_idx45, i64 0), !dbg !307
  store i64 %call46, ptr @__PFM_SLOT_USED, align 8, !dbg !307, !tbaa !8
  %__PFM_MIDS47 = load i64, ptr @__PFM_MIDS, align 8, !dbg !308, !tbaa !8
  %free_idx48 = load i64, ptr %free_idx, align 8, !dbg !308, !tbaa !8
  %call49 = call i64 @__pfm_list_set_u64(i64 %__PFM_MIDS47, i64 %free_idx48, i64 0), !dbg !308
  store i64 %call49, ptr @__PFM_MIDS, align 8, !dbg !308, !tbaa !8
  %call50 = call i64 @__pfm_u64_max(), !dbg !309
  ret i64 %call50, !dbg !309

else42:                                           ; preds = %merge18
  br label %merge43, !dbg !309

merge43:                                          ; preds = %else42
  %free_idx51 = load i64, ptr %free_idx, align 8, !dbg !310, !tbaa !8
  ret i64 %free_idx51, !dbg !310
}

define i64 @process_ffi_module_dispatch_scalar(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10) !dbg !311 {
entry:
  %module_id = alloca i64, align 8, !dbg !310
  store i64 %0, ptr %module_id, align 8, !dbg !310
  %pool_size = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %pool_size, align 8, !dbg !310
  %shmem_bytes = alloca i64, align 8, !dbg !310
  store i64 %2, ptr %shmem_bytes, align 8, !dbg !310
  %timeout_secs = alloca i64, align 8, !dbg !310
  store i64 %3, ptr %timeout_secs, align 8, !dbg !310
  %restart_on_crash = alloca i64, align 8, !dbg !310
  store i64 %4, ptr %restart_on_crash, align 8, !dbg !310
  %max_mem_bytes = alloca i64, align 8, !dbg !310
  store i64 %5, ptr %max_mem_bytes, align 8, !dbg !310
  %profile_name = alloca i64, align 8, !dbg !310
  store i64 %6, ptr %profile_name, align 8, !dbg !310
  %fn_id = alloca i64, align 8, !dbg !310
  store i64 %7, ptr %fn_id, align 8, !dbg !310
  %args_count = alloca i64, align 8, !dbg !310
  store i64 %8, ptr %args_count, align 8, !dbg !310
  %args_packed_addr = alloca i64, align 8, !dbg !310
  store i64 %9, ptr %args_packed_addr, align 8, !dbg !310
  %out_value_addr = alloca i64, align 8, !dbg !310
  store i64 %10, ptr %out_value_addr, align 8, !dbg !310
  %call = call i64 @__pfm_ensure_init(), !dbg !310
  %args = alloca i64, align 8, !dbg !321
  %call1 = call i64 @List.new(), !dbg !321
  store i64 %call1, ptr %args, align 8, !dbg !321, !tbaa !8
    #dbg_declare(ptr %args, !313, !DIExpression(), !322)
  %i = alloca i64, align 8, !dbg !323
  store i64 0, ptr %i, align 8, !dbg !323, !tbaa !8
    #dbg_declare(ptr %i, !314, !DIExpression(), !324)
  br label %while.cond, !dbg !325

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !325, !tbaa !8
  %args_count3 = load i64, ptr %args_count, align 8, !dbg !325, !tbaa !8
  %lt = icmp slt i64 %i2, %args_count3, !dbg !325
  %lt.i64 = zext i1 %lt to i64, !dbg !325
  %cond = trunc i64 %lt.i64 to i1, !dbg !325
  br i1 %cond, label %while.body, label %while.end, !dbg !325

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !326, !tbaa !8
  %mul = mul i64 %i4, 16, !dbg !326
  %off = alloca i64, align 8, !dbg !326
  store i64 %mul, ptr %off, align 8, !dbg !326
    #dbg_declare(ptr %off, !315, !DIExpression(), !327)
  %args_packed_addr5 = load i64, ptr %args_packed_addr, align 8, !dbg !328, !tbaa !8
  %add = add i64 %args_packed_addr5, %mul, !dbg !328
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !328
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !328
  %tag = alloca i64, align 8, !dbg !328
  store i64 %vload, ptr %tag, align 8, !dbg !328
    #dbg_declare(ptr %tag, !316, !DIExpression(), !329)
  %args_packed_addr6 = load i64, ptr %args_packed_addr, align 8, !dbg !330, !tbaa !8
  %add7 = add i64 %args_packed_addr6, %mul, !dbg !330
  %add8 = add i64 %add7, 8, !dbg !330
  %vload.ptr9 = inttoptr i64 %add8 to ptr, !dbg !330
  %vload10 = load volatile i64, ptr %vload.ptr9, align 8, !dbg !330
  %val = alloca i64, align 8, !dbg !330
  store i64 %vload10, ptr %val, align 8, !dbg !330
    #dbg_declare(ptr %val, !317, !DIExpression(), !331)
  %args11 = load i64, ptr %args, align 8, !dbg !330, !tbaa !8
  %call12 = call i64 @__pfm_marshal_arg(i64 %vload, i64 %vload10), !dbg !330
  %call13 = call i64 @List.push(i64 %args11, i64 %call12), !dbg !330
  %i14 = load i64, ptr %i, align 8, !dbg !332, !tbaa !8
  %add15 = add i64 %i14, 1, !dbg !332
  store i64 %add15, ptr %i, align 8, !dbg !332, !tbaa !8
  br label %while.cond, !dbg !332

while.end:                                        ; preds = %while.cond
  %module_id16 = load i64, ptr %module_id, align 8, !dbg !333, !tbaa !8
  %pool_size17 = load i64, ptr %pool_size, align 8, !dbg !333, !tbaa !8
  %shmem_bytes18 = load i64, ptr %shmem_bytes, align 8, !dbg !333, !tbaa !8
  %timeout_secs19 = load i64, ptr %timeout_secs, align 8, !dbg !333, !tbaa !8
  %restart_on_crash20 = load i64, ptr %restart_on_crash, align 8, !dbg !333, !tbaa !8
  %max_mem_bytes21 = load i64, ptr %max_mem_bytes, align 8, !dbg !333, !tbaa !8
  %profile_name22 = load i64, ptr %profile_name, align 8, !dbg !333, !tbaa !8
  %call23 = call i64 @__pfm_get_or_init(i64 %module_id16, i64 %pool_size17, i64 %shmem_bytes18, i64 %timeout_secs19, i64 %restart_on_crash20, i64 %max_mem_bytes21, i64 %profile_name22), !dbg !333
  %slot = alloca i64, align 8, !dbg !333
  store i64 %call23, ptr %slot, align 8, !dbg !333
    #dbg_declare(ptr %slot, !318, !DIExpression(), !334)
  %call24 = call i64 @__pfm_u64_max(), !dbg !333
  %eq = icmp eq i64 %call23, %call24, !dbg !333
  %eq.i64 = zext i1 %eq to i64, !dbg !333
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !333
  br i1 %cond25, label %then, label %else, !dbg !333

then:                                             ; preds = %while.end
  ret i64 -7, !dbg !335

else:                                             ; preds = %while.end
  br label %merge, !dbg !335

merge:                                            ; preds = %else
  %call26 = call i64 @__pfm_is_initialized_in_slot(i64 %call23), !dbg !335
  %eq27 = icmp eq i64 %call26, 0, !dbg !335
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !335
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !335
  br i1 %cond29, label %then30, label %else31, !dbg !335

then30:                                           ; preds = %merge
  ret i64 -7, !dbg !336

else31:                                           ; preds = %merge
  br label %merge32, !dbg !336

merge32:                                          ; preds = %else31
  %call33 = call i64 @__pfm_find_idle_worker_in_slot(i64 %call23), !dbg !337
  %wid = alloca i64, align 8, !dbg !337
  store i64 %call33, ptr %wid, align 8, !dbg !337
    #dbg_declare(ptr %wid, !319, !DIExpression(), !338)
  %call34 = call i64 @__pfm_pool_size_in_slot(i64 %call23), !dbg !337
  %ge = icmp sge i64 %call33, %call34, !dbg !337
  %ge.i64 = zext i1 %ge to i64, !dbg !337
  %cond35 = trunc i64 %ge.i64 to i1, !dbg !337
  br i1 %cond35, label %then36, label %else37, !dbg !337

then36:                                           ; preds = %merge32
  ret i64 -7, !dbg !339

else37:                                           ; preds = %merge32
  br label %merge38, !dbg !339

merge38:                                          ; preds = %else37
  %call39 = call i64 @__pfm_mark_busy_in_slot(i64 %call23, i64 %call33), !dbg !339
  %fn_id40 = load i64, ptr %fn_id, align 8, !dbg !340, !tbaa !8
  %args41 = load i64, ptr %args, align 8, !dbg !340, !tbaa !8
  %ref = load ptr, ptr %args, align 8, !dbg !340, !tbaa !55
  %call42 = call i64 @__pfm_marshal_call_in_slot(i64 %call23, i64 %call33, i64 %fn_id40, ptr %ref), !dbg !340
  %r = alloca i64, align 8, !dbg !340
  store i64 %call42, ptr %r, align 8, !dbg !340
    #dbg_declare(ptr %r, !320, !DIExpression(), !341)
  %call43 = call i64 @__pfm_mark_idle_in_slot(i64 %call23, i64 %call33), !dbg !340
  %s.ptr = inttoptr i64 %call42 to ptr, !dbg !340
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !340
  %error_code = load i64, ptr %field, align 8, !dbg !340
  %ne = icmp ne i64 %error_code, 0, !dbg !340
  %ne.i64 = zext i1 %ne to i64, !dbg !340
  %cond44 = trunc i64 %ne.i64 to i1, !dbg !340
  br i1 %cond44, label %then45, label %else46, !dbg !340

then45:                                           ; preds = %merge38
  %s.ptr48 = inttoptr i64 %call42 to ptr, !dbg !342
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !342
  %error_code50 = load i64, ptr %field49, align 8, !dbg !342
  ret i64 %error_code50, !dbg !342

else46:                                           ; preds = %merge38
  br label %merge47, !dbg !342

merge47:                                          ; preds = %else46
  %out_value_addr51 = load i64, ptr %out_value_addr, align 8, !dbg !342, !tbaa !8
  %ne52 = icmp ne i64 %out_value_addr51, 0, !dbg !342
  %ne.i6453 = zext i1 %ne52 to i64, !dbg !342
  %cond54 = trunc i64 %ne.i6453 to i1, !dbg !342
  br i1 %cond54, label %then55, label %else56, !dbg !342

then55:                                           ; preds = %merge47
  %out_value_addr58 = load i64, ptr %out_value_addr, align 8, !dbg !342, !tbaa !8
  %s.ptr59 = inttoptr i64 %call42 to ptr, !dbg !342
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !342
  %value = load i64, ptr %field60, align 8, !dbg !342
  %vstore.ptr = inttoptr i64 %out_value_addr58 to ptr, !dbg !342
  store volatile i64 %value, ptr %vstore.ptr, align 8, !dbg !342
  br label %merge57, !dbg !342

else56:                                           ; preds = %merge47
  br label %merge57, !dbg !342

merge57:                                          ; preds = %else56, %then55
  %ifval = phi i64 [ 0, %then55 ], [ 0, %else56 ], !dbg !342
  ret i64 0, !dbg !343
}

define i64 @__pfm_pool_len() !dbg !344 {
entry:
  %call = call i64 @__pfm_ensure_init(), !dbg !343
  %count = alloca i64, align 8, !dbg !348
  store i64 0, ptr %count, align 8, !dbg !348, !tbaa !8
    #dbg_declare(ptr %count, !346, !DIExpression(), !349)
  %i = alloca i64, align 8, !dbg !350
  store i64 0, ptr %i, align 8, !dbg !350, !tbaa !8
    #dbg_declare(ptr %i, !347, !DIExpression(), !351)
  br label %while.cond, !dbg !352

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !352, !tbaa !8
  %lt = icmp slt i64 %i1, 8, !dbg !352
  %lt.i64 = zext i1 %lt to i64, !dbg !352
  %cond = trunc i64 %lt.i64 to i1, !dbg !352
  br i1 %cond, label %while.body, label %while.end, !dbg !352

while.body:                                       ; preds = %while.cond
  %__PFM_SLOT_USED = load i64, ptr @__PFM_SLOT_USED, align 8, !dbg !352, !tbaa !8
  %i2 = load i64, ptr %i, align 8, !dbg !352, !tbaa !8
  %idx = call i64 @List.__index(i64 %__PFM_SLOT_USED, i64 %i2), !dbg !352
  %ne = icmp ne i64 %idx, 0, !dbg !352
  %ne.i64 = zext i1 %ne to i64, !dbg !352
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !352
  br i1 %cond3, label %then, label %else, !dbg !352

while.end:                                        ; preds = %while.cond
  %count7 = load i64, ptr %count, align 8, !dbg !353, !tbaa !8
  ret i64 %count7, !dbg !353

then:                                             ; preds = %while.body
  %count4 = load i64, ptr %count, align 8, !dbg !354, !tbaa !8
  %add = add i64 %count4, 1, !dbg !354
  store i64 %add, ptr %count, align 8, !dbg !354, !tbaa !8
  br label %merge, !dbg !354

else:                                             ; preds = %while.body
  br label %merge, !dbg !354

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !354
  %i5 = load i64, ptr %i, align 8, !dbg !355, !tbaa !8
  %add6 = add i64 %i5, 1, !dbg !355
  store i64 %add6, ptr %i, align 8, !dbg !355, !tbaa !8
  br label %while.cond, !dbg !355
}

define i64 @__pfm_pool_has_mid(i64 %0) !dbg !356 {
entry:
  %mid = alloca i64, align 8, !dbg !353
  store i64 %0, ptr %mid, align 8, !dbg !353
  %call = call i64 @__pfm_ensure_init(), !dbg !353
  %mid1 = load i64, ptr %mid, align 8, !dbg !359, !tbaa !8
  %call2 = call i64 @__pfm_find_slot(i64 %mid1), !dbg !359
  %idx = alloca i64, align 8, !dbg !359
  store i64 %call2, ptr %idx, align 8, !dbg !359
    #dbg_declare(ptr %idx, !358, !DIExpression(), !360)
  %lt = icmp slt i64 %call2, 8, !dbg !359
  %lt.i64 = zext i1 %lt to i64, !dbg !359
  %cond = trunc i64 %lt.i64 to i1, !dbg !359
  br i1 %cond, label %then, label %else, !dbg !359

then:                                             ; preds = %entry
  ret i64 1, !dbg !361

else:                                             ; preds = %entry
  br label %merge, !dbg !361

merge:                                            ; preds = %else
  ret i64 0, !dbg !362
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
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 56, column: 33, scope: !2)
!13 = !DILocation(line: 57, column: 18, scope: !2)
!14 = !DILocation(line: 58, column: 18, scope: !2)
!15 = !DILocation(line: 59, column: 18, scope: !2)
!16 = !DILocation(line: 60, column: 18, scope: !2)
!17 = !DILocation(line: 61, column: 18, scope: !2)
!18 = !DILocation(line: 62, column: 18, scope: !2)
!19 = !DILocation(line: 63, column: 18, scope: !2)
!20 = !DILocation(line: 64, column: 18, scope: !2)
!21 = !DILocation(line: 65, column: 21, scope: !2)
!22 = !DILocation(line: 66, column: 16, scope: !2)
!23 = !DILocation(line: 67, column: 5, scope: !2)
!24 = !DILocation(line: 67, scope: !2)
!25 = !DILocation(line: 68, column: 5, scope: !2)
!26 = !DILocation(line: 71, column: 11, scope: !2)
!27 = !DILocation(line: 73, column: 23, scope: !2)
!28 = distinct !DISubprogram(name: "__pfm_list_set_u64", linkageName: "__pfm_list_set_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32}
!30 = !DILocalVariable(name: "out", scope: !28, file: !1, line: 79, type: !7)
!31 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 80, type: !7)
!32 = !DILocalVariable(name: "n", scope: !28, file: !1, line: 81, type: !7)
!33 = !DILocation(line: 79, column: 5, scope: !28)
!34 = !DILocation(line: 79, scope: !28)
!35 = !DILocation(line: 80, column: 5, scope: !28)
!36 = !DILocation(line: 80, scope: !28)
!37 = !DILocation(line: 81, column: 5, scope: !28)
!38 = !DILocation(line: 81, scope: !28)
!39 = !DILocation(line: 82, column: 5, scope: !28)
!40 = !DILocation(line: 86, column: 5, scope: !28)
!41 = !DILocation(line: 84, column: 11, scope: !28)
!42 = distinct !DISubprogram(name: "__pfm_find_slot", linkageName: "__pfm_find_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 91, type: !7)
!45 = !DILocation(line: 91, column: 5, scope: !42)
!46 = !DILocation(line: 91, scope: !42)
!47 = !DILocation(line: 92, column: 5, scope: !42)
!48 = !DILocation(line: 98, column: 5, scope: !42)
!49 = !DILocation(line: 94, column: 39, scope: !42)
!50 = !DILocation(line: 96, column: 11, scope: !42)
!51 = distinct !DISubprogram(name: "__pfm_init_slot", linkageName: "__pfm_init_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 104, column: 22, scope: !51)
!53 = !DILocation(line: 105, column: 32, scope: !51)
!54 = !DILocation(line: 106, column: 9, scope: !51)
!55 = !{!56, !56, i64 0}
!56 = !{!"vela_ptr", !10, i64 0}
!57 = !DILocation(line: 109, column: 22, scope: !51)
!58 = !DILocation(line: 110, column: 32, scope: !51)
!59 = !DILocation(line: 111, column: 9, scope: !51)
!60 = !DILocation(line: 114, column: 22, scope: !51)
!61 = !DILocation(line: 115, column: 32, scope: !51)
!62 = !DILocation(line: 116, column: 9, scope: !51)
!63 = !DILocation(line: 119, column: 22, scope: !51)
!64 = !DILocation(line: 120, column: 32, scope: !51)
!65 = !DILocation(line: 121, column: 9, scope: !51)
!66 = !DILocation(line: 124, column: 22, scope: !51)
!67 = !DILocation(line: 125, column: 32, scope: !51)
!68 = !DILocation(line: 126, column: 9, scope: !51)
!69 = !DILocation(line: 129, column: 22, scope: !51)
!70 = !DILocation(line: 130, column: 32, scope: !51)
!71 = !DILocation(line: 131, column: 9, scope: !51)
!72 = !DILocation(line: 134, column: 22, scope: !51)
!73 = !DILocation(line: 135, column: 32, scope: !51)
!74 = !DILocation(line: 136, column: 9, scope: !51)
!75 = !DILocation(line: 139, column: 22, scope: !51)
!76 = !DILocation(line: 140, column: 32, scope: !51)
!77 = !DILocation(line: 141, column: 9, scope: !51)
!78 = !DILocation(line: 143, column: 5, scope: !51)
!79 = distinct !DISubprogram(name: "__pfm_is_initialized_in_slot", linkageName: "__pfm_is_initialized_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 147, column: 19, scope: !79)
!81 = !DILocation(line: 148, column: 19, scope: !79)
!82 = !DILocation(line: 149, column: 19, scope: !79)
!83 = !DILocation(line: 150, column: 19, scope: !79)
!84 = !DILocation(line: 151, column: 19, scope: !79)
!85 = !DILocation(line: 152, column: 19, scope: !79)
!86 = !DILocation(line: 153, column: 19, scope: !79)
!87 = !DILocation(line: 154, column: 19, scope: !79)
!88 = !DILocation(line: 155, column: 5, scope: !79)
!89 = distinct !DISubprogram(name: "__pfm_pool_size_in_slot", linkageName: "__pfm_pool_size_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 160, column: 19, scope: !89)
!91 = !DILocation(line: 161, column: 19, scope: !89)
!92 = !DILocation(line: 162, column: 19, scope: !89)
!93 = !DILocation(line: 163, column: 19, scope: !89)
!94 = !DILocation(line: 164, column: 19, scope: !89)
!95 = !DILocation(line: 165, column: 19, scope: !89)
!96 = !DILocation(line: 166, column: 19, scope: !89)
!97 = !DILocation(line: 167, column: 19, scope: !89)
!98 = !DILocation(line: 168, column: 5, scope: !89)
!99 = distinct !DISubprogram(name: "__pfm_find_idle_worker_in_slot", linkageName: "__pfm_find_idle_worker_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 172, column: 19, scope: !99)
!101 = !DILocation(line: 173, column: 19, scope: !99)
!102 = !DILocation(line: 174, column: 19, scope: !99)
!103 = !DILocation(line: 175, column: 19, scope: !99)
!104 = !DILocation(line: 176, column: 19, scope: !99)
!105 = !DILocation(line: 177, column: 19, scope: !99)
!106 = !DILocation(line: 178, column: 19, scope: !99)
!107 = !DILocation(line: 179, column: 19, scope: !99)
!108 = !DILocation(line: 180, column: 5, scope: !99)
!109 = distinct !DISubprogram(name: "__pfm_mark_busy_in_slot", linkageName: "__pfm_mark_busy_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 184, column: 19, scope: !109)
!111 = !DILocation(line: 185, column: 19, scope: !109)
!112 = !DILocation(line: 186, column: 19, scope: !109)
!113 = !DILocation(line: 187, column: 19, scope: !109)
!114 = !DILocation(line: 188, column: 19, scope: !109)
!115 = !DILocation(line: 189, column: 19, scope: !109)
!116 = !DILocation(line: 190, column: 19, scope: !109)
!117 = !DILocation(line: 191, column: 19, scope: !109)
!118 = !DILocation(line: 192, column: 5, scope: !109)
!119 = distinct !DISubprogram(name: "__pfm_mark_idle_in_slot", linkageName: "__pfm_mark_idle_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 196, column: 19, scope: !119)
!121 = !DILocation(line: 197, column: 19, scope: !119)
!122 = !DILocation(line: 198, column: 19, scope: !119)
!123 = !DILocation(line: 199, column: 19, scope: !119)
!124 = !DILocation(line: 200, column: 19, scope: !119)
!125 = !DILocation(line: 201, column: 19, scope: !119)
!126 = !DILocation(line: 202, column: 19, scope: !119)
!127 = !DILocation(line: 203, column: 19, scope: !119)
!128 = !DILocation(line: 204, column: 5, scope: !119)
!129 = distinct !DISubprogram(name: "__pfm_marshal_call_in_slot", linkageName: "__pfm_marshal_call_in_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 209, column: 19, scope: !129)
!131 = !DILocation(line: 210, column: 19, scope: !129)
!132 = !DILocation(line: 211, column: 19, scope: !129)
!133 = !DILocation(line: 212, column: 19, scope: !129)
!134 = !DILocation(line: 213, column: 19, scope: !129)
!135 = !DILocation(line: 214, column: 19, scope: !129)
!136 = !DILocation(line: 215, column: 19, scope: !129)
!137 = !DILocation(line: 216, column: 19, scope: !129)
!138 = !DILocation(line: 217, column: 5, scope: !129)
!139 = distinct !DISubprogram(name: "__pfm_marshal_call_inline", linkageName: "__pfm_marshal_call_inline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151}
!141 = !DILocalVariable(name: "idx", scope: !139, file: !1, line: 239, type: !7)
!142 = !DILocalVariable(name: "handle", scope: !139, file: !1, line: 243, type: !7)
!143 = !DILocalVariable(name: "shmem_addr", scope: !139, file: !1, line: 244, type: !7)
!144 = !DILocalVariable(name: "shmem_size", scope: !139, file: !1, line: 248, type: !7)
!145 = !DILocalVariable(name: "enc_rc", scope: !139, file: !1, line: 250, type: !7)
!146 = !DILocalVariable(name: "signaled", scope: !139, file: !1, line: 255, type: !7)
!147 = !DILocalVariable(name: "wait_rc", scope: !139, file: !1, line: 260, type: !7)
!148 = !DILocalVariable(name: "dead_pid", scope: !139, file: !1, line: 270, type: !7)
!149 = !DILocalVariable(name: "packed", scope: !139, file: !1, line: 271, type: !7)
!150 = !DILocalVariable(name: "lo32", scope: !139, file: !1, line: 272, type: !7)
!151 = !DILocalVariable(name: "reaped_neg1", scope: !139, file: !1, line: 273, type: !7)
!152 = !DILocation(line: 230, column: 5, scope: !153)
!153 = distinct !DISubprogram(name: "__pfm_handle_index", linkageName: "__pfm_handle_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155, !156}
!155 = !DILocalVariable(name: "i", scope: !153, file: !1, line: 224, type: !7)
!156 = !DILocalVariable(name: "n", scope: !153, file: !1, line: 225, type: !7)
!157 = !DILocation(line: 239, column: 5, scope: !139)
!158 = !DILocation(line: 239, scope: !139)
!159 = !DILocation(line: 241, column: 9, scope: !139)
!160 = !DILocation(line: 243, column: 5, scope: !139)
!161 = !DILocation(line: 243, scope: !139)
!162 = !DILocation(line: 244, column: 5, scope: !139)
!163 = !DILocation(line: 244, scope: !139)
!164 = !DILocation(line: 246, column: 9, scope: !139)
!165 = !DILocation(line: 248, column: 5, scope: !139)
!166 = !DILocation(line: 248, scope: !139)
!167 = !DILocation(line: 250, column: 5, scope: !139)
!168 = !DILocation(line: 250, scope: !139)
!169 = !DILocation(line: 252, column: 9, scope: !139)
!170 = !DILocation(line: 255, column: 5, scope: !139)
!171 = !DILocation(line: 255, scope: !139)
!172 = !DILocation(line: 257, column: 9, scope: !139)
!173 = !DILocation(line: 260, column: 5, scope: !139)
!174 = !DILocation(line: 260, scope: !139)
!175 = !DILocation(line: 270, column: 9, scope: !139)
!176 = !DILocation(line: 270, scope: !139)
!177 = !DILocation(line: 271, column: 9, scope: !139)
!178 = !DILocation(line: 271, scope: !139)
!179 = !DILocation(line: 272, column: 9, scope: !139)
!180 = !DILocation(line: 272, scope: !139)
!181 = !DILocation(line: 273, column: 9, scope: !139)
!182 = !DILocation(line: 273, scope: !139)
!183 = !DILocation(line: 280, column: 9, scope: !139)
!184 = !DILocation(line: 283, column: 5, scope: !139)
!185 = distinct !DISubprogram(name: "__pfm_marshal_err", linkageName: "__pfm_marshal_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 350, column: 5, scope: !187)
!187 = distinct !DISubprogram(name: "__pfm_decode_result_inline", linkageName: "__pfm_decode_result_inline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208}
!189 = !DILocalVariable(name: "REPLY_MAGIC", scope: !187, file: !1, line: 295, type: !7)
!190 = !DILocalVariable(name: "RESULTS_OFF", scope: !187, file: !1, line: 296, type: !7)
!191 = !DILocalVariable(name: "T_U64", scope: !187, file: !1, line: 297, type: !7)
!192 = !DILocalVariable(name: "T_I64", scope: !187, file: !1, line: 298, type: !7)
!193 = !DILocalVariable(name: "T_BYTES", scope: !187, file: !1, line: 299, type: !7)
!194 = !DILocalVariable(name: "T_VOID", scope: !187, file: !1, line: 300, type: !7)
!195 = !DILocalVariable(name: "E_SHMEM_TOO_SMALL", scope: !187, file: !1, line: 301, type: !7)
!196 = !DILocalVariable(name: "E_BAD_RESULT_TAG", scope: !187, file: !1, line: 302, type: !7)
!197 = !DILocalVariable(name: "E_WORKER_ERR", scope: !187, file: !1, line: 303, type: !7)
!198 = !DILocalVariable(name: "E_MAGIC_MISMATCH", scope: !187, file: !1, line: 304, type: !7)
!199 = !DILocalVariable(name: "E_NULL_SHMEM", scope: !187, file: !1, line: 305, type: !7)
!200 = !DILocalVariable(name: "status", scope: !187, file: !1, line: 312, type: !7)
!201 = !DILocalVariable(name: "reply_magic", scope: !187, file: !1, line: 315, type: !7)
!202 = !DILocalVariable(name: "result_count", scope: !187, file: !1, line: 320, type: !7)
!203 = !DILocalVariable(name: "off", scope: !187, file: !1, line: 326, type: !7)
!204 = !DILocalVariable(name: "tag", scope: !187, file: !1, line: 328, type: !7)
!205 = !DILocalVariable(name: "value", scope: !187, file: !1, line: 340, type: !7)
!206 = !DILocalVariable(name: "data", scope: !187, file: !1, line: 343, type: !7)
!207 = !DILocalVariable(name: "remaining", scope: !187, file: !1, line: 345, type: !7)
!208 = !DILocalVariable(name: "pad_i", scope: !187, file: !1, line: 346, type: !7)
!209 = !DILocation(line: 354, column: 5, scope: !185)
!210 = !DILocation(line: 224, column: 5, scope: !153)
!211 = !DILocation(line: 224, scope: !153)
!212 = !DILocation(line: 225, column: 5, scope: !153)
!213 = !DILocation(line: 225, scope: !153)
!214 = !DILocation(line: 226, column: 5, scope: !153)
!215 = !DILocation(line: 227, column: 45, scope: !153)
!216 = !DILocation(line: 228, column: 11, scope: !153)
!217 = !DILocation(line: 295, column: 5, scope: !187)
!218 = !DILocation(line: 295, scope: !187)
!219 = !DILocation(line: 296, column: 5, scope: !187)
!220 = !DILocation(line: 296, scope: !187)
!221 = !DILocation(line: 297, column: 5, scope: !187)
!222 = !DILocation(line: 297, scope: !187)
!223 = !DILocation(line: 298, column: 5, scope: !187)
!224 = !DILocation(line: 298, scope: !187)
!225 = !DILocation(line: 299, column: 5, scope: !187)
!226 = !DILocation(line: 299, scope: !187)
!227 = !DILocation(line: 300, column: 5, scope: !187)
!228 = !DILocation(line: 300, scope: !187)
!229 = !DILocation(line: 301, column: 5, scope: !187)
!230 = !DILocation(line: 301, scope: !187)
!231 = !DILocation(line: 302, column: 5, scope: !187)
!232 = !DILocation(line: 302, scope: !187)
!233 = !DILocation(line: 303, column: 5, scope: !187)
!234 = !DILocation(line: 303, scope: !187)
!235 = !DILocation(line: 304, column: 5, scope: !187)
!236 = !DILocation(line: 304, scope: !187)
!237 = !DILocation(line: 305, column: 5, scope: !187)
!238 = !DILocation(line: 305, scope: !187)
!239 = !DILocation(line: 307, column: 26, scope: !187)
!240 = !DILocation(line: 309, column: 9, scope: !187)
!241 = !DILocation(line: 312, column: 5, scope: !187)
!242 = !DILocation(line: 312, scope: !187)
!243 = !DILocation(line: 313, column: 22, scope: !187)
!244 = !DILocation(line: 315, column: 5, scope: !187)
!245 = !DILocation(line: 315, scope: !187)
!246 = !DILocation(line: 317, column: 9, scope: !187)
!247 = !DILocation(line: 320, column: 5, scope: !187)
!248 = !DILocation(line: 320, scope: !187)
!249 = !DILocation(line: 322, column: 9, scope: !187)
!250 = !DILocation(line: 326, column: 5, scope: !187)
!251 = !DILocation(line: 326, scope: !187)
!252 = !DILocation(line: 327, column: 31, scope: !187)
!253 = !DILocation(line: 328, column: 5, scope: !187)
!254 = !DILocation(line: 328, scope: !187)
!255 = !DILocation(line: 329, column: 9, scope: !187)
!256 = !DILocation(line: 332, column: 9, scope: !187)
!257 = !DILocation(line: 336, column: 9, scope: !187)
!258 = !DILocation(line: 339, column: 31, scope: !187)
!259 = !DILocation(line: 340, column: 5, scope: !187)
!260 = !DILocation(line: 340, scope: !187)
!261 = !DILocation(line: 341, column: 9, scope: !187)
!262 = !DILocation(line: 343, column: 5, scope: !187)
!263 = !DILocation(line: 343, scope: !187)
!264 = !DILocation(line: 345, column: 9, scope: !187)
!265 = !DILocation(line: 345, scope: !187)
!266 = !DILocation(line: 346, column: 9, scope: !187)
!267 = !DILocation(line: 346, scope: !187)
!268 = !DILocation(line: 348, column: 14, scope: !187)
!269 = !DILocation(line: 347, column: 24, scope: !187)
!270 = distinct !DISubprogram(name: "__pfm_u64_max", linkageName: "__pfm_u64_max", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!271 = !DILocation(line: 359, column: 5, scope: !270)
!272 = distinct !DISubprogram(name: "__pfm_marshal_arg", linkageName: "__pfm_marshal_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = !DILocation(line: 366, column: 5, scope: !272)
!274 = distinct !DISubprogram(name: "__pfm_worker_config", linkageName: "__pfm_worker_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276}
!276 = !DILocalVariable(name: "restart", scope: !274, file: !1, line: 377, type: !7)
!277 = !DILocation(line: 377, column: 5, scope: !274)
!278 = !DILocation(line: 377, scope: !274)
!279 = !DILocation(line: 378, column: 40, scope: !274)
!280 = !DILocation(line: 379, column: 5, scope: !274)
!281 = distinct !DISubprogram(name: "__pfm_get_or_init", linkageName: "__pfm_get_or_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285, !286, !287}
!283 = !DILocalVariable(name: "found", scope: !281, file: !1, line: 397, type: !7)
!284 = !DILocalVariable(name: "free_idx", scope: !281, file: !1, line: 401, type: !7)
!285 = !DILocalVariable(name: "si", scope: !281, file: !1, line: 402, type: !7)
!286 = !DILocalVariable(name: "cfg", scope: !281, file: !1, line: 417, type: !7)
!287 = !DILocalVariable(name: "ok", scope: !281, file: !1, line: 421, type: !7)
!288 = !DILocation(line: 397, column: 5, scope: !281)
!289 = !DILocation(line: 397, scope: !281)
!290 = !DILocation(line: 398, column: 34, scope: !281)
!291 = !DILocation(line: 401, column: 5, scope: !281)
!292 = !DILocation(line: 401, scope: !281)
!293 = !DILocation(line: 402, column: 5, scope: !281)
!294 = !DILocation(line: 402, scope: !281)
!295 = !DILocation(line: 403, column: 5, scope: !281)
!296 = !DILocation(line: 408, column: 16, scope: !281)
!297 = !DILocation(line: 405, column: 22, scope: !281)
!298 = !DILocation(line: 406, column: 16, scope: !281)
!299 = !DILocation(line: 411, column: 38, scope: !281)
!300 = !DILocation(line: 414, column: 21, scope: !281)
!301 = !DILocation(line: 415, column: 16, scope: !281)
!302 = !DILocation(line: 417, column: 5, scope: !281)
!303 = !DILocation(line: 417, scope: !281)
!304 = !DILocation(line: 419, column: 19, scope: !281)
!305 = !DILocation(line: 421, column: 5, scope: !281)
!306 = !DILocation(line: 421, scope: !281)
!307 = !DILocation(line: 424, column: 25, scope: !281)
!308 = !DILocation(line: 425, column: 20, scope: !281)
!309 = !DILocation(line: 426, column: 9, scope: !281)
!310 = !DILocation(line: 428, column: 5, scope: !281)
!311 = distinct !DISubprogram(name: "process_ffi_module_dispatch_scalar", linkageName: "process_ffi_module_dispatch_scalar", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !312)
!312 = !{!313, !314, !315, !316, !317, !318, !319, !320}
!313 = !DILocalVariable(name: "args", scope: !311, file: !1, line: 454, type: !7)
!314 = !DILocalVariable(name: "i", scope: !311, file: !1, line: 455, type: !7)
!315 = !DILocalVariable(name: "off", scope: !311, file: !1, line: 457, type: !7)
!316 = !DILocalVariable(name: "tag", scope: !311, file: !1, line: 458, type: !7)
!317 = !DILocalVariable(name: "val", scope: !311, file: !1, line: 459, type: !7)
!318 = !DILocalVariable(name: "slot", scope: !311, file: !1, line: 464, type: !7)
!319 = !DILocalVariable(name: "wid", scope: !311, file: !1, line: 473, type: !7)
!320 = !DILocalVariable(name: "r", scope: !311, file: !1, line: 483, type: !7)
!321 = !DILocation(line: 454, column: 5, scope: !311)
!322 = !DILocation(line: 454, scope: !311)
!323 = !DILocation(line: 455, column: 5, scope: !311)
!324 = !DILocation(line: 455, scope: !311)
!325 = !DILocation(line: 456, column: 5, scope: !311)
!326 = !DILocation(line: 457, column: 9, scope: !311)
!327 = !DILocation(line: 457, scope: !311)
!328 = !DILocation(line: 458, column: 9, scope: !311)
!329 = !DILocation(line: 458, scope: !311)
!330 = !DILocation(line: 459, column: 9, scope: !311)
!331 = !DILocation(line: 459, scope: !311)
!332 = !DILocation(line: 461, column: 11, scope: !311)
!333 = !DILocation(line: 464, column: 5, scope: !311)
!334 = !DILocation(line: 464, scope: !311)
!335 = !DILocation(line: 467, column: 9, scope: !311)
!336 = !DILocation(line: 471, column: 9, scope: !311)
!337 = !DILocation(line: 473, column: 5, scope: !311)
!338 = !DILocation(line: 473, scope: !311)
!339 = !DILocation(line: 475, column: 9, scope: !311)
!340 = !DILocation(line: 483, column: 5, scope: !311)
!341 = !DILocation(line: 483, scope: !311)
!342 = !DILocation(line: 492, column: 28, scope: !311)
!343 = !DILocation(line: 496, column: 5, scope: !311)
!344 = distinct !DISubprogram(name: "__pfm_pool_len", linkageName: "__pfm_pool_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !345)
!345 = !{!346, !347}
!346 = !DILocalVariable(name: "count", scope: !344, file: !1, line: 503, type: !7)
!347 = !DILocalVariable(name: "i", scope: !344, file: !1, line: 504, type: !7)
!348 = !DILocation(line: 503, column: 5, scope: !344)
!349 = !DILocation(line: 503, scope: !344)
!350 = !DILocation(line: 504, column: 5, scope: !344)
!351 = !DILocation(line: 504, scope: !344)
!352 = !DILocation(line: 505, column: 5, scope: !344)
!353 = !DILocation(line: 509, column: 5, scope: !344)
!354 = !DILocation(line: 506, column: 44, scope: !344)
!355 = !DILocation(line: 507, column: 11, scope: !344)
!356 = distinct !DISubprogram(name: "__pfm_pool_has_mid", linkageName: "__pfm_pool_has_mid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !357)
!357 = !{!358}
!358 = !DILocalVariable(name: "idx", scope: !356, file: !1, line: 514, type: !7)
!359 = !DILocation(line: 514, column: 5, scope: !356)
!360 = !DILocation(line: 514, scope: !356)
!361 = !DILocation(line: 515, column: 32, scope: !356)
!362 = !DILocation(line: 516, column: 5, scope: !356)

; ModuleID = 'bootstrap/stage2/src/runtime/security/isolated_dispatch.vl'
source_filename = "bootstrap/stage2/src/runtime/security/isolated_dispatch.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ISO_ERR_NO_WORKER = constant i64 7
@ISO_ERR_BAD_MODULE_ID = constant i64 12
@ISO_ERR_REGISTER_RACE = constant i64 13
@__ISO_INITED = global i64 0
@__ISO_CFG_POOL = global i64 0
@__ISO_CFG_RESTART = global i64 0
@__ISO_CFG_TIMEOUT_MS = global i64 0
@__ISO_CFG_MAX_MEM = global i64 0
@__ISO_NEXT_WID = global i64 0
@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>

declare void @__vela_volatile_store(i64, i64)

declare i64 @__vela_volatile_load(i64)

define internal void @__iso_ensure_init() !dbg !2 {
entry:
  %__ISO_INITED = load i64, ptr @__ISO_INITED, align 8
  %ne = icmp ne i64 %__ISO_INITED, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret void, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  store i64 1, ptr @__ISO_INITED, align 8, !dbg !6
  %call = call i64 @List.new(), !dbg !7
  store i64 %call, ptr @__ISO_CFG_POOL, align 8, !dbg !7
  %call1 = call i64 @List.new(), !dbg !8
  store i64 %call1, ptr @__ISO_CFG_RESTART, align 8, !dbg !8
  %call2 = call i64 @List.new(), !dbg !9
  store i64 %call2, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !9
  %call3 = call i64 @List.new(), !dbg !10
  store i64 %call3, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !10
  %call4 = call i64 @List.new(), !dbg !11
  store i64 %call4, ptr @__ISO_NEXT_WID, align 8, !dbg !11
  ret void, !dbg !11
}

declare i64 @List.new()

define void @__vela_isolated_register_module(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !12 {
entry:
  %mid = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %mid, align 8, !dbg !11
  %pool = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %pool, align 8, !dbg !11
  %restart = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %restart, align 8, !dbg !11
  %timeout_ms = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %timeout_ms, align 8, !dbg !11
  %max_mem = alloca i64, align 8, !dbg !11
  store i64 %4, ptr %max_mem, align 8, !dbg !11
  call void @__iso_ensure_init(), !dbg !11
  %clen = alloca i64, align 8, !dbg !16
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !16
  %call = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !16
  store i64 %call, ptr %clen, align 8, !dbg !16
    #dbg_declare(ptr %clen, !14, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %while.body, %entry
  %clen1 = load i64, ptr %clen, align 8, !dbg !18
  %mid2 = load i64, ptr %mid, align 8, !dbg !18
  %lt = icmp slt i64 %clen1, %mid2, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %__ISO_CFG_POOL3 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !18
  %call4 = call i64 @List.push(i64 %__ISO_CFG_POOL3, i64 0), !dbg !18
  %__ISO_CFG_RESTART = load i64, ptr @__ISO_CFG_RESTART, align 8, !dbg !18
  %call5 = call i64 @List.push(i64 %__ISO_CFG_RESTART, i64 0), !dbg !18
  %__ISO_CFG_TIMEOUT_MS = load i64, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !18
  %call6 = call i64 @List.push(i64 %__ISO_CFG_TIMEOUT_MS, i64 0), !dbg !18
  %__ISO_CFG_MAX_MEM = load i64, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !18
  %call7 = call i64 @List.push(i64 %__ISO_CFG_MAX_MEM, i64 0), !dbg !18
  %__ISO_NEXT_WID = load i64, ptr @__ISO_NEXT_WID, align 8, !dbg !18
  %call8 = call i64 @List.push(i64 %__ISO_NEXT_WID, i64 0), !dbg !18
  %clen9 = load i64, ptr %clen, align 8, !dbg !19
  %add = add i64 %clen9, 1, !dbg !19
  store i64 %add, ptr %clen, align 8, !dbg !19
  br label %while.cond, !dbg !19

while.end:                                        ; preds = %while.cond
  %mid10 = load i64, ptr %mid, align 8, !dbg !19
  %__ISO_CFG_POOL11 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !19
  %call12 = call i64 @List.len(i64 %__ISO_CFG_POOL11), !dbg !19
  %lt13 = icmp slt i64 %mid10, %call12, !dbg !19
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !19
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !19
  br i1 %cond15, label %then, label %else, !dbg !19

then:                                             ; preds = %while.end
  %__ISO_CFG_POOL16 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !19
  %mid17 = load i64, ptr %mid, align 8, !dbg !19
  %idx = call i64 @List.__index(i64 %__ISO_CFG_POOL16, i64 %mid17), !dbg !19
  %ne = icmp ne i64 %idx, 0, !dbg !19
  %ne.i64 = zext i1 %ne to i64, !dbg !19
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !19
  br i1 %cond18, label %then19, label %else20, !dbg !19

else:                                             ; preds = %while.end
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %__ISO_CFG_POOL22 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !20
  %pool23 = load i64, ptr %pool, align 8, !dbg !20
  %call24 = call i64 @List.push(i64 %__ISO_CFG_POOL22, i64 %pool23), !dbg !20
  %__ISO_CFG_RESTART25 = load i64, ptr @__ISO_CFG_RESTART, align 8, !dbg !20
  %restart26 = load i64, ptr %restart, align 8, !dbg !20
  %call27 = call i64 @List.push(i64 %__ISO_CFG_RESTART25, i64 %restart26), !dbg !20
  %__ISO_CFG_TIMEOUT_MS28 = load i64, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !20
  %timeout_ms29 = load i64, ptr %timeout_ms, align 8, !dbg !20
  %call30 = call i64 @List.push(i64 %__ISO_CFG_TIMEOUT_MS28, i64 %timeout_ms29), !dbg !20
  %__ISO_CFG_MAX_MEM31 = load i64, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !20
  %max_mem32 = load i64, ptr %max_mem, align 8, !dbg !20
  %call33 = call i64 @List.push(i64 %__ISO_CFG_MAX_MEM31, i64 %max_mem32), !dbg !20
  %__ISO_NEXT_WID34 = load i64, ptr @__ISO_NEXT_WID, align 8, !dbg !20
  %call35 = call i64 @List.push(i64 %__ISO_NEXT_WID34, i64 0), !dbg !20
  ret void, !dbg !20

then19:                                           ; preds = %then
  ret void, !dbg !21

else20:                                           ; preds = %then
  br label %merge21, !dbg !21

merge21:                                          ; preds = %else20
  ret void, !dbg !20
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define i64 @__vela_isolated_pool_size(i64 %0) !dbg !22 {
entry:
  %mid = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %mid, align 8, !dbg !20
  call void @__iso_ensure_init(), !dbg !20
  %mid1 = load i64, ptr %mid, align 8, !dbg !20
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !20
  %call = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !20
  %ge = icmp sge i64 %mid1, %call, !dbg !20
  %ge.i64 = zext i1 %ge to i64, !dbg !20
  %cond = trunc i64 %ge.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 0, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %__ISO_CFG_POOL2 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !24
  %mid3 = load i64, ptr %mid, align 8, !dbg !24
  %idx = call i64 @List.__index(i64 %__ISO_CFG_POOL2, i64 %mid3), !dbg !24
  ret i64 %idx, !dbg !24
}

define i64 @__vela_isolated_module_count() !dbg !25 {
entry:
  call void @__iso_ensure_init(), !dbg !24
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !26
  %call = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !26
  ret i64 %call, !dbg !26
}

define void @__vela_iso_pack_arg(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !27 {
entry:
  %args_addr = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %args_addr, align 8, !dbg !26
  %i = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %i, align 8, !dbg !26
  %tag = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %tag, align 8, !dbg !26
  %val = alloca i64, align 8, !dbg !26
  store i64 %3, ptr %val, align 8, !dbg !26
  %i1 = load i64, ptr %i, align 8, !dbg !30
  %mul = mul i64 %i1, 16, !dbg !30
  %off = alloca i64, align 8, !dbg !30
  store i64 %mul, ptr %off, align 8, !dbg !30
    #dbg_declare(ptr %off, !29, !DIExpression(), !31)
  %args_addr2 = load i64, ptr %args_addr, align 8, !dbg !30
  %add = add i64 %args_addr2, %mul, !dbg !30
  %tag3 = load i64, ptr %tag, align 8, !dbg !30
  call void @__iso_store_one(i64 %add, i64 %tag3), !dbg !30
  %args_addr4 = load i64, ptr %args_addr, align 8, !dbg !30
  %add5 = add i64 %args_addr4, %mul, !dbg !30
  %add6 = add i64 %add5, 8, !dbg !30
  %val7 = load i64, ptr %val, align 8, !dbg !30
  call void @__iso_store_one(i64 %add6, i64 %val7), !dbg !30
  ret void, !dbg !30
}

define internal void @__iso_store_one(i64 %0, i64 %1) !dbg !32 {
entry:
  %addr = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %addr, align 8, !dbg !30
  %val = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %val, align 8, !dbg !30
  %addr1 = load i64, ptr %addr, align 8, !dbg !30
  %val2 = load i64, ptr %val, align 8, !dbg !30
  %vstore.ptr = inttoptr i64 %addr1 to ptr, !dbg !30
  store volatile i64 %val2, ptr %vstore.ptr, align 8, !dbg !30
  ret void, !dbg !30
}

define i64 @__vela_iso_load_out(i64 %0) !dbg !33 {
entry:
  %out_addr = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %out_addr, align 8, !dbg !30
  %out_addr1 = load i64, ptr %out_addr, align 8, !dbg !30
  %eq = icmp eq i64 %out_addr1, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %out_addr2 = load i64, ptr %out_addr, align 8, !dbg !35
  %vload.ptr = inttoptr i64 %out_addr2 to ptr, !dbg !35
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !35
  ret i64 %vload, !dbg !35
}

define i64 @__vela_isolated_dispatch_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !36 {
entry:
  %module_id = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %module_id, align 8, !dbg !35
  %fn_id = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %fn_id, align 8, !dbg !35
  %n_args = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %n_args, align 8, !dbg !35
  %args_packed_addr = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %args_packed_addr, align 8, !dbg !35
  %out_value_addr = alloca i64, align 8, !dbg !35
  store i64 %4, ptr %out_value_addr, align 8, !dbg !35
  call void @__iso_ensure_init(), !dbg !35
  %out_value_addr1 = load i64, ptr %out_value_addr, align 8, !dbg !35
  %ne = icmp ne i64 %out_value_addr1, 0, !dbg !35
  %ne.i64 = zext i1 %ne to i64, !dbg !35
  %cond = trunc i64 %ne.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %out_value_addr2 = load i64, ptr %out_value_addr, align 8, !dbg !35
  call void @__iso_store_one(i64 %out_value_addr2, i64 0), !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !35
  %module_id3 = load i64, ptr %module_id, align 8, !dbg !35
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !35
  %call = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !35
  %ge = icmp sge i64 %module_id3, %call, !dbg !35
  %ge.i64 = zext i1 %ge to i64, !dbg !35
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !35
  br i1 %cond4, label %then5, label %else6, !dbg !35

then5:                                            ; preds = %merge
  ret i64 -12, !dbg !37

else6:                                            ; preds = %merge
  br label %merge7, !dbg !37

merge7:                                           ; preds = %else6
  %__ISO_CFG_POOL8 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !37
  %module_id9 = load i64, ptr %module_id, align 8, !dbg !37
  %idx = call i64 @List.__index(i64 %__ISO_CFG_POOL8, i64 %module_id9), !dbg !37
  %eq = icmp eq i64 %idx, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond10, label %then11, label %else12, !dbg !37

then11:                                           ; preds = %merge7
  ret i64 -12, !dbg !38

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !38

merge13:                                          ; preds = %else12
  %module_id14 = load i64, ptr %module_id, align 8, !dbg !39
  %__ISO_CFG_POOL15 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !39
  %module_id16 = load i64, ptr %module_id, align 8, !dbg !39
  %idx17 = call i64 @List.__index(i64 %__ISO_CFG_POOL15, i64 %module_id16), !dbg !39
  %__ISO_CFG_TIMEOUT_MS = load i64, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !39
  %module_id18 = load i64, ptr %module_id, align 8, !dbg !39
  %idx19 = call i64 @List.__index(i64 %__ISO_CFG_TIMEOUT_MS, i64 %module_id18), !dbg !39
  %div = sdiv i64 %idx19, 1000, !dbg !39
  %__ISO_CFG_RESTART = load i64, ptr @__ISO_CFG_RESTART, align 8, !dbg !39
  %module_id20 = load i64, ptr %module_id, align 8, !dbg !39
  %idx21 = call i64 @List.__index(i64 %__ISO_CFG_RESTART, i64 %module_id20), !dbg !39
  %__ISO_CFG_MAX_MEM = load i64, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !39
  %module_id22 = load i64, ptr %module_id, align 8, !dbg !39
  %idx23 = call i64 @List.__index(i64 %__ISO_CFG_MAX_MEM, i64 %module_id22), !dbg !39
  %fn_id24 = load i64, ptr %fn_id, align 8, !dbg !39
  %n_args25 = load i64, ptr %n_args, align 8, !dbg !39
  %args_packed_addr26 = load i64, ptr %args_packed_addr, align 8, !dbg !39
  %out_value_addr27 = load i64, ptr %out_value_addr, align 8, !dbg !39
  %call28 = call i64 @process_ffi_module_dispatch_scalar(i64 %module_id14, i64 %idx17, i64 65536, i64 %div, i64 %idx21, i64 %idx23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %fn_id24, i64 %n_args25, i64 %args_packed_addr26, i64 %out_value_addr27), !dbg !39
  ret i64 %call28, !dbg !39
}

declare i64 @process_ffi_module_dispatch_scalar(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

define i32 @__vela_isolated_worker_dispatch(i32 %0, i64 %1, i64 %2) !dbg !40 {
entry:
  %argc = alloca i64, align 8, !dbg !39
  %p.nat = sext i32 %0 to i64, !dbg !39
  store i64 %p.nat, ptr %argc, align 8, !dbg !39
  %argv = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %argv, align 8, !dbg !39
  %out_rc = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %out_rc, align 8, !dbg !39
  %argc1 = load i64, ptr %argc, align 8, !dbg !39
  %lt = icmp slt i64 %argc1, 3, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i32 0, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %argv2 = load i64, ptr %argv, align 8, !dbg !44
  %call = call i32 @__vela_isolated_argv_is_worker_mode(i64 %argv2), !dbg !44
  %p.nat3 = sext i32 %call to i64, !dbg !44
  %eq = icmp eq i64 %p.nat3, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond4, label %then5, label %else6, !dbg !44

then5:                                            ; preds = %merge
  ret i32 0, !dbg !45

else6:                                            ; preds = %merge
  br label %merge7, !dbg !45

merge7:                                           ; preds = %else6
  %argv8 = load i64, ptr %argv, align 8, !dbg !46
  %call9 = call i64 @__vela_isolated_argv_get_mid(i64 %argv8), !dbg !46
  %mid = alloca i64, align 8, !dbg !46
  store i64 %call9, ptr %mid, align 8, !dbg !46
    #dbg_declare(ptr %mid, !42, !DIExpression(), !47)
  %call10 = call i64 @__vela_isolated_worker_main_for_mid(i64 %call9), !dbg !48
  %rc = alloca i64, align 8, !dbg !48
  store i64 %call10, ptr %rc, align 8, !dbg !48
    #dbg_declare(ptr %rc, !43, !DIExpression(), !49)
  call void @__vela_eventfd_signal_fd(i32 5, i64 1), !dbg !48
  %out_rc11 = load i64, ptr %out_rc, align 8, !dbg !48
  call void @__iso_store_one(i64 %out_rc11, i64 0), !dbg !48
  call void @__vela_proc_exit(i32 0), !dbg !48
  ret i32 1, !dbg !50
}

declare i32 @__vela_isolated_argv_is_worker_mode(i64)

declare i64 @__vela_isolated_argv_get_mid(i64)

declare i64 @__vela_isolated_worker_main_for_mid(i64)

declare void @__vela_eventfd_signal_fd(i32, i64)

declare void @__vela_proc_exit(i32)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/isolated_dispatch.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__iso_ensure_init", linkageName: "__iso_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 61, column: 28, scope: !2)
!6 = !DILocation(line: 62, column: 18, scope: !2)
!7 = !DILocation(line: 63, column: 20, scope: !2)
!8 = !DILocation(line: 64, column: 23, scope: !2)
!9 = !DILocation(line: 65, column: 26, scope: !2)
!10 = !DILocation(line: 66, column: 23, scope: !2)
!11 = !DILocation(line: 67, column: 20, scope: !2)
!12 = distinct !DISubprogram(name: "__vela_isolated_register_module", linkageName: "__vela_isolated_register_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "clen", scope: !12, file: !1, line: 80, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 80, column: 5, scope: !12)
!17 = !DILocation(line: 80, scope: !12)
!18 = !DILocation(line: 81, column: 5, scope: !12)
!19 = !DILocation(line: 87, column: 14, scope: !12)
!20 = !DILocation(line: 98, column: 9, scope: !12)
!21 = !DILocation(line: 92, column: 13, scope: !12)
!22 = distinct !DISubprogram(name: "__vela_isolated_pool_size", linkageName: "__vela_isolated_pool_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 110, column: 38, scope: !22)
!24 = !DILocation(line: 111, column: 5, scope: !22)
!25 = distinct !DISubprogram(name: "__vela_isolated_module_count", linkageName: "__vela_isolated_module_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 116, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "__vela_iso_pack_arg", linkageName: "__vela_iso_pack_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "off", scope: !27, file: !1, line: 126, type: !15)
!30 = !DILocation(line: 126, column: 5, scope: !27)
!31 = !DILocation(line: 126, scope: !27)
!32 = distinct !DISubprogram(name: "__iso_store_one", linkageName: "__iso_store_one", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "__vela_iso_load_out", linkageName: "__vela_iso_load_out", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 139, column: 24, scope: !33)
!35 = !DILocation(line: 140, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "__vela_isolated_dispatch_call", linkageName: "__vela_isolated_dispatch_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 163, column: 9, scope: !36)
!38 = !DILocation(line: 166, column: 9, scope: !36)
!39 = !DILocation(line: 169, column: 5, scope: !36)
!40 = distinct !DISubprogram(name: "__vela_isolated_worker_dispatch", linkageName: "__vela_isolated_worker_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "mid", scope: !40, file: !1, line: 196, type: !15)
!43 = !DILocalVariable(name: "rc", scope: !40, file: !1, line: 197, type: !15)
!44 = !DILocation(line: 194, column: 19, scope: !40)
!45 = !DILocation(line: 195, column: 57, scope: !40)
!46 = !DILocation(line: 196, column: 5, scope: !40)
!47 = !DILocation(line: 196, scope: !40)
!48 = !DILocation(line: 197, column: 5, scope: !40)
!49 = !DILocation(line: 197, scope: !40)
!50 = !DILocation(line: 202, column: 5, scope: !40)

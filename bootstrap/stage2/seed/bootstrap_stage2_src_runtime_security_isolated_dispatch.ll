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

declare i64 @__vela_volatile_store(i64, i64)

declare i64 @__vela_volatile_load(i64)

define internal i64 @__iso_ensure_init() !dbg !2 {
entry:
  %__ISO_INITED = load i64, ptr @__ISO_INITED, align 8, !tbaa !5
  %ne = icmp ne i64 %__ISO_INITED, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  store i64 1, ptr @__ISO_INITED, align 8, !dbg !10, !tbaa !5
  %call = call i64 @List.new(), !dbg !11
  store i64 %call, ptr @__ISO_CFG_POOL, align 8, !dbg !11, !tbaa !5
  %call1 = call i64 @List.new(), !dbg !12
  store i64 %call1, ptr @__ISO_CFG_RESTART, align 8, !dbg !12, !tbaa !5
  %call2 = call i64 @List.new(), !dbg !13
  store i64 %call2, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !13, !tbaa !5
  %call3 = call i64 @List.new(), !dbg !14
  store i64 %call3, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !14, !tbaa !5
  %call4 = call i64 @List.new(), !dbg !15
  store i64 %call4, ptr @__ISO_NEXT_WID, align 8, !dbg !15, !tbaa !5
  ret i64 %call4, !dbg !15
}

declare i64 @List.new()

define i64 @__vela_isolated_register_module(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !16 {
entry:
  %mid = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %mid, align 8, !dbg !15
  %pool = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %pool, align 8, !dbg !15
  %restart = alloca i64, align 8, !dbg !15
  store i64 %2, ptr %restart, align 8, !dbg !15
  %timeout_ms = alloca i64, align 8, !dbg !15
  store i64 %3, ptr %timeout_ms, align 8, !dbg !15
  %max_mem = alloca i64, align 8, !dbg !15
  store i64 %4, ptr %max_mem, align 8, !dbg !15
  %call = call i64 @__iso_ensure_init(), !dbg !15
  %clen = alloca i64, align 8, !dbg !20
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !20, !tbaa !5
  %call1 = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !20
  store i64 %call1, ptr %clen, align 8, !dbg !20, !tbaa !5
    #dbg_declare(ptr %clen, !18, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %while.body, %entry
  %clen2 = load i64, ptr %clen, align 8, !dbg !22, !tbaa !5
  %mid3 = load i64, ptr %mid, align 8, !dbg !22, !tbaa !5
  %lt = icmp slt i64 %clen2, %mid3, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %__ISO_CFG_POOL4 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !22, !tbaa !5
  %call5 = call i64 @List.push(i64 %__ISO_CFG_POOL4, i64 0), !dbg !22
  %__ISO_CFG_RESTART = load i64, ptr @__ISO_CFG_RESTART, align 8, !dbg !22, !tbaa !5
  %call6 = call i64 @List.push(i64 %__ISO_CFG_RESTART, i64 0), !dbg !22
  %__ISO_CFG_TIMEOUT_MS = load i64, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !22, !tbaa !5
  %call7 = call i64 @List.push(i64 %__ISO_CFG_TIMEOUT_MS, i64 0), !dbg !22
  %__ISO_CFG_MAX_MEM = load i64, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !22, !tbaa !5
  %call8 = call i64 @List.push(i64 %__ISO_CFG_MAX_MEM, i64 0), !dbg !22
  %__ISO_NEXT_WID = load i64, ptr @__ISO_NEXT_WID, align 8, !dbg !22, !tbaa !5
  %call9 = call i64 @List.push(i64 %__ISO_NEXT_WID, i64 0), !dbg !22
  %clen10 = load i64, ptr %clen, align 8, !dbg !23, !tbaa !5
  %add = add i64 %clen10, 1, !dbg !23
  store i64 %add, ptr %clen, align 8, !dbg !23, !tbaa !5
  br label %while.cond, !dbg !23

while.end:                                        ; preds = %while.cond
  %mid11 = load i64, ptr %mid, align 8, !dbg !23, !tbaa !5
  %__ISO_CFG_POOL12 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !23, !tbaa !5
  %call13 = call i64 @List.len(i64 %__ISO_CFG_POOL12), !dbg !23
  %lt14 = icmp slt i64 %mid11, %call13, !dbg !23
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !23
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !23
  br i1 %cond16, label %then, label %else, !dbg !23

then:                                             ; preds = %while.end
  %__ISO_CFG_POOL17 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !23, !tbaa !5
  %mid18 = load i64, ptr %mid, align 8, !dbg !23, !tbaa !5
  %idx = call i64 @List.__index(i64 %__ISO_CFG_POOL17, i64 %mid18), !dbg !23
  %ne = icmp ne i64 %idx, 0, !dbg !23
  %ne.i64 = zext i1 %ne to i64, !dbg !23
  %cond19 = trunc i64 %ne.i64 to i1, !dbg !23
  br i1 %cond19, label %then20, label %else21, !dbg !23

else:                                             ; preds = %while.end
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %__ISO_CFG_POOL23 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !24, !tbaa !5
  %pool24 = load i64, ptr %pool, align 8, !dbg !24, !tbaa !5
  %call25 = call i64 @List.push(i64 %__ISO_CFG_POOL23, i64 %pool24), !dbg !24
  %__ISO_CFG_RESTART26 = load i64, ptr @__ISO_CFG_RESTART, align 8, !dbg !24, !tbaa !5
  %restart27 = load i64, ptr %restart, align 8, !dbg !24, !tbaa !5
  %call28 = call i64 @List.push(i64 %__ISO_CFG_RESTART26, i64 %restart27), !dbg !24
  %__ISO_CFG_TIMEOUT_MS29 = load i64, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !24, !tbaa !5
  %timeout_ms30 = load i64, ptr %timeout_ms, align 8, !dbg !24, !tbaa !5
  %call31 = call i64 @List.push(i64 %__ISO_CFG_TIMEOUT_MS29, i64 %timeout_ms30), !dbg !24
  %__ISO_CFG_MAX_MEM32 = load i64, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !24, !tbaa !5
  %max_mem33 = load i64, ptr %max_mem, align 8, !dbg !24, !tbaa !5
  %call34 = call i64 @List.push(i64 %__ISO_CFG_MAX_MEM32, i64 %max_mem33), !dbg !24
  %__ISO_NEXT_WID35 = load i64, ptr @__ISO_NEXT_WID, align 8, !dbg !24, !tbaa !5
  %call36 = call i64 @List.push(i64 %__ISO_NEXT_WID35, i64 0), !dbg !24
  ret i64 %call36, !dbg !24

then20:                                           ; preds = %then
  ret i64 0, !dbg !25

else21:                                           ; preds = %then
  br label %merge22, !dbg !25

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !24
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define i64 @__vela_isolated_pool_size(i64 %0) !dbg !26 {
entry:
  %mid = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %mid, align 8, !dbg !24
  %call = call i64 @__iso_ensure_init(), !dbg !24
  %mid1 = load i64, ptr %mid, align 8, !dbg !24, !tbaa !5
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !24, !tbaa !5
  %call2 = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !24
  %ge = icmp sge i64 %mid1, %call2, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 0, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %__ISO_CFG_POOL3 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !28, !tbaa !5
  %mid4 = load i64, ptr %mid, align 8, !dbg !28, !tbaa !5
  %idx = call i64 @List.__index(i64 %__ISO_CFG_POOL3, i64 %mid4), !dbg !28
  ret i64 %idx, !dbg !28
}

define i64 @__vela_isolated_module_count() !dbg !29 {
entry:
  %call = call i64 @__iso_ensure_init(), !dbg !28
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !30, !tbaa !5
  %call1 = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !30
  ret i64 %call1, !dbg !30
}

define i64 @__vela_iso_pack_arg(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !31 {
entry:
  %args_addr = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %args_addr, align 8, !dbg !30
  %i = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %i, align 8, !dbg !30
  %tag = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %tag, align 8, !dbg !30
  %val = alloca i64, align 8, !dbg !30
  store i64 %3, ptr %val, align 8, !dbg !30
  %i1 = load i64, ptr %i, align 8, !dbg !34, !tbaa !5
  %mul = mul i64 %i1, 16, !dbg !34
  %off = alloca i64, align 8, !dbg !34
  store i64 %mul, ptr %off, align 8, !dbg !34
    #dbg_declare(ptr %off, !33, !DIExpression(), !35)
  %args_addr2 = load i64, ptr %args_addr, align 8, !dbg !34, !tbaa !5
  %add = add i64 %args_addr2, %mul, !dbg !34
  %tag3 = load i64, ptr %tag, align 8, !dbg !34, !tbaa !5
  %call = call i64 @__iso_store_one(i64 %add, i64 %tag3), !dbg !34
  %args_addr4 = load i64, ptr %args_addr, align 8, !dbg !34, !tbaa !5
  %add5 = add i64 %args_addr4, %mul, !dbg !34
  %add6 = add i64 %add5, 8, !dbg !34
  %val7 = load i64, ptr %val, align 8, !dbg !34, !tbaa !5
  %call8 = call i64 @__iso_store_one(i64 %add6, i64 %val7), !dbg !34
  ret i64 %call8, !dbg !34
}

define internal i64 @__iso_store_one(i64 %0, i64 %1) !dbg !36 {
entry:
  %addr = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %addr, align 8, !dbg !34
  %val = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %val, align 8, !dbg !34
  %addr1 = load i64, ptr %addr, align 8, !dbg !34, !tbaa !5
  %val2 = load i64, ptr %val, align 8, !dbg !34, !tbaa !5
  %vstore.ptr = inttoptr i64 %addr1 to ptr, !dbg !34
  store volatile i64 %val2, ptr %vstore.ptr, align 8, !dbg !34
  ret i64 0, !dbg !34
}

define i64 @__vela_iso_load_out(i64 %0) !dbg !37 {
entry:
  %out_addr = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %out_addr, align 8, !dbg !34
  %out_addr1 = load i64, ptr %out_addr, align 8, !dbg !34, !tbaa !5
  %eq = icmp eq i64 %out_addr1, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 0, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %out_addr2 = load i64, ptr %out_addr, align 8, !dbg !39, !tbaa !5
  %vload.ptr = inttoptr i64 %out_addr2 to ptr, !dbg !39
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !39
  ret i64 %vload, !dbg !39
}

define i64 @__vela_isolated_dispatch_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !40 {
entry:
  %module_id = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %module_id, align 8, !dbg !39
  %fn_id = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %fn_id, align 8, !dbg !39
  %n_args = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %n_args, align 8, !dbg !39
  %args_packed_addr = alloca i64, align 8, !dbg !39
  store i64 %3, ptr %args_packed_addr, align 8, !dbg !39
  %out_value_addr = alloca i64, align 8, !dbg !39
  store i64 %4, ptr %out_value_addr, align 8, !dbg !39
  %call = call i64 @__iso_ensure_init(), !dbg !39
  %out_value_addr1 = load i64, ptr %out_value_addr, align 8, !dbg !39, !tbaa !5
  %ne = icmp ne i64 %out_value_addr1, 0, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %cond = trunc i64 %ne.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %out_value_addr2 = load i64, ptr %out_value_addr, align 8, !dbg !39, !tbaa !5
  %call3 = call i64 @__iso_store_one(i64 %out_value_addr2, i64 0), !dbg !39
  br label %merge, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !39
  %module_id4 = load i64, ptr %module_id, align 8, !dbg !39, !tbaa !5
  %__ISO_CFG_POOL = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !39, !tbaa !5
  %call5 = call i64 @List.len(i64 %__ISO_CFG_POOL), !dbg !39
  %ge = icmp sge i64 %module_id4, %call5, !dbg !39
  %ge.i64 = zext i1 %ge to i64, !dbg !39
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !39
  br i1 %cond6, label %then7, label %else8, !dbg !39

then7:                                            ; preds = %merge
  ret i64 -12, !dbg !41

else8:                                            ; preds = %merge
  br label %merge9, !dbg !41

merge9:                                           ; preds = %else8
  %__ISO_CFG_POOL10 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !41, !tbaa !5
  %module_id11 = load i64, ptr %module_id, align 8, !dbg !41, !tbaa !5
  %idx = call i64 @List.__index(i64 %__ISO_CFG_POOL10, i64 %module_id11), !dbg !41
  %eq = icmp eq i64 %idx, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond12, label %then13, label %else14, !dbg !41

then13:                                           ; preds = %merge9
  ret i64 -12, !dbg !42

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !42

merge15:                                          ; preds = %else14
  %module_id16 = load i64, ptr %module_id, align 8, !dbg !43, !tbaa !5
  %__ISO_CFG_POOL17 = load i64, ptr @__ISO_CFG_POOL, align 8, !dbg !43, !tbaa !5
  %module_id18 = load i64, ptr %module_id, align 8, !dbg !43, !tbaa !5
  %idx19 = call i64 @List.__index(i64 %__ISO_CFG_POOL17, i64 %module_id18), !dbg !43
  %__ISO_CFG_TIMEOUT_MS = load i64, ptr @__ISO_CFG_TIMEOUT_MS, align 8, !dbg !43, !tbaa !5
  %module_id20 = load i64, ptr %module_id, align 8, !dbg !43, !tbaa !5
  %idx21 = call i64 @List.__index(i64 %__ISO_CFG_TIMEOUT_MS, i64 %module_id20), !dbg !43
  %div = sdiv i64 %idx21, 1000, !dbg !43
  %__ISO_CFG_RESTART = load i64, ptr @__ISO_CFG_RESTART, align 8, !dbg !43, !tbaa !5
  %module_id22 = load i64, ptr %module_id, align 8, !dbg !43, !tbaa !5
  %idx23 = call i64 @List.__index(i64 %__ISO_CFG_RESTART, i64 %module_id22), !dbg !43
  %__ISO_CFG_MAX_MEM = load i64, ptr @__ISO_CFG_MAX_MEM, align 8, !dbg !43, !tbaa !5
  %module_id24 = load i64, ptr %module_id, align 8, !dbg !43, !tbaa !5
  %idx25 = call i64 @List.__index(i64 %__ISO_CFG_MAX_MEM, i64 %module_id24), !dbg !43
  %fn_id26 = load i64, ptr %fn_id, align 8, !dbg !43, !tbaa !5
  %n_args27 = load i64, ptr %n_args, align 8, !dbg !43, !tbaa !5
  %args_packed_addr28 = load i64, ptr %args_packed_addr, align 8, !dbg !43, !tbaa !5
  %out_value_addr29 = load i64, ptr %out_value_addr, align 8, !dbg !43, !tbaa !5
  %call30 = call i64 @process_ffi_module_dispatch_scalar(i64 %module_id16, i64 %idx19, i64 65536, i64 %div, i64 %idx23, i64 %idx25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %fn_id26, i64 %n_args27, i64 %args_packed_addr28, i64 %out_value_addr29), !dbg !43
  ret i64 %call30, !dbg !43
}

declare i64 @process_ffi_module_dispatch_scalar(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

define i64 @__vela_isolated_worker_dispatch(i64 %0, i64 %1, i64 %2) !dbg !44 {
entry:
  %argc = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %argc, align 8, !dbg !43
  %argv = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %argv, align 8, !dbg !43
  %out_rc = alloca i64, align 8, !dbg !43
  store i64 %2, ptr %out_rc, align 8, !dbg !43
  %argc1 = load i64, ptr %argc, align 8, !dbg !43, !tbaa !5
  %lt = icmp slt i64 %argc1, 3, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 0, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %argv2 = load i64, ptr %argv, align 8, !dbg !48, !tbaa !5
  %call = call i64 @__vela_isolated_argv_is_worker_mode(i64 %argv2), !dbg !48
  %eq = icmp eq i64 %call, 0, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond3, label %then4, label %else5, !dbg !48

then4:                                            ; preds = %merge
  ret i64 0, !dbg !49

else5:                                            ; preds = %merge
  br label %merge6, !dbg !49

merge6:                                           ; preds = %else5
  %argv7 = load i64, ptr %argv, align 8, !dbg !50, !tbaa !5
  %call8 = call i64 @__vela_isolated_argv_get_mid(i64 %argv7), !dbg !50
  %mid = alloca i64, align 8, !dbg !50
  store i64 %call8, ptr %mid, align 8, !dbg !50
    #dbg_declare(ptr %mid, !46, !DIExpression(), !51)
  %call9 = call i64 @__vela_isolated_worker_main_for_mid(i64 %call8), !dbg !52
  %rc = alloca i64, align 8, !dbg !52
  store i64 %call9, ptr %rc, align 8, !dbg !52
    #dbg_declare(ptr %rc, !47, !DIExpression(), !53)
  %call10 = call i64 @__vela_eventfd_signal_fd(i64 5, i64 1), !dbg !52
  %out_rc11 = load i64, ptr %out_rc, align 8, !dbg !52, !tbaa !5
  %call12 = call i64 @__iso_store_one(i64 %out_rc11, i64 0), !dbg !52
  %call13 = call i64 @__vela_proc_exit(i64 0), !dbg !52
  ret i64 1, !dbg !54
}

declare i64 @__vela_isolated_argv_is_worker_mode(i64)

declare i64 @__vela_isolated_argv_get_mid(i64)

declare i64 @__vela_isolated_worker_main_for_mid(i64)

declare i64 @__vela_eventfd_signal_fd(i64, i64)

declare i64 @__vela_proc_exit(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/isolated_dispatch.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__iso_ensure_init", linkageName: "__iso_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 61, column: 28, scope: !2)
!10 = !DILocation(line: 62, column: 18, scope: !2)
!11 = !DILocation(line: 63, column: 20, scope: !2)
!12 = !DILocation(line: 64, column: 23, scope: !2)
!13 = !DILocation(line: 65, column: 26, scope: !2)
!14 = !DILocation(line: 66, column: 23, scope: !2)
!15 = !DILocation(line: 67, column: 20, scope: !2)
!16 = distinct !DISubprogram(name: "__vela_isolated_register_module", linkageName: "__vela_isolated_register_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "clen", scope: !16, file: !1, line: 80, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 80, column: 5, scope: !16)
!21 = !DILocation(line: 80, scope: !16)
!22 = !DILocation(line: 81, column: 5, scope: !16)
!23 = !DILocation(line: 87, column: 14, scope: !16)
!24 = !DILocation(line: 98, column: 9, scope: !16)
!25 = !DILocation(line: 92, column: 13, scope: !16)
!26 = distinct !DISubprogram(name: "__vela_isolated_pool_size", linkageName: "__vela_isolated_pool_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 110, column: 38, scope: !26)
!28 = !DILocation(line: 111, column: 5, scope: !26)
!29 = distinct !DISubprogram(name: "__vela_isolated_module_count", linkageName: "__vela_isolated_module_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 116, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "__vela_iso_pack_arg", linkageName: "__vela_iso_pack_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "off", scope: !31, file: !1, line: 126, type: !19)
!34 = !DILocation(line: 126, column: 5, scope: !31)
!35 = !DILocation(line: 126, scope: !31)
!36 = distinct !DISubprogram(name: "__iso_store_one", linkageName: "__iso_store_one", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = distinct !DISubprogram(name: "__vela_iso_load_out", linkageName: "__vela_iso_load_out", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 139, column: 24, scope: !37)
!39 = !DILocation(line: 140, column: 5, scope: !37)
!40 = distinct !DISubprogram(name: "__vela_isolated_dispatch_call", linkageName: "__vela_isolated_dispatch_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 163, column: 9, scope: !40)
!42 = !DILocation(line: 166, column: 9, scope: !40)
!43 = !DILocation(line: 169, column: 5, scope: !40)
!44 = distinct !DISubprogram(name: "__vela_isolated_worker_dispatch", linkageName: "__vela_isolated_worker_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47}
!46 = !DILocalVariable(name: "mid", scope: !44, file: !1, line: 196, type: !19)
!47 = !DILocalVariable(name: "rc", scope: !44, file: !1, line: 197, type: !19)
!48 = !DILocation(line: 194, column: 19, scope: !44)
!49 = !DILocation(line: 195, column: 57, scope: !44)
!50 = !DILocation(line: 196, column: 5, scope: !44)
!51 = !DILocation(line: 196, scope: !44)
!52 = !DILocation(line: 197, column: 5, scope: !44)
!53 = !DILocation(line: 197, scope: !44)
!54 = !DILocation(line: 202, column: 5, scope: !44)

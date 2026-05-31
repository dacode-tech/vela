; ModuleID = 'bootstrap/stage2/src/tools/mod/build_remote_local.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_remote_local.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [121 x i8] }> <{ i64 120, [121 x i8] c"loopback dispatch: fork/exec unsupported on this platform; recompile on Linux or use --rbe-add-worker with a TCP address\00" }>
@.vstr.2 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"loopback: failed to spawn velac for unit \00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" (pid=\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.5 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela mod build: RBE loopback compiling \00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"loopback: unit \00" }>
@.vstr.7 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c" exited with status \00" }>
@.vstr.8 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela mod build: RBE loopback OK \00" }>
@.vstr.9 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loopback:\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0Aloopback: \00" }>
@.vstr.12 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c" unit(s) not attempted after failure\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @brl_cat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @BrlDispatchResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @BrlDispatchResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @BrlDispatchResult.__field_get_units_built(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  %units_built = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %units_built, !dbg !5
}

define i64 @BrlDispatchResult.__field_set_units_built(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @BrlDispatchResult.__field_get_units_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  %units_failed = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %units_failed, !dbg !5
}

define i64 @BrlDispatchResult.__field_set_units_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @BrlDispatchResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %error_msg, !dbg !5
}

define i64 @BrlDispatchResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @brl_dispatch_ok(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %field, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @brl_dispatch_units_built(i64 %0) !dbg !11 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  %units_built = load i64, ptr %field, align 8, !dbg !5
  ret i64 %units_built, !dbg !5
}

define i64 @brl_dispatch_units_failed(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  %units_failed = load i64, ptr %field, align 8, !dbg !5
  ret i64 %units_failed, !dbg !5
}

define i64 @brl_dispatch_error_msg(i64 %0) !dbg !13 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  %error_msg = load i64, ptr %field, align 8, !dbg !5
  ret i64 %error_msg, !dbg !5
}

define i64 @brl_count_remaining_dispatch_units(i64 %0, i64 %1) !dbg !14 {
entry:
  %plan = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %plan, align 8, !dbg !5
  %start_i = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %start_i, align 8, !dbg !5
  %plan1 = load i64, ptr %plan, align 8, !dbg !20, !tbaa !6
  %call = call i64 @build_plan_unit_count(i64 %plan1), !dbg !20
  %n = alloca i64, align 8, !dbg !20
  store i64 %call, ptr %n, align 8, !dbg !20
    #dbg_declare(ptr %n, !16, !DIExpression(), !21)
  %remaining = alloca i64, align 8, !dbg !22
  store i64 0, ptr %remaining, align 8, !dbg !22, !tbaa !6
    #dbg_declare(ptr %remaining, !18, !DIExpression(), !23)
  %i = alloca i64, align 8, !dbg !24
  %start_i2 = load i64, ptr %start_i, align 8, !dbg !24, !tbaa !6
  store i64 %start_i2, ptr %i, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %i, !19, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !26, !tbaa !6
  %lt = icmp slt i64 %i3, %call, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %plan4 = load i64, ptr %plan, align 8, !dbg !26, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !26, !tbaa !6
  %call6 = call i64 @build_plan_unit_action(i64 %plan4, i64 %i5), !dbg !26
  %call7 = call i64 @build_action_cache_hit(), !dbg !26
  %ne = icmp ne i64 %call6, %call7, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %cond8, label %then, label %else, !dbg !26

while.end:                                        ; preds = %while.cond
  %remaining12 = load i64, ptr %remaining, align 8, !dbg !27, !tbaa !6
  ret i64 %remaining12, !dbg !27

then:                                             ; preds = %while.body
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !28, !tbaa !6
  %add = add i64 %remaining9, 1, !dbg !28
  store i64 %add, ptr %remaining, align 8, !dbg !28, !tbaa !6
  br label %merge, !dbg !28

else:                                             ; preds = %while.body
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !28
  %i10 = load i64, ptr %i, align 8, !dbg !29, !tbaa !6
  %add11 = add i64 %i10, 1, !dbg !29
  store i64 %add11, ptr %i, align 8, !dbg !29, !tbaa !6
  br label %while.cond, !dbg !29
}

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_cache_hit()

define i64 @BrlUnitOutcome.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %ok = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %ok, !dbg !27
}

define i64 @BrlUnitOutcome.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @BrlUnitOutcome.__field_get_platform_unsupported(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %platform_unsupported = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %platform_unsupported, !dbg !27
}

define i64 @BrlUnitOutcome.__field_set_platform_unsupported(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @BrlUnitOutcome.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %error_msg, !dbg !27
}

define i64 @BrlUnitOutcome.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @brl_unit_outcome_ok(i64 %0) !dbg !30 {
entry:
  %o = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %o, align 8, !dbg !27
  %o1 = load i64, ptr %o, align 8, !dbg !31, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %ok = load i64, ptr %field, align 8, !dbg !31
  ret i64 %ok, !dbg !31
}

define i64 @brl_unit_outcome_platform_unsupported(i64 %0) !dbg !32 {
entry:
  %o = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %o, align 8, !dbg !31
  %o1 = load i64, ptr %o, align 8, !dbg !33, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !33
  %platform_unsupported = load i64, ptr %field, align 8, !dbg !33
  ret i64 %platform_unsupported, !dbg !33
}

define i64 @brl_unit_outcome_error_msg(i64 %0) !dbg !34 {
entry:
  %o = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %o, align 8, !dbg !33
  %o1 = load i64, ptr %o, align 8, !dbg !35, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !35
  %error_msg = load i64, ptr %field, align 8, !dbg !35
  ret i64 %error_msg, !dbg !35
}

define i64 @brl_dispatch_one(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !36 {
entry:
  %plan = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %plan, align 8, !dbg !35
  %unit_index = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %unit_index, align 8, !dbg !35
  %velac_path = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %velac_path, align 8, !dbg !35
  %cache_dir = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %cache_dir, align 8, !dbg !35
  %attempt_seq = alloca i64, align 8, !dbg !35
  store i64 %4, ptr %attempt_seq, align 8, !dbg !35
  %verbose = alloca i64, align 8, !dbg !35
  store i64 %5, ptr %verbose, align 8, !dbg !35
  %out = alloca i64, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 0, ptr %field, align 8, !dbg !45
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 0, ptr %field1, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  store i64 %struct.i64, ptr %out, align 8, !dbg !45, !tbaa !6
    #dbg_declare(ptr %out, !38, !DIExpression(), !46)
  %plan3 = load i64, ptr %plan, align 8, !dbg !47, !tbaa !6
  %unit_index4 = load i64, ptr %unit_index, align 8, !dbg !47, !tbaa !6
  %call = call i64 @build_plan_unit_name(i64 %plan3, i64 %unit_index4), !dbg !47
  %unit_name = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %unit_name, align 8, !dbg !47
    #dbg_declare(ptr %unit_name, !39, !DIExpression(), !48)
  %plan5 = load i64, ptr %plan, align 8, !dbg !49, !tbaa !6
  %unit_index6 = load i64, ptr %unit_index, align 8, !dbg !49, !tbaa !6
  %velac_path7 = load i64, ptr %velac_path, align 8, !dbg !49, !tbaa !6
  %cache_dir8 = load i64, ptr %cache_dir, align 8, !dbg !49, !tbaa !6
  %call9 = call i64 @bd_build_unit_argv(i64 %plan5, i64 %unit_index6, i64 %velac_path7, i64 %cache_dir8), !dbg !49
  %argv = alloca i64, align 8, !dbg !49
  store i64 %call9, ptr %argv, align 8, !dbg !49
    #dbg_declare(ptr %argv, !40, !DIExpression(), !50)
  %call10 = call i64 @proc_spawn_local(i64 %call9), !dbg !51
  %pid = alloca i64, align 8, !dbg !51
  store i64 %call10, ptr %pid, align 8, !dbg !51
    #dbg_declare(ptr %pid, !41, !DIExpression(), !52)
  %le = icmp sle i64 %call10, 0, !dbg !51
  %le.i64 = zext i1 %le to i64, !dbg !51
  %cond = trunc i64 %le.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  %attempt_seq11 = load i64, ptr %attempt_seq, align 8, !dbg !51, !tbaa !6
  %eq = icmp eq i64 %attempt_seq11, 1, !dbg !51
  %eq.i64 = zext i1 %eq to i64, !dbg !51
  %and.l = trunc i64 %eq.i64 to i1, !dbg !51
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %verbose44 = load i64, ptr %verbose, align 8, !dbg !53, !tbaa !6
  %cond45 = trunc i64 %verbose44 to i1, !dbg !53
  br i1 %cond45, label %then46, label %else47, !dbg !53

and.rhs:                                          ; preds = %then
  %eq12 = icmp eq i64 %call10, -1, !dbg !51
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !51
  %and.r = trunc i64 %eq.i6413 to i1, !dbg !51
  br label %and.merge, !dbg !51

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i6413, %and.rhs ], !dbg !51
  %cond14 = trunc i64 %and to i1, !dbg !51
  br i1 %cond14, label %then15, label %else16, !dbg !51

then15:                                           ; preds = %and.merge
  %out18 = load i64, ptr %out, align 8, !dbg !54, !tbaa !6
  %s.ptr = inttoptr i64 %out18 to ptr, !dbg !54
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !54
  store i64 1, ptr %field19, align 8, !dbg !54
  %out20 = load i64, ptr %out, align 8, !dbg !55, !tbaa !6
  %s.ptr21 = inttoptr i64 %out20 to ptr, !dbg !55
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [121 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !55
  %out23 = load i64, ptr %out, align 8, !dbg !56, !tbaa !6
  ret i64 %out23, !dbg !56

else16:                                           ; preds = %and.merge
  br label %merge17, !dbg !56

merge17:                                          ; preds = %else16
  %em = alloca i64, align 8, !dbg !57
  %call24 = call i64 @brl_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call), !dbg !57
  store i64 %call24, ptr %em, align 8, !dbg !57, !tbaa !6
    #dbg_declare(ptr %em, !42, !DIExpression(), !58)
  %em25 = load i64, ptr %em, align 8, !dbg !59, !tbaa !6
  %call26 = call i64 @brl_cat(i64 %em25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !59
  store i64 %call26, ptr %em, align 8, !dbg !59, !tbaa !6
  %em27 = load i64, ptr %em, align 8, !dbg !60, !tbaa !6
  %call28 = call i64 @__vela_i64_to_string(i64 %call10), !dbg !60
  %call29 = call i64 @brl_cat(i64 %em27, i64 %call28), !dbg !60
  store i64 %call29, ptr %em, align 8, !dbg !60, !tbaa !6
  %em30 = load i64, ptr %em, align 8, !dbg !61, !tbaa !6
  %call31 = call i64 @brl_cat(i64 %em30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !61
  store i64 %call31, ptr %em, align 8, !dbg !61, !tbaa !6
  %em32 = load i64, ptr %em, align 8, !dbg !62, !tbaa !6
  %out33 = load i64, ptr %out, align 8, !dbg !62, !tbaa !6
  %s.ptr34 = inttoptr i64 %out33 to ptr, !dbg !62
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !62
  store i64 %em32, ptr %field35, align 8, !dbg !62
  %verbose36 = load i64, ptr %verbose, align 8, !dbg !62, !tbaa !6
  %cond37 = trunc i64 %verbose36 to i1, !dbg !62
  br i1 %cond37, label %then38, label %else39, !dbg !62

then38:                                           ; preds = %merge17
  %em41 = load i64, ptr %em, align 8, !dbg !62, !tbaa !6
  %call42 = call i64 @eprintln(i64 %em41), !dbg !62
  br label %merge40, !dbg !62

else39:                                           ; preds = %merge17
  br label %merge40, !dbg !62

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %call42, %then38 ], [ 0, %else39 ], !dbg !62
  %out43 = load i64, ptr %out, align 8, !dbg !53, !tbaa !6
  ret i64 %out43, !dbg !53

then46:                                           ; preds = %merge
  %call49 = call i64 @brl_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call), !dbg !53
  %call50 = call i64 @eprintln(i64 %call49), !dbg !53
  br label %merge48, !dbg !53

else47:                                           ; preds = %merge
  br label %merge48, !dbg !53

merge48:                                          ; preds = %else47, %then46
  %ifval51 = phi i64 [ %call50, %then46 ], [ 0, %else47 ], !dbg !53
  %call52 = call i64 @proc_wait_blocking(i64 %call10), !dbg !63
  %status = alloca i64, align 8, !dbg !63
  store i64 %call52, ptr %status, align 8, !dbg !63
    #dbg_declare(ptr %status, !43, !DIExpression(), !64)
  %ne = icmp ne i64 %call52, 0, !dbg !63
  %ne.i64 = zext i1 %ne to i64, !dbg !63
  %cond53 = trunc i64 %ne.i64 to i1, !dbg !63
  br i1 %cond53, label %then54, label %else55, !dbg !63

then54:                                           ; preds = %merge48
  %em2 = alloca i64, align 8, !dbg !65
  %call57 = call i64 @brl_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call), !dbg !65
  store i64 %call57, ptr %em2, align 8, !dbg !65, !tbaa !6
    #dbg_declare(ptr %em2, !44, !DIExpression(), !66)
  %em258 = load i64, ptr %em2, align 8, !dbg !67, !tbaa !6
  %call59 = call i64 @brl_cat(i64 %em258, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !67
  store i64 %call59, ptr %em2, align 8, !dbg !67, !tbaa !6
  %em260 = load i64, ptr %em2, align 8, !dbg !68, !tbaa !6
  %call61 = call i64 @__vela_i64_to_string(i64 %call52), !dbg !68
  %call62 = call i64 @brl_cat(i64 %em260, i64 %call61), !dbg !68
  store i64 %call62, ptr %em2, align 8, !dbg !68, !tbaa !6
  %em263 = load i64, ptr %em2, align 8, !dbg !69, !tbaa !6
  %out64 = load i64, ptr %out, align 8, !dbg !69, !tbaa !6
  %s.ptr65 = inttoptr i64 %out64 to ptr, !dbg !69
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !69
  store i64 %em263, ptr %field66, align 8, !dbg !69
  %verbose67 = load i64, ptr %verbose, align 8, !dbg !69, !tbaa !6
  %cond68 = trunc i64 %verbose67 to i1, !dbg !69
  br i1 %cond68, label %then69, label %else70, !dbg !69

else55:                                           ; preds = %merge48
  br label %merge56, !dbg !70

merge56:                                          ; preds = %else55
  %out76 = load i64, ptr %out, align 8, !dbg !71, !tbaa !6
  %s.ptr77 = inttoptr i64 %out76 to ptr, !dbg !71
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 0, !dbg !71
  store i64 1, ptr %field78, align 8, !dbg !71
  %verbose79 = load i64, ptr %verbose, align 8, !dbg !71, !tbaa !6
  %cond80 = trunc i64 %verbose79 to i1, !dbg !71
  br i1 %cond80, label %then81, label %else82, !dbg !71

then69:                                           ; preds = %then54
  %em272 = load i64, ptr %em2, align 8, !dbg !69, !tbaa !6
  %call73 = call i64 @eprintln(i64 %em272), !dbg !69
  br label %merge71, !dbg !69

else70:                                           ; preds = %then54
  br label %merge71, !dbg !69

merge71:                                          ; preds = %else70, %then69
  %ifval74 = phi i64 [ %call73, %then69 ], [ 0, %else70 ], !dbg !69
  %out75 = load i64, ptr %out, align 8, !dbg !70, !tbaa !6
  ret i64 %out75, !dbg !70

then81:                                           ; preds = %merge56
  %call84 = call i64 @brl_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call), !dbg !71
  %call85 = call i64 @eprintln(i64 %call84), !dbg !71
  br label %merge83, !dbg !71

else82:                                           ; preds = %merge56
  br label %merge83, !dbg !71

merge83:                                          ; preds = %else82, %then81
  %ifval86 = phi i64 [ %call85, %then81 ], [ 0, %else82 ], !dbg !71
  %out87 = load i64, ptr %out, align 8, !dbg !72, !tbaa !6
  ret i64 %out87, !dbg !72
}

declare noalias ptr @malloc(i32)

declare i64 @build_plan_unit_name(i64, i64)

declare i64 @bd_build_unit_argv(i64, i64, i64, i64)

declare i64 @proc_spawn_local(i64)

declare i64 @proc_wait_blocking(i64)

define internal i64 @brl_starts_with_loopback(i64 %0) !dbg !73 {
entry:
  %s = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %s, align 8, !dbg !72
  %prefix = alloca i64, align 8, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !76
    #dbg_declare(ptr %prefix, !75, !DIExpression(), !77)
  %s1 = load i64, ptr %s, align 8, !dbg !76, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !76
  %call2 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !76
  %lt = icmp slt i64 %call, %call2, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 0, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !79, !tbaa !6
  %call4 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !79
  %call5 = call i64 @slice(i64 %s3, i64 0, i64 %call4), !dbg !79
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !79
  ret i64 %streq, !dbg !79
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @brl_all_workers_loopback(i64 %0) !dbg !80 {
entry:
  %cluster = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %cluster, align 8, !dbg !79
  %cluster1 = load i64, ptr %cluster, align 8, !dbg !85, !tbaa !6
  %call = call i64 @rbe_cluster_worker_count(i64 %cluster1), !dbg !85
  %n = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %n, align 8, !dbg !85
    #dbg_declare(ptr %n, !82, !DIExpression(), !86)
  %eq = icmp eq i64 %call, 0, !dbg !85
  %eq.i64 = zext i1 %eq to i64, !dbg !85
  %cond = trunc i64 %eq.i64 to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  ret i64 0, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88, !tbaa !6
    #dbg_declare(ptr %i, !83, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !90, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond3, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %cluster4 = load i64, ptr %cluster, align 8, !dbg !91, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  %call6 = call i64 @rbe_cluster_worker_address_at(i64 %cluster4, i64 %i5), !dbg !91
  %addr = alloca i64, align 8, !dbg !91
  store i64 %call6, ptr %addr, align 8, !dbg !91
    #dbg_declare(ptr %addr, !84, !DIExpression(), !92)
  %call7 = call i64 @brl_starts_with_loopback(i64 %call6), !dbg !91
  %not.cmp = icmp eq i64 %call7, 0, !dbg !91
  %not = zext i1 %not.cmp to i64, !dbg !91
  %cond8 = trunc i64 %not to i1, !dbg !91
  br i1 %cond8, label %then9, label %else10, !dbg !91

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !93

then9:                                            ; preds = %while.body
  ret i64 0, !dbg !94

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !94

merge11:                                          ; preds = %else10
  %i12 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %add = add i64 %i12, 1, !dbg !95
  store i64 %add, ptr %i, align 8, !dbg !95, !tbaa !6
  br label %while.cond, !dbg !95
}

declare i64 @rbe_cluster_worker_count(i64)

declare i64 @rbe_cluster_worker_address_at(i64, i64)

define i64 @brl_dispatch_loopback(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !96 {
entry:
  %plan = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %plan, align 8, !dbg !93
  %velac_path = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %velac_path, align 8, !dbg !93
  %cache_dir = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %cache_dir, align 8, !dbg !93
  %cluster = alloca i64, align 8, !dbg !93
  store i64 %3, ptr %cluster, align 8, !dbg !93
  %verbose = alloca i64, align 8, !dbg !93
  store i64 %4, ptr %verbose, align 8, !dbg !93
  %r = alloca i64, align 8, !dbg !106
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !106
  store i64 0, ptr %field, align 8, !dbg !106
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !106
  store i64 0, ptr %field1, align 8, !dbg !106
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !106
  store i64 0, ptr %field2, align 8, !dbg !106
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !106
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !106
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !106
  store i64 %struct.i64, ptr %r, align 8, !dbg !106, !tbaa !6
    #dbg_declare(ptr %r, !98, !DIExpression(), !107)
  %plan4 = load i64, ptr %plan, align 8, !dbg !108, !tbaa !6
  %call = call i64 @build_plan_unit_count(i64 %plan4), !dbg !108
  %n = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %n, align 8, !dbg !108
    #dbg_declare(ptr %n, !99, !DIExpression(), !109)
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110, !tbaa !6
    #dbg_declare(ptr %i, !100, !DIExpression(), !111)
  %attempts = alloca i64, align 8, !dbg !112
  store i64 0, ptr %attempts, align 8, !dbg !112, !tbaa !6
    #dbg_declare(ptr %attempts, !101, !DIExpression(), !113)
  br label %while.cond, !dbg !114

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !114, !tbaa !6
  %lt = icmp slt i64 %i5, %call, !dbg !114
  %lt.i64 = zext i1 %lt to i64, !dbg !114
  %cond = trunc i64 %lt.i64 to i1, !dbg !114
  br i1 %cond, label %while.body, label %while.end, !dbg !114

while.body:                                       ; preds = %while.cond
  %plan6 = load i64, ptr %plan, align 8, !dbg !115, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  %call8 = call i64 @build_plan_unit_action(i64 %plan6, i64 %i7), !dbg !115
  %action = alloca i64, align 8, !dbg !115
  store i64 %call8, ptr %action, align 8, !dbg !115
    #dbg_declare(ptr %action, !102, !DIExpression(), !116)
  %call9 = call i64 @build_action_cache_hit(), !dbg !115
  %eq = icmp eq i64 %call8, %call9, !dbg !115
  %eq.i64 = zext i1 %eq to i64, !dbg !115
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !115
  br i1 %cond10, label %then, label %else, !dbg !115

while.end:                                        ; preds = %merge75, %while.cond
  %r90 = load i64, ptr %r, align 8, !dbg !117, !tbaa !6
  %s.ptr91 = inttoptr i64 %r90 to ptr, !dbg !117
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 2, !dbg !117
  %units_failed93 = load i64, ptr %field92, align 8, !dbg !117
  %eq94 = icmp eq i64 %units_failed93, 0, !dbg !117
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !117
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !117
  br i1 %cond96, label %then97, label %else98, !dbg !117

then:                                             ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !118, !tbaa !6
  %add = add i64 %i11, 1, !dbg !118
  store i64 %add, ptr %i, align 8, !dbg !118, !tbaa !6
  br label %merge, !dbg !118

else:                                             ; preds = %while.body
  %attempts12 = load i64, ptr %attempts, align 8, !dbg !119, !tbaa !6
  %add13 = add i64 %attempts12, 1, !dbg !119
  store i64 %add13, ptr %attempts, align 8, !dbg !119, !tbaa !6
  %plan14 = load i64, ptr %plan, align 8, !dbg !120, !tbaa !6
  %i15 = load i64, ptr %i, align 8, !dbg !120, !tbaa !6
  %velac_path16 = load i64, ptr %velac_path, align 8, !dbg !120, !tbaa !6
  %cache_dir17 = load i64, ptr %cache_dir, align 8, !dbg !120, !tbaa !6
  %attempts18 = load i64, ptr %attempts, align 8, !dbg !120, !tbaa !6
  %verbose19 = load i64, ptr %verbose, align 8, !dbg !120, !tbaa !6
  %call20 = call i64 @brl_dispatch_one(i64 %plan14, i64 %i15, i64 %velac_path16, i64 %cache_dir17, i64 %attempts18, i64 %verbose19), !dbg !120
  %outc = alloca i64, align 8, !dbg !120
  store i64 %call20, ptr %outc, align 8, !dbg !120
    #dbg_declare(ptr %outc, !103, !DIExpression(), !121)
  %call21 = call i64 @brl_unit_outcome_platform_unsupported(i64 %call20), !dbg !120
  %cond22 = trunc i64 %call21 to i1, !dbg !120
  br i1 %cond22, label %then23, label %else24, !dbg !120

merge:                                            ; preds = %merge40, %then
  %ifval89 = phi i64 [ %add, %then ], [ %add88, %merge40 ], !dbg !117
  br label %while.cond, !dbg !117

then23:                                           ; preds = %else
  %r26 = load i64, ptr %r, align 8, !dbg !122, !tbaa !6
  %s.ptr = inttoptr i64 %r26 to ptr, !dbg !122
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !122
  store i64 0, ptr %field27, align 8, !dbg !122
  %r28 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr29 = inttoptr i64 %r28 to ptr, !dbg !123
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !123
  store i64 0, ptr %field30, align 8, !dbg !123
  %call31 = call i64 @brl_unit_outcome_error_msg(i64 %call20), !dbg !124
  %r32 = load i64, ptr %r, align 8, !dbg !124, !tbaa !6
  %s.ptr33 = inttoptr i64 %r32 to ptr, !dbg !124
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !124
  store i64 %call31, ptr %field34, align 8, !dbg !124
  %r35 = load i64, ptr %r, align 8, !dbg !125, !tbaa !6
  ret i64 %r35, !dbg !125

else24:                                           ; preds = %else
  br label %merge25, !dbg !125

merge25:                                          ; preds = %else24
  %call36 = call i64 @brl_unit_outcome_ok(i64 %call20), !dbg !125
  %not.cmp = icmp eq i64 %call36, 0, !dbg !125
  %not = zext i1 %not.cmp to i64, !dbg !125
  %cond37 = trunc i64 %not to i1, !dbg !125
  br i1 %cond37, label %then38, label %else39, !dbg !125

then38:                                           ; preds = %merge25
  %r41 = load i64, ptr %r, align 8, !dbg !126, !tbaa !6
  %s.ptr42 = inttoptr i64 %r41 to ptr, !dbg !126
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !126
  %units_failed = load i64, ptr %field43, align 8, !dbg !126
  %add44 = add i64 %units_failed, 1, !dbg !126
  %r45 = load i64, ptr %r, align 8, !dbg !126, !tbaa !6
  %s.ptr46 = inttoptr i64 %r45 to ptr, !dbg !126
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !126
  store i64 %add44, ptr %field47, align 8, !dbg !126
  %em = alloca i64, align 8, !dbg !127
  %call48 = call i64 @brl_unit_outcome_error_msg(i64 %call20), !dbg !127
  store i64 %call48, ptr %em, align 8, !dbg !127, !tbaa !6
    #dbg_declare(ptr %em, !104, !DIExpression(), !128)
  %plan49 = load i64, ptr %plan, align 8, !dbg !129, !tbaa !6
  %i50 = load i64, ptr %i, align 8, !dbg !129, !tbaa !6
  %add51 = add i64 %i50, 1, !dbg !129
  %call52 = call i64 @brl_count_remaining_dispatch_units(i64 %plan49, i64 %add51), !dbg !129
  %remaining = alloca i64, align 8, !dbg !129
  store i64 %call52, ptr %remaining, align 8, !dbg !129
    #dbg_declare(ptr %remaining, !105, !DIExpression(), !130)
  %gt = icmp sgt i64 %call52, 0, !dbg !129
  %gt.i64 = zext i1 %gt to i64, !dbg !129
  %cond53 = trunc i64 %gt.i64 to i1, !dbg !129
  br i1 %cond53, label %then54, label %else55, !dbg !129

else39:                                           ; preds = %merge25
  br label %merge40, !dbg !131

merge40:                                          ; preds = %else39, %post.break
  %ifval79 = phi i64 [ 0, %post.break ], [ 0, %else39 ], !dbg !131
  %r80 = load i64, ptr %r, align 8, !dbg !132, !tbaa !6
  %s.ptr81 = inttoptr i64 %r80 to ptr, !dbg !132
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 1, !dbg !132
  %units_built = load i64, ptr %field82, align 8, !dbg !132
  %add83 = add i64 %units_built, 1, !dbg !132
  %r84 = load i64, ptr %r, align 8, !dbg !132, !tbaa !6
  %s.ptr85 = inttoptr i64 %r84 to ptr, !dbg !132
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 1, !dbg !132
  store i64 %add83, ptr %field86, align 8, !dbg !132
  %i87 = load i64, ptr %i, align 8, !dbg !117, !tbaa !6
  %add88 = add i64 %i87, 1, !dbg !117
  store i64 %add88, ptr %i, align 8, !dbg !117, !tbaa !6
  br label %merge, !dbg !117

then54:                                           ; preds = %then38
  %em57 = load i64, ptr %em, align 8, !dbg !133, !tbaa !6
  %call58 = call i64 @brl_cat(i64 %em57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !133
  store i64 %call58, ptr %em, align 8, !dbg !133, !tbaa !6
  %em59 = load i64, ptr %em, align 8, !dbg !134, !tbaa !6
  %call60 = call i64 @__vela_i64_to_string(i64 %call52), !dbg !134
  %call61 = call i64 @brl_cat(i64 %em59, i64 %call60), !dbg !134
  store i64 %call61, ptr %em, align 8, !dbg !134, !tbaa !6
  %em62 = load i64, ptr %em, align 8, !dbg !135, !tbaa !6
  %call63 = call i64 @brl_cat(i64 %em62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !135
  store i64 %call63, ptr %em, align 8, !dbg !135, !tbaa !6
  br label %merge56, !dbg !135

else55:                                           ; preds = %then38
  br label %merge56, !dbg !135

merge56:                                          ; preds = %else55, %then54
  %ifval = phi i64 [ %call63, %then54 ], [ 0, %else55 ], !dbg !135
  %r64 = load i64, ptr %r, align 8, !dbg !136, !tbaa !6
  %s.ptr65 = inttoptr i64 %r64 to ptr, !dbg !136
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !136
  store i64 0, ptr %field66, align 8, !dbg !136
  %em67 = load i64, ptr %em, align 8, !dbg !137, !tbaa !6
  %r68 = load i64, ptr %r, align 8, !dbg !137, !tbaa !6
  %s.ptr69 = inttoptr i64 %r68 to ptr, !dbg !137
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !137
  store i64 %em67, ptr %field70, align 8, !dbg !137
  %verbose71 = load i64, ptr %verbose, align 8, !dbg !137, !tbaa !6
  %cond72 = trunc i64 %verbose71 to i1, !dbg !137
  br i1 %cond72, label %then73, label %else74, !dbg !137

then73:                                           ; preds = %merge56
  %em76 = load i64, ptr %em, align 8, !dbg !137, !tbaa !6
  %call77 = call i64 @eprintln(i64 %em76), !dbg !137
  br label %merge75, !dbg !137

else74:                                           ; preds = %merge56
  br label %merge75, !dbg !137

merge75:                                          ; preds = %else74, %then73
  %ifval78 = phi i64 [ %call77, %then73 ], [ 0, %else74 ], !dbg !137
  br label %while.end, !dbg !131

post.break:                                       ; No predecessors!
  br label %merge40, !dbg !131

then97:                                           ; preds = %while.end
  %r100 = load i64, ptr %r, align 8, !dbg !138, !tbaa !6
  %s.ptr101 = inttoptr i64 %r100 to ptr, !dbg !138
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 0, !dbg !138
  store i64 1, ptr %field102, align 8, !dbg !138
  %r103 = load i64, ptr %r, align 8, !dbg !139, !tbaa !6
  %s.ptr104 = inttoptr i64 %r103 to ptr, !dbg !139
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !139
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field105, align 8, !dbg !139
  br label %merge99, !dbg !139

else98:                                           ; preds = %while.end
  br label %merge99, !dbg !139

merge99:                                          ; preds = %else98, %then97
  %ifval106 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), %then97 ], [ 0, %else98 ], !dbg !139
  %r107 = load i64, ptr %r, align 8, !dbg !140, !tbaa !6
  ret i64 %r107, !dbg !140
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_remote_local.vl", directory: ".")
!2 = distinct !DISubprogram(name: "brl_cat", linkageName: "brl_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 29, column: 43, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "brl_dispatch_ok", linkageName: "brl_dispatch_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "brl_dispatch_units_built", linkageName: "brl_dispatch_units_built", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "brl_dispatch_units_failed", linkageName: "brl_dispatch_units_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = distinct !DISubprogram(name: "brl_dispatch_error_msg", linkageName: "brl_dispatch_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = distinct !DISubprogram(name: "brl_count_remaining_dispatch_units", linkageName: "brl_count_remaining_dispatch_units", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !18, !19}
!16 = !DILocalVariable(name: "n", scope: !14, file: !1, line: 44, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "remaining", scope: !14, file: !1, line: 45, type: !17)
!19 = !DILocalVariable(name: "i", scope: !14, file: !1, line: 46, type: !17)
!20 = !DILocation(line: 44, column: 5, scope: !14)
!21 = !DILocation(line: 44, scope: !14)
!22 = !DILocation(line: 45, column: 5, scope: !14)
!23 = !DILocation(line: 45, scope: !14)
!24 = !DILocation(line: 46, column: 5, scope: !14)
!25 = !DILocation(line: 46, scope: !14)
!26 = !DILocation(line: 47, column: 5, scope: !14)
!27 = !DILocation(line: 53, column: 5, scope: !14)
!28 = !DILocation(line: 49, column: 23, scope: !14)
!29 = !DILocation(line: 51, column: 11, scope: !14)
!30 = distinct !DISubprogram(name: "brl_unit_outcome_ok", linkageName: "brl_unit_outcome_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 66, column: 55, scope: !30)
!32 = distinct !DISubprogram(name: "brl_unit_outcome_platform_unsupported", linkageName: "brl_unit_outcome_platform_unsupported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 67, column: 73, scope: !32)
!34 = distinct !DISubprogram(name: "brl_unit_outcome_error_msg", linkageName: "brl_unit_outcome_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 68, column: 64, scope: !34)
!36 = distinct !DISubprogram(name: "brl_dispatch_one", linkageName: "brl_dispatch_one", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43, !44}
!38 = !DILocalVariable(name: "out", scope: !36, file: !1, line: 83, type: !17)
!39 = !DILocalVariable(name: "unit_name", scope: !36, file: !1, line: 84, type: !17)
!40 = !DILocalVariable(name: "argv", scope: !36, file: !1, line: 85, type: !17)
!41 = !DILocalVariable(name: "pid", scope: !36, file: !1, line: 86, type: !17)
!42 = !DILocalVariable(name: "em", scope: !36, file: !1, line: 93, type: !17)
!43 = !DILocalVariable(name: "status", scope: !36, file: !1, line: 104, type: !17)
!44 = !DILocalVariable(name: "em2", scope: !36, file: !1, line: 106, type: !17)
!45 = !DILocation(line: 83, column: 5, scope: !36)
!46 = !DILocation(line: 83, scope: !36)
!47 = !DILocation(line: 84, column: 5, scope: !36)
!48 = !DILocation(line: 84, scope: !36)
!49 = !DILocation(line: 85, column: 5, scope: !36)
!50 = !DILocation(line: 85, scope: !36)
!51 = !DILocation(line: 86, column: 5, scope: !36)
!52 = !DILocation(line: 86, scope: !36)
!53 = !DILocation(line: 99, column: 9, scope: !36)
!54 = !DILocation(line: 89, column: 38, scope: !36)
!55 = !DILocation(line: 90, column: 27, scope: !36)
!56 = !DILocation(line: 91, column: 13, scope: !36)
!57 = !DILocation(line: 93, column: 9, scope: !36)
!58 = !DILocation(line: 93, scope: !36)
!59 = !DILocation(line: 94, column: 12, scope: !36)
!60 = !DILocation(line: 95, column: 12, scope: !36)
!61 = !DILocation(line: 96, column: 12, scope: !36)
!62 = !DILocation(line: 97, column: 23, scope: !36)
!63 = !DILocation(line: 104, column: 5, scope: !36)
!64 = !DILocation(line: 104, scope: !36)
!65 = !DILocation(line: 106, column: 9, scope: !36)
!66 = !DILocation(line: 106, scope: !36)
!67 = !DILocation(line: 107, column: 13, scope: !36)
!68 = !DILocation(line: 108, column: 13, scope: !36)
!69 = !DILocation(line: 109, column: 23, scope: !36)
!70 = !DILocation(line: 111, column: 9, scope: !36)
!71 = !DILocation(line: 113, column: 12, scope: !36)
!72 = !DILocation(line: 117, column: 5, scope: !36)
!73 = distinct !DISubprogram(name: "brl_starts_with_loopback", linkageName: "brl_starts_with_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75}
!75 = !DILocalVariable(name: "prefix", scope: !73, file: !1, line: 121, type: !17)
!76 = !DILocation(line: 121, column: 5, scope: !73)
!77 = !DILocation(line: 121, scope: !73)
!78 = !DILocation(line: 122, column: 33, scope: !73)
!79 = !DILocation(line: 123, column: 5, scope: !73)
!80 = distinct !DISubprogram(name: "brl_all_workers_loopback", linkageName: "brl_all_workers_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "n", scope: !80, file: !1, line: 127, type: !17)
!83 = !DILocalVariable(name: "i", scope: !80, file: !1, line: 129, type: !17)
!84 = !DILocalVariable(name: "addr", scope: !80, file: !1, line: 131, type: !17)
!85 = !DILocation(line: 127, column: 5, scope: !80)
!86 = !DILocation(line: 127, scope: !80)
!87 = !DILocation(line: 128, column: 17, scope: !80)
!88 = !DILocation(line: 129, column: 5, scope: !80)
!89 = !DILocation(line: 129, scope: !80)
!90 = !DILocation(line: 130, column: 5, scope: !80)
!91 = !DILocation(line: 131, column: 9, scope: !80)
!92 = !DILocation(line: 131, scope: !80)
!93 = !DILocation(line: 135, column: 5, scope: !80)
!94 = !DILocation(line: 132, column: 49, scope: !80)
!95 = !DILocation(line: 133, column: 11, scope: !80)
!96 = distinct !DISubprogram(name: "brl_dispatch_loopback", linkageName: "brl_dispatch_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100, !101, !102, !103, !104, !105}
!98 = !DILocalVariable(name: "r", scope: !96, file: !1, line: 145, type: !17)
!99 = !DILocalVariable(name: "n", scope: !96, file: !1, line: 152, type: !17)
!100 = !DILocalVariable(name: "i", scope: !96, file: !1, line: 153, type: !17)
!101 = !DILocalVariable(name: "attempts", scope: !96, file: !1, line: 154, type: !17)
!102 = !DILocalVariable(name: "action", scope: !96, file: !1, line: 156, type: !17)
!103 = !DILocalVariable(name: "outc", scope: !96, file: !1, line: 161, type: !17)
!104 = !DILocalVariable(name: "em", scope: !96, file: !1, line: 170, type: !17)
!105 = !DILocalVariable(name: "remaining", scope: !96, file: !1, line: 171, type: !17)
!106 = !DILocation(line: 145, column: 5, scope: !96)
!107 = !DILocation(line: 145, scope: !96)
!108 = !DILocation(line: 152, column: 5, scope: !96)
!109 = !DILocation(line: 152, scope: !96)
!110 = !DILocation(line: 153, column: 5, scope: !96)
!111 = !DILocation(line: 153, scope: !96)
!112 = !DILocation(line: 154, column: 5, scope: !96)
!113 = !DILocation(line: 154, scope: !96)
!114 = !DILocation(line: 155, column: 5, scope: !96)
!115 = !DILocation(line: 156, column: 9, scope: !96)
!116 = !DILocation(line: 156, scope: !96)
!117 = !DILocation(line: 183, column: 15, scope: !96)
!118 = !DILocation(line: 158, column: 15, scope: !96)
!119 = !DILocation(line: 160, column: 22, scope: !96)
!120 = !DILocation(line: 161, column: 13, scope: !96)
!121 = !DILocation(line: 161, scope: !96)
!122 = !DILocation(line: 163, column: 22, scope: !96)
!123 = !DILocation(line: 164, column: 32, scope: !96)
!124 = !DILocation(line: 165, column: 29, scope: !96)
!125 = !DILocation(line: 166, column: 17, scope: !96)
!126 = !DILocation(line: 169, column: 32, scope: !96)
!127 = !DILocation(line: 170, column: 17, scope: !96)
!128 = !DILocation(line: 170, scope: !96)
!129 = !DILocation(line: 171, column: 17, scope: !96)
!130 = !DILocation(line: 171, scope: !96)
!131 = !DILocation(line: 180, column: 17, scope: !96)
!132 = !DILocation(line: 182, column: 27, scope: !96)
!133 = !DILocation(line: 173, column: 24, scope: !96)
!134 = !DILocation(line: 174, column: 24, scope: !96)
!135 = !DILocation(line: 175, column: 24, scope: !96)
!136 = !DILocation(line: 177, column: 22, scope: !96)
!137 = !DILocation(line: 178, column: 29, scope: !96)
!138 = !DILocation(line: 188, column: 14, scope: !96)
!139 = !DILocation(line: 189, column: 21, scope: !96)
!140 = !DILocation(line: 191, column: 5, scope: !96)

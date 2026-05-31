; ModuleID = 'bootstrap/stage2/src/tools/mod/build_plan.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_plan.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Local\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"CacheHit\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Remote\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Unknown\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ll\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".vlmeta\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"project: \00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"out: \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"(none)\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"cache: \00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"units: \00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  action=\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.40 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"    sources:\0A\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  ->  \00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  +  \00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.45 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"    deps:\0A\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>

declare i64 @__vela_string_concat(i64, i64)

define i64 @BuildAction.Local() {
entry:
  ret i64 0
}

define i64 @BuildAction.CacheHit() {
entry:
  ret i64 1
}

define i64 @BuildAction.Remote() {
entry:
  ret i64 2
}

define i64 @build_action_local() !dbg !2 {
entry:
  ret i64 0, !dbg !5
}

define i64 @build_action_cache_hit() !dbg !6 {
entry:
  ret i64 1, !dbg !7
}

define i64 @build_action_remote() !dbg !8 {
entry:
  ret i64 2, !dbg !9
}

define i64 @build_action_name(i64 %0) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %a, align 8, !dbg !9
  %a1 = load i64, ptr %a, align 8, !dbg !9, !tbaa !11
  %eq = icmp eq i64 %a1, 0, !dbg !9
  %eq.i64 = zext i1 %eq to i64, !dbg !9
  %cond = trunc i64 %eq.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %a2 = load i64, ptr %a, align 8, !dbg !15, !tbaa !11
  %eq3 = icmp eq i64 %a2, 1, !dbg !15
  %eq.i644 = zext i1 %eq3 to i64, !dbg !15
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !15
  br i1 %cond5, label %then6, label %else7, !dbg !15

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !16

else7:                                            ; preds = %merge
  br label %merge8, !dbg !16

merge8:                                           ; preds = %else7
  %a9 = load i64, ptr %a, align 8, !dbg !16, !tbaa !11
  %eq10 = icmp eq i64 %a9, 2, !dbg !16
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !16
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !16
  br i1 %cond12, label %then13, label %else14, !dbg !16

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !17

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !17

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !18
}

define i64 @BuildPlan.__field_get_project_root(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  %project_root = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %project_root, !dbg !18
}

define i64 @BuildPlan.__field_set_project_root(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_out_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  %out_dir = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %out_dir, !dbg !18
}

define i64 @BuildPlan.__field_set_out_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_cache_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !18
  %cache_dir = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %cache_dir, !dbg !18
}

define i64 @BuildPlan.__field_set_cache_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_units(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !18
  %units = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %units, !dbg !18
}

define i64 @BuildPlan.__field_set_units(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_sources_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !18
  %unit_sources_count = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_sources_count, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_sources_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_sources_flat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !18
  %unit_sources_flat = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_sources_flat, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_sources_flat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_deps_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !18
  %unit_deps_count = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_deps_count, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_deps_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_deps_flat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !18
  %unit_deps_flat = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_deps_flat, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_deps_flat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_out_lls_flat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !18
  %unit_out_lls_flat = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_out_lls_flat, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_out_lls_flat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_out_metas_flat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !18
  %unit_out_metas_flat = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_out_metas_flat, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_out_metas_flat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlan.__field_get_unit_actions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !18
  %unit_actions = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %unit_actions, !dbg !18
}

define i64 @BuildPlan.__field_set_unit_actions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlanResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  %ok = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %ok, !dbg !18
}

define i64 @BuildPlanResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlanResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %error_msg, !dbg !18
}

define i64 @BuildPlanResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @BuildPlanResult.__field_get_plan(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !18
  %plan = load i64, ptr %f.ptr, align 8, !dbg !18
  ret i64 %plan, !dbg !18
}

define i64 @BuildPlanResult.__field_set_plan(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !18
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !18
  store i64 %1, ptr %f.ptr, align 8, !dbg !18
  ret i64 0, !dbg !18
}

define i64 @empty_build_plan() !dbg !19 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !20
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !20
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !20
  %call = call i64 @List.new(), !dbg !20
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !20
  store i64 %call, ptr %field3, align 8, !dbg !20
  %call4 = call i64 @List.new(), !dbg !20
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !20
  store i64 %call4, ptr %field5, align 8, !dbg !20
  %call6 = call i64 @List.new(), !dbg !20
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !20
  store i64 %call6, ptr %field7, align 8, !dbg !20
  %call8 = call i64 @List.new(), !dbg !20
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !20
  store i64 %call8, ptr %field9, align 8, !dbg !20
  %call10 = call i64 @List.new(), !dbg !20
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !20
  store i64 %call10, ptr %field11, align 8, !dbg !20
  %call12 = call i64 @List.new(), !dbg !20
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !20
  store i64 %call12, ptr %field13, align 8, !dbg !20
  %call14 = call i64 @List.new(), !dbg !20
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !20
  store i64 %call14, ptr %field15, align 8, !dbg !20
  %call16 = call i64 @List.new(), !dbg !20
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !20
  store i64 %call16, ptr %field17, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  ret i64 %struct.i64, !dbg !20
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @build_plan_set_paths(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !21 {
entry:
  %p = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %p, align 8, !dbg !20
  %project_root = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %project_root, align 8, !dbg !20
  %out_dir = alloca i64, align 8, !dbg !20
  store i64 %2, ptr %out_dir, align 8, !dbg !20
  %cache_dir = alloca i64, align 8, !dbg !20
  store i64 %3, ptr %cache_dir, align 8, !dbg !20
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !22, !tbaa !11
  %p2 = load i64, ptr %p, align 8, !dbg !22, !tbaa !11
  %s.ptr = inttoptr i64 %p2 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  store i64 %project_root1, ptr %field, align 8, !dbg !22
  %out_dir3 = load i64, ptr %out_dir, align 8, !dbg !23, !tbaa !11
  %p4 = load i64, ptr %p, align 8, !dbg !23, !tbaa !11
  %s.ptr5 = inttoptr i64 %p4 to ptr, !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !23
  store i64 %out_dir3, ptr %field6, align 8, !dbg !23
  %cache_dir7 = load i64, ptr %cache_dir, align 8, !dbg !24, !tbaa !11
  %p8 = load i64, ptr %p, align 8, !dbg !24, !tbaa !11
  %s.ptr9 = inttoptr i64 %p8 to ptr, !dbg !24
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !24
  store i64 %cache_dir7, ptr %field10, align 8, !dbg !24
  ret i64 %cache_dir7, !dbg !24
}

define i64 @build_plan_project_root(i64 %0) !dbg !25 {
entry:
  %p = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %p, align 8, !dbg !24
  %p1 = load i64, ptr %p, align 8, !dbg !24, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %project_root = load i64, ptr %field, align 8, !dbg !24
  ret i64 %project_root, !dbg !24
}

define i64 @build_plan_out_dir(i64 %0) !dbg !26 {
entry:
  %p = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %p, align 8, !dbg !24
  %p1 = load i64, ptr %p, align 8, !dbg !24, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %out_dir = load i64, ptr %field, align 8, !dbg !24
  ret i64 %out_dir, !dbg !24
}

define i64 @build_plan_cache_dir(i64 %0) !dbg !27 {
entry:
  %p = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %p, align 8, !dbg !24
  %p1 = load i64, ptr %p, align 8, !dbg !24, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  %cache_dir = load i64, ptr %field, align 8, !dbg !24
  ret i64 %cache_dir, !dbg !24
}

define i64 @build_plan_unit_count(i64 %0) !dbg !28 {
entry:
  %p = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %p, align 8, !dbg !24
  %p1 = load i64, ptr %p, align 8, !dbg !32, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !32
  %units = load i64, ptr %field, align 8, !dbg !32
  %xs = alloca i64, align 8, !dbg !32
  store i64 %units, ptr %xs, align 8, !dbg !32
    #dbg_declare(ptr %xs, !30, !DIExpression(), !33)
  %tlen = call i64 @__typed_list_len(i64 %units), !dbg !34
  ret i64 %tlen, !dbg !34
}

declare i64 @__typed_list_len(i64)

define i64 @build_plan_unit_name(i64 %0, i64 %1) !dbg !35 {
entry:
  %p = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %p, align 8, !dbg !34
  %i = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %i, align 8, !dbg !34
  %p1 = load i64, ptr %p, align 8, !dbg !38, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !38
  %units = load i64, ptr %field, align 8, !dbg !38
  %xs = alloca i64, align 8, !dbg !38
  store i64 %units, ptr %xs, align 8, !dbg !38
    #dbg_declare(ptr %xs, !37, !DIExpression(), !39)
  %i2 = load i64, ptr %i, align 8, !dbg !38, !tbaa !11
  %lt = icmp slt i64 %i2, 0, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %or.l = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !38

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !38, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %units), !dbg !38
  %ge = icmp sge i64 %i3, %tlen, !dbg !38
  %ge.i64 = zext i1 %ge to i64, !dbg !38
  br label %or.merge, !dbg !38

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !38
  %cond = trunc i64 %or to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !40

else:                                             ; preds = %or.merge
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !41, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %units, i64 %i4), !dbg !41
  ret i64 %tget, !dbg !41
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @build_plan_unit_source_count(i64 %0, i64 %1) !dbg !42 {
entry:
  %p = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %p, align 8, !dbg !41
  %i = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %i, align 8, !dbg !41
  %p1 = load i64, ptr %p, align 8, !dbg !45, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %unit_sources_count = load i64, ptr %field, align 8, !dbg !45
  %cs = alloca i64, align 8, !dbg !45
  store i64 %unit_sources_count, ptr %cs, align 8, !dbg !45
    #dbg_declare(ptr %cs, !44, !DIExpression(), !46)
  %i2 = load i64, ptr %i, align 8, !dbg !45, !tbaa !11
  %lt = icmp slt i64 %i2, 0, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %or.l = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !45

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !45, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_sources_count), !dbg !45
  %ge = icmp sge i64 %i3, %tlen, !dbg !45
  %ge.i64 = zext i1 %ge to i64, !dbg !45
  br label %or.merge, !dbg !45

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !45
  %cond = trunc i64 %or to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !47

else:                                             ; preds = %or.merge
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !48, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %i4), !dbg !48
  ret i64 %tget, !dbg !48
}

define i64 @build_plan_unit_source_at(i64 %0, i64 %1, i64 %2) !dbg !49 {
entry:
  %p = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %p, align 8, !dbg !48
  %unit_i = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %unit_i, align 8, !dbg !48
  %src_i = alloca i64, align 8, !dbg !48
  store i64 %2, ptr %src_i, align 8, !dbg !48
  %p1 = load i64, ptr %p, align 8, !dbg !56, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !56
  %unit_sources_count = load i64, ptr %field, align 8, !dbg !56
  %cs = alloca i64, align 8, !dbg !56
  store i64 %unit_sources_count, ptr %cs, align 8, !dbg !56
    #dbg_declare(ptr %cs, !51, !DIExpression(), !57)
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !56, !tbaa !11
  %lt = icmp slt i64 %unit_i2, 0, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %or.l = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !56

or.rhs:                                           ; preds = %entry
  %unit_i3 = load i64, ptr %unit_i, align 8, !dbg !56, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_sources_count), !dbg !56
  %ge = icmp sge i64 %unit_i3, %tlen, !dbg !56
  %ge.i64 = zext i1 %ge to i64, !dbg !56
  br label %or.merge, !dbg !56

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !56
  %cond = trunc i64 %or to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !58

else:                                             ; preds = %or.merge
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %base = alloca i64, align 8, !dbg !59
  store i64 0, ptr %base, align 8, !dbg !59, !tbaa !11
    #dbg_declare(ptr %base, !52, !DIExpression(), !60)
  %k = alloca i64, align 8, !dbg !61
  store i64 0, ptr %k, align 8, !dbg !61, !tbaa !11
    #dbg_declare(ptr %k, !53, !DIExpression(), !62)
  br label %while.cond, !dbg !63

while.cond:                                       ; preds = %while.body, %merge
  %k4 = load i64, ptr %k, align 8, !dbg !63, !tbaa !11
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !63, !tbaa !11
  %lt6 = icmp slt i64 %k4, %unit_i5, !dbg !63
  %lt.i647 = zext i1 %lt6 to i64, !dbg !63
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !63
  br i1 %cond8, label %while.body, label %while.end, !dbg !63

while.body:                                       ; preds = %while.cond
  %base9 = load i64, ptr %base, align 8, !dbg !64, !tbaa !11
  %k10 = load i64, ptr %k, align 8, !dbg !64, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %k10), !dbg !64
  %add = add i64 %base9, %tget, !dbg !64
  store i64 %add, ptr %base, align 8, !dbg !64, !tbaa !11
  %k11 = load i64, ptr %k, align 8, !dbg !65, !tbaa !11
  %add12 = add i64 %k11, 1, !dbg !65
  store i64 %add12, ptr %k, align 8, !dbg !65, !tbaa !11
  br label %while.cond, !dbg !65

while.end:                                        ; preds = %while.cond
  %unit_i13 = load i64, ptr %unit_i, align 8, !dbg !66, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %unit_i13), !dbg !66
  %cnt = alloca i64, align 8, !dbg !66
  store i64 %tget14, ptr %cnt, align 8, !dbg !66
    #dbg_declare(ptr %cnt, !54, !DIExpression(), !67)
  %src_i15 = load i64, ptr %src_i, align 8, !dbg !66, !tbaa !11
  %lt16 = icmp slt i64 %src_i15, 0, !dbg !66
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !66
  %or.l18 = trunc i64 %lt.i6417 to i1, !dbg !66
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !66

or.rhs19:                                         ; preds = %while.end
  %src_i21 = load i64, ptr %src_i, align 8, !dbg !66, !tbaa !11
  %ge22 = icmp sge i64 %src_i21, %tget14, !dbg !66
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !66
  br label %or.merge20, !dbg !66

or.merge20:                                       ; preds = %or.rhs19, %while.end
  %or24 = phi i64 [ 1, %while.end ], [ %ge.i6423, %or.rhs19 ], !dbg !66
  %cond25 = trunc i64 %or24 to i1, !dbg !66
  br i1 %cond25, label %then26, label %else27, !dbg !66

then26:                                           ; preds = %or.merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !68

else27:                                           ; preds = %or.merge20
  br label %merge28, !dbg !68

merge28:                                          ; preds = %else27
  %p29 = load i64, ptr %p, align 8, !dbg !69, !tbaa !11
  %s.ptr30 = inttoptr i64 %p29 to ptr, !dbg !69
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !69
  %unit_sources_flat = load i64, ptr %field31, align 8, !dbg !69
  %fs = alloca i64, align 8, !dbg !69
  store i64 %unit_sources_flat, ptr %fs, align 8, !dbg !69
    #dbg_declare(ptr %fs, !55, !DIExpression(), !70)
  %base32 = load i64, ptr %base, align 8, !dbg !71, !tbaa !11
  %src_i33 = load i64, ptr %src_i, align 8, !dbg !71, !tbaa !11
  %add34 = add i64 %base32, %src_i33, !dbg !71
  %tget35 = call i64 @__typed_list_get_8(i64 %unit_sources_flat, i64 %add34), !dbg !71
  ret i64 %tget35, !dbg !71
}

define i64 @build_plan_unit_dep_count(i64 %0, i64 %1) !dbg !72 {
entry:
  %p = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %p, align 8, !dbg !71
  %i = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %i, align 8, !dbg !71
  %p1 = load i64, ptr %p, align 8, !dbg !75, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !75
  %unit_deps_count = load i64, ptr %field, align 8, !dbg !75
  %cs = alloca i64, align 8, !dbg !75
  store i64 %unit_deps_count, ptr %cs, align 8, !dbg !75
    #dbg_declare(ptr %cs, !74, !DIExpression(), !76)
  %i2 = load i64, ptr %i, align 8, !dbg !75, !tbaa !11
  %lt = icmp slt i64 %i2, 0, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %or.l = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !75

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !75, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_deps_count), !dbg !75
  %ge = icmp sge i64 %i3, %tlen, !dbg !75
  %ge.i64 = zext i1 %ge to i64, !dbg !75
  br label %or.merge, !dbg !75

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !75
  %cond = trunc i64 %or to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !77

else:                                             ; preds = %or.merge
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !78, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_deps_count, i64 %i4), !dbg !78
  ret i64 %tget, !dbg !78
}

define i64 @build_plan_unit_dep_at(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %p = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %p, align 8, !dbg !78
  %unit_i = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %unit_i, align 8, !dbg !78
  %dep_i = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %dep_i, align 8, !dbg !78
  %p1 = load i64, ptr %p, align 8, !dbg !86, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !86
  %unit_deps_count = load i64, ptr %field, align 8, !dbg !86
  %cs = alloca i64, align 8, !dbg !86
  store i64 %unit_deps_count, ptr %cs, align 8, !dbg !86
    #dbg_declare(ptr %cs, !81, !DIExpression(), !87)
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !86, !tbaa !11
  %lt = icmp slt i64 %unit_i2, 0, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %or.l = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !86

or.rhs:                                           ; preds = %entry
  %unit_i3 = load i64, ptr %unit_i, align 8, !dbg !86, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_deps_count), !dbg !86
  %ge = icmp sge i64 %unit_i3, %tlen, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  br label %or.merge, !dbg !86

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !86
  %cond = trunc i64 %or to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !88

else:                                             ; preds = %or.merge
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %base = alloca i64, align 8, !dbg !89
  store i64 0, ptr %base, align 8, !dbg !89, !tbaa !11
    #dbg_declare(ptr %base, !82, !DIExpression(), !90)
  %k = alloca i64, align 8, !dbg !91
  store i64 0, ptr %k, align 8, !dbg !91, !tbaa !11
    #dbg_declare(ptr %k, !83, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %while.body, %merge
  %k4 = load i64, ptr %k, align 8, !dbg !93, !tbaa !11
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !93, !tbaa !11
  %lt6 = icmp slt i64 %k4, %unit_i5, !dbg !93
  %lt.i647 = zext i1 %lt6 to i64, !dbg !93
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !93
  br i1 %cond8, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %base9 = load i64, ptr %base, align 8, !dbg !94, !tbaa !11
  %k10 = load i64, ptr %k, align 8, !dbg !94, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_deps_count, i64 %k10), !dbg !94
  %add = add i64 %base9, %tget, !dbg !94
  store i64 %add, ptr %base, align 8, !dbg !94, !tbaa !11
  %k11 = load i64, ptr %k, align 8, !dbg !95, !tbaa !11
  %add12 = add i64 %k11, 1, !dbg !95
  store i64 %add12, ptr %k, align 8, !dbg !95, !tbaa !11
  br label %while.cond, !dbg !95

while.end:                                        ; preds = %while.cond
  %unit_i13 = load i64, ptr %unit_i, align 8, !dbg !96, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %unit_deps_count, i64 %unit_i13), !dbg !96
  %cnt = alloca i64, align 8, !dbg !96
  store i64 %tget14, ptr %cnt, align 8, !dbg !96
    #dbg_declare(ptr %cnt, !84, !DIExpression(), !97)
  %dep_i15 = load i64, ptr %dep_i, align 8, !dbg !96, !tbaa !11
  %lt16 = icmp slt i64 %dep_i15, 0, !dbg !96
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !96
  %or.l18 = trunc i64 %lt.i6417 to i1, !dbg !96
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !96

or.rhs19:                                         ; preds = %while.end
  %dep_i21 = load i64, ptr %dep_i, align 8, !dbg !96, !tbaa !11
  %ge22 = icmp sge i64 %dep_i21, %tget14, !dbg !96
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !96
  br label %or.merge20, !dbg !96

or.merge20:                                       ; preds = %or.rhs19, %while.end
  %or24 = phi i64 [ 1, %while.end ], [ %ge.i6423, %or.rhs19 ], !dbg !96
  %cond25 = trunc i64 %or24 to i1, !dbg !96
  br i1 %cond25, label %then26, label %else27, !dbg !96

then26:                                           ; preds = %or.merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !98

else27:                                           ; preds = %or.merge20
  br label %merge28, !dbg !98

merge28:                                          ; preds = %else27
  %p29 = load i64, ptr %p, align 8, !dbg !99, !tbaa !11
  %s.ptr30 = inttoptr i64 %p29 to ptr, !dbg !99
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 7, !dbg !99
  %unit_deps_flat = load i64, ptr %field31, align 8, !dbg !99
  %fs = alloca i64, align 8, !dbg !99
  store i64 %unit_deps_flat, ptr %fs, align 8, !dbg !99
    #dbg_declare(ptr %fs, !85, !DIExpression(), !100)
  %base32 = load i64, ptr %base, align 8, !dbg !101, !tbaa !11
  %dep_i33 = load i64, ptr %dep_i, align 8, !dbg !101, !tbaa !11
  %add34 = add i64 %base32, %dep_i33, !dbg !101
  %tget35 = call i64 @__typed_list_get_8(i64 %unit_deps_flat, i64 %add34), !dbg !101
  ret i64 %tget35, !dbg !101
}

define i64 @build_plan_unit_out_ll_at(i64 %0, i64 %1, i64 %2) !dbg !102 {
entry:
  %p = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %p, align 8, !dbg !101
  %unit_i = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %unit_i, align 8, !dbg !101
  %src_i = alloca i64, align 8, !dbg !101
  store i64 %2, ptr %src_i, align 8, !dbg !101
  %p1 = load i64, ptr %p, align 8, !dbg !109, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !109
  %unit_sources_count = load i64, ptr %field, align 8, !dbg !109
  %cs = alloca i64, align 8, !dbg !109
  store i64 %unit_sources_count, ptr %cs, align 8, !dbg !109
    #dbg_declare(ptr %cs, !104, !DIExpression(), !110)
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !109, !tbaa !11
  %lt = icmp slt i64 %unit_i2, 0, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %or.l = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !109

or.rhs:                                           ; preds = %entry
  %unit_i3 = load i64, ptr %unit_i, align 8, !dbg !109, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_sources_count), !dbg !109
  %ge = icmp sge i64 %unit_i3, %tlen, !dbg !109
  %ge.i64 = zext i1 %ge to i64, !dbg !109
  br label %or.merge, !dbg !109

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !109
  %cond = trunc i64 %or to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !111

else:                                             ; preds = %or.merge
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %base = alloca i64, align 8, !dbg !112
  store i64 0, ptr %base, align 8, !dbg !112, !tbaa !11
    #dbg_declare(ptr %base, !105, !DIExpression(), !113)
  %k = alloca i64, align 8, !dbg !114
  store i64 0, ptr %k, align 8, !dbg !114, !tbaa !11
    #dbg_declare(ptr %k, !106, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %while.body, %merge
  %k4 = load i64, ptr %k, align 8, !dbg !116, !tbaa !11
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !116, !tbaa !11
  %lt6 = icmp slt i64 %k4, %unit_i5, !dbg !116
  %lt.i647 = zext i1 %lt6 to i64, !dbg !116
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !116
  br i1 %cond8, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %base9 = load i64, ptr %base, align 8, !dbg !117, !tbaa !11
  %k10 = load i64, ptr %k, align 8, !dbg !117, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %k10), !dbg !117
  %add = add i64 %base9, %tget, !dbg !117
  store i64 %add, ptr %base, align 8, !dbg !117, !tbaa !11
  %k11 = load i64, ptr %k, align 8, !dbg !118, !tbaa !11
  %add12 = add i64 %k11, 1, !dbg !118
  store i64 %add12, ptr %k, align 8, !dbg !118, !tbaa !11
  br label %while.cond, !dbg !118

while.end:                                        ; preds = %while.cond
  %unit_i13 = load i64, ptr %unit_i, align 8, !dbg !119, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %unit_i13), !dbg !119
  %cnt = alloca i64, align 8, !dbg !119
  store i64 %tget14, ptr %cnt, align 8, !dbg !119
    #dbg_declare(ptr %cnt, !107, !DIExpression(), !120)
  %src_i15 = load i64, ptr %src_i, align 8, !dbg !119, !tbaa !11
  %lt16 = icmp slt i64 %src_i15, 0, !dbg !119
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !119
  %or.l18 = trunc i64 %lt.i6417 to i1, !dbg !119
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !119

or.rhs19:                                         ; preds = %while.end
  %src_i21 = load i64, ptr %src_i, align 8, !dbg !119, !tbaa !11
  %ge22 = icmp sge i64 %src_i21, %tget14, !dbg !119
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !119
  br label %or.merge20, !dbg !119

or.merge20:                                       ; preds = %or.rhs19, %while.end
  %or24 = phi i64 [ 1, %while.end ], [ %ge.i6423, %or.rhs19 ], !dbg !119
  %cond25 = trunc i64 %or24 to i1, !dbg !119
  br i1 %cond25, label %then26, label %else27, !dbg !119

then26:                                           ; preds = %or.merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !121

else27:                                           ; preds = %or.merge20
  br label %merge28, !dbg !121

merge28:                                          ; preds = %else27
  %p29 = load i64, ptr %p, align 8, !dbg !122, !tbaa !11
  %s.ptr30 = inttoptr i64 %p29 to ptr, !dbg !122
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 8, !dbg !122
  %unit_out_lls_flat = load i64, ptr %field31, align 8, !dbg !122
  %fs = alloca i64, align 8, !dbg !122
  store i64 %unit_out_lls_flat, ptr %fs, align 8, !dbg !122
    #dbg_declare(ptr %fs, !108, !DIExpression(), !123)
  %base32 = load i64, ptr %base, align 8, !dbg !124, !tbaa !11
  %src_i33 = load i64, ptr %src_i, align 8, !dbg !124, !tbaa !11
  %add34 = add i64 %base32, %src_i33, !dbg !124
  %tget35 = call i64 @__typed_list_get_8(i64 %unit_out_lls_flat, i64 %add34), !dbg !124
  ret i64 %tget35, !dbg !124
}

define i64 @build_plan_unit_out_meta_at(i64 %0, i64 %1, i64 %2) !dbg !125 {
entry:
  %p = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %p, align 8, !dbg !124
  %unit_i = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %unit_i, align 8, !dbg !124
  %src_i = alloca i64, align 8, !dbg !124
  store i64 %2, ptr %src_i, align 8, !dbg !124
  %p1 = load i64, ptr %p, align 8, !dbg !132, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !132
  %unit_sources_count = load i64, ptr %field, align 8, !dbg !132
  %cs = alloca i64, align 8, !dbg !132
  store i64 %unit_sources_count, ptr %cs, align 8, !dbg !132
    #dbg_declare(ptr %cs, !127, !DIExpression(), !133)
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !132, !tbaa !11
  %lt = icmp slt i64 %unit_i2, 0, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %or.l = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !132

or.rhs:                                           ; preds = %entry
  %unit_i3 = load i64, ptr %unit_i, align 8, !dbg !132, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_sources_count), !dbg !132
  %ge = icmp sge i64 %unit_i3, %tlen, !dbg !132
  %ge.i64 = zext i1 %ge to i64, !dbg !132
  br label %or.merge, !dbg !132

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !132
  %cond = trunc i64 %or to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !134

else:                                             ; preds = %or.merge
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %base = alloca i64, align 8, !dbg !135
  store i64 0, ptr %base, align 8, !dbg !135, !tbaa !11
    #dbg_declare(ptr %base, !128, !DIExpression(), !136)
  %k = alloca i64, align 8, !dbg !137
  store i64 0, ptr %k, align 8, !dbg !137, !tbaa !11
    #dbg_declare(ptr %k, !129, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %while.body, %merge
  %k4 = load i64, ptr %k, align 8, !dbg !139, !tbaa !11
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !139, !tbaa !11
  %lt6 = icmp slt i64 %k4, %unit_i5, !dbg !139
  %lt.i647 = zext i1 %lt6 to i64, !dbg !139
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !139
  br i1 %cond8, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %base9 = load i64, ptr %base, align 8, !dbg !140, !tbaa !11
  %k10 = load i64, ptr %k, align 8, !dbg !140, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %k10), !dbg !140
  %add = add i64 %base9, %tget, !dbg !140
  store i64 %add, ptr %base, align 8, !dbg !140, !tbaa !11
  %k11 = load i64, ptr %k, align 8, !dbg !141, !tbaa !11
  %add12 = add i64 %k11, 1, !dbg !141
  store i64 %add12, ptr %k, align 8, !dbg !141, !tbaa !11
  br label %while.cond, !dbg !141

while.end:                                        ; preds = %while.cond
  %unit_i13 = load i64, ptr %unit_i, align 8, !dbg !142, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %unit_sources_count, i64 %unit_i13), !dbg !142
  %cnt = alloca i64, align 8, !dbg !142
  store i64 %tget14, ptr %cnt, align 8, !dbg !142
    #dbg_declare(ptr %cnt, !130, !DIExpression(), !143)
  %src_i15 = load i64, ptr %src_i, align 8, !dbg !142, !tbaa !11
  %lt16 = icmp slt i64 %src_i15, 0, !dbg !142
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !142
  %or.l18 = trunc i64 %lt.i6417 to i1, !dbg !142
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !142

or.rhs19:                                         ; preds = %while.end
  %src_i21 = load i64, ptr %src_i, align 8, !dbg !142, !tbaa !11
  %ge22 = icmp sge i64 %src_i21, %tget14, !dbg !142
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !142
  br label %or.merge20, !dbg !142

or.merge20:                                       ; preds = %or.rhs19, %while.end
  %or24 = phi i64 [ 1, %while.end ], [ %ge.i6423, %or.rhs19 ], !dbg !142
  %cond25 = trunc i64 %or24 to i1, !dbg !142
  br i1 %cond25, label %then26, label %else27, !dbg !142

then26:                                           ; preds = %or.merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !144

else27:                                           ; preds = %or.merge20
  br label %merge28, !dbg !144

merge28:                                          ; preds = %else27
  %p29 = load i64, ptr %p, align 8, !dbg !145, !tbaa !11
  %s.ptr30 = inttoptr i64 %p29 to ptr, !dbg !145
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 9, !dbg !145
  %unit_out_metas_flat = load i64, ptr %field31, align 8, !dbg !145
  %fs = alloca i64, align 8, !dbg !145
  store i64 %unit_out_metas_flat, ptr %fs, align 8, !dbg !145
    #dbg_declare(ptr %fs, !131, !DIExpression(), !146)
  %base32 = load i64, ptr %base, align 8, !dbg !147, !tbaa !11
  %src_i33 = load i64, ptr %src_i, align 8, !dbg !147, !tbaa !11
  %add34 = add i64 %base32, %src_i33, !dbg !147
  %tget35 = call i64 @__typed_list_get_8(i64 %unit_out_metas_flat, i64 %add34), !dbg !147
  ret i64 %tget35, !dbg !147
}

define i64 @build_plan_unit_action(i64 %0, i64 %1) !dbg !148 {
entry:
  %p = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %p, align 8, !dbg !147
  %i = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %i, align 8, !dbg !147
  %p1 = load i64, ptr %p, align 8, !dbg !151, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !151
  %unit_actions = load i64, ptr %field, align 8, !dbg !151
  %xs = alloca i64, align 8, !dbg !151
  store i64 %unit_actions, ptr %xs, align 8, !dbg !151
    #dbg_declare(ptr %xs, !150, !DIExpression(), !152)
  %i2 = load i64, ptr %i, align 8, !dbg !151, !tbaa !11
  %lt = icmp slt i64 %i2, 0, !dbg !151
  %lt.i64 = zext i1 %lt to i64, !dbg !151
  %or.l = trunc i64 %lt.i64 to i1, !dbg !151
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !151

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !151, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_actions), !dbg !151
  %ge = icmp sge i64 %i3, %tlen, !dbg !151
  %ge.i64 = zext i1 %ge to i64, !dbg !151
  br label %or.merge, !dbg !151

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !151
  %cond = trunc i64 %or to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !153

else:                                             ; preds = %or.merge
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !154, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_actions, i64 %i4), !dbg !154
  ret i64 %tget, !dbg !154
}

define i64 @build_plan_unit_set_action(i64 %0, i64 %1, i64 %2) !dbg !155 {
entry:
  %p = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %p, align 8, !dbg !154
  %i = alloca i64, align 8, !dbg !154
  store i64 %1, ptr %i, align 8, !dbg !154
  %action = alloca i64, align 8, !dbg !154
  store i64 %2, ptr %action, align 8, !dbg !154
  %out = alloca i64, align 8, !dbg !160
  %call = call i64 @List.new(), !dbg !160
  store i64 %call, ptr %out, align 8, !dbg !160, !tbaa !11
    #dbg_declare(ptr %out, !157, !DIExpression(), !161)
  %k = alloca i64, align 8, !dbg !162
  store i64 0, ptr %k, align 8, !dbg !162, !tbaa !11
    #dbg_declare(ptr %k, !158, !DIExpression(), !163)
  %p1 = load i64, ptr %p, align 8, !dbg !164, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !164
  %unit_actions = load i64, ptr %field, align 8, !dbg !164
  %xs = alloca i64, align 8, !dbg !164
  store i64 %unit_actions, ptr %xs, align 8, !dbg !164
    #dbg_declare(ptr %xs, !159, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !166, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %unit_actions), !dbg !166
  %lt = icmp slt i64 %k2, %tlen, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %k3 = load i64, ptr %k, align 8, !dbg !166, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !166, !tbaa !11
  %eq = icmp eq i64 %k3, %i4, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond5, label %then, label %else, !dbg !166

while.end:                                        ; preds = %while.cond
  %out13 = load i64, ptr %out, align 8, !dbg !167, !tbaa !11
  %p14 = load i64, ptr %p, align 8, !dbg !167, !tbaa !11
  %s.ptr15 = inttoptr i64 %p14 to ptr, !dbg !167
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 10, !dbg !167
  store i64 %out13, ptr %field16, align 8, !dbg !167
  ret i64 %out13, !dbg !167

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !166, !tbaa !11
  %action7 = load i64, ptr %action, align 8, !dbg !166, !tbaa !11
  %call8 = call i64 @List.push(i64 %out6, i64 %action7), !dbg !166
  br label %merge, !dbg !166

else:                                             ; preds = %while.body
  %out9 = load i64, ptr %out, align 8, !dbg !166, !tbaa !11
  %k10 = load i64, ptr %k, align 8, !dbg !166, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %unit_actions, i64 %k10), !dbg !166
  %call11 = call i64 @List.push(i64 %out9, i64 %tget), !dbg !166
  br label %merge, !dbg !166

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call11, %else ], !dbg !166
  %k12 = load i64, ptr %k, align 8, !dbg !168, !tbaa !11
  %add = add i64 %k12, 1, !dbg !168
  store i64 %add, ptr %k, align 8, !dbg !168, !tbaa !11
  br label %while.cond, !dbg !168
}

declare i64 @List.push(i64, i64)

define i64 @dots_to_slashes(i64 %0) !dbg !169 {
entry:
  %name = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %name, align 8, !dbg !167
  %out = alloca i64, align 8, !dbg !174
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !174, !tbaa !11
    #dbg_declare(ptr %out, !171, !DIExpression(), !175)
  %i = alloca i64, align 8, !dbg !176
  store i64 0, ptr %i, align 8, !dbg !176, !tbaa !11
    #dbg_declare(ptr %i, !172, !DIExpression(), !177)
  br label %while.cond, !dbg !178

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !178, !tbaa !11
  %name2 = load i64, ptr %name, align 8, !dbg !178, !tbaa !11
  %call = call i64 @len(i64 %name2), !dbg !178
  %lt = icmp slt i64 %i1, %call, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond, label %while.body, label %while.end, !dbg !178

while.body:                                       ; preds = %while.cond
  %name3 = load i64, ptr %name, align 8, !dbg !178, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !178, !tbaa !11
  %chr = call i64 @byte_at(i64 %name3, i64 %i4), !dbg !178
  %eq = icmp eq i64 %chr, 46, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond5, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  %out15 = load i64, ptr %out, align 8, !dbg !179, !tbaa !11
  ret i64 %out15, !dbg !179

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !180, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !180
  store i64 %concat, ptr %out, align 8, !dbg !180, !tbaa !11
  br label %merge, !dbg !180

else:                                             ; preds = %while.body
  %name7 = load i64, ptr %name, align 8, !dbg !181, !tbaa !11
  %i8 = load i64, ptr %i, align 8, !dbg !181, !tbaa !11
  %i9 = load i64, ptr %i, align 8, !dbg !181, !tbaa !11
  %add = add i64 %i9, 1, !dbg !181
  %call10 = call i64 @slice(i64 %name7, i64 %i8, i64 %add), !dbg !181
  %c = alloca i64, align 8, !dbg !181
  store i64 %call10, ptr %c, align 8, !dbg !181
    #dbg_declare(ptr %c, !173, !DIExpression(), !182)
  %out11 = load i64, ptr %out, align 8, !dbg !183, !tbaa !11
  %concat12 = call i64 @__vela_string_concat(i64 %out11, i64 %call10), !dbg !183
  store i64 %concat12, ptr %out, align 8, !dbg !183, !tbaa !11
  br label %merge, !dbg !183

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ %concat12, %else ], !dbg !183
  %i13 = load i64, ptr %i, align 8, !dbg !184, !tbaa !11
  %add14 = add i64 %i13, 1, !dbg !184
  store i64 %add14, ptr %i, align 8, !dbg !184, !tbaa !11
  br label %while.cond, !dbg !184
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @join_path(i64 %0, i64 %1) !dbg !185 {
entry:
  %a = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %a, align 8, !dbg !179
  %b = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %b, align 8, !dbg !179
  %a1 = load i64, ptr %a, align 8, !dbg !179, !tbaa !11
  %call = call i64 @len(i64 %a1), !dbg !179
  %eq = icmp eq i64 %call, 0, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !186, !tbaa !11
  ret i64 %b2, !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  %b3 = load i64, ptr %b, align 8, !dbg !186, !tbaa !11
  %call4 = call i64 @len(i64 %b3), !dbg !186
  %eq5 = icmp eq i64 %call4, 0, !dbg !186
  %eq.i646 = zext i1 %eq5 to i64, !dbg !186
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !186
  br i1 %cond7, label %then8, label %else9, !dbg !186

then8:                                            ; preds = %merge
  %a11 = load i64, ptr %a, align 8, !dbg !187, !tbaa !11
  ret i64 %a11, !dbg !187

else9:                                            ; preds = %merge
  br label %merge10, !dbg !187

merge10:                                          ; preds = %else9
  %a12 = load i64, ptr %a, align 8, !dbg !187, !tbaa !11
  %a13 = load i64, ptr %a, align 8, !dbg !187, !tbaa !11
  %call14 = call i64 @len(i64 %a13), !dbg !187
  %sub = sub i64 %call14, 1, !dbg !187
  %chr = call i64 @byte_at(i64 %a12, i64 %sub), !dbg !187
  %eq15 = icmp eq i64 %chr, 47, !dbg !187
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !187
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !187
  br i1 %cond17, label %then18, label %else19, !dbg !187

then18:                                           ; preds = %merge10
  %a21 = load i64, ptr %a, align 8, !dbg !188, !tbaa !11
  %b22 = load i64, ptr %b, align 8, !dbg !188, !tbaa !11
  %call23 = call i64 @__vela_string_concat(i64 %a21, i64 %b22), !dbg !188
  ret i64 %call23, !dbg !188

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !188

merge20:                                          ; preds = %else19
  %a24 = load i64, ptr %a, align 8, !dbg !189, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %a24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !189
  %b25 = load i64, ptr %b, align 8, !dbg !189, !tbaa !11
  %concat26 = call i64 @__vela_string_concat(i64 %concat, i64 %b25), !dbg !189
  ret i64 %concat26, !dbg !189
}

define internal i64 @_bp_ends_dot_vl(i64 %0) !dbg !190 {
entry:
  %s = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %s, align 8, !dbg !189
  %s1 = load i64, ptr %s, align 8, !dbg !193, !tbaa !11
  %call = call i64 @len(i64 %s1), !dbg !193
  %n = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %n, align 8, !dbg !193
    #dbg_declare(ptr %n, !192, !DIExpression(), !194)
  %lt = icmp slt i64 %call, 3, !dbg !193
  %lt.i64 = zext i1 %lt to i64, !dbg !193
  %cond = trunc i64 %lt.i64 to i1, !dbg !193
  br i1 %cond, label %then, label %else, !dbg !193

then:                                             ; preds = %entry
  ret i64 0, !dbg !195

else:                                             ; preds = %entry
  br label %merge, !dbg !195

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !195, !tbaa !11
  %sub = sub i64 %call, 3, !dbg !195
  %chr = call i64 @byte_at(i64 %s2, i64 %sub), !dbg !195
  %ne = icmp ne i64 %chr, 46, !dbg !195
  %ne.i64 = zext i1 %ne to i64, !dbg !195
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !195
  br i1 %cond3, label %then4, label %else5, !dbg !195

then4:                                            ; preds = %merge
  ret i64 0, !dbg !196

else5:                                            ; preds = %merge
  br label %merge6, !dbg !196

merge6:                                           ; preds = %else5
  %s7 = load i64, ptr %s, align 8, !dbg !196, !tbaa !11
  %sub8 = sub i64 %call, 2, !dbg !196
  %chr9 = call i64 @byte_at(i64 %s7, i64 %sub8), !dbg !196
  %ne10 = icmp ne i64 %chr9, 118, !dbg !196
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !196
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !196
  br i1 %cond12, label %then13, label %else14, !dbg !196

then13:                                           ; preds = %merge6
  ret i64 0, !dbg !197

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !197

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !197, !tbaa !11
  %sub17 = sub i64 %call, 1, !dbg !197
  %chr18 = call i64 @byte_at(i64 %s16, i64 %sub17), !dbg !197
  %ne19 = icmp ne i64 %chr18, 108, !dbg !197
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !197
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !197
  br i1 %cond21, label %then22, label %else23, !dbg !197

then22:                                           ; preds = %merge15
  ret i64 0, !dbg !198

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !198

merge24:                                          ; preds = %else23
  ret i64 1, !dbg !199
}

define internal i64 @_bp_mangle_basename(i64 %0) !dbg !200 {
entry:
  %input_path = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %input_path, align 8, !dbg !199
  %out = alloca i64, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !205, !tbaa !11
    #dbg_declare(ptr %out, !202, !DIExpression(), !206)
  %i = alloca i64, align 8, !dbg !207
  store i64 0, ptr %i, align 8, !dbg !207, !tbaa !11
    #dbg_declare(ptr %i, !203, !DIExpression(), !208)
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !209, !tbaa !11
  %input_path2 = load i64, ptr %input_path, align 8, !dbg !209, !tbaa !11
  %call = call i64 @len(i64 %input_path2), !dbg !209
  %lt = icmp slt i64 %i1, %call, !dbg !209
  %lt.i64 = zext i1 %lt to i64, !dbg !209
  %cond = trunc i64 %lt.i64 to i1, !dbg !209
  br i1 %cond, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %input_path3 = load i64, ptr %input_path, align 8, !dbg !209, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !209, !tbaa !11
  %chr = call i64 @byte_at(i64 %input_path3, i64 %i4), !dbg !209
  %eq = icmp eq i64 %chr, 47, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond5, label %then, label %else, !dbg !209

while.end:                                        ; preds = %while.cond
  %out15 = load i64, ptr %out, align 8, !dbg !210, !tbaa !11
  ret i64 %out15, !dbg !210

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !211, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !211
  store i64 %concat, ptr %out, align 8, !dbg !211, !tbaa !11
  br label %merge, !dbg !211

else:                                             ; preds = %while.body
  %input_path7 = load i64, ptr %input_path, align 8, !dbg !212, !tbaa !11
  %i8 = load i64, ptr %i, align 8, !dbg !212, !tbaa !11
  %i9 = load i64, ptr %i, align 8, !dbg !212, !tbaa !11
  %add = add i64 %i9, 1, !dbg !212
  %call10 = call i64 @slice(i64 %input_path7, i64 %i8, i64 %add), !dbg !212
  %c = alloca i64, align 8, !dbg !212
  store i64 %call10, ptr %c, align 8, !dbg !212
    #dbg_declare(ptr %c, !204, !DIExpression(), !213)
  %out11 = load i64, ptr %out, align 8, !dbg !214, !tbaa !11
  %concat12 = call i64 @__vela_string_concat(i64 %out11, i64 %call10), !dbg !214
  store i64 %concat12, ptr %out, align 8, !dbg !214, !tbaa !11
  br label %merge, !dbg !214

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ %concat12, %else ], !dbg !214
  %i13 = load i64, ptr %i, align 8, !dbg !215, !tbaa !11
  %add14 = add i64 %i13, 1, !dbg !215
  store i64 %add14, ptr %i, align 8, !dbg !215, !tbaa !11
  br label %while.cond, !dbg !215
}

define i64 @make_out_ll_path(i64 %0, i64 %1) !dbg !216 {
entry:
  %out_dir = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %out_dir, align 8, !dbg !210
  %input_path = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %input_path, align 8, !dbg !210
  %safe = alloca i64, align 8, !dbg !220
  %input_path1 = load i64, ptr %input_path, align 8, !dbg !220, !tbaa !11
  %call = call i64 @_bp_mangle_basename(i64 %input_path1), !dbg !220
  store i64 %call, ptr %safe, align 8, !dbg !220, !tbaa !11
    #dbg_declare(ptr %safe, !218, !DIExpression(), !221)
  %safe2 = load i64, ptr %safe, align 8, !dbg !220, !tbaa !11
  %call3 = call i64 @_bp_ends_dot_vl(i64 %safe2), !dbg !220
  %cond = trunc i64 %call3 to i1, !dbg !220
  br i1 %cond, label %then, label %else, !dbg !220

then:                                             ; preds = %entry
  %safe4 = load i64, ptr %safe, align 8, !dbg !222, !tbaa !11
  %safe5 = load i64, ptr %safe, align 8, !dbg !222, !tbaa !11
  %call6 = call i64 @len(i64 %safe5), !dbg !222
  %sub = sub i64 %call6, 3, !dbg !222
  %call7 = call i64 @slice(i64 %safe4, i64 0, i64 %sub), !dbg !222
  %stem = alloca i64, align 8, !dbg !222
  store i64 %call7, ptr %stem, align 8, !dbg !222
    #dbg_declare(ptr %stem, !219, !DIExpression(), !223)
  %concat = call i64 @__vela_string_concat(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !224
  store i64 %concat, ptr %safe, align 8, !dbg !224, !tbaa !11
  br label %merge, !dbg !224

else:                                             ; preds = %entry
  br label %merge, !dbg !224

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !224
  %out_dir8 = load i64, ptr %out_dir, align 8, !dbg !225, !tbaa !11
  %concat9 = call i64 @__vela_string_concat(i64 %out_dir8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !225
  %safe10 = load i64, ptr %safe, align 8, !dbg !225, !tbaa !11
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %safe10), !dbg !225
  ret i64 %concat11, !dbg !225
}

define i64 @make_out_meta_path(i64 %0, i64 %1) !dbg !226 {
entry:
  %out_dir = alloca i64, align 8, !dbg !225
  store i64 %0, ptr %out_dir, align 8, !dbg !225
  %input_path = alloca i64, align 8, !dbg !225
  store i64 %1, ptr %input_path, align 8, !dbg !225
  %safe = alloca i64, align 8, !dbg !230
  %input_path1 = load i64, ptr %input_path, align 8, !dbg !230, !tbaa !11
  %call = call i64 @_bp_mangle_basename(i64 %input_path1), !dbg !230
  store i64 %call, ptr %safe, align 8, !dbg !230, !tbaa !11
    #dbg_declare(ptr %safe, !228, !DIExpression(), !231)
  %safe2 = load i64, ptr %safe, align 8, !dbg !230, !tbaa !11
  %call3 = call i64 @_bp_ends_dot_vl(i64 %safe2), !dbg !230
  %cond = trunc i64 %call3 to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

then:                                             ; preds = %entry
  %safe4 = load i64, ptr %safe, align 8, !dbg !232, !tbaa !11
  %safe5 = load i64, ptr %safe, align 8, !dbg !232, !tbaa !11
  %call6 = call i64 @len(i64 %safe5), !dbg !232
  %sub = sub i64 %call6, 3, !dbg !232
  %call7 = call i64 @slice(i64 %safe4, i64 0, i64 %sub), !dbg !232
  %stem = alloca i64, align 8, !dbg !232
  store i64 %call7, ptr %stem, align 8, !dbg !232
    #dbg_declare(ptr %stem, !229, !DIExpression(), !233)
  %concat = call i64 @__vela_string_concat(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !234
  store i64 %concat, ptr %safe, align 8, !dbg !234, !tbaa !11
  br label %merge, !dbg !234

else:                                             ; preds = %entry
  br label %merge, !dbg !234

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !234
  %out_dir8 = load i64, ptr %out_dir, align 8, !dbg !235, !tbaa !11
  %concat9 = call i64 @__vela_string_concat(i64 %out_dir8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !235
  %safe10 = load i64, ptr %safe, align 8, !dbg !235, !tbaa !11
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %safe10), !dbg !235
  ret i64 %concat11, !dbg !235
}

define i64 @build_plan_add_unit(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !236 {
entry:
  %p = alloca i64, align 8, !dbg !235
  store i64 %0, ptr %p, align 8, !dbg !235
  %name = alloca i64, align 8, !dbg !235
  store i64 %1, ptr %name, align 8, !dbg !235
  %sources = alloca i64, align 8, !dbg !235
  store i64 %2, ptr %sources, align 8, !dbg !235
  %deps = alloca i64, align 8, !dbg !235
  store i64 %3, ptr %deps, align 8, !dbg !235
  %p1 = load i64, ptr %p, align 8, !dbg !235, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !235
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !235
  %units = load i64, ptr %field, align 8, !dbg !235
  %name2 = load i64, ptr %name, align 8, !dbg !235, !tbaa !11
  %call = call i64 @List.push(i64 %units, i64 %name2), !dbg !235
  %p3 = load i64, ptr %p, align 8, !dbg !235, !tbaa !11
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !235
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 10, !dbg !235
  %unit_actions = load i64, ptr %field5, align 8, !dbg !235
  %call6 = call i64 @build_action_local(), !dbg !235
  %call7 = call i64 @List.push(i64 %unit_actions, i64 %call6), !dbg !235
  %p8 = load i64, ptr %p, align 8, !dbg !235, !tbaa !11
  %s.ptr9 = inttoptr i64 %p8 to ptr, !dbg !235
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !235
  %unit_sources_count = load i64, ptr %field10, align 8, !dbg !235
  %sources11 = load i64, ptr %sources, align 8, !dbg !235, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %sources11), !dbg !235
  %call12 = call i64 @List.push(i64 %unit_sources_count, i64 %tlen), !dbg !235
  %p13 = load i64, ptr %p, align 8, !dbg !242, !tbaa !11
  %s.ptr14 = inttoptr i64 %p13 to ptr, !dbg !242
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !242
  %out_dir = load i64, ptr %field15, align 8, !dbg !242
  %od = alloca i64, align 8, !dbg !242
  store i64 %out_dir, ptr %od, align 8, !dbg !242
    #dbg_declare(ptr %od, !238, !DIExpression(), !243)
  %i = alloca i64, align 8, !dbg !244
  store i64 0, ptr %i, align 8, !dbg !244, !tbaa !11
    #dbg_declare(ptr %i, !239, !DIExpression(), !245)
  br label %while.cond, !dbg !246

while.cond:                                       ; preds = %while.body, %entry
  %i16 = load i64, ptr %i, align 8, !dbg !246, !tbaa !11
  %sources17 = load i64, ptr %sources, align 8, !dbg !246, !tbaa !11
  %tlen18 = call i64 @__typed_list_len(i64 %sources17), !dbg !246
  %lt = icmp slt i64 %i16, %tlen18, !dbg !246
  %lt.i64 = zext i1 %lt to i64, !dbg !246
  %cond = trunc i64 %lt.i64 to i1, !dbg !246
  br i1 %cond, label %while.body, label %while.end, !dbg !246

while.body:                                       ; preds = %while.cond
  %sources19 = load i64, ptr %sources, align 8, !dbg !247, !tbaa !11
  %i20 = load i64, ptr %i, align 8, !dbg !247, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %sources19, i64 %i20), !dbg !247
  %sp = alloca i64, align 8, !dbg !247
  store i64 %tget, ptr %sp, align 8, !dbg !247
    #dbg_declare(ptr %sp, !240, !DIExpression(), !248)
  %p21 = load i64, ptr %p, align 8, !dbg !247, !tbaa !11
  %s.ptr22 = inttoptr i64 %p21 to ptr, !dbg !247
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !247
  %unit_sources_flat = load i64, ptr %field23, align 8, !dbg !247
  %call24 = call i64 @List.push(i64 %unit_sources_flat, i64 %tget), !dbg !247
  %p25 = load i64, ptr %p, align 8, !dbg !247, !tbaa !11
  %s.ptr26 = inttoptr i64 %p25 to ptr, !dbg !247
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 8, !dbg !247
  %unit_out_lls_flat = load i64, ptr %field27, align 8, !dbg !247
  %call28 = call i64 @make_out_ll_path(i64 %out_dir, i64 %tget), !dbg !247
  %call29 = call i64 @List.push(i64 %unit_out_lls_flat, i64 %call28), !dbg !247
  %p30 = load i64, ptr %p, align 8, !dbg !247, !tbaa !11
  %s.ptr31 = inttoptr i64 %p30 to ptr, !dbg !247
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 9, !dbg !247
  %unit_out_metas_flat = load i64, ptr %field32, align 8, !dbg !247
  %call33 = call i64 @make_out_meta_path(i64 %out_dir, i64 %tget), !dbg !247
  %call34 = call i64 @List.push(i64 %unit_out_metas_flat, i64 %call33), !dbg !247
  %i35 = load i64, ptr %i, align 8, !dbg !249, !tbaa !11
  %add = add i64 %i35, 1, !dbg !249
  store i64 %add, ptr %i, align 8, !dbg !249, !tbaa !11
  br label %while.cond, !dbg !249

while.end:                                        ; preds = %while.cond
  %p36 = load i64, ptr %p, align 8, !dbg !249, !tbaa !11
  %s.ptr37 = inttoptr i64 %p36 to ptr, !dbg !249
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !249
  %unit_deps_count = load i64, ptr %field38, align 8, !dbg !249
  %deps39 = load i64, ptr %deps, align 8, !dbg !249, !tbaa !11
  %tlen40 = call i64 @__typed_list_len(i64 %deps39), !dbg !249
  %call41 = call i64 @List.push(i64 %unit_deps_count, i64 %tlen40), !dbg !249
  %j = alloca i64, align 8, !dbg !250
  store i64 0, ptr %j, align 8, !dbg !250, !tbaa !11
    #dbg_declare(ptr %j, !241, !DIExpression(), !251)
  br label %while.cond42, !dbg !252

while.cond42:                                     ; preds = %while.body43, %while.end
  %j45 = load i64, ptr %j, align 8, !dbg !252, !tbaa !11
  %deps46 = load i64, ptr %deps, align 8, !dbg !252, !tbaa !11
  %tlen47 = call i64 @__typed_list_len(i64 %deps46), !dbg !252
  %lt48 = icmp slt i64 %j45, %tlen47, !dbg !252
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !252
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !252
  br i1 %cond50, label %while.body43, label %while.end44, !dbg !252

while.body43:                                     ; preds = %while.cond42
  %p51 = load i64, ptr %p, align 8, !dbg !252, !tbaa !11
  %s.ptr52 = inttoptr i64 %p51 to ptr, !dbg !252
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 7, !dbg !252
  %unit_deps_flat = load i64, ptr %field53, align 8, !dbg !252
  %deps54 = load i64, ptr %deps, align 8, !dbg !252, !tbaa !11
  %j55 = load i64, ptr %j, align 8, !dbg !252, !tbaa !11
  %tget56 = call i64 @__typed_list_get_8(i64 %deps54, i64 %j55), !dbg !252
  %call57 = call i64 @List.push(i64 %unit_deps_flat, i64 %tget56), !dbg !252
  %j58 = load i64, ptr %j, align 8, !dbg !253, !tbaa !11
  %add59 = add i64 %j58, 1, !dbg !253
  store i64 %add59, ptr %j, align 8, !dbg !253, !tbaa !11
  br label %while.cond42, !dbg !253

while.end44:                                      ; preds = %while.cond42
  ret i64 0, !dbg !253
}

define internal i64 @find_unit_index(i64 %0, i64 %1) !dbg !254 {
entry:
  %units = alloca i64, align 8, !dbg !253
  store i64 %0, ptr %units, align 8, !dbg !253
  %name = alloca i64, align 8, !dbg !253
  store i64 %1, ptr %name, align 8, !dbg !253
  %i = alloca i64, align 8, !dbg !257
  store i64 0, ptr %i, align 8, !dbg !257, !tbaa !11
    #dbg_declare(ptr %i, !256, !DIExpression(), !258)
  br label %while.cond, !dbg !259

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !259, !tbaa !11
  %units2 = load i64, ptr %units, align 8, !dbg !259, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %units2), !dbg !259
  %lt = icmp slt i64 %i1, %tlen, !dbg !259
  %lt.i64 = zext i1 %lt to i64, !dbg !259
  %cond = trunc i64 %lt.i64 to i1, !dbg !259
  br i1 %cond, label %while.body, label %while.end, !dbg !259

while.body:                                       ; preds = %while.cond
  %units3 = load i64, ptr %units, align 8, !dbg !259, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !259, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %units3, i64 %i4), !dbg !259
  %name5 = load i64, ptr %name, align 8, !dbg !259, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !259
  %cond6 = trunc i64 %streq to i1, !dbg !259
  br i1 %cond6, label %then, label %else, !dbg !259

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !260

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !261, !tbaa !11
  ret i64 %i7, !dbg !261

else:                                             ; preds = %while.body
  br label %merge, !dbg !261

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !262, !tbaa !11
  %add = add i64 %i8, 1, !dbg !262
  store i64 %add, ptr %i, align 8, !dbg !262, !tbaa !11
  br label %while.cond, !dbg !262
}

declare i64 @str_eq(i64, i64)

define i64 @build_plan_topo_sort(i64 %0) !dbg !263 {
entry:
  %p = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %p, align 8, !dbg !260
  %p1 = load i64, ptr %p, align 8, !dbg !293, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !293
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !293
  %units = load i64, ptr %field, align 8, !dbg !293
  %n_units = alloca i64, align 8, !dbg !293
  store i64 %units, ptr %n_units, align 8, !dbg !293
    #dbg_declare(ptr %n_units, !265, !DIExpression(), !294)
  %tlen = call i64 @__typed_list_len(i64 %units), !dbg !295
  %n = alloca i64, align 8, !dbg !295
  store i64 %tlen, ptr %n, align 8, !dbg !295
    #dbg_declare(ptr %n, !266, !DIExpression(), !296)
  %eq = icmp eq i64 %tlen, 0, !dbg !295
  %eq.i64 = zext i1 %eq to i64, !dbg !295
  %cond = trunc i64 %eq.i64 to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  ret i64 0, !dbg !297

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else
  %edges_count = alloca i64, align 8, !dbg !298
  %call = call i64 @List.new(), !dbg !298
  store i64 %call, ptr %edges_count, align 8, !dbg !298, !tbaa !11
    #dbg_declare(ptr %edges_count, !267, !DIExpression(), !299)
  %edges_flat = alloca i64, align 8, !dbg !300
  %call2 = call i64 @List.new(), !dbg !300
  store i64 %call2, ptr %edges_flat, align 8, !dbg !300, !tbaa !11
    #dbg_declare(ptr %edges_flat, !268, !DIExpression(), !301)
  %indegree = alloca i64, align 8, !dbg !302
  %call3 = call i64 @List.new(), !dbg !302
  store i64 %call3, ptr %indegree, align 8, !dbg !302, !tbaa !11
    #dbg_declare(ptr %indegree, !269, !DIExpression(), !303)
  %u = alloca i64, align 8, !dbg !304
  store i64 0, ptr %u, align 8, !dbg !304, !tbaa !11
    #dbg_declare(ptr %u, !270, !DIExpression(), !305)
  br label %while.cond, !dbg !306

while.cond:                                       ; preds = %while.body, %merge
  %u4 = load i64, ptr %u, align 8, !dbg !306, !tbaa !11
  %lt = icmp slt i64 %u4, %tlen, !dbg !306
  %lt.i64 = zext i1 %lt to i64, !dbg !306
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !306
  br i1 %cond5, label %while.body, label %while.end, !dbg !306

while.body:                                       ; preds = %while.cond
  %indegree6 = load i64, ptr %indegree, align 8, !dbg !306, !tbaa !11
  %call7 = call i64 @List.push(i64 %indegree6, i64 0), !dbg !306
  %u8 = load i64, ptr %u, align 8, !dbg !307, !tbaa !11
  %add = add i64 %u8, 1, !dbg !307
  store i64 %add, ptr %u, align 8, !dbg !307, !tbaa !11
  br label %while.cond, !dbg !307

while.end:                                        ; preds = %while.cond
  %dc_local = alloca i64, align 8, !dbg !308
  %p9 = load i64, ptr %p, align 8, !dbg !308, !tbaa !11
  %s.ptr10 = inttoptr i64 %p9 to ptr, !dbg !308
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !308
  %unit_deps_count = load i64, ptr %field11, align 8, !dbg !308
  store i64 %unit_deps_count, ptr %dc_local, align 8, !dbg !308, !tbaa !11
    #dbg_declare(ptr %dc_local, !271, !DIExpression(), !309)
  %df_local = alloca i64, align 8, !dbg !310
  %p12 = load i64, ptr %p, align 8, !dbg !310, !tbaa !11
  %s.ptr13 = inttoptr i64 %p12 to ptr, !dbg !310
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 7, !dbg !310
  %unit_deps_flat = load i64, ptr %field14, align 8, !dbg !310
  store i64 %unit_deps_flat, ptr %df_local, align 8, !dbg !310, !tbaa !11
    #dbg_declare(ptr %df_local, !272, !DIExpression(), !311)
  %dep_base = alloca i64, align 8, !dbg !312
  store i64 0, ptr %dep_base, align 8, !dbg !312, !tbaa !11
    #dbg_declare(ptr %dep_base, !273, !DIExpression(), !313)
  store i64 0, ptr %u, align 8, !dbg !314, !tbaa !11
  br label %while.cond15, !dbg !315

while.cond15:                                     ; preds = %while.end26, %while.end
  %u18 = load i64, ptr %u, align 8, !dbg !315, !tbaa !11
  %lt19 = icmp slt i64 %u18, %tlen, !dbg !315
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !315
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !315
  br i1 %cond21, label %while.body16, label %while.end17, !dbg !315

while.body16:                                     ; preds = %while.cond15
  %dc_local22 = load i64, ptr %dc_local, align 8, !dbg !316, !tbaa !11
  %u23 = load i64, ptr %u, align 8, !dbg !316, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %dc_local22, i64 %u23), !dbg !316
  %cnt = alloca i64, align 8, !dbg !316
  store i64 %tget, ptr %cnt, align 8, !dbg !316
    #dbg_declare(ptr %cnt, !274, !DIExpression(), !317)
  %added = alloca i64, align 8, !dbg !318
  store i64 0, ptr %added, align 8, !dbg !318, !tbaa !11
    #dbg_declare(ptr %added, !275, !DIExpression(), !319)
  %k = alloca i64, align 8, !dbg !320
  store i64 0, ptr %k, align 8, !dbg !320, !tbaa !11
    #dbg_declare(ptr %k, !276, !DIExpression(), !321)
  br label %while.cond24, !dbg !322

while.end17:                                      ; preds = %while.cond15
  %order = alloca i64, align 8, !dbg !323
  %call66 = call i64 @List.new(), !dbg !323
  store i64 %call66, ptr %order, align 8, !dbg !323, !tbaa !11
    #dbg_declare(ptr %order, !280, !DIExpression(), !324)
  %queue = alloca i64, align 8, !dbg !325
  %call67 = call i64 @List.new(), !dbg !325
  store i64 %call67, ptr %queue, align 8, !dbg !325, !tbaa !11
    #dbg_declare(ptr %queue, !281, !DIExpression(), !326)
  %q_head = alloca i64, align 8, !dbg !327
  store i64 0, ptr %q_head, align 8, !dbg !327, !tbaa !11
    #dbg_declare(ptr %q_head, !282, !DIExpression(), !328)
  %v = alloca i64, align 8, !dbg !329
  store i64 0, ptr %v, align 8, !dbg !329, !tbaa !11
    #dbg_declare(ptr %v, !283, !DIExpression(), !330)
  br label %while.cond68, !dbg !331

while.cond24:                                     ; preds = %merge45, %while.body16
  %k27 = load i64, ptr %k, align 8, !dbg !322, !tbaa !11
  %lt28 = icmp slt i64 %k27, %tget, !dbg !322
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !322
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !322
  br i1 %cond30, label %while.body25, label %while.end26, !dbg !322

while.body25:                                     ; preds = %while.cond24
  %df_local31 = load i64, ptr %df_local, align 8, !dbg !332, !tbaa !11
  %dep_base32 = load i64, ptr %dep_base, align 8, !dbg !332, !tbaa !11
  %k33 = load i64, ptr %k, align 8, !dbg !332, !tbaa !11
  %add34 = add i64 %dep_base32, %k33, !dbg !332
  %tget35 = call i64 @__typed_list_get_8(i64 %df_local31, i64 %add34), !dbg !332
  %dep_name = alloca i64, align 8, !dbg !332
  store i64 %tget35, ptr %dep_name, align 8, !dbg !332
    #dbg_declare(ptr %dep_name, !277, !DIExpression(), !333)
  %p36 = load i64, ptr %p, align 8, !dbg !334, !tbaa !11
  %s.ptr37 = inttoptr i64 %p36 to ptr, !dbg !334
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !334
  %units39 = load i64, ptr %field38, align 8, !dbg !334
  %call40 = call i64 @find_unit_index(i64 %units39, i64 %tget35), !dbg !334
  %idx = alloca i64, align 8, !dbg !334
  store i64 %call40, ptr %idx, align 8, !dbg !334
    #dbg_declare(ptr %idx, !278, !DIExpression(), !335)
  %ge = icmp sge i64 %call40, 0, !dbg !334
  %ge.i64 = zext i1 %ge to i64, !dbg !334
  %and.l = trunc i64 %ge.i64 to i1, !dbg !334
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !334

while.end26:                                      ; preds = %while.cond24
  %edges_count59 = load i64, ptr %edges_count, align 8, !dbg !336, !tbaa !11
  %added60 = load i64, ptr %added, align 8, !dbg !336, !tbaa !11
  %call61 = call i64 @List.push(i64 %edges_count59, i64 %added60), !dbg !336
  %dep_base62 = load i64, ptr %dep_base, align 8, !dbg !337, !tbaa !11
  %add63 = add i64 %dep_base62, %tget, !dbg !337
  store i64 %add63, ptr %dep_base, align 8, !dbg !337, !tbaa !11
  %u64 = load i64, ptr %u, align 8, !dbg !338, !tbaa !11
  %add65 = add i64 %u64, 1, !dbg !338
  store i64 %add65, ptr %u, align 8, !dbg !338, !tbaa !11
  br label %while.cond15, !dbg !338

and.rhs:                                          ; preds = %while.body25
  %u41 = load i64, ptr %u, align 8, !dbg !334, !tbaa !11
  %ne = icmp ne i64 %call40, %u41, !dbg !334
  %ne.i64 = zext i1 %ne to i64, !dbg !334
  %and.r = trunc i64 %ne.i64 to i1, !dbg !334
  br label %and.merge, !dbg !334

and.merge:                                        ; preds = %and.rhs, %while.body25
  %and = phi i64 [ 0, %while.body25 ], [ %ne.i64, %and.rhs ], !dbg !334
  %cond42 = trunc i64 %and to i1, !dbg !334
  br i1 %cond42, label %then43, label %else44, !dbg !334

then43:                                           ; preds = %and.merge
  %edges_flat46 = load i64, ptr %edges_flat, align 8, !dbg !334, !tbaa !11
  %call47 = call i64 @List.push(i64 %edges_flat46, i64 %call40), !dbg !334
  %added48 = load i64, ptr %added, align 8, !dbg !339, !tbaa !11
  %add49 = add i64 %added48, 1, !dbg !339
  store i64 %add49, ptr %added, align 8, !dbg !339, !tbaa !11
  %indegree50 = load i64, ptr %indegree, align 8, !dbg !340, !tbaa !11
  %u51 = load i64, ptr %u, align 8, !dbg !340, !tbaa !11
  %idx52 = call i64 @List.__index(i64 %indegree50, i64 %u51), !dbg !340
  %cur = alloca i64, align 8, !dbg !340
  store i64 %idx52, ptr %cur, align 8, !dbg !340
    #dbg_declare(ptr %cur, !279, !DIExpression(), !341)
  %indegree53 = load i64, ptr %indegree, align 8, !dbg !342, !tbaa !11
  %ref = load ptr, ptr %indegree, align 8, !dbg !342, !tbaa !343
  %u54 = load i64, ptr %u, align 8, !dbg !342, !tbaa !11
  %add55 = add i64 %idx52, 1, !dbg !342
  %call56 = call i64 @list_set_i64(ptr %ref, i64 %u54, i64 %add55), !dbg !342
  store i64 %call56, ptr %indegree, align 8, !dbg !342, !tbaa !11
  br label %merge45, !dbg !342

else44:                                           ; preds = %and.merge
  br label %merge45, !dbg !342

merge45:                                          ; preds = %else44, %then43
  %ifval = phi i64 [ %call56, %then43 ], [ 0, %else44 ], !dbg !342
  %k57 = load i64, ptr %k, align 8, !dbg !336, !tbaa !11
  %add58 = add i64 %k57, 1, !dbg !336
  store i64 %add58, ptr %k, align 8, !dbg !336, !tbaa !11
  br label %while.cond24, !dbg !336

while.cond68:                                     ; preds = %merge83, %while.end17
  %v71 = load i64, ptr %v, align 8, !dbg !331, !tbaa !11
  %lt72 = icmp slt i64 %v71, %tlen, !dbg !331
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !331
  %cond74 = trunc i64 %lt.i6473 to i1, !dbg !331
  br i1 %cond74, label %while.body69, label %while.end70, !dbg !331

while.body69:                                     ; preds = %while.cond68
  %indegree75 = load i64, ptr %indegree, align 8, !dbg !345, !tbaa !11
  %v76 = load i64, ptr %v, align 8, !dbg !345, !tbaa !11
  %idx77 = call i64 @List.__index(i64 %indegree75, i64 %v76), !dbg !345
  %d = alloca i64, align 8, !dbg !345
  store i64 %idx77, ptr %d, align 8, !dbg !345
    #dbg_declare(ptr %d, !284, !DIExpression(), !346)
  %eq78 = icmp eq i64 %idx77, 0, !dbg !345
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !345
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !345
  br i1 %cond80, label %then81, label %else82, !dbg !345

while.end70:                                      ; preds = %while.cond68
  br label %while.cond90, !dbg !347

then81:                                           ; preds = %while.body69
  %queue84 = load i64, ptr %queue, align 8, !dbg !345, !tbaa !11
  %v85 = load i64, ptr %v, align 8, !dbg !345, !tbaa !11
  %call86 = call i64 @List.push(i64 %queue84, i64 %v85), !dbg !345
  br label %merge83, !dbg !345

else82:                                           ; preds = %while.body69
  br label %merge83, !dbg !345

merge83:                                          ; preds = %else82, %then81
  %ifval87 = phi i64 [ %call86, %then81 ], [ 0, %else82 ], !dbg !345
  %v88 = load i64, ptr %v, align 8, !dbg !348, !tbaa !11
  %add89 = add i64 %v88, 1, !dbg !348
  store i64 %add89, ptr %v, align 8, !dbg !348, !tbaa !11
  br label %while.cond68, !dbg !348

while.cond90:                                     ; preds = %while.end109, %while.end70
  %q_head93 = load i64, ptr %q_head, align 8, !dbg !347, !tbaa !11
  %queue94 = load i64, ptr %queue, align 8, !dbg !347, !tbaa !11
  %call95 = call i64 @List.len(i64 %queue94), !dbg !347
  %lt96 = icmp slt i64 %q_head93, %call95, !dbg !347
  %lt.i6497 = zext i1 %lt96 to i64, !dbg !347
  %cond98 = trunc i64 %lt.i6497 to i1, !dbg !347
  br i1 %cond98, label %while.body91, label %while.end92, !dbg !347

while.body91:                                     ; preds = %while.cond90
  %queue99 = load i64, ptr %queue, align 8, !dbg !349, !tbaa !11
  %q_head100 = load i64, ptr %q_head, align 8, !dbg !349, !tbaa !11
  %idx101 = call i64 @List.__index(i64 %queue99, i64 %q_head100), !dbg !349
  %cur102 = alloca i64, align 8, !dbg !349
  store i64 %idx101, ptr %cur102, align 8, !dbg !349
    #dbg_declare(ptr %cur102, !285, !DIExpression(), !350)
  %q_head103 = load i64, ptr %q_head, align 8, !dbg !351, !tbaa !11
  %add104 = add i64 %q_head103, 1, !dbg !351
  store i64 %add104, ptr %q_head, align 8, !dbg !351, !tbaa !11
  %order105 = load i64, ptr %order, align 8, !dbg !351, !tbaa !11
  %call106 = call i64 @List.push(i64 %order105, i64 %idx101), !dbg !351
  %w = alloca i64, align 8, !dbg !352
  store i64 0, ptr %w, align 8, !dbg !352, !tbaa !11
    #dbg_declare(ptr %w, !286, !DIExpression(), !353)
  %base_w = alloca i64, align 8, !dbg !354
  store i64 0, ptr %base_w, align 8, !dbg !354, !tbaa !11
    #dbg_declare(ptr %base_w, !287, !DIExpression(), !355)
  br label %while.cond107, !dbg !356

while.end92:                                      ; preds = %while.cond90
  %order159 = load i64, ptr %order, align 8, !dbg !357, !tbaa !11
  %call160 = call i64 @List.len(i64 %order159), !dbg !357
  %ne161 = icmp ne i64 %call160, %tlen, !dbg !357
  %ne.i64162 = zext i1 %ne161 to i64, !dbg !357
  %cond163 = trunc i64 %ne.i64162 to i1, !dbg !357
  br i1 %cond163, label %then164, label %else165, !dbg !357

while.cond107:                                    ; preds = %while.end119, %while.body91
  %w110 = load i64, ptr %w, align 8, !dbg !356, !tbaa !11
  %lt111 = icmp slt i64 %w110, %tlen, !dbg !356
  %lt.i64112 = zext i1 %lt111 to i64, !dbg !356
  %cond113 = trunc i64 %lt.i64112 to i1, !dbg !356
  br i1 %cond113, label %while.body108, label %while.end109, !dbg !356

while.body108:                                    ; preds = %while.cond107
  %edges_count114 = load i64, ptr %edges_count, align 8, !dbg !358, !tbaa !11
  %w115 = load i64, ptr %w, align 8, !dbg !358, !tbaa !11
  %idx116 = call i64 @List.__index(i64 %edges_count114, i64 %w115), !dbg !358
  %ec = alloca i64, align 8, !dbg !358
  store i64 %idx116, ptr %ec, align 8, !dbg !358
    #dbg_declare(ptr %ec, !288, !DIExpression(), !359)
  %e = alloca i64, align 8, !dbg !360
  store i64 0, ptr %e, align 8, !dbg !360, !tbaa !11
    #dbg_declare(ptr %e, !289, !DIExpression(), !361)
  br label %while.cond117, !dbg !362

while.end109:                                     ; preds = %while.cond107
  br label %while.cond90, !dbg !357

while.cond117:                                    ; preds = %merge134, %while.body108
  %e120 = load i64, ptr %e, align 8, !dbg !362, !tbaa !11
  %lt121 = icmp slt i64 %e120, %idx116, !dbg !362
  %lt.i64122 = zext i1 %lt121 to i64, !dbg !362
  %cond123 = trunc i64 %lt.i64122 to i1, !dbg !362
  br i1 %cond123, label %while.body118, label %while.end119, !dbg !362

while.body118:                                    ; preds = %while.cond117
  %edges_flat124 = load i64, ptr %edges_flat, align 8, !dbg !363, !tbaa !11
  %base_w125 = load i64, ptr %base_w, align 8, !dbg !363, !tbaa !11
  %e126 = load i64, ptr %e, align 8, !dbg !363, !tbaa !11
  %add127 = add i64 %base_w125, %e126, !dbg !363
  %idx128 = call i64 @List.__index(i64 %edges_flat124, i64 %add127), !dbg !363
  %dep_idx = alloca i64, align 8, !dbg !363
  store i64 %idx128, ptr %dep_idx, align 8, !dbg !363
    #dbg_declare(ptr %dep_idx, !290, !DIExpression(), !364)
  %eq129 = icmp eq i64 %idx128, %idx101, !dbg !363
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !363
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !363
  br i1 %cond131, label %then132, label %else133, !dbg !363

while.end119:                                     ; preds = %while.cond117
  %base_w155 = load i64, ptr %base_w, align 8, !dbg !365, !tbaa !11
  %add156 = add i64 %base_w155, %idx116, !dbg !365
  store i64 %add156, ptr %base_w, align 8, !dbg !365, !tbaa !11
  %w157 = load i64, ptr %w, align 8, !dbg !357, !tbaa !11
  %add158 = add i64 %w157, 1, !dbg !357
  store i64 %add158, ptr %w, align 8, !dbg !357, !tbaa !11
  br label %while.cond107, !dbg !357

then132:                                          ; preds = %while.body118
  %indegree135 = load i64, ptr %indegree, align 8, !dbg !366, !tbaa !11
  %w136 = load i64, ptr %w, align 8, !dbg !366, !tbaa !11
  %idx137 = call i64 @List.__index(i64 %indegree135, i64 %w136), !dbg !366
  %id = alloca i64, align 8, !dbg !366
  store i64 %idx137, ptr %id, align 8, !dbg !366
    #dbg_declare(ptr %id, !291, !DIExpression(), !367)
  %sub = sub i64 %idx137, 1, !dbg !368
  %new_id = alloca i64, align 8, !dbg !368
  store i64 %sub, ptr %new_id, align 8, !dbg !368
    #dbg_declare(ptr %new_id, !292, !DIExpression(), !369)
  %indegree138 = load i64, ptr %indegree, align 8, !dbg !370, !tbaa !11
  %ref139 = load ptr, ptr %indegree, align 8, !dbg !370, !tbaa !343
  %w140 = load i64, ptr %w, align 8, !dbg !370, !tbaa !11
  %call141 = call i64 @list_set_i64(ptr %ref139, i64 %w140, i64 %sub), !dbg !370
  store i64 %call141, ptr %indegree, align 8, !dbg !370, !tbaa !11
  %eq142 = icmp eq i64 %sub, 0, !dbg !370
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !370
  %cond144 = trunc i64 %eq.i64143 to i1, !dbg !370
  br i1 %cond144, label %then145, label %else146, !dbg !370

else133:                                          ; preds = %while.body118
  br label %merge134, !dbg !370

merge134:                                         ; preds = %else133, %merge147
  %ifval152 = phi i64 [ %ifval151, %merge147 ], [ 0, %else133 ], !dbg !370
  %e153 = load i64, ptr %e, align 8, !dbg !371, !tbaa !11
  %add154 = add i64 %e153, 1, !dbg !371
  store i64 %add154, ptr %e, align 8, !dbg !371, !tbaa !11
  br label %while.cond117, !dbg !371

then145:                                          ; preds = %then132
  %queue148 = load i64, ptr %queue, align 8, !dbg !370, !tbaa !11
  %w149 = load i64, ptr %w, align 8, !dbg !370, !tbaa !11
  %call150 = call i64 @List.push(i64 %queue148, i64 %w149), !dbg !370
  br label %merge147, !dbg !370

else146:                                          ; preds = %then132
  br label %merge147, !dbg !370

merge147:                                         ; preds = %else146, %then145
  %ifval151 = phi i64 [ %call150, %then145 ], [ 0, %else146 ], !dbg !370
  br label %merge134, !dbg !370

then164:                                          ; preds = %while.end92
  ret i64 -1, !dbg !372

else165:                                          ; preds = %while.end92
  br label %merge166, !dbg !372

merge166:                                         ; preds = %else165
  %p167 = load i64, ptr %p, align 8, !dbg !372, !tbaa !11
  %order168 = load i64, ptr %order, align 8, !dbg !372, !tbaa !11
  %ref169 = load ptr, ptr %order, align 8, !dbg !372, !tbaa !343
  %call170 = call i64 @reorder_plan(i64 %p167, ptr %ref169), !dbg !372
  ret i64 0, !dbg !373
}

declare i64 @List.__index(i64, i64)

define internal i64 @list_set_i64(i64 %0, i64 %1, i64 %2) !dbg !374 {
entry:
  %xs = alloca i64, align 8, !dbg !373
  store i64 %0, ptr %xs, align 8, !dbg !373
  %i = alloca i64, align 8, !dbg !373
  store i64 %1, ptr %i, align 8, !dbg !373
  %val = alloca i64, align 8, !dbg !373
  store i64 %2, ptr %val, align 8, !dbg !373
  %out = alloca i64, align 8, !dbg !378
  %call = call i64 @List.new(), !dbg !378
  store i64 %call, ptr %out, align 8, !dbg !378, !tbaa !11
    #dbg_declare(ptr %out, !376, !DIExpression(), !379)
  %k = alloca i64, align 8, !dbg !380
  store i64 0, ptr %k, align 8, !dbg !380, !tbaa !11
    #dbg_declare(ptr %k, !377, !DIExpression(), !381)
  br label %while.cond, !dbg !382

while.cond:                                       ; preds = %merge, %entry
  %k1 = load i64, ptr %k, align 8, !dbg !382, !tbaa !11
  %xs2 = load i64, ptr %xs, align 8, !dbg !382, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !382
  %lt = icmp slt i64 %k1, %tlen, !dbg !382
  %lt.i64 = zext i1 %lt to i64, !dbg !382
  %cond = trunc i64 %lt.i64 to i1, !dbg !382
  br i1 %cond, label %while.body, label %while.end, !dbg !382

while.body:                                       ; preds = %while.cond
  %k3 = load i64, ptr %k, align 8, !dbg !382, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !382, !tbaa !11
  %eq = icmp eq i64 %k3, %i4, !dbg !382
  %eq.i64 = zext i1 %eq to i64, !dbg !382
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !382
  br i1 %cond5, label %then, label %else, !dbg !382

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !383, !tbaa !11
  ret i64 %out14, !dbg !383

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !382, !tbaa !11
  %val7 = load i64, ptr %val, align 8, !dbg !382, !tbaa !11
  %call8 = call i64 @List.push(i64 %out6, i64 %val7), !dbg !382
  br label %merge, !dbg !382

else:                                             ; preds = %while.body
  %out9 = load i64, ptr %out, align 8, !dbg !382, !tbaa !11
  %xs10 = load i64, ptr %xs, align 8, !dbg !382, !tbaa !11
  %k11 = load i64, ptr %k, align 8, !dbg !382, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %xs10, i64 %k11), !dbg !382
  %call12 = call i64 @List.push(i64 %out9, i64 %tget), !dbg !382
  br label %merge, !dbg !382

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !382
  %k13 = load i64, ptr %k, align 8, !dbg !384, !tbaa !11
  %add = add i64 %k13, 1, !dbg !384
  store i64 %add, ptr %k, align 8, !dbg !384, !tbaa !11
  br label %while.cond, !dbg !384
}

declare i64 @List.len(i64)

define internal i64 @reorder_plan(i64 %0, i64 %1) !dbg !385 {
entry:
  %p = alloca i64, align 8, !dbg !383
  store i64 %0, ptr %p, align 8, !dbg !383
  %order = alloca i64, align 8, !dbg !383
  store i64 %1, ptr %order, align 8, !dbg !383
  %order1 = load i64, ptr %order, align 8, !dbg !417, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %order1), !dbg !417
  %n = alloca i64, align 8, !dbg !417
  store i64 %tlen, ptr %n, align 8, !dbg !417
    #dbg_declare(ptr %n, !387, !DIExpression(), !418)
  %old_units = alloca i64, align 8, !dbg !419
  %p2 = load i64, ptr %p, align 8, !dbg !419, !tbaa !11
  %s.ptr = inttoptr i64 %p2 to ptr, !dbg !419
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !419
  %units = load i64, ptr %field, align 8, !dbg !419
  store i64 %units, ptr %old_units, align 8, !dbg !419, !tbaa !11
    #dbg_declare(ptr %old_units, !388, !DIExpression(), !420)
  %old_sc = alloca i64, align 8, !dbg !421
  %p3 = load i64, ptr %p, align 8, !dbg !421, !tbaa !11
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !421
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !421
  %unit_sources_count = load i64, ptr %field5, align 8, !dbg !421
  store i64 %unit_sources_count, ptr %old_sc, align 8, !dbg !421, !tbaa !11
    #dbg_declare(ptr %old_sc, !389, !DIExpression(), !422)
  %old_sf = alloca i64, align 8, !dbg !423
  %p6 = load i64, ptr %p, align 8, !dbg !423, !tbaa !11
  %s.ptr7 = inttoptr i64 %p6 to ptr, !dbg !423
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !423
  %unit_sources_flat = load i64, ptr %field8, align 8, !dbg !423
  store i64 %unit_sources_flat, ptr %old_sf, align 8, !dbg !423, !tbaa !11
    #dbg_declare(ptr %old_sf, !390, !DIExpression(), !424)
  %old_dc = alloca i64, align 8, !dbg !425
  %p9 = load i64, ptr %p, align 8, !dbg !425, !tbaa !11
  %s.ptr10 = inttoptr i64 %p9 to ptr, !dbg !425
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !425
  %unit_deps_count = load i64, ptr %field11, align 8, !dbg !425
  store i64 %unit_deps_count, ptr %old_dc, align 8, !dbg !425, !tbaa !11
    #dbg_declare(ptr %old_dc, !391, !DIExpression(), !426)
  %old_df = alloca i64, align 8, !dbg !427
  %p12 = load i64, ptr %p, align 8, !dbg !427, !tbaa !11
  %s.ptr13 = inttoptr i64 %p12 to ptr, !dbg !427
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 7, !dbg !427
  %unit_deps_flat = load i64, ptr %field14, align 8, !dbg !427
  store i64 %unit_deps_flat, ptr %old_df, align 8, !dbg !427, !tbaa !11
    #dbg_declare(ptr %old_df, !392, !DIExpression(), !428)
  %old_oll = alloca i64, align 8, !dbg !429
  %p15 = load i64, ptr %p, align 8, !dbg !429, !tbaa !11
  %s.ptr16 = inttoptr i64 %p15 to ptr, !dbg !429
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 8, !dbg !429
  %unit_out_lls_flat = load i64, ptr %field17, align 8, !dbg !429
  store i64 %unit_out_lls_flat, ptr %old_oll, align 8, !dbg !429, !tbaa !11
    #dbg_declare(ptr %old_oll, !393, !DIExpression(), !430)
  %old_om = alloca i64, align 8, !dbg !431
  %p18 = load i64, ptr %p, align 8, !dbg !431, !tbaa !11
  %s.ptr19 = inttoptr i64 %p18 to ptr, !dbg !431
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 9, !dbg !431
  %unit_out_metas_flat = load i64, ptr %field20, align 8, !dbg !431
  store i64 %unit_out_metas_flat, ptr %old_om, align 8, !dbg !431, !tbaa !11
    #dbg_declare(ptr %old_om, !394, !DIExpression(), !432)
  %old_acts = alloca i64, align 8, !dbg !433
  %p21 = load i64, ptr %p, align 8, !dbg !433, !tbaa !11
  %s.ptr22 = inttoptr i64 %p21 to ptr, !dbg !433
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 10, !dbg !433
  %unit_actions = load i64, ptr %field23, align 8, !dbg !433
  store i64 %unit_actions, ptr %old_acts, align 8, !dbg !433, !tbaa !11
    #dbg_declare(ptr %old_acts, !395, !DIExpression(), !434)
  %src_base = alloca i64, align 8, !dbg !435
  %call = call i64 @List.new(), !dbg !435
  store i64 %call, ptr %src_base, align 8, !dbg !435, !tbaa !11
    #dbg_declare(ptr %src_base, !396, !DIExpression(), !436)
  %dep_base = alloca i64, align 8, !dbg !437
  %call24 = call i64 @List.new(), !dbg !437
  store i64 %call24, ptr %dep_base, align 8, !dbg !437, !tbaa !11
    #dbg_declare(ptr %dep_base, !397, !DIExpression(), !438)
  %sb = alloca i64, align 8, !dbg !439
  store i64 0, ptr %sb, align 8, !dbg !439, !tbaa !11
    #dbg_declare(ptr %sb, !398, !DIExpression(), !440)
  %db = alloca i64, align 8, !dbg !441
  store i64 0, ptr %db, align 8, !dbg !441, !tbaa !11
    #dbg_declare(ptr %db, !399, !DIExpression(), !442)
  %u = alloca i64, align 8, !dbg !443
  store i64 0, ptr %u, align 8, !dbg !443, !tbaa !11
    #dbg_declare(ptr %u, !400, !DIExpression(), !444)
  br label %while.cond, !dbg !445

while.cond:                                       ; preds = %while.body, %entry
  %u25 = load i64, ptr %u, align 8, !dbg !445, !tbaa !11
  %old_sc26 = load i64, ptr %old_sc, align 8, !dbg !445, !tbaa !11
  %tlen27 = call i64 @__typed_list_len(i64 %old_sc26), !dbg !445
  %lt = icmp slt i64 %u25, %tlen27, !dbg !445
  %lt.i64 = zext i1 %lt to i64, !dbg !445
  %cond = trunc i64 %lt.i64 to i1, !dbg !445
  br i1 %cond, label %while.body, label %while.end, !dbg !445

while.body:                                       ; preds = %while.cond
  %src_base28 = load i64, ptr %src_base, align 8, !dbg !445, !tbaa !11
  %sb29 = load i64, ptr %sb, align 8, !dbg !445, !tbaa !11
  %call30 = call i64 @List.push(i64 %src_base28, i64 %sb29), !dbg !445
  %dep_base31 = load i64, ptr %dep_base, align 8, !dbg !445, !tbaa !11
  %db32 = load i64, ptr %db, align 8, !dbg !445, !tbaa !11
  %call33 = call i64 @List.push(i64 %dep_base31, i64 %db32), !dbg !445
  %sb34 = load i64, ptr %sb, align 8, !dbg !446, !tbaa !11
  %old_sc35 = load i64, ptr %old_sc, align 8, !dbg !446, !tbaa !11
  %u36 = load i64, ptr %u, align 8, !dbg !446, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %old_sc35, i64 %u36), !dbg !446
  %add = add i64 %sb34, %tget, !dbg !446
  store i64 %add, ptr %sb, align 8, !dbg !446, !tbaa !11
  %db37 = load i64, ptr %db, align 8, !dbg !447, !tbaa !11
  %old_dc38 = load i64, ptr %old_dc, align 8, !dbg !447, !tbaa !11
  %u39 = load i64, ptr %u, align 8, !dbg !447, !tbaa !11
  %tget40 = call i64 @__typed_list_get_8(i64 %old_dc38, i64 %u39), !dbg !447
  %add41 = add i64 %db37, %tget40, !dbg !447
  store i64 %add41, ptr %db, align 8, !dbg !447, !tbaa !11
  %u42 = load i64, ptr %u, align 8, !dbg !448, !tbaa !11
  %add43 = add i64 %u42, 1, !dbg !448
  store i64 %add43, ptr %u, align 8, !dbg !448, !tbaa !11
  br label %while.cond, !dbg !448

while.end:                                        ; preds = %while.cond
  %new_units = alloca i64, align 8, !dbg !449
  %call44 = call i64 @List.new(), !dbg !449
  store i64 %call44, ptr %new_units, align 8, !dbg !449, !tbaa !11
    #dbg_declare(ptr %new_units, !401, !DIExpression(), !450)
  %new_sc = alloca i64, align 8, !dbg !451
  %call45 = call i64 @List.new(), !dbg !451
  store i64 %call45, ptr %new_sc, align 8, !dbg !451, !tbaa !11
    #dbg_declare(ptr %new_sc, !402, !DIExpression(), !452)
  %new_sf = alloca i64, align 8, !dbg !453
  %call46 = call i64 @List.new(), !dbg !453
  store i64 %call46, ptr %new_sf, align 8, !dbg !453, !tbaa !11
    #dbg_declare(ptr %new_sf, !403, !DIExpression(), !454)
  %new_dc = alloca i64, align 8, !dbg !455
  %call47 = call i64 @List.new(), !dbg !455
  store i64 %call47, ptr %new_dc, align 8, !dbg !455, !tbaa !11
    #dbg_declare(ptr %new_dc, !404, !DIExpression(), !456)
  %new_df = alloca i64, align 8, !dbg !457
  %call48 = call i64 @List.new(), !dbg !457
  store i64 %call48, ptr %new_df, align 8, !dbg !457, !tbaa !11
    #dbg_declare(ptr %new_df, !405, !DIExpression(), !458)
  %new_oll = alloca i64, align 8, !dbg !459
  %call49 = call i64 @List.new(), !dbg !459
  store i64 %call49, ptr %new_oll, align 8, !dbg !459, !tbaa !11
    #dbg_declare(ptr %new_oll, !406, !DIExpression(), !460)
  %new_om = alloca i64, align 8, !dbg !461
  %call50 = call i64 @List.new(), !dbg !461
  store i64 %call50, ptr %new_om, align 8, !dbg !461, !tbaa !11
    #dbg_declare(ptr %new_om, !407, !DIExpression(), !462)
  %new_acts = alloca i64, align 8, !dbg !463
  %call51 = call i64 @List.new(), !dbg !463
  store i64 %call51, ptr %new_acts, align 8, !dbg !463, !tbaa !11
    #dbg_declare(ptr %new_acts, !408, !DIExpression(), !464)
  %i = alloca i64, align 8, !dbg !465
  store i64 0, ptr %i, align 8, !dbg !465, !tbaa !11
    #dbg_declare(ptr %i, !409, !DIExpression(), !466)
  br label %while.cond52, !dbg !467

while.cond52:                                     ; preds = %while.end110, %while.end
  %i55 = load i64, ptr %i, align 8, !dbg !467, !tbaa !11
  %lt56 = icmp slt i64 %i55, %tlen, !dbg !467
  %lt.i6457 = zext i1 %lt56 to i64, !dbg !467
  %cond58 = trunc i64 %lt.i6457 to i1, !dbg !467
  br i1 %cond58, label %while.body53, label %while.end54, !dbg !467

while.body53:                                     ; preds = %while.cond52
  %order59 = load i64, ptr %order, align 8, !dbg !468, !tbaa !11
  %i60 = load i64, ptr %i, align 8, !dbg !468, !tbaa !11
  %tget61 = call i64 @__typed_list_get_8(i64 %order59, i64 %i60), !dbg !468
  %old_i = alloca i64, align 8, !dbg !468
  store i64 %tget61, ptr %old_i, align 8, !dbg !468
    #dbg_declare(ptr %old_i, !410, !DIExpression(), !469)
  %new_units62 = load i64, ptr %new_units, align 8, !dbg !468, !tbaa !11
  %old_units63 = load i64, ptr %old_units, align 8, !dbg !468, !tbaa !11
  %tget64 = call i64 @__typed_list_get_8(i64 %old_units63, i64 %tget61), !dbg !468
  %call65 = call i64 @List.push(i64 %new_units62, i64 %tget64), !dbg !468
  %new_acts66 = load i64, ptr %new_acts, align 8, !dbg !468, !tbaa !11
  %old_acts67 = load i64, ptr %old_acts, align 8, !dbg !468, !tbaa !11
  %tget68 = call i64 @__typed_list_get_8(i64 %old_acts67, i64 %tget61), !dbg !468
  %call69 = call i64 @List.push(i64 %new_acts66, i64 %tget68), !dbg !468
  %old_sc70 = load i64, ptr %old_sc, align 8, !dbg !470, !tbaa !11
  %tget71 = call i64 @__typed_list_get_8(i64 %old_sc70, i64 %tget61), !dbg !470
  %sc = alloca i64, align 8, !dbg !470
  store i64 %tget71, ptr %sc, align 8, !dbg !470
    #dbg_declare(ptr %sc, !411, !DIExpression(), !471)
  %new_sc72 = load i64, ptr %new_sc, align 8, !dbg !470, !tbaa !11
  %call73 = call i64 @List.push(i64 %new_sc72, i64 %tget71), !dbg !470
  %src_base74 = load i64, ptr %src_base, align 8, !dbg !472, !tbaa !11
  %idx = call i64 @List.__index(i64 %src_base74, i64 %tget61), !dbg !472
  %sb_i = alloca i64, align 8, !dbg !472
  store i64 %idx, ptr %sb_i, align 8, !dbg !472
    #dbg_declare(ptr %sb_i, !412, !DIExpression(), !473)
  %s = alloca i64, align 8, !dbg !474
  store i64 0, ptr %s, align 8, !dbg !474, !tbaa !11
    #dbg_declare(ptr %s, !413, !DIExpression(), !475)
  br label %while.cond75, !dbg !476

while.end54:                                      ; preds = %while.cond52
  %new_units125 = load i64, ptr %new_units, align 8, !dbg !477, !tbaa !11
  %p126 = load i64, ptr %p, align 8, !dbg !477, !tbaa !11
  %s.ptr127 = inttoptr i64 %p126 to ptr, !dbg !477
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 3, !dbg !477
  store i64 %new_units125, ptr %field128, align 8, !dbg !477
  %new_sc129 = load i64, ptr %new_sc, align 8, !dbg !478, !tbaa !11
  %p130 = load i64, ptr %p, align 8, !dbg !478, !tbaa !11
  %s.ptr131 = inttoptr i64 %p130 to ptr, !dbg !478
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 4, !dbg !478
  store i64 %new_sc129, ptr %field132, align 8, !dbg !478
  %new_sf133 = load i64, ptr %new_sf, align 8, !dbg !479, !tbaa !11
  %p134 = load i64, ptr %p, align 8, !dbg !479, !tbaa !11
  %s.ptr135 = inttoptr i64 %p134 to ptr, !dbg !479
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 5, !dbg !479
  store i64 %new_sf133, ptr %field136, align 8, !dbg !479
  %new_dc137 = load i64, ptr %new_dc, align 8, !dbg !480, !tbaa !11
  %p138 = load i64, ptr %p, align 8, !dbg !480, !tbaa !11
  %s.ptr139 = inttoptr i64 %p138 to ptr, !dbg !480
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 6, !dbg !480
  store i64 %new_dc137, ptr %field140, align 8, !dbg !480
  %new_df141 = load i64, ptr %new_df, align 8, !dbg !481, !tbaa !11
  %p142 = load i64, ptr %p, align 8, !dbg !481, !tbaa !11
  %s.ptr143 = inttoptr i64 %p142 to ptr, !dbg !481
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 7, !dbg !481
  store i64 %new_df141, ptr %field144, align 8, !dbg !481
  %new_oll145 = load i64, ptr %new_oll, align 8, !dbg !482, !tbaa !11
  %p146 = load i64, ptr %p, align 8, !dbg !482, !tbaa !11
  %s.ptr147 = inttoptr i64 %p146 to ptr, !dbg !482
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 8, !dbg !482
  store i64 %new_oll145, ptr %field148, align 8, !dbg !482
  %new_om149 = load i64, ptr %new_om, align 8, !dbg !483, !tbaa !11
  %p150 = load i64, ptr %p, align 8, !dbg !483, !tbaa !11
  %s.ptr151 = inttoptr i64 %p150 to ptr, !dbg !483
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 9, !dbg !483
  store i64 %new_om149, ptr %field152, align 8, !dbg !483
  %new_acts153 = load i64, ptr %new_acts, align 8, !dbg !484, !tbaa !11
  %p154 = load i64, ptr %p, align 8, !dbg !484, !tbaa !11
  %s.ptr155 = inttoptr i64 %p154 to ptr, !dbg !484
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 10, !dbg !484
  store i64 %new_acts153, ptr %field156, align 8, !dbg !484
  ret i64 %new_acts153, !dbg !484

while.cond75:                                     ; preds = %while.body76, %while.body53
  %s78 = load i64, ptr %s, align 8, !dbg !476, !tbaa !11
  %lt79 = icmp slt i64 %s78, %tget71, !dbg !476
  %lt.i6480 = zext i1 %lt79 to i64, !dbg !476
  %cond81 = trunc i64 %lt.i6480 to i1, !dbg !476
  br i1 %cond81, label %while.body76, label %while.end77, !dbg !476

while.body76:                                     ; preds = %while.cond75
  %new_sf82 = load i64, ptr %new_sf, align 8, !dbg !476, !tbaa !11
  %old_sf83 = load i64, ptr %old_sf, align 8, !dbg !476, !tbaa !11
  %s84 = load i64, ptr %s, align 8, !dbg !476, !tbaa !11
  %add85 = add i64 %idx, %s84, !dbg !476
  %tget86 = call i64 @__typed_list_get_8(i64 %old_sf83, i64 %add85), !dbg !476
  %call87 = call i64 @List.push(i64 %new_sf82, i64 %tget86), !dbg !476
  %new_oll88 = load i64, ptr %new_oll, align 8, !dbg !476, !tbaa !11
  %old_oll89 = load i64, ptr %old_oll, align 8, !dbg !476, !tbaa !11
  %s90 = load i64, ptr %s, align 8, !dbg !476, !tbaa !11
  %add91 = add i64 %idx, %s90, !dbg !476
  %tget92 = call i64 @__typed_list_get_8(i64 %old_oll89, i64 %add91), !dbg !476
  %call93 = call i64 @List.push(i64 %new_oll88, i64 %tget92), !dbg !476
  %new_om94 = load i64, ptr %new_om, align 8, !dbg !476, !tbaa !11
  %old_om95 = load i64, ptr %old_om, align 8, !dbg !476, !tbaa !11
  %s96 = load i64, ptr %s, align 8, !dbg !476, !tbaa !11
  %add97 = add i64 %idx, %s96, !dbg !476
  %tget98 = call i64 @__typed_list_get_8(i64 %old_om95, i64 %add97), !dbg !476
  %call99 = call i64 @List.push(i64 %new_om94, i64 %tget98), !dbg !476
  %s100 = load i64, ptr %s, align 8, !dbg !485, !tbaa !11
  %add101 = add i64 %s100, 1, !dbg !485
  store i64 %add101, ptr %s, align 8, !dbg !485, !tbaa !11
  br label %while.cond75, !dbg !485

while.end77:                                      ; preds = %while.cond75
  %old_dc102 = load i64, ptr %old_dc, align 8, !dbg !486, !tbaa !11
  %tget103 = call i64 @__typed_list_get_8(i64 %old_dc102, i64 %tget61), !dbg !486
  %dc = alloca i64, align 8, !dbg !486
  store i64 %tget103, ptr %dc, align 8, !dbg !486
    #dbg_declare(ptr %dc, !414, !DIExpression(), !487)
  %new_dc104 = load i64, ptr %new_dc, align 8, !dbg !486, !tbaa !11
  %call105 = call i64 @List.push(i64 %new_dc104, i64 %tget103), !dbg !486
  %dep_base106 = load i64, ptr %dep_base, align 8, !dbg !488, !tbaa !11
  %idx107 = call i64 @List.__index(i64 %dep_base106, i64 %tget61), !dbg !488
  %db_i = alloca i64, align 8, !dbg !488
  store i64 %idx107, ptr %db_i, align 8, !dbg !488
    #dbg_declare(ptr %db_i, !415, !DIExpression(), !489)
  %d = alloca i64, align 8, !dbg !490
  store i64 0, ptr %d, align 8, !dbg !490, !tbaa !11
    #dbg_declare(ptr %d, !416, !DIExpression(), !491)
  br label %while.cond108, !dbg !492

while.cond108:                                    ; preds = %while.body109, %while.end77
  %d111 = load i64, ptr %d, align 8, !dbg !492, !tbaa !11
  %lt112 = icmp slt i64 %d111, %tget103, !dbg !492
  %lt.i64113 = zext i1 %lt112 to i64, !dbg !492
  %cond114 = trunc i64 %lt.i64113 to i1, !dbg !492
  br i1 %cond114, label %while.body109, label %while.end110, !dbg !492

while.body109:                                    ; preds = %while.cond108
  %new_df115 = load i64, ptr %new_df, align 8, !dbg !492, !tbaa !11
  %old_df116 = load i64, ptr %old_df, align 8, !dbg !492, !tbaa !11
  %d117 = load i64, ptr %d, align 8, !dbg !492, !tbaa !11
  %add118 = add i64 %idx107, %d117, !dbg !492
  %tget119 = call i64 @__typed_list_get_8(i64 %old_df116, i64 %add118), !dbg !492
  %call120 = call i64 @List.push(i64 %new_df115, i64 %tget119), !dbg !492
  %d121 = load i64, ptr %d, align 8, !dbg !493, !tbaa !11
  %add122 = add i64 %d121, 1, !dbg !493
  store i64 %add122, ptr %d, align 8, !dbg !493, !tbaa !11
  br label %while.cond108, !dbg !493

while.end110:                                     ; preds = %while.cond108
  %i123 = load i64, ptr %i, align 8, !dbg !494, !tbaa !11
  %add124 = add i64 %i123, 1, !dbg !494
  store i64 %add124, ptr %i, align 8, !dbg !494, !tbaa !11
  br label %while.cond52, !dbg !494
}

define i64 @build_plan_format_dry_run(i64 %0) !dbg !495 {
entry:
  %p = alloca i64, align 8, !dbg !484
  store i64 %0, ptr %p, align 8, !dbg !484
  %out = alloca i64, align 8, !dbg !516
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !516, !tbaa !11
    #dbg_declare(ptr %out, !497, !DIExpression(), !517)
  %p1 = load i64, ptr %p, align 8, !dbg !518, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !518
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !518
  %project_root = load i64, ptr %field, align 8, !dbg !518
  %proj = alloca i64, align 8, !dbg !518
  store i64 %project_root, ptr %proj, align 8, !dbg !518
    #dbg_declare(ptr %proj, !498, !DIExpression(), !519)
  %p2 = load i64, ptr %p, align 8, !dbg !520, !tbaa !11
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !520
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !520
  %out_dir = load i64, ptr %field4, align 8, !dbg !520
  %odir = alloca i64, align 8, !dbg !520
  store i64 %out_dir, ptr %odir, align 8, !dbg !520
    #dbg_declare(ptr %odir, !499, !DIExpression(), !521)
  %out5 = load i64, ptr %out, align 8, !dbg !522, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !522
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 %project_root), !dbg !522
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !522
  store i64 %concat7, ptr %out, align 8, !dbg !522, !tbaa !11
  %out8 = load i64, ptr %out, align 8, !dbg !523, !tbaa !11
  %concat9 = call i64 @__vela_string_concat(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !523
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 %out_dir), !dbg !523
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !523
  store i64 %concat11, ptr %out, align 8, !dbg !523, !tbaa !11
  %cache_show = alloca i64, align 8, !dbg !524
  %p12 = load i64, ptr %p, align 8, !dbg !524, !tbaa !11
  %s.ptr13 = inttoptr i64 %p12 to ptr, !dbg !524
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !524
  %cache_dir = load i64, ptr %field14, align 8, !dbg !524
  store i64 %cache_dir, ptr %cache_show, align 8, !dbg !524, !tbaa !11
    #dbg_declare(ptr %cache_show, !500, !DIExpression(), !525)
  %cache_show15 = load i64, ptr %cache_show, align 8, !dbg !524, !tbaa !11
  %streq = call i64 @str_eq(i64 %cache_show15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !524
  %cond = trunc i64 %streq to i1, !dbg !524
  br i1 %cond, label %then, label %else, !dbg !524

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %cache_show, align 8, !dbg !526, !tbaa !11
  br label %merge, !dbg !526

else:                                             ; preds = %entry
  br label %merge, !dbg !526

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !526
  %out16 = load i64, ptr %out, align 8, !dbg !527, !tbaa !11
  %concat17 = call i64 @__vela_string_concat(i64 %out16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !527
  %cache_show18 = load i64, ptr %cache_show, align 8, !dbg !527, !tbaa !11
  %concat19 = call i64 @__vela_string_concat(i64 %concat17, i64 %cache_show18), !dbg !527
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !527
  store i64 %concat20, ptr %out, align 8, !dbg !527, !tbaa !11
  %p21 = load i64, ptr %p, align 8, !dbg !528, !tbaa !11
  %call = call i64 @build_plan_unit_count(i64 %p21), !dbg !528
  %n = alloca i64, align 8, !dbg !528
  store i64 %call, ptr %n, align 8, !dbg !528
    #dbg_declare(ptr %n, !501, !DIExpression(), !529)
  %call22 = call i64 @bp_i64_to_str(i64 %call), !dbg !530
  %n_str = alloca i64, align 8, !dbg !530
  store i64 %call22, ptr %n_str, align 8, !dbg !530
    #dbg_declare(ptr %n_str, !502, !DIExpression(), !531)
  %out23 = load i64, ptr %out, align 8, !dbg !532, !tbaa !11
  %concat24 = call i64 @__vela_string_concat(i64 %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !532
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 %call22), !dbg !532
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !532
  store i64 %concat26, ptr %out, align 8, !dbg !532, !tbaa !11
  %i = alloca i64, align 8, !dbg !533
  store i64 0, ptr %i, align 8, !dbg !533, !tbaa !11
    #dbg_declare(ptr %i, !503, !DIExpression(), !534)
  br label %while.cond, !dbg !535

while.cond:                                       ; preds = %while.end86, %merge
  %i27 = load i64, ptr %i, align 8, !dbg !535, !tbaa !11
  %lt = icmp slt i64 %i27, %call, !dbg !535
  %lt.i64 = zext i1 %lt to i64, !dbg !535
  %cond28 = trunc i64 %lt.i64 to i1, !dbg !535
  br i1 %cond28, label %while.body, label %while.end, !dbg !535

while.body:                                       ; preds = %while.cond
  %i29 = load i64, ptr %i, align 8, !dbg !536, !tbaa !11
  %call30 = call i64 @bp_i64_to_str(i64 %i29), !dbg !536
  %idx_str = alloca i64, align 8, !dbg !536
  store i64 %call30, ptr %idx_str, align 8, !dbg !536
    #dbg_declare(ptr %idx_str, !504, !DIExpression(), !537)
  %p31 = load i64, ptr %p, align 8, !dbg !538, !tbaa !11
  %i32 = load i64, ptr %i, align 8, !dbg !538, !tbaa !11
  %call33 = call i64 @build_plan_unit_name(i64 %p31, i64 %i32), !dbg !538
  %name = alloca i64, align 8, !dbg !538
  store i64 %call33, ptr %name, align 8, !dbg !538
    #dbg_declare(ptr %name, !505, !DIExpression(), !539)
  %p34 = load i64, ptr %p, align 8, !dbg !540, !tbaa !11
  %i35 = load i64, ptr %i, align 8, !dbg !540, !tbaa !11
  %call36 = call i64 @build_plan_unit_action(i64 %p34, i64 %i35), !dbg !540
  %act = alloca i64, align 8, !dbg !540
  store i64 %call36, ptr %act, align 8, !dbg !540
    #dbg_declare(ptr %act, !506, !DIExpression(), !541)
  %call37 = call i64 @build_action_name(i64 %call36), !dbg !542
  %act_str = alloca i64, align 8, !dbg !542
  store i64 %call37, ptr %act_str, align 8, !dbg !542
    #dbg_declare(ptr %act_str, !507, !DIExpression(), !543)
  %out38 = load i64, ptr %out, align 8, !dbg !544, !tbaa !11
  %concat39 = call i64 @__vela_string_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !544
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 %call30), !dbg !544
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !544
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 %call33), !dbg !544
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !544
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 %call37), !dbg !544
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !544
  store i64 %concat45, ptr %out, align 8, !dbg !544, !tbaa !11
  %out46 = load i64, ptr %out, align 8, !dbg !545, !tbaa !11
  %concat47 = call i64 @__vela_string_concat(i64 %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !545
  store i64 %concat47, ptr %out, align 8, !dbg !545, !tbaa !11
  %p48 = load i64, ptr %p, align 8, !dbg !546, !tbaa !11
  %i49 = load i64, ptr %i, align 8, !dbg !546, !tbaa !11
  %call50 = call i64 @build_plan_unit_source_count(i64 %p48, i64 %i49), !dbg !546
  %sc = alloca i64, align 8, !dbg !546
  store i64 %call50, ptr %sc, align 8, !dbg !546
    #dbg_declare(ptr %sc, !508, !DIExpression(), !547)
  %s = alloca i64, align 8, !dbg !548
  store i64 0, ptr %s, align 8, !dbg !548, !tbaa !11
    #dbg_declare(ptr %s, !509, !DIExpression(), !549)
  br label %while.cond51, !dbg !550

while.end:                                        ; preds = %while.cond
  %out103 = load i64, ptr %out, align 8, !dbg !551, !tbaa !11
  ret i64 %out103, !dbg !551

while.cond51:                                     ; preds = %while.body52, %while.body
  %s54 = load i64, ptr %s, align 8, !dbg !550, !tbaa !11
  %lt55 = icmp slt i64 %s54, %call50, !dbg !550
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !550
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !550
  br i1 %cond57, label %while.body52, label %while.end53, !dbg !550

while.body52:                                     ; preds = %while.cond51
  %p58 = load i64, ptr %p, align 8, !dbg !552, !tbaa !11
  %i59 = load i64, ptr %i, align 8, !dbg !552, !tbaa !11
  %s60 = load i64, ptr %s, align 8, !dbg !552, !tbaa !11
  %call61 = call i64 @build_plan_unit_source_at(i64 %p58, i64 %i59, i64 %s60), !dbg !552
  %sp = alloca i64, align 8, !dbg !552
  store i64 %call61, ptr %sp, align 8, !dbg !552
    #dbg_declare(ptr %sp, !510, !DIExpression(), !553)
  %p62 = load i64, ptr %p, align 8, !dbg !554, !tbaa !11
  %i63 = load i64, ptr %i, align 8, !dbg !554, !tbaa !11
  %s64 = load i64, ptr %s, align 8, !dbg !554, !tbaa !11
  %call65 = call i64 @build_plan_unit_out_ll_at(i64 %p62, i64 %i63, i64 %s64), !dbg !554
  %ll = alloca i64, align 8, !dbg !554
  store i64 %call65, ptr %ll, align 8, !dbg !554
    #dbg_declare(ptr %ll, !511, !DIExpression(), !555)
  %p66 = load i64, ptr %p, align 8, !dbg !556, !tbaa !11
  %i67 = load i64, ptr %i, align 8, !dbg !556, !tbaa !11
  %s68 = load i64, ptr %s, align 8, !dbg !556, !tbaa !11
  %call69 = call i64 @build_plan_unit_out_meta_at(i64 %p66, i64 %i67, i64 %s68), !dbg !556
  %mm = alloca i64, align 8, !dbg !556
  store i64 %call69, ptr %mm, align 8, !dbg !556
    #dbg_declare(ptr %mm, !512, !DIExpression(), !557)
  %out70 = load i64, ptr %out, align 8, !dbg !558, !tbaa !11
  %concat71 = call i64 @__vela_string_concat(i64 %out70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !558
  %concat72 = call i64 @__vela_string_concat(i64 %concat71, i64 %call61), !dbg !558
  %concat73 = call i64 @__vela_string_concat(i64 %concat72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !558
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 %call65), !dbg !558
  %concat75 = call i64 @__vela_string_concat(i64 %concat74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !558
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 %call69), !dbg !558
  %concat77 = call i64 @__vela_string_concat(i64 %concat76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !558
  store i64 %concat77, ptr %out, align 8, !dbg !558, !tbaa !11
  %s78 = load i64, ptr %s, align 8, !dbg !559, !tbaa !11
  %add = add i64 %s78, 1, !dbg !559
  store i64 %add, ptr %s, align 8, !dbg !559, !tbaa !11
  br label %while.cond51, !dbg !559

while.end53:                                      ; preds = %while.cond51
  %out79 = load i64, ptr %out, align 8, !dbg !560, !tbaa !11
  %concat80 = call i64 @__vela_string_concat(i64 %out79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !560
  store i64 %concat80, ptr %out, align 8, !dbg !560, !tbaa !11
  %p81 = load i64, ptr %p, align 8, !dbg !561, !tbaa !11
  %i82 = load i64, ptr %i, align 8, !dbg !561, !tbaa !11
  %call83 = call i64 @build_plan_unit_dep_count(i64 %p81, i64 %i82), !dbg !561
  %dc = alloca i64, align 8, !dbg !561
  store i64 %call83, ptr %dc, align 8, !dbg !561
    #dbg_declare(ptr %dc, !513, !DIExpression(), !562)
  %d = alloca i64, align 8, !dbg !563
  store i64 0, ptr %d, align 8, !dbg !563, !tbaa !11
    #dbg_declare(ptr %d, !514, !DIExpression(), !564)
  br label %while.cond84, !dbg !565

while.cond84:                                     ; preds = %while.body85, %while.end53
  %d87 = load i64, ptr %d, align 8, !dbg !565, !tbaa !11
  %lt88 = icmp slt i64 %d87, %call83, !dbg !565
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !565
  %cond90 = trunc i64 %lt.i6489 to i1, !dbg !565
  br i1 %cond90, label %while.body85, label %while.end86, !dbg !565

while.body85:                                     ; preds = %while.cond84
  %p91 = load i64, ptr %p, align 8, !dbg !566, !tbaa !11
  %i92 = load i64, ptr %i, align 8, !dbg !566, !tbaa !11
  %d93 = load i64, ptr %d, align 8, !dbg !566, !tbaa !11
  %call94 = call i64 @build_plan_unit_dep_at(i64 %p91, i64 %i92, i64 %d93), !dbg !566
  %dp = alloca i64, align 8, !dbg !566
  store i64 %call94, ptr %dp, align 8, !dbg !566
    #dbg_declare(ptr %dp, !515, !DIExpression(), !567)
  %out95 = load i64, ptr %out, align 8, !dbg !568, !tbaa !11
  %concat96 = call i64 @__vela_string_concat(i64 %out95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !568
  %concat97 = call i64 @__vela_string_concat(i64 %concat96, i64 %call94), !dbg !568
  %concat98 = call i64 @__vela_string_concat(i64 %concat97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !568
  store i64 %concat98, ptr %out, align 8, !dbg !568, !tbaa !11
  %d99 = load i64, ptr %d, align 8, !dbg !569, !tbaa !11
  %add100 = add i64 %d99, 1, !dbg !569
  store i64 %add100, ptr %d, align 8, !dbg !569, !tbaa !11
  br label %while.cond84, !dbg !569

while.end86:                                      ; preds = %while.cond84
  %i101 = load i64, ptr %i, align 8, !dbg !570, !tbaa !11
  %add102 = add i64 %i101, 1, !dbg !570
  store i64 %add102, ptr %i, align 8, !dbg !570, !tbaa !11
  br label %while.cond, !dbg !570
}

define internal i64 @bp_i64_to_str(i64 %0) !dbg !571 {
entry:
  %n = alloca i64, align 8, !dbg !551
  store i64 %0, ptr %n, align 8, !dbg !551
  %n1 = load i64, ptr %n, align 8, !dbg !551, !tbaa !11
  %eq = icmp eq i64 %n1, 0, !dbg !551
  %eq.i64 = zext i1 %eq to i64, !dbg !551
  %cond = trunc i64 %eq.i64 to i1, !dbg !551
  br i1 %cond, label %then, label %else, !dbg !551

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !578

else:                                             ; preds = %entry
  br label %merge, !dbg !578

merge:                                            ; preds = %else
  %v = alloca i64, align 8, !dbg !579
  %n2 = load i64, ptr %n, align 8, !dbg !579, !tbaa !11
  store i64 %n2, ptr %v, align 8, !dbg !579, !tbaa !11
    #dbg_declare(ptr %v, !573, !DIExpression(), !580)
  %neg = alloca i64, align 8, !dbg !581
  store i64 0, ptr %neg, align 8, !dbg !581, !tbaa !11
    #dbg_declare(ptr %neg, !574, !DIExpression(), !582)
  %v3 = load i64, ptr %v, align 8, !dbg !581, !tbaa !11
  %lt = icmp slt i64 %v3, 0, !dbg !581
  %lt.i64 = zext i1 %lt to i64, !dbg !581
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !581
  br i1 %cond4, label %then5, label %else6, !dbg !581

then5:                                            ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !583, !tbaa !11
  %v8 = load i64, ptr %v, align 8, !dbg !584, !tbaa !11
  %neg9 = sub i64 0, %v8, !dbg !584
  store i64 %neg9, ptr %v, align 8, !dbg !584, !tbaa !11
  br label %merge7, !dbg !584

else6:                                            ; preds = %merge
  br label %merge7, !dbg !584

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %neg9, %then5 ], [ 0, %else6 ], !dbg !584
  %digits = alloca i64, align 8, !dbg !585
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !585, !tbaa !11
    #dbg_declare(ptr %digits, !575, !DIExpression(), !586)
  br label %while.cond, !dbg !587

while.cond:                                       ; preds = %while.body, %merge7
  %v10 = load i64, ptr %v, align 8, !dbg !587, !tbaa !11
  %gt = icmp sgt i64 %v10, 0, !dbg !587
  %gt.i64 = zext i1 %gt to i64, !dbg !587
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !587
  br i1 %cond11, label %while.body, label %while.end, !dbg !587

while.body:                                       ; preds = %while.cond
  %v12 = load i64, ptr %v, align 8, !dbg !588, !tbaa !11
  %rem = srem i64 %v12, 10, !dbg !588
  %d = alloca i64, align 8, !dbg !588
  store i64 %rem, ptr %d, align 8, !dbg !588
    #dbg_declare(ptr %d, !576, !DIExpression(), !589)
  %call = call i64 @bp_digit_char(i64 %rem), !dbg !590
  %ch = alloca i64, align 8, !dbg !590
  store i64 %call, ptr %ch, align 8, !dbg !590
    #dbg_declare(ptr %ch, !577, !DIExpression(), !591)
  %digits13 = load i64, ptr %digits, align 8, !dbg !592, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %digits13), !dbg !592
  store i64 %concat, ptr %digits, align 8, !dbg !592, !tbaa !11
  %v14 = load i64, ptr %v, align 8, !dbg !593, !tbaa !11
  %div = sdiv i64 %v14, 10, !dbg !593
  store i64 %div, ptr %v, align 8, !dbg !593, !tbaa !11
  br label %while.cond, !dbg !593

while.end:                                        ; preds = %while.cond
  %neg15 = load i64, ptr %neg, align 8, !dbg !593, !tbaa !11
  %cond16 = trunc i64 %neg15 to i1, !dbg !593
  br i1 %cond16, label %then17, label %else18, !dbg !593

then17:                                           ; preds = %while.end
  %digits20 = load i64, ptr %digits, align 8, !dbg !594, !tbaa !11
  %concat21 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %digits20), !dbg !594
  ret i64 %concat21, !dbg !594

else18:                                           ; preds = %while.end
  br label %merge19, !dbg !594

merge19:                                          ; preds = %else18
  %digits22 = load i64, ptr %digits, align 8, !dbg !595, !tbaa !11
  ret i64 %digits22, !dbg !595
}

define internal i64 @bp_digit_char(i64 %0) !dbg !596 {
entry:
  %d = alloca i64, align 8, !dbg !595
  store i64 %0, ptr %d, align 8, !dbg !595
  %d1 = load i64, ptr %d, align 8, !dbg !595, !tbaa !11
  %eq = icmp eq i64 %d1, 0, !dbg !595
  %eq.i64 = zext i1 %eq to i64, !dbg !595
  %cond = trunc i64 %eq.i64 to i1, !dbg !595
  br i1 %cond, label %then, label %else, !dbg !595

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !597

else:                                             ; preds = %entry
  br label %merge, !dbg !597

merge:                                            ; preds = %else
  %d2 = load i64, ptr %d, align 8, !dbg !597, !tbaa !11
  %eq3 = icmp eq i64 %d2, 1, !dbg !597
  %eq.i644 = zext i1 %eq3 to i64, !dbg !597
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !597
  br i1 %cond5, label %then6, label %else7, !dbg !597

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !598

else7:                                            ; preds = %merge
  br label %merge8, !dbg !598

merge8:                                           ; preds = %else7
  %d9 = load i64, ptr %d, align 8, !dbg !598, !tbaa !11
  %eq10 = icmp eq i64 %d9, 2, !dbg !598
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !598
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !598
  br i1 %cond12, label %then13, label %else14, !dbg !598

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !599

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !599

merge15:                                          ; preds = %else14
  %d16 = load i64, ptr %d, align 8, !dbg !599, !tbaa !11
  %eq17 = icmp eq i64 %d16, 3, !dbg !599
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !599
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !599
  br i1 %cond19, label %then20, label %else21, !dbg !599

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !600

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !600

merge22:                                          ; preds = %else21
  %d23 = load i64, ptr %d, align 8, !dbg !600, !tbaa !11
  %eq24 = icmp eq i64 %d23, 4, !dbg !600
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !600
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !600
  br i1 %cond26, label %then27, label %else28, !dbg !600

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !601

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !601

merge29:                                          ; preds = %else28
  %d30 = load i64, ptr %d, align 8, !dbg !601, !tbaa !11
  %eq31 = icmp eq i64 %d30, 5, !dbg !601
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !601
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !601
  br i1 %cond33, label %then34, label %else35, !dbg !601

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !602

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !602

merge36:                                          ; preds = %else35
  %d37 = load i64, ptr %d, align 8, !dbg !602, !tbaa !11
  %eq38 = icmp eq i64 %d37, 6, !dbg !602
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !602
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !602
  br i1 %cond40, label %then41, label %else42, !dbg !602

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !603

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !603

merge43:                                          ; preds = %else42
  %d44 = load i64, ptr %d, align 8, !dbg !603, !tbaa !11
  %eq45 = icmp eq i64 %d44, 7, !dbg !603
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !603
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !603
  br i1 %cond47, label %then48, label %else49, !dbg !603

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !604

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !604

merge50:                                          ; preds = %else49
  %d51 = load i64, ptr %d, align 8, !dbg !604, !tbaa !11
  %eq52 = icmp eq i64 %d51, 8, !dbg !604
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !604
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !604
  br i1 %cond54, label %then55, label %else56, !dbg !604

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), !dbg !605

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !605

merge57:                                          ; preds = %else56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !606
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_plan.vl", directory: ".")
!2 = distinct !DISubprogram(name: "build_action_local", linkageName: "build_action_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 37, column: 35, scope: !2)
!6 = distinct !DISubprogram(name: "build_action_cache_hit", linkageName: "build_action_cache_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 38, column: 39, scope: !6)
!8 = distinct !DISubprogram(name: "build_action_remote", linkageName: "build_action_remote", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 39, column: 36, scope: !8)
!10 = distinct !DISubprogram(name: "build_action_name", linkageName: "build_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 42, column: 17, scope: !10)
!16 = !DILocation(line: 43, column: 17, scope: !10)
!17 = !DILocation(line: 44, column: 17, scope: !10)
!18 = !DILocation(line: 45, column: 5, scope: !10)
!19 = distinct !DISubprogram(name: "empty_build_plan", linkageName: "empty_build_plan", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 80, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "build_plan_set_paths", linkageName: "build_plan_set_paths", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 96, column: 20, scope: !21)
!23 = !DILocation(line: 97, column: 15, scope: !21)
!24 = !DILocation(line: 98, column: 17, scope: !21)
!25 = distinct !DISubprogram(name: "build_plan_project_root", linkageName: "build_plan_project_root", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = distinct !DISubprogram(name: "build_plan_out_dir", linkageName: "build_plan_out_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = distinct !DISubprogram(name: "build_plan_cache_dir", linkageName: "build_plan_cache_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = distinct !DISubprogram(name: "build_plan_unit_count", linkageName: "build_plan_unit_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "xs", scope: !28, file: !1, line: 106, type: !31)
!31 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!32 = !DILocation(line: 106, column: 5, scope: !28)
!33 = !DILocation(line: 106, scope: !28)
!34 = !DILocation(line: 107, column: 5, scope: !28)
!35 = distinct !DISubprogram(name: "build_plan_unit_name", linkageName: "build_plan_unit_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "xs", scope: !35, file: !1, line: 111, type: !31)
!38 = !DILocation(line: 111, column: 5, scope: !35)
!39 = !DILocation(line: 111, scope: !35)
!40 = !DILocation(line: 112, column: 33, scope: !35)
!41 = !DILocation(line: 113, column: 5, scope: !35)
!42 = distinct !DISubprogram(name: "build_plan_unit_source_count", linkageName: "build_plan_unit_source_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "cs", scope: !42, file: !1, line: 117, type: !31)
!45 = !DILocation(line: 117, column: 5, scope: !42)
!46 = !DILocation(line: 117, scope: !42)
!47 = !DILocation(line: 118, column: 33, scope: !42)
!48 = !DILocation(line: 119, column: 5, scope: !42)
!49 = distinct !DISubprogram(name: "build_plan_unit_source_at", linkageName: "build_plan_unit_source_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55}
!51 = !DILocalVariable(name: "cs", scope: !49, file: !1, line: 123, type: !31)
!52 = !DILocalVariable(name: "base", scope: !49, file: !1, line: 125, type: !31)
!53 = !DILocalVariable(name: "k", scope: !49, file: !1, line: 126, type: !31)
!54 = !DILocalVariable(name: "cnt", scope: !49, file: !1, line: 131, type: !31)
!55 = !DILocalVariable(name: "fs", scope: !49, file: !1, line: 133, type: !31)
!56 = !DILocation(line: 123, column: 5, scope: !49)
!57 = !DILocation(line: 123, scope: !49)
!58 = !DILocation(line: 124, column: 43, scope: !49)
!59 = !DILocation(line: 125, column: 5, scope: !49)
!60 = !DILocation(line: 125, scope: !49)
!61 = !DILocation(line: 126, column: 5, scope: !49)
!62 = !DILocation(line: 126, scope: !49)
!63 = !DILocation(line: 127, column: 5, scope: !49)
!64 = !DILocation(line: 128, column: 14, scope: !49)
!65 = !DILocation(line: 129, column: 11, scope: !49)
!66 = !DILocation(line: 131, column: 5, scope: !49)
!67 = !DILocation(line: 131, scope: !49)
!68 = !DILocation(line: 132, column: 36, scope: !49)
!69 = !DILocation(line: 133, column: 5, scope: !49)
!70 = !DILocation(line: 133, scope: !49)
!71 = !DILocation(line: 134, column: 5, scope: !49)
!72 = distinct !DISubprogram(name: "build_plan_unit_dep_count", linkageName: "build_plan_unit_dep_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74}
!74 = !DILocalVariable(name: "cs", scope: !72, file: !1, line: 138, type: !31)
!75 = !DILocation(line: 138, column: 5, scope: !72)
!76 = !DILocation(line: 138, scope: !72)
!77 = !DILocation(line: 139, column: 33, scope: !72)
!78 = !DILocation(line: 140, column: 5, scope: !72)
!79 = distinct !DISubprogram(name: "build_plan_unit_dep_at", linkageName: "build_plan_unit_dep_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84, !85}
!81 = !DILocalVariable(name: "cs", scope: !79, file: !1, line: 144, type: !31)
!82 = !DILocalVariable(name: "base", scope: !79, file: !1, line: 146, type: !31)
!83 = !DILocalVariable(name: "k", scope: !79, file: !1, line: 147, type: !31)
!84 = !DILocalVariable(name: "cnt", scope: !79, file: !1, line: 152, type: !31)
!85 = !DILocalVariable(name: "fs", scope: !79, file: !1, line: 154, type: !31)
!86 = !DILocation(line: 144, column: 5, scope: !79)
!87 = !DILocation(line: 144, scope: !79)
!88 = !DILocation(line: 145, column: 43, scope: !79)
!89 = !DILocation(line: 146, column: 5, scope: !79)
!90 = !DILocation(line: 146, scope: !79)
!91 = !DILocation(line: 147, column: 5, scope: !79)
!92 = !DILocation(line: 147, scope: !79)
!93 = !DILocation(line: 148, column: 5, scope: !79)
!94 = !DILocation(line: 149, column: 14, scope: !79)
!95 = !DILocation(line: 150, column: 11, scope: !79)
!96 = !DILocation(line: 152, column: 5, scope: !79)
!97 = !DILocation(line: 152, scope: !79)
!98 = !DILocation(line: 153, column: 36, scope: !79)
!99 = !DILocation(line: 154, column: 5, scope: !79)
!100 = !DILocation(line: 154, scope: !79)
!101 = !DILocation(line: 155, column: 5, scope: !79)
!102 = distinct !DISubprogram(name: "build_plan_unit_out_ll_at", linkageName: "build_plan_unit_out_ll_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106, !107, !108}
!104 = !DILocalVariable(name: "cs", scope: !102, file: !1, line: 159, type: !31)
!105 = !DILocalVariable(name: "base", scope: !102, file: !1, line: 161, type: !31)
!106 = !DILocalVariable(name: "k", scope: !102, file: !1, line: 162, type: !31)
!107 = !DILocalVariable(name: "cnt", scope: !102, file: !1, line: 167, type: !31)
!108 = !DILocalVariable(name: "fs", scope: !102, file: !1, line: 169, type: !31)
!109 = !DILocation(line: 159, column: 5, scope: !102)
!110 = !DILocation(line: 159, scope: !102)
!111 = !DILocation(line: 160, column: 43, scope: !102)
!112 = !DILocation(line: 161, column: 5, scope: !102)
!113 = !DILocation(line: 161, scope: !102)
!114 = !DILocation(line: 162, column: 5, scope: !102)
!115 = !DILocation(line: 162, scope: !102)
!116 = !DILocation(line: 163, column: 5, scope: !102)
!117 = !DILocation(line: 164, column: 14, scope: !102)
!118 = !DILocation(line: 165, column: 11, scope: !102)
!119 = !DILocation(line: 167, column: 5, scope: !102)
!120 = !DILocation(line: 167, scope: !102)
!121 = !DILocation(line: 168, column: 36, scope: !102)
!122 = !DILocation(line: 169, column: 5, scope: !102)
!123 = !DILocation(line: 169, scope: !102)
!124 = !DILocation(line: 170, column: 5, scope: !102)
!125 = distinct !DISubprogram(name: "build_plan_unit_out_meta_at", linkageName: "build_plan_unit_out_meta_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130, !131}
!127 = !DILocalVariable(name: "cs", scope: !125, file: !1, line: 174, type: !31)
!128 = !DILocalVariable(name: "base", scope: !125, file: !1, line: 176, type: !31)
!129 = !DILocalVariable(name: "k", scope: !125, file: !1, line: 177, type: !31)
!130 = !DILocalVariable(name: "cnt", scope: !125, file: !1, line: 182, type: !31)
!131 = !DILocalVariable(name: "fs", scope: !125, file: !1, line: 184, type: !31)
!132 = !DILocation(line: 174, column: 5, scope: !125)
!133 = !DILocation(line: 174, scope: !125)
!134 = !DILocation(line: 175, column: 43, scope: !125)
!135 = !DILocation(line: 176, column: 5, scope: !125)
!136 = !DILocation(line: 176, scope: !125)
!137 = !DILocation(line: 177, column: 5, scope: !125)
!138 = !DILocation(line: 177, scope: !125)
!139 = !DILocation(line: 178, column: 5, scope: !125)
!140 = !DILocation(line: 179, column: 14, scope: !125)
!141 = !DILocation(line: 180, column: 11, scope: !125)
!142 = !DILocation(line: 182, column: 5, scope: !125)
!143 = !DILocation(line: 182, scope: !125)
!144 = !DILocation(line: 183, column: 36, scope: !125)
!145 = !DILocation(line: 184, column: 5, scope: !125)
!146 = !DILocation(line: 184, scope: !125)
!147 = !DILocation(line: 185, column: 5, scope: !125)
!148 = distinct !DISubprogram(name: "build_plan_unit_action", linkageName: "build_plan_unit_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150}
!150 = !DILocalVariable(name: "xs", scope: !148, file: !1, line: 189, type: !31)
!151 = !DILocation(line: 189, column: 5, scope: !148)
!152 = !DILocation(line: 189, scope: !148)
!153 = !DILocation(line: 190, column: 33, scope: !148)
!154 = !DILocation(line: 191, column: 5, scope: !148)
!155 = distinct !DISubprogram(name: "build_plan_unit_set_action", linkageName: "build_plan_unit_set_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159}
!157 = !DILocalVariable(name: "out", scope: !155, file: !1, line: 196, type: !31)
!158 = !DILocalVariable(name: "k", scope: !155, file: !1, line: 197, type: !31)
!159 = !DILocalVariable(name: "xs", scope: !155, file: !1, line: 198, type: !31)
!160 = !DILocation(line: 196, column: 5, scope: !155)
!161 = !DILocation(line: 196, scope: !155)
!162 = !DILocation(line: 197, column: 5, scope: !155)
!163 = !DILocation(line: 197, scope: !155)
!164 = !DILocation(line: 198, column: 5, scope: !155)
!165 = !DILocation(line: 198, scope: !155)
!166 = !DILocation(line: 199, column: 5, scope: !155)
!167 = !DILocation(line: 207, column: 20, scope: !155)
!168 = !DILocation(line: 205, column: 11, scope: !155)
!169 = distinct !DISubprogram(name: "dots_to_slashes", linkageName: "dots_to_slashes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172, !173}
!171 = !DILocalVariable(name: "out", scope: !169, file: !1, line: 212, type: !31)
!172 = !DILocalVariable(name: "i", scope: !169, file: !1, line: 213, type: !31)
!173 = !DILocalVariable(name: "c", scope: !169, file: !1, line: 218, type: !31)
!174 = !DILocation(line: 212, column: 5, scope: !169)
!175 = !DILocation(line: 212, scope: !169)
!176 = !DILocation(line: 213, column: 5, scope: !169)
!177 = !DILocation(line: 213, scope: !169)
!178 = !DILocation(line: 214, column: 5, scope: !169)
!179 = !DILocation(line: 223, column: 5, scope: !169)
!180 = !DILocation(line: 216, column: 17, scope: !169)
!181 = !DILocation(line: 218, column: 13, scope: !169)
!182 = !DILocation(line: 218, scope: !169)
!183 = !DILocation(line: 219, column: 17, scope: !169)
!184 = !DILocation(line: 221, column: 11, scope: !169)
!185 = distinct !DISubprogram(name: "join_path", linkageName: "join_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 227, column: 23, scope: !185)
!187 = !DILocation(line: 228, column: 23, scope: !185)
!188 = !DILocation(line: 229, column: 31, scope: !185)
!189 = !DILocation(line: 230, column: 5, scope: !185)
!190 = distinct !DISubprogram(name: "_bp_ends_dot_vl", linkageName: "_bp_ends_dot_vl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192}
!192 = !DILocalVariable(name: "n", scope: !190, file: !1, line: 242, type: !31)
!193 = !DILocation(line: 242, column: 5, scope: !190)
!194 = !DILocation(line: 242, scope: !190)
!195 = !DILocation(line: 243, column: 16, scope: !190)
!196 = !DILocation(line: 244, column: 25, scope: !190)
!197 = !DILocation(line: 245, column: 26, scope: !190)
!198 = !DILocation(line: 246, column: 26, scope: !190)
!199 = !DILocation(line: 247, column: 5, scope: !190)
!200 = distinct !DISubprogram(name: "_bp_mangle_basename", linkageName: "_bp_mangle_basename", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202, !203, !204}
!202 = !DILocalVariable(name: "out", scope: !200, file: !1, line: 251, type: !31)
!203 = !DILocalVariable(name: "i", scope: !200, file: !1, line: 252, type: !31)
!204 = !DILocalVariable(name: "c", scope: !200, file: !1, line: 257, type: !31)
!205 = !DILocation(line: 251, column: 5, scope: !200)
!206 = !DILocation(line: 251, scope: !200)
!207 = !DILocation(line: 252, column: 5, scope: !200)
!208 = !DILocation(line: 252, scope: !200)
!209 = !DILocation(line: 253, column: 5, scope: !200)
!210 = !DILocation(line: 262, column: 5, scope: !200)
!211 = !DILocation(line: 255, column: 17, scope: !200)
!212 = !DILocation(line: 257, column: 13, scope: !200)
!213 = !DILocation(line: 257, scope: !200)
!214 = !DILocation(line: 258, column: 17, scope: !200)
!215 = !DILocation(line: 260, column: 11, scope: !200)
!216 = distinct !DISubprogram(name: "make_out_ll_path", linkageName: "make_out_ll_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "safe", scope: !216, file: !1, line: 266, type: !31)
!219 = !DILocalVariable(name: "stem", scope: !216, file: !1, line: 268, type: !31)
!220 = !DILocation(line: 266, column: 5, scope: !216)
!221 = !DILocation(line: 266, scope: !216)
!222 = !DILocation(line: 268, column: 9, scope: !216)
!223 = !DILocation(line: 268, scope: !216)
!224 = !DILocation(line: 269, column: 14, scope: !216)
!225 = !DILocation(line: 271, column: 5, scope: !216)
!226 = distinct !DISubprogram(name: "make_out_meta_path", linkageName: "make_out_meta_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228, !229}
!228 = !DILocalVariable(name: "safe", scope: !226, file: !1, line: 275, type: !31)
!229 = !DILocalVariable(name: "stem", scope: !226, file: !1, line: 277, type: !31)
!230 = !DILocation(line: 275, column: 5, scope: !226)
!231 = !DILocation(line: 275, scope: !226)
!232 = !DILocation(line: 277, column: 9, scope: !226)
!233 = !DILocation(line: 277, scope: !226)
!234 = !DILocation(line: 278, column: 14, scope: !226)
!235 = !DILocation(line: 280, column: 5, scope: !226)
!236 = distinct !DISubprogram(name: "build_plan_add_unit", linkageName: "build_plan_add_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !237)
!237 = !{!238, !239, !240, !241}
!238 = !DILocalVariable(name: "od", scope: !236, file: !1, line: 287, type: !31)
!239 = !DILocalVariable(name: "i", scope: !236, file: !1, line: 288, type: !31)
!240 = !DILocalVariable(name: "sp", scope: !236, file: !1, line: 290, type: !31)
!241 = !DILocalVariable(name: "j", scope: !236, file: !1, line: 297, type: !31)
!242 = !DILocation(line: 287, column: 5, scope: !236)
!243 = !DILocation(line: 287, scope: !236)
!244 = !DILocation(line: 288, column: 5, scope: !236)
!245 = !DILocation(line: 288, scope: !236)
!246 = !DILocation(line: 289, column: 5, scope: !236)
!247 = !DILocation(line: 290, column: 9, scope: !236)
!248 = !DILocation(line: 290, scope: !236)
!249 = !DILocation(line: 294, column: 11, scope: !236)
!250 = !DILocation(line: 297, column: 5, scope: !236)
!251 = !DILocation(line: 297, scope: !236)
!252 = !DILocation(line: 298, column: 5, scope: !236)
!253 = !DILocation(line: 300, column: 11, scope: !236)
!254 = distinct !DISubprogram(name: "find_unit_index", linkageName: "find_unit_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256}
!256 = !DILocalVariable(name: "i", scope: !254, file: !1, line: 315, type: !31)
!257 = !DILocation(line: 315, column: 5, scope: !254)
!258 = !DILocation(line: 315, scope: !254)
!259 = !DILocation(line: 316, column: 5, scope: !254)
!260 = !DILocation(line: 320, column: 5, scope: !254)
!261 = !DILocation(line: 317, column: 31, scope: !254)
!262 = !DILocation(line: 318, column: 11, scope: !254)
!263 = distinct !DISubprogram(name: "build_plan_topo_sort", linkageName: "build_plan_topo_sort", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !264)
!264 = !{!265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292}
!265 = !DILocalVariable(name: "n_units", scope: !263, file: !1, line: 324, type: !31)
!266 = !DILocalVariable(name: "n", scope: !263, file: !1, line: 325, type: !31)
!267 = !DILocalVariable(name: "edges_count", scope: !263, file: !1, line: 330, type: !31)
!268 = !DILocalVariable(name: "edges_flat", scope: !263, file: !1, line: 331, type: !31)
!269 = !DILocalVariable(name: "indegree", scope: !263, file: !1, line: 332, type: !31)
!270 = !DILocalVariable(name: "u", scope: !263, file: !1, line: 334, type: !31)
!271 = !DILocalVariable(name: "dc_local", scope: !263, file: !1, line: 341, type: !31)
!272 = !DILocalVariable(name: "df_local", scope: !263, file: !1, line: 342, type: !31)
!273 = !DILocalVariable(name: "dep_base", scope: !263, file: !1, line: 343, type: !31)
!274 = !DILocalVariable(name: "cnt", scope: !263, file: !1, line: 346, type: !31)
!275 = !DILocalVariable(name: "added", scope: !263, file: !1, line: 347, type: !31)
!276 = !DILocalVariable(name: "k", scope: !263, file: !1, line: 348, type: !31)
!277 = !DILocalVariable(name: "dep_name", scope: !263, file: !1, line: 350, type: !31)
!278 = !DILocalVariable(name: "idx", scope: !263, file: !1, line: 351, type: !31)
!279 = !DILocalVariable(name: "cur", scope: !263, file: !1, line: 359, type: !31)
!280 = !DILocalVariable(name: "order", scope: !263, file: !1, line: 371, type: !31)
!281 = !DILocalVariable(name: "queue", scope: !263, file: !1, line: 372, type: !31)
!282 = !DILocalVariable(name: "q_head", scope: !263, file: !1, line: 373, type: !31)
!283 = !DILocalVariable(name: "v", scope: !263, file: !1, line: 374, type: !31)
!284 = !DILocalVariable(name: "d", scope: !263, file: !1, line: 376, type: !31)
!285 = !DILocalVariable(name: "cur", scope: !263, file: !1, line: 382, type: !31)
!286 = !DILocalVariable(name: "w", scope: !263, file: !1, line: 387, type: !31)
!287 = !DILocalVariable(name: "base_w", scope: !263, file: !1, line: 388, type: !31)
!288 = !DILocalVariable(name: "ec", scope: !263, file: !1, line: 390, type: !31)
!289 = !DILocalVariable(name: "e", scope: !263, file: !1, line: 391, type: !31)
!290 = !DILocalVariable(name: "dep_idx", scope: !263, file: !1, line: 393, type: !31)
!291 = !DILocalVariable(name: "id", scope: !263, file: !1, line: 395, type: !31)
!292 = !DILocalVariable(name: "new_id", scope: !263, file: !1, line: 396, type: !31)
!293 = !DILocation(line: 324, column: 5, scope: !263)
!294 = !DILocation(line: 324, scope: !263)
!295 = !DILocation(line: 325, column: 5, scope: !263)
!296 = !DILocation(line: 325, scope: !263)
!297 = !DILocation(line: 326, column: 17, scope: !263)
!298 = !DILocation(line: 330, column: 5, scope: !263)
!299 = !DILocation(line: 330, scope: !263)
!300 = !DILocation(line: 331, column: 5, scope: !263)
!301 = !DILocation(line: 331, scope: !263)
!302 = !DILocation(line: 332, column: 5, scope: !263)
!303 = !DILocation(line: 332, scope: !263)
!304 = !DILocation(line: 334, column: 5, scope: !263)
!305 = !DILocation(line: 334, scope: !263)
!306 = !DILocation(line: 335, column: 5, scope: !263)
!307 = !DILocation(line: 337, column: 11, scope: !263)
!308 = !DILocation(line: 341, column: 5, scope: !263)
!309 = !DILocation(line: 341, scope: !263)
!310 = !DILocation(line: 342, column: 5, scope: !263)
!311 = !DILocation(line: 342, scope: !263)
!312 = !DILocation(line: 343, column: 5, scope: !263)
!313 = !DILocation(line: 343, scope: !263)
!314 = !DILocation(line: 344, column: 7, scope: !263)
!315 = !DILocation(line: 345, column: 5, scope: !263)
!316 = !DILocation(line: 346, column: 9, scope: !263)
!317 = !DILocation(line: 346, scope: !263)
!318 = !DILocation(line: 347, column: 9, scope: !263)
!319 = !DILocation(line: 347, scope: !263)
!320 = !DILocation(line: 348, column: 9, scope: !263)
!321 = !DILocation(line: 348, scope: !263)
!322 = !DILocation(line: 349, column: 9, scope: !263)
!323 = !DILocation(line: 371, column: 5, scope: !263)
!324 = !DILocation(line: 371, scope: !263)
!325 = !DILocation(line: 372, column: 5, scope: !263)
!326 = !DILocation(line: 372, scope: !263)
!327 = !DILocation(line: 373, column: 5, scope: !263)
!328 = !DILocation(line: 373, scope: !263)
!329 = !DILocation(line: 374, column: 5, scope: !263)
!330 = !DILocation(line: 374, scope: !263)
!331 = !DILocation(line: 375, column: 5, scope: !263)
!332 = !DILocation(line: 350, column: 13, scope: !263)
!333 = !DILocation(line: 350, scope: !263)
!334 = !DILocation(line: 351, column: 13, scope: !263)
!335 = !DILocation(line: 351, scope: !263)
!336 = !DILocation(line: 362, column: 15, scope: !263)
!337 = !DILocation(line: 365, column: 18, scope: !263)
!338 = !DILocation(line: 366, column: 11, scope: !263)
!339 = !DILocation(line: 355, column: 23, scope: !263)
!340 = !DILocation(line: 359, column: 17, scope: !263)
!341 = !DILocation(line: 359, scope: !263)
!342 = !DILocation(line: 360, column: 26, scope: !263)
!343 = !{!344, !344, i64 0}
!344 = !{!"vela_ptr", !13, i64 0}
!345 = !DILocation(line: 376, column: 9, scope: !263)
!346 = !DILocation(line: 376, scope: !263)
!347 = !DILocation(line: 381, column: 5, scope: !263)
!348 = !DILocation(line: 378, column: 11, scope: !263)
!349 = !DILocation(line: 382, column: 9, scope: !263)
!350 = !DILocation(line: 382, scope: !263)
!351 = !DILocation(line: 383, column: 16, scope: !263)
!352 = !DILocation(line: 387, column: 9, scope: !263)
!353 = !DILocation(line: 387, scope: !263)
!354 = !DILocation(line: 388, column: 9, scope: !263)
!355 = !DILocation(line: 388, scope: !263)
!356 = !DILocation(line: 389, column: 9, scope: !263)
!357 = !DILocation(line: 403, column: 15, scope: !263)
!358 = !DILocation(line: 390, column: 13, scope: !263)
!359 = !DILocation(line: 390, scope: !263)
!360 = !DILocation(line: 391, column: 13, scope: !263)
!361 = !DILocation(line: 391, scope: !263)
!362 = !DILocation(line: 392, column: 13, scope: !263)
!363 = !DILocation(line: 393, column: 17, scope: !263)
!364 = !DILocation(line: 393, scope: !263)
!365 = !DILocation(line: 402, column: 20, scope: !263)
!366 = !DILocation(line: 395, column: 21, scope: !263)
!367 = !DILocation(line: 395, scope: !263)
!368 = !DILocation(line: 396, column: 21, scope: !263)
!369 = !DILocation(line: 396, scope: !263)
!370 = !DILocation(line: 397, column: 30, scope: !263)
!371 = !DILocation(line: 400, column: 19, scope: !263)
!372 = !DILocation(line: 407, column: 27, scope: !263)
!373 = !DILocation(line: 411, column: 5, scope: !263)
!374 = distinct !DISubprogram(name: "list_set_i64", linkageName: "list_set_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !375)
!375 = !{!376, !377}
!376 = !DILocalVariable(name: "out", scope: !374, file: !1, line: 415, type: !31)
!377 = !DILocalVariable(name: "k", scope: !374, file: !1, line: 416, type: !31)
!378 = !DILocation(line: 415, column: 5, scope: !374)
!379 = !DILocation(line: 415, scope: !374)
!380 = !DILocation(line: 416, column: 5, scope: !374)
!381 = !DILocation(line: 416, scope: !374)
!382 = !DILocation(line: 417, column: 5, scope: !374)
!383 = !DILocation(line: 421, column: 5, scope: !374)
!384 = !DILocation(line: 419, column: 11, scope: !374)
!385 = distinct !DISubprogram(name: "reorder_plan", linkageName: "reorder_plan", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416}
!387 = !DILocalVariable(name: "n", scope: !385, file: !1, line: 425, type: !31)
!388 = !DILocalVariable(name: "old_units", scope: !385, file: !1, line: 428, type: !31)
!389 = !DILocalVariable(name: "old_sc", scope: !385, file: !1, line: 429, type: !31)
!390 = !DILocalVariable(name: "old_sf", scope: !385, file: !1, line: 430, type: !31)
!391 = !DILocalVariable(name: "old_dc", scope: !385, file: !1, line: 431, type: !31)
!392 = !DILocalVariable(name: "old_df", scope: !385, file: !1, line: 432, type: !31)
!393 = !DILocalVariable(name: "old_oll", scope: !385, file: !1, line: 433, type: !31)
!394 = !DILocalVariable(name: "old_om", scope: !385, file: !1, line: 434, type: !31)
!395 = !DILocalVariable(name: "old_acts", scope: !385, file: !1, line: 435, type: !31)
!396 = !DILocalVariable(name: "src_base", scope: !385, file: !1, line: 438, type: !31)
!397 = !DILocalVariable(name: "dep_base", scope: !385, file: !1, line: 439, type: !31)
!398 = !DILocalVariable(name: "sb", scope: !385, file: !1, line: 440, type: !31)
!399 = !DILocalVariable(name: "db", scope: !385, file: !1, line: 441, type: !31)
!400 = !DILocalVariable(name: "u", scope: !385, file: !1, line: 442, type: !31)
!401 = !DILocalVariable(name: "new_units", scope: !385, file: !1, line: 451, type: !31)
!402 = !DILocalVariable(name: "new_sc", scope: !385, file: !1, line: 452, type: !31)
!403 = !DILocalVariable(name: "new_sf", scope: !385, file: !1, line: 453, type: !31)
!404 = !DILocalVariable(name: "new_dc", scope: !385, file: !1, line: 454, type: !31)
!405 = !DILocalVariable(name: "new_df", scope: !385, file: !1, line: 455, type: !31)
!406 = !DILocalVariable(name: "new_oll", scope: !385, file: !1, line: 456, type: !31)
!407 = !DILocalVariable(name: "new_om", scope: !385, file: !1, line: 457, type: !31)
!408 = !DILocalVariable(name: "new_acts", scope: !385, file: !1, line: 458, type: !31)
!409 = !DILocalVariable(name: "i", scope: !385, file: !1, line: 460, type: !31)
!410 = !DILocalVariable(name: "old_i", scope: !385, file: !1, line: 462, type: !31)
!411 = !DILocalVariable(name: "sc", scope: !385, file: !1, line: 466, type: !31)
!412 = !DILocalVariable(name: "sb_i", scope: !385, file: !1, line: 468, type: !31)
!413 = !DILocalVariable(name: "s", scope: !385, file: !1, line: 469, type: !31)
!414 = !DILocalVariable(name: "dc", scope: !385, file: !1, line: 477, type: !31)
!415 = !DILocalVariable(name: "db_i", scope: !385, file: !1, line: 479, type: !31)
!416 = !DILocalVariable(name: "d", scope: !385, file: !1, line: 480, type: !31)
!417 = !DILocation(line: 425, column: 5, scope: !385)
!418 = !DILocation(line: 425, scope: !385)
!419 = !DILocation(line: 428, column: 5, scope: !385)
!420 = !DILocation(line: 428, scope: !385)
!421 = !DILocation(line: 429, column: 5, scope: !385)
!422 = !DILocation(line: 429, scope: !385)
!423 = !DILocation(line: 430, column: 5, scope: !385)
!424 = !DILocation(line: 430, scope: !385)
!425 = !DILocation(line: 431, column: 5, scope: !385)
!426 = !DILocation(line: 431, scope: !385)
!427 = !DILocation(line: 432, column: 5, scope: !385)
!428 = !DILocation(line: 432, scope: !385)
!429 = !DILocation(line: 433, column: 5, scope: !385)
!430 = !DILocation(line: 433, scope: !385)
!431 = !DILocation(line: 434, column: 5, scope: !385)
!432 = !DILocation(line: 434, scope: !385)
!433 = !DILocation(line: 435, column: 5, scope: !385)
!434 = !DILocation(line: 435, scope: !385)
!435 = !DILocation(line: 438, column: 5, scope: !385)
!436 = !DILocation(line: 438, scope: !385)
!437 = !DILocation(line: 439, column: 5, scope: !385)
!438 = !DILocation(line: 439, scope: !385)
!439 = !DILocation(line: 440, column: 5, scope: !385)
!440 = !DILocation(line: 440, scope: !385)
!441 = !DILocation(line: 441, column: 5, scope: !385)
!442 = !DILocation(line: 441, scope: !385)
!443 = !DILocation(line: 442, column: 5, scope: !385)
!444 = !DILocation(line: 442, scope: !385)
!445 = !DILocation(line: 443, column: 5, scope: !385)
!446 = !DILocation(line: 446, column: 12, scope: !385)
!447 = !DILocation(line: 447, column: 12, scope: !385)
!448 = !DILocation(line: 448, column: 11, scope: !385)
!449 = !DILocation(line: 451, column: 5, scope: !385)
!450 = !DILocation(line: 451, scope: !385)
!451 = !DILocation(line: 452, column: 5, scope: !385)
!452 = !DILocation(line: 452, scope: !385)
!453 = !DILocation(line: 453, column: 5, scope: !385)
!454 = !DILocation(line: 453, scope: !385)
!455 = !DILocation(line: 454, column: 5, scope: !385)
!456 = !DILocation(line: 454, scope: !385)
!457 = !DILocation(line: 455, column: 5, scope: !385)
!458 = !DILocation(line: 455, scope: !385)
!459 = !DILocation(line: 456, column: 5, scope: !385)
!460 = !DILocation(line: 456, scope: !385)
!461 = !DILocation(line: 457, column: 5, scope: !385)
!462 = !DILocation(line: 457, scope: !385)
!463 = !DILocation(line: 458, column: 5, scope: !385)
!464 = !DILocation(line: 458, scope: !385)
!465 = !DILocation(line: 460, column: 5, scope: !385)
!466 = !DILocation(line: 460, scope: !385)
!467 = !DILocation(line: 461, column: 5, scope: !385)
!468 = !DILocation(line: 462, column: 9, scope: !385)
!469 = !DILocation(line: 462, scope: !385)
!470 = !DILocation(line: 466, column: 9, scope: !385)
!471 = !DILocation(line: 466, scope: !385)
!472 = !DILocation(line: 468, column: 9, scope: !385)
!473 = !DILocation(line: 468, scope: !385)
!474 = !DILocation(line: 469, column: 9, scope: !385)
!475 = !DILocation(line: 469, scope: !385)
!476 = !DILocation(line: 470, column: 9, scope: !385)
!477 = !DILocation(line: 489, column: 13, scope: !385)
!478 = !DILocation(line: 490, column: 26, scope: !385)
!479 = !DILocation(line: 491, column: 25, scope: !385)
!480 = !DILocation(line: 492, column: 23, scope: !385)
!481 = !DILocation(line: 493, column: 22, scope: !385)
!482 = !DILocation(line: 494, column: 25, scope: !385)
!483 = !DILocation(line: 495, column: 27, scope: !385)
!484 = !DILocation(line: 496, column: 20, scope: !385)
!485 = !DILocation(line: 474, column: 15, scope: !385)
!486 = !DILocation(line: 477, column: 9, scope: !385)
!487 = !DILocation(line: 477, scope: !385)
!488 = !DILocation(line: 479, column: 9, scope: !385)
!489 = !DILocation(line: 479, scope: !385)
!490 = !DILocation(line: 480, column: 9, scope: !385)
!491 = !DILocation(line: 480, scope: !385)
!492 = !DILocation(line: 481, column: 9, scope: !385)
!493 = !DILocation(line: 483, column: 15, scope: !385)
!494 = !DILocation(line: 486, column: 11, scope: !385)
!495 = distinct !DISubprogram(name: "build_plan_format_dry_run", linkageName: "build_plan_format_dry_run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !496)
!496 = !{!497, !498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !508, !509, !510, !511, !512, !513, !514, !515}
!497 = !DILocalVariable(name: "out", scope: !495, file: !1, line: 505, type: !31)
!498 = !DILocalVariable(name: "proj", scope: !495, file: !1, line: 506, type: !31)
!499 = !DILocalVariable(name: "odir", scope: !495, file: !1, line: 507, type: !31)
!500 = !DILocalVariable(name: "cache_show", scope: !495, file: !1, line: 510, type: !31)
!501 = !DILocalVariable(name: "n", scope: !495, file: !1, line: 513, type: !31)
!502 = !DILocalVariable(name: "n_str", scope: !495, file: !1, line: 514, type: !31)
!503 = !DILocalVariable(name: "i", scope: !495, file: !1, line: 516, type: !31)
!504 = !DILocalVariable(name: "idx_str", scope: !495, file: !1, line: 518, type: !31)
!505 = !DILocalVariable(name: "name", scope: !495, file: !1, line: 519, type: !31)
!506 = !DILocalVariable(name: "act", scope: !495, file: !1, line: 520, type: !31)
!507 = !DILocalVariable(name: "act_str", scope: !495, file: !1, line: 521, type: !31)
!508 = !DILocalVariable(name: "sc", scope: !495, file: !1, line: 524, type: !31)
!509 = !DILocalVariable(name: "s", scope: !495, file: !1, line: 525, type: !31)
!510 = !DILocalVariable(name: "sp", scope: !495, file: !1, line: 527, type: !31)
!511 = !DILocalVariable(name: "ll", scope: !495, file: !1, line: 528, type: !31)
!512 = !DILocalVariable(name: "mm", scope: !495, file: !1, line: 529, type: !31)
!513 = !DILocalVariable(name: "dc", scope: !495, file: !1, line: 534, type: !31)
!514 = !DILocalVariable(name: "d", scope: !495, file: !1, line: 535, type: !31)
!515 = !DILocalVariable(name: "dp", scope: !495, file: !1, line: 537, type: !31)
!516 = !DILocation(line: 505, column: 5, scope: !495)
!517 = !DILocation(line: 505, scope: !495)
!518 = !DILocation(line: 506, column: 5, scope: !495)
!519 = !DILocation(line: 506, scope: !495)
!520 = !DILocation(line: 507, column: 5, scope: !495)
!521 = !DILocation(line: 507, scope: !495)
!522 = !DILocation(line: 508, column: 9, scope: !495)
!523 = !DILocation(line: 509, column: 9, scope: !495)
!524 = !DILocation(line: 510, column: 5, scope: !495)
!525 = !DILocation(line: 510, scope: !495)
!526 = !DILocation(line: 511, column: 38, scope: !495)
!527 = !DILocation(line: 512, column: 9, scope: !495)
!528 = !DILocation(line: 513, column: 5, scope: !495)
!529 = !DILocation(line: 513, scope: !495)
!530 = !DILocation(line: 514, column: 5, scope: !495)
!531 = !DILocation(line: 514, scope: !495)
!532 = !DILocation(line: 515, column: 9, scope: !495)
!533 = !DILocation(line: 516, column: 5, scope: !495)
!534 = !DILocation(line: 516, scope: !495)
!535 = !DILocation(line: 517, column: 5, scope: !495)
!536 = !DILocation(line: 518, column: 9, scope: !495)
!537 = !DILocation(line: 518, scope: !495)
!538 = !DILocation(line: 519, column: 9, scope: !495)
!539 = !DILocation(line: 519, scope: !495)
!540 = !DILocation(line: 520, column: 9, scope: !495)
!541 = !DILocation(line: 520, scope: !495)
!542 = !DILocation(line: 521, column: 9, scope: !495)
!543 = !DILocation(line: 521, scope: !495)
!544 = !DILocation(line: 522, column: 13, scope: !495)
!545 = !DILocation(line: 523, column: 13, scope: !495)
!546 = !DILocation(line: 524, column: 9, scope: !495)
!547 = !DILocation(line: 524, scope: !495)
!548 = !DILocation(line: 525, column: 9, scope: !495)
!549 = !DILocation(line: 525, scope: !495)
!550 = !DILocation(line: 526, column: 9, scope: !495)
!551 = !DILocation(line: 543, column: 5, scope: !495)
!552 = !DILocation(line: 527, column: 13, scope: !495)
!553 = !DILocation(line: 527, scope: !495)
!554 = !DILocation(line: 528, column: 13, scope: !495)
!555 = !DILocation(line: 528, scope: !495)
!556 = !DILocation(line: 529, column: 13, scope: !495)
!557 = !DILocation(line: 529, scope: !495)
!558 = !DILocation(line: 530, column: 17, scope: !495)
!559 = !DILocation(line: 531, column: 15, scope: !495)
!560 = !DILocation(line: 533, column: 13, scope: !495)
!561 = !DILocation(line: 534, column: 9, scope: !495)
!562 = !DILocation(line: 534, scope: !495)
!563 = !DILocation(line: 535, column: 9, scope: !495)
!564 = !DILocation(line: 535, scope: !495)
!565 = !DILocation(line: 536, column: 9, scope: !495)
!566 = !DILocation(line: 537, column: 13, scope: !495)
!567 = !DILocation(line: 537, scope: !495)
!568 = !DILocation(line: 538, column: 17, scope: !495)
!569 = !DILocation(line: 539, column: 15, scope: !495)
!570 = !DILocation(line: 541, column: 11, scope: !495)
!571 = distinct !DISubprogram(name: "bp_i64_to_str", linkageName: "bp_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !572)
!572 = !{!573, !574, !575, !576, !577}
!573 = !DILocalVariable(name: "v", scope: !571, file: !1, line: 548, type: !31)
!574 = !DILocalVariable(name: "neg", scope: !571, file: !1, line: 549, type: !31)
!575 = !DILocalVariable(name: "digits", scope: !571, file: !1, line: 554, type: !31)
!576 = !DILocalVariable(name: "d", scope: !571, file: !1, line: 556, type: !31)
!577 = !DILocalVariable(name: "ch", scope: !571, file: !1, line: 557, type: !31)
!578 = !DILocation(line: 547, column: 17, scope: !571)
!579 = !DILocation(line: 548, column: 5, scope: !571)
!580 = !DILocation(line: 548, scope: !571)
!581 = !DILocation(line: 549, column: 5, scope: !571)
!582 = !DILocation(line: 549, scope: !571)
!583 = !DILocation(line: 551, column: 13, scope: !571)
!584 = !DILocation(line: 552, column: 11, scope: !571)
!585 = !DILocation(line: 554, column: 5, scope: !571)
!586 = !DILocation(line: 554, scope: !571)
!587 = !DILocation(line: 555, column: 5, scope: !571)
!588 = !DILocation(line: 556, column: 9, scope: !571)
!589 = !DILocation(line: 556, scope: !571)
!590 = !DILocation(line: 557, column: 9, scope: !571)
!591 = !DILocation(line: 557, scope: !571)
!592 = !DILocation(line: 558, column: 16, scope: !571)
!593 = !DILocation(line: 559, column: 11, scope: !571)
!594 = !DILocation(line: 561, column: 14, scope: !571)
!595 = !DILocation(line: 562, column: 5, scope: !571)
!596 = distinct !DISubprogram(name: "bp_digit_char", linkageName: "bp_digit_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!597 = !DILocation(line: 566, column: 17, scope: !596)
!598 = !DILocation(line: 567, column: 17, scope: !596)
!599 = !DILocation(line: 568, column: 17, scope: !596)
!600 = !DILocation(line: 569, column: 17, scope: !596)
!601 = !DILocation(line: 570, column: 17, scope: !596)
!602 = !DILocation(line: 571, column: 17, scope: !596)
!603 = !DILocation(line: 572, column: 17, scope: !596)
!604 = !DILocation(line: 573, column: 17, scope: !596)
!605 = !DILocation(line: 574, column: 17, scope: !596)
!606 = !DILocation(line: 575, column: 5, scope: !596)

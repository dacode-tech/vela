; ModuleID = 'bootstrap/stage2/src/tools/mod/build_remote_mixed.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_remote_mixed.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loopback:\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.2 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c" unit(s) not attempted after failure\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"brm: no workers in cluster\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brm: unit \00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"brm: \00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"loopback: \00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brm: unit \00" }>
@.vstr.11 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c": all TCP workers down (\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brt: unit \00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.15 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brm: marking down \00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"brt: \00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @brm_cat(i64 %0, i64 %1) !dbg !2 {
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

define i64 @BrmDispatchResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @BrmDispatchResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @BrmDispatchResult.__field_get_units_built(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  %units_built = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %units_built, !dbg !5
}

define i64 @BrmDispatchResult.__field_set_units_built(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @BrmDispatchResult.__field_get_units_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  %units_failed = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %units_failed, !dbg !5
}

define i64 @BrmDispatchResult.__field_set_units_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @BrmDispatchResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %error_msg, !dbg !5
}

define i64 @BrmDispatchResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @brm_dispatch_ok(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %ok = load i64, ptr %field, align 8, !dbg !11
  ret i64 %ok, !dbg !11
}

define i64 @brm_dispatch_units_built(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %units_built = load i64, ptr %field, align 8, !dbg !13
  ret i64 %units_built, !dbg !13
}

define i64 @brm_dispatch_units_failed(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %units_failed = load i64, ptr %field, align 8, !dbg !15
  ret i64 %units_failed, !dbg !15
}

define i64 @brm_dispatch_error_msg(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !17
  %error_msg = load i64, ptr %field, align 8, !dbg !17
  ret i64 %error_msg, !dbg !17
}

define internal i64 @brm_starts_with_loopback(i64 %0) !dbg !18 {
entry:
  %s = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %s, align 8, !dbg !17
  %prefix = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !22
    #dbg_declare(ptr %prefix, !20, !DIExpression(), !23)
  %s1 = load i64, ptr %s, align 8, !dbg !22, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !22
  %call2 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !22
  %lt = icmp slt i64 %call, %call2, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 0, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !25, !tbaa !6
  %call4 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !25
  %call5 = call i64 @slice(i64 %s3, i64 0, i64 %call4), !dbg !25
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !25
  ret i64 %streq, !dbg !25
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @brm_is_mixed_cluster(i64 %0) !dbg !26 {
entry:
  %cluster = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %cluster, align 8, !dbg !25
  %cluster1 = load i64, ptr %cluster, align 8, !dbg !34, !tbaa !6
  %call = call i64 @rbe_cluster_worker_count(i64 %cluster1), !dbg !34
  %n = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %n, align 8, !dbg !34
    #dbg_declare(ptr %n, !28, !DIExpression(), !35)
  %lt = icmp slt i64 %call, 2, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %cond = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 0, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %have_lb = alloca i64, align 8, !dbg !37
  store i64 0, ptr %have_lb, align 8, !dbg !37, !tbaa !6
    #dbg_declare(ptr %have_lb, !29, !DIExpression(), !38)
  %have_tcp = alloca i64, align 8, !dbg !39
  store i64 0, ptr %have_tcp, align 8, !dbg !39, !tbaa !6
    #dbg_declare(ptr %have_tcp, !30, !DIExpression(), !40)
  %i = alloca i64, align 8, !dbg !41
  store i64 0, ptr %i, align 8, !dbg !41, !tbaa !6
    #dbg_declare(ptr %i, !31, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge13, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !43, !tbaa !6
  %lt3 = icmp slt i64 %i2, %call, !dbg !43
  %lt.i644 = zext i1 %lt3 to i64, !dbg !43
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !43
  br i1 %cond5, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %cluster6 = load i64, ptr %cluster, align 8, !dbg !44, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !44, !tbaa !6
  %call8 = call i64 @rbe_cluster_worker_address_at(i64 %cluster6, i64 %i7), !dbg !44
  %addr = alloca i64, align 8, !dbg !44
  store i64 %call8, ptr %addr, align 8, !dbg !44
    #dbg_declare(ptr %addr, !32, !DIExpression(), !45)
  %call9 = call i64 @brm_starts_with_loopback(i64 %call8), !dbg !44
  %cond10 = trunc i64 %call9 to i1, !dbg !44
  br i1 %cond10, label %then11, label %else12, !dbg !44

while.end:                                        ; preds = %while.cond
  %have_lb21 = load i64, ptr %have_lb, align 8, !dbg !46, !tbaa !6
  %and.l = trunc i64 %have_lb21 to i1, !dbg !46
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !46

then11:                                           ; preds = %while.body
  store i64 1, ptr %have_lb, align 8, !dbg !47, !tbaa !6
  br label %merge13, !dbg !47

else12:                                           ; preds = %while.body
  %call14 = call i64 @brt_resolve_address(i64 %call8), !dbg !48
  %r = alloca i64, align 8, !dbg !48
  store i64 %call14, ptr %r, align 8, !dbg !48
    #dbg_declare(ptr %r, !33, !DIExpression(), !49)
  %call15 = call i64 @brt_addr_ok(i64 %call14), !dbg !48
  %cond16 = trunc i64 %call15 to i1, !dbg !48
  br i1 %cond16, label %then17, label %else18, !dbg !48

merge13:                                          ; preds = %merge19, %then11
  %ifval = phi i64 [ 1, %then11 ], [ 1, %merge19 ], !dbg !50
  %i20 = load i64, ptr %i, align 8, !dbg !51, !tbaa !6
  %add = add i64 %i20, 1, !dbg !51
  store i64 %add, ptr %i, align 8, !dbg !51, !tbaa !6
  br label %while.cond, !dbg !51

then17:                                           ; preds = %else12
  store i64 1, ptr %have_tcp, align 8, !dbg !52, !tbaa !6
  br label %merge19, !dbg !52

else18:                                           ; preds = %else12
  ret i64 0, !dbg !50

merge19:                                          ; preds = %then17
  br label %merge13, !dbg !50

and.rhs:                                          ; preds = %while.end
  %have_tcp22 = load i64, ptr %have_tcp, align 8, !dbg !46, !tbaa !6
  %and.r = trunc i64 %have_tcp22 to i1, !dbg !46
  br label %and.merge, !dbg !46

and.merge:                                        ; preds = %and.rhs, %while.end
  %and = phi i64 [ 0, %while.end ], [ %have_tcp22, %and.rhs ], !dbg !46
  ret i64 %and, !dbg !46
}

declare i64 @rbe_cluster_worker_count(i64)

declare i64 @rbe_cluster_worker_address_at(i64, i64)

declare i64 @brt_resolve_address(i64)

declare i64 @brt_addr_ok(i64)

define internal i64 @brm_count_remaining_dispatch_units(i64 %0, i64 %1) !dbg !53 {
entry:
  %plan = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %plan, align 8, !dbg !46
  %start_i = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %start_i, align 8, !dbg !46
  %plan1 = load i64, ptr %plan, align 8, !dbg !58, !tbaa !6
  %call = call i64 @build_plan_unit_count(i64 %plan1), !dbg !58
  %n = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %n, align 8, !dbg !58
    #dbg_declare(ptr %n, !55, !DIExpression(), !59)
  %remaining = alloca i64, align 8, !dbg !60
  store i64 0, ptr %remaining, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %remaining, !56, !DIExpression(), !61)
  %i = alloca i64, align 8, !dbg !62
  %start_i2 = load i64, ptr %start_i, align 8, !dbg !62, !tbaa !6
  store i64 %start_i2, ptr %i, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %i, !57, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %lt = icmp slt i64 %i3, %call, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %plan4 = load i64, ptr %plan, align 8, !dbg !64, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %call6 = call i64 @build_plan_unit_action(i64 %plan4, i64 %i5), !dbg !64
  %call7 = call i64 @build_action_cache_hit(), !dbg !64
  %ne = icmp ne i64 %call6, %call7, !dbg !64
  %ne.i64 = zext i1 %ne to i64, !dbg !64
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !64
  br i1 %cond8, label %then, label %else, !dbg !64

while.end:                                        ; preds = %while.cond
  %remaining12 = load i64, ptr %remaining, align 8, !dbg !65, !tbaa !6
  ret i64 %remaining12, !dbg !65

then:                                             ; preds = %while.body
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !66, !tbaa !6
  %add = add i64 %remaining9, 1, !dbg !66
  store i64 %add, ptr %remaining, align 8, !dbg !66, !tbaa !6
  br label %merge, !dbg !66

else:                                             ; preds = %while.body
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !66
  %i10 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %add11 = add i64 %i10, 1, !dbg !67
  store i64 %add11, ptr %i, align 8, !dbg !67, !tbaa !6
  br label %while.cond, !dbg !67
}

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_cache_hit()

define internal i64 @brm_append_remaining_suffix(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !68 {
entry:
  %em = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %em, align 8, !dbg !65
  %plan = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %plan, align 8, !dbg !65
  %next_i = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %next_i, align 8, !dbg !65
  %prefix = alloca i64, align 8, !dbg !65
  store i64 %3, ptr %prefix, align 8, !dbg !65
  %plan1 = load i64, ptr %plan, align 8, !dbg !72, !tbaa !6
  %next_i2 = load i64, ptr %next_i, align 8, !dbg !72, !tbaa !6
  %call = call i64 @brm_count_remaining_dispatch_units(i64 %plan1, i64 %next_i2), !dbg !72
  %remaining = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %remaining, align 8, !dbg !72
    #dbg_declare(ptr %remaining, !70, !DIExpression(), !73)
  %le = icmp sle i64 %call, 0, !dbg !72
  %le.i64 = zext i1 %le to i64, !dbg !72
  %cond = trunc i64 %le.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  %em3 = load i64, ptr %em, align 8, !dbg !74, !tbaa !6
  ret i64 %em3, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %out = alloca i64, align 8, !dbg !75
  %em4 = load i64, ptr %em, align 8, !dbg !75, !tbaa !6
  %call5 = call i64 @brm_cat(i64 %em4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !75
  store i64 %call5, ptr %out, align 8, !dbg !75, !tbaa !6
    #dbg_declare(ptr %out, !71, !DIExpression(), !76)
  %out6 = load i64, ptr %out, align 8, !dbg !77, !tbaa !6
  %prefix7 = load i64, ptr %prefix, align 8, !dbg !77, !tbaa !6
  %call8 = call i64 @brm_cat(i64 %out6, i64 %prefix7), !dbg !77
  store i64 %call8, ptr %out, align 8, !dbg !77, !tbaa !6
  %out9 = load i64, ptr %out, align 8, !dbg !78, !tbaa !6
  %call10 = call i64 @__vela_i64_to_string(i64 %call), !dbg !78
  %call11 = call i64 @brm_cat(i64 %out9, i64 %call10), !dbg !78
  store i64 %call11, ptr %out, align 8, !dbg !78, !tbaa !6
  %out12 = load i64, ptr %out, align 8, !dbg !79, !tbaa !6
  %call13 = call i64 @brm_cat(i64 %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !79
  store i64 %call13, ptr %out, align 8, !dbg !79, !tbaa !6
  %out14 = load i64, ptr %out, align 8, !dbg !80, !tbaa !6
  ret i64 %out14, !dbg !80
}

define i64 @brm_dispatch_mixed(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !81 {
entry:
  %plan = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %plan, align 8, !dbg !80
  %velac_path = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %velac_path, align 8, !dbg !80
  %cache_dir = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %cache_dir, align 8, !dbg !80
  %cluster = alloca i64, align 8, !dbg !80
  store i64 %3, ptr %cluster, align 8, !dbg !80
  %verbose = alloca i64, align 8, !dbg !80
  store i64 %4, ptr %verbose, align 8, !dbg !80
  %r = alloca i64, align 8, !dbg !113
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 0, ptr %field, align 8, !dbg !113
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 0, ptr %field1, align 8, !dbg !113
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 0, ptr %field2, align 8, !dbg !113
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  store i64 %struct.i64, ptr %r, align 8, !dbg !113, !tbaa !6
    #dbg_declare(ptr %r, !83, !DIExpression(), !114)
  %cluster4 = load i64, ptr %cluster, align 8, !dbg !115, !tbaa !6
  %call = call i64 @rbe_cluster_worker_count(i64 %cluster4), !dbg !115
  %wcount = alloca i64, align 8, !dbg !115
  store i64 %call, ptr %wcount, align 8, !dbg !115
    #dbg_declare(ptr %wcount, !84, !DIExpression(), !116)
  %eq = icmp eq i64 %call, 0, !dbg !115
  %eq.i64 = zext i1 %eq to i64, !dbg !115
  %cond = trunc i64 %eq.i64 to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  %r5 = load i64, ptr %r, align 8, !dbg !117, !tbaa !6
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !117
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !117
  %r7 = load i64, ptr %r, align 8, !dbg !118, !tbaa !6
  ret i64 %r7, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %health = alloca i64, align 8, !dbg !119
  %call8 = call i64 @cluster_health_new(i64 %call), !dbg !119
  store i64 %call8, ptr %health, align 8, !dbg !119, !tbaa !6
    #dbg_declare(ptr %health, !85, !DIExpression(), !120)
  %plan9 = load i64, ptr %plan, align 8, !dbg !121, !tbaa !6
  %call10 = call i64 @build_plan_unit_count(i64 %plan9), !dbg !121
  %n = alloca i64, align 8, !dbg !121
  store i64 %call10, ptr %n, align 8, !dbg !121
    #dbg_declare(ptr %n, !86, !DIExpression(), !122)
  %i = alloca i64, align 8, !dbg !123
  store i64 0, ptr %i, align 8, !dbg !123, !tbaa !6
    #dbg_declare(ptr %i, !87, !DIExpression(), !124)
  %unit_idx = alloca i64, align 8, !dbg !125
  store i64 0, ptr %unit_idx, align 8, !dbg !125, !tbaa !6
    #dbg_declare(ptr %unit_idx, !88, !DIExpression(), !126)
  %lb_attempts = alloca i64, align 8, !dbg !127
  store i64 0, ptr %lb_attempts, align 8, !dbg !127, !tbaa !6
    #dbg_declare(ptr %lb_attempts, !89, !DIExpression(), !128)
  %failed = alloca i64, align 8, !dbg !129
  store i64 0, ptr %failed, align 8, !dbg !129, !tbaa !6
    #dbg_declare(ptr %failed, !90, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %merge22, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !131, !tbaa !6
  %lt = icmp slt i64 %i11, %call10, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond12, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %plan13 = load i64, ptr %plan, align 8, !dbg !132, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !132, !tbaa !6
  %call15 = call i64 @build_plan_unit_action(i64 %plan13, i64 %i14), !dbg !132
  %action = alloca i64, align 8, !dbg !132
  store i64 %call15, ptr %action, align 8, !dbg !132
    #dbg_declare(ptr %action, !91, !DIExpression(), !133)
  %call16 = call i64 @build_action_cache_hit(), !dbg !132
  %eq17 = icmp eq i64 %call15, %call16, !dbg !132
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !132
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !132
  br i1 %cond19, label %then20, label %else21, !dbg !132

while.end:                                        ; preds = %merge307, %merge135, %merge100, %while.cond
  %failed325 = load i64, ptr %failed, align 8, !dbg !134, !tbaa !6
  %not.cmp326 = icmp eq i64 %failed325, 0, !dbg !134
  %not327 = zext i1 %not.cmp326 to i64, !dbg !134
  %cond328 = trunc i64 %not327 to i1, !dbg !134
  br i1 %cond328, label %then329, label %else330, !dbg !134

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !135, !tbaa !6
  %add = add i64 %i23, 1, !dbg !135
  store i64 %add, ptr %i, align 8, !dbg !135, !tbaa !6
  br label %merge22, !dbg !135

else21:                                           ; preds = %while.body
  %plan24 = load i64, ptr %plan, align 8, !dbg !136, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !136, !tbaa !6
  %call26 = call i64 @build_plan_unit_name(i64 %plan24, i64 %i25), !dbg !136
  %unit_name = alloca i64, align 8, !dbg !136
  store i64 %call26, ptr %unit_name, align 8, !dbg !136
    #dbg_declare(ptr %unit_name, !92, !DIExpression(), !137)
  %unit_idx27 = load i64, ptr %unit_idx, align 8, !dbg !138, !tbaa !6
  %rem = srem i64 %unit_idx27, %call, !dbg !138
  %worker_i = alloca i64, align 8, !dbg !138
  store i64 %rem, ptr %worker_i, align 8, !dbg !138
    #dbg_declare(ptr %worker_i, !93, !DIExpression(), !139)
  %unit_idx28 = load i64, ptr %unit_idx, align 8, !dbg !140, !tbaa !6
  %add29 = add i64 %unit_idx28, 1, !dbg !140
  store i64 %add29, ptr %unit_idx, align 8, !dbg !140, !tbaa !6
  %cluster30 = load i64, ptr %cluster, align 8, !dbg !141, !tbaa !6
  %call31 = call i64 @rbe_cluster_worker_address_at(i64 %cluster30, i64 %rem), !dbg !141
  %addr_s = alloca i64, align 8, !dbg !141
  store i64 %call31, ptr %addr_s, align 8, !dbg !141
    #dbg_declare(ptr %addr_s, !94, !DIExpression(), !142)
  %call32 = call i64 @brm_starts_with_loopback(i64 %call31), !dbg !141
  %cond33 = trunc i64 %call32 to i1, !dbg !141
  br i1 %cond33, label %then34, label %else35, !dbg !141

merge22:                                          ; preds = %merge36, %then20
  %ifval324 = phi i64 [ %add, %then20 ], [ %add323, %merge36 ], !dbg !134
  br label %while.cond, !dbg !134

then34:                                           ; preds = %else21
  %lb_attempts37 = load i64, ptr %lb_attempts, align 8, !dbg !143, !tbaa !6
  %add38 = add i64 %lb_attempts37, 1, !dbg !143
  store i64 %add38, ptr %lb_attempts, align 8, !dbg !143, !tbaa !6
  %plan39 = load i64, ptr %plan, align 8, !dbg !144, !tbaa !6
  %i40 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %velac_path41 = load i64, ptr %velac_path, align 8, !dbg !144, !tbaa !6
  %cache_dir42 = load i64, ptr %cache_dir, align 8, !dbg !144, !tbaa !6
  %lb_attempts43 = load i64, ptr %lb_attempts, align 8, !dbg !144, !tbaa !6
  %verbose44 = load i64, ptr %verbose, align 8, !dbg !144, !tbaa !6
  %call45 = call i64 @brl_dispatch_one(i64 %plan39, i64 %i40, i64 %velac_path41, i64 %cache_dir42, i64 %lb_attempts43, i64 %verbose44), !dbg !144
  %outc = alloca i64, align 8, !dbg !144
  store i64 %call45, ptr %outc, align 8, !dbg !144
    #dbg_declare(ptr %outc, !95, !DIExpression(), !145)
  %call46 = call i64 @brl_unit_outcome_platform_unsupported(i64 %call45), !dbg !144
  %cond47 = trunc i64 %call46 to i1, !dbg !144
  br i1 %cond47, label %then48, label %else49, !dbg !144

else35:                                           ; preds = %else21
  %attempts = alloca i64, align 8, !dbg !146
  store i64 0, ptr %attempts, align 8, !dbg !146, !tbaa !6
    #dbg_declare(ptr %attempts, !98, !DIExpression(), !147)
  %unit_done = alloca i64, align 8, !dbg !148
  store i64 0, ptr %unit_done, align 8, !dbg !148, !tbaa !6
    #dbg_declare(ptr %unit_done, !99, !DIExpression(), !149)
  %last_err = alloca i64, align 8, !dbg !150
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %last_err, align 8, !dbg !150, !tbaa !6
    #dbg_declare(ptr %last_err, !100, !DIExpression(), !151)
  %hop = alloca i64, align 8, !dbg !152
  store i64 0, ptr %hop, align 8, !dbg !152, !tbaa !6
    #dbg_declare(ptr %hop, !101, !DIExpression(), !153)
  br label %while.cond149, !dbg !154

merge36:                                          ; preds = %merge280, %merge108
  %ifval321 = phi i64 [ %add145, %merge108 ], [ %add317, %merge280 ], !dbg !155
  %i322 = load i64, ptr %i, align 8, !dbg !134, !tbaa !6
  %add323 = add i64 %i322, 1, !dbg !134
  store i64 %add323, ptr %i, align 8, !dbg !134, !tbaa !6
  br label %merge22, !dbg !134

then48:                                           ; preds = %then34
  %r51 = load i64, ptr %r, align 8, !dbg !144, !tbaa !6
  %s.ptr52 = inttoptr i64 %r51 to ptr, !dbg !144
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !144
  %units_built = load i64, ptr %field53, align 8, !dbg !144
  %eq54 = icmp eq i64 %units_built, 0, !dbg !144
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !144
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !144
  br i1 %cond56, label %then57, label %else58, !dbg !144

else49:                                           ; preds = %then34
  br label %merge50, !dbg !156

merge50:                                          ; preds = %else49, %post.break
  %ifval103 = phi i64 [ 0, %post.break ], [ 0, %else49 ], !dbg !156
  %call104 = call i64 @brl_unit_outcome_ok(i64 %call45), !dbg !156
  %not.cmp = icmp eq i64 %call104, 0, !dbg !156
  %not = zext i1 %not.cmp to i64, !dbg !156
  %cond105 = trunc i64 %not to i1, !dbg !156
  br i1 %cond105, label %then106, label %else107, !dbg !156

then57:                                           ; preds = %then48
  %r60 = load i64, ptr %r, align 8, !dbg !157, !tbaa !6
  %s.ptr61 = inttoptr i64 %r60 to ptr, !dbg !157
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !157
  store i64 0, ptr %field62, align 8, !dbg !157
  %r63 = load i64, ptr %r, align 8, !dbg !158, !tbaa !6
  %s.ptr64 = inttoptr i64 %r63 to ptr, !dbg !158
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !158
  store i64 0, ptr %field65, align 8, !dbg !158
  %call66 = call i64 @brl_unit_outcome_error_msg(i64 %call45), !dbg !159
  %r67 = load i64, ptr %r, align 8, !dbg !159, !tbaa !6
  %s.ptr68 = inttoptr i64 %r67 to ptr, !dbg !159
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !159
  store i64 %call66, ptr %field69, align 8, !dbg !159
  %r70 = load i64, ptr %r, align 8, !dbg !160, !tbaa !6
  ret i64 %r70, !dbg !160

else58:                                           ; preds = %then48
  br label %merge59, !dbg !160

merge59:                                          ; preds = %else58
  %r71 = load i64, ptr %r, align 8, !dbg !161, !tbaa !6
  %s.ptr72 = inttoptr i64 %r71 to ptr, !dbg !161
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 2, !dbg !161
  %units_failed = load i64, ptr %field73, align 8, !dbg !161
  %add74 = add i64 %units_failed, 1, !dbg !161
  %r75 = load i64, ptr %r, align 8, !dbg !161, !tbaa !6
  %s.ptr76 = inttoptr i64 %r75 to ptr, !dbg !161
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !161
  store i64 %add74, ptr %field77, align 8, !dbg !161
  %em = alloca i64, align 8, !dbg !162
  %call78 = call i64 @brm_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call26), !dbg !162
  store i64 %call78, ptr %em, align 8, !dbg !162, !tbaa !6
    #dbg_declare(ptr %em, !96, !DIExpression(), !163)
  %em79 = load i64, ptr %em, align 8, !dbg !164, !tbaa !6
  %call80 = call i64 @brm_cat(i64 %em79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !164
  store i64 %call80, ptr %em, align 8, !dbg !164, !tbaa !6
  %em81 = load i64, ptr %em, align 8, !dbg !165, !tbaa !6
  %call82 = call i64 @brl_unit_outcome_error_msg(i64 %call45), !dbg !165
  %call83 = call i64 @brm_cat(i64 %em81, i64 %call82), !dbg !165
  store i64 %call83, ptr %em, align 8, !dbg !165, !tbaa !6
  %em84 = load i64, ptr %em, align 8, !dbg !166, !tbaa !6
  %plan85 = load i64, ptr %plan, align 8, !dbg !166, !tbaa !6
  %i86 = load i64, ptr %i, align 8, !dbg !166, !tbaa !6
  %add87 = add i64 %i86, 1, !dbg !166
  %call88 = call i64 @brm_append_remaining_suffix(i64 %em84, i64 %plan85, i64 %add87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !166
  store i64 %call88, ptr %em, align 8, !dbg !166, !tbaa !6
  %r89 = load i64, ptr %r, align 8, !dbg !167, !tbaa !6
  %s.ptr90 = inttoptr i64 %r89 to ptr, !dbg !167
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !167
  store i64 0, ptr %field91, align 8, !dbg !167
  %em92 = load i64, ptr %em, align 8, !dbg !168, !tbaa !6
  %r93 = load i64, ptr %r, align 8, !dbg !168, !tbaa !6
  %s.ptr94 = inttoptr i64 %r93 to ptr, !dbg !168
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 3, !dbg !168
  store i64 %em92, ptr %field95, align 8, !dbg !168
  %verbose96 = load i64, ptr %verbose, align 8, !dbg !168, !tbaa !6
  %cond97 = trunc i64 %verbose96 to i1, !dbg !168
  br i1 %cond97, label %then98, label %else99, !dbg !168

then98:                                           ; preds = %merge59
  %em101 = load i64, ptr %em, align 8, !dbg !168, !tbaa !6
  %call102 = call i64 @eprintln(i64 %em101), !dbg !168
  br label %merge100, !dbg !168

else99:                                           ; preds = %merge59
  br label %merge100, !dbg !168

merge100:                                         ; preds = %else99, %then98
  %ifval = phi i64 [ %call102, %then98 ], [ 0, %else99 ], !dbg !168
  store i64 1, ptr %failed, align 8, !dbg !169, !tbaa !6
  br label %while.end, !dbg !156

post.break:                                       ; No predecessors!
  br label %merge50, !dbg !156

then106:                                          ; preds = %merge50
  %r109 = load i64, ptr %r, align 8, !dbg !170, !tbaa !6
  %s.ptr110 = inttoptr i64 %r109 to ptr, !dbg !170
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 2, !dbg !170
  %units_failed112 = load i64, ptr %field111, align 8, !dbg !170
  %add113 = add i64 %units_failed112, 1, !dbg !170
  %r114 = load i64, ptr %r, align 8, !dbg !170, !tbaa !6
  %s.ptr115 = inttoptr i64 %r114 to ptr, !dbg !170
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 2, !dbg !170
  store i64 %add113, ptr %field116, align 8, !dbg !170
  %em117 = alloca i64, align 8, !dbg !171
  %call118 = call i64 @brl_unit_outcome_error_msg(i64 %call45), !dbg !171
  store i64 %call118, ptr %em117, align 8, !dbg !171, !tbaa !6
    #dbg_declare(ptr %em117, !97, !DIExpression(), !172)
  %em119 = load i64, ptr %em117, align 8, !dbg !173, !tbaa !6
  %plan120 = load i64, ptr %plan, align 8, !dbg !173, !tbaa !6
  %i121 = load i64, ptr %i, align 8, !dbg !173, !tbaa !6
  %add122 = add i64 %i121, 1, !dbg !173
  %call123 = call i64 @brm_append_remaining_suffix(i64 %em119, i64 %plan120, i64 %add122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !173
  store i64 %call123, ptr %em117, align 8, !dbg !173, !tbaa !6
  %r124 = load i64, ptr %r, align 8, !dbg !174, !tbaa !6
  %s.ptr125 = inttoptr i64 %r124 to ptr, !dbg !174
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 0, !dbg !174
  store i64 0, ptr %field126, align 8, !dbg !174
  %em127 = load i64, ptr %em117, align 8, !dbg !175, !tbaa !6
  %r128 = load i64, ptr %r, align 8, !dbg !175, !tbaa !6
  %s.ptr129 = inttoptr i64 %r128 to ptr, !dbg !175
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 3, !dbg !175
  store i64 %em127, ptr %field130, align 8, !dbg !175
  %verbose131 = load i64, ptr %verbose, align 8, !dbg !175, !tbaa !6
  %cond132 = trunc i64 %verbose131 to i1, !dbg !175
  br i1 %cond132, label %then133, label %else134, !dbg !175

else107:                                          ; preds = %merge50
  br label %merge108, !dbg !176

merge108:                                         ; preds = %else107, %post.break139
  %ifval140 = phi i64 [ 0, %post.break139 ], [ 0, %else107 ], !dbg !176
  %r141 = load i64, ptr %r, align 8, !dbg !177, !tbaa !6
  %s.ptr142 = inttoptr i64 %r141 to ptr, !dbg !177
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 1, !dbg !177
  %units_built144 = load i64, ptr %field143, align 8, !dbg !177
  %add145 = add i64 %units_built144, 1, !dbg !177
  %r146 = load i64, ptr %r, align 8, !dbg !177, !tbaa !6
  %s.ptr147 = inttoptr i64 %r146 to ptr, !dbg !177
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 1, !dbg !177
  store i64 %add145, ptr %field148, align 8, !dbg !177
  br label %merge36, !dbg !177

then133:                                          ; preds = %then106
  %em136 = load i64, ptr %em117, align 8, !dbg !175, !tbaa !6
  %call137 = call i64 @eprintln(i64 %em136), !dbg !175
  br label %merge135, !dbg !175

else134:                                          ; preds = %then106
  br label %merge135, !dbg !175

merge135:                                         ; preds = %else134, %then133
  %ifval138 = phi i64 [ %call137, %then133 ], [ 0, %else134 ], !dbg !175
  store i64 1, ptr %failed, align 8, !dbg !178, !tbaa !6
  br label %while.end, !dbg !176

post.break139:                                    ; No predecessors!
  br label %merge108, !dbg !176

while.cond149:                                    ; preds = %post.break273, %merge265, %then219, %else35
  %attempts152 = load i64, ptr %attempts, align 8, !dbg !154, !tbaa !6
  %lt153 = icmp slt i64 %attempts152, %call, !dbg !154
  %lt.i64154 = zext i1 %lt153 to i64, !dbg !154
  %cond155 = trunc i64 %lt.i64154 to i1, !dbg !154
  br i1 %cond155, label %while.body150, label %while.end151, !dbg !154

while.body150:                                    ; preds = %while.cond149
  %w = alloca i64, align 8, !dbg !179
  %hop156 = load i64, ptr %hop, align 8, !dbg !179, !tbaa !6
  %add157 = add i64 %rem, %hop156, !dbg !179
  %rem158 = srem i64 %add157, %call, !dbg !179
  store i64 %rem158, ptr %w, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %w, !102, !DIExpression(), !180)
  %skipped = alloca i64, align 8, !dbg !181
  store i64 0, ptr %skipped, align 8, !dbg !181, !tbaa !6
    #dbg_declare(ptr %skipped, !103, !DIExpression(), !182)
  %picked = alloca i64, align 8, !dbg !183
  store i64 0, ptr %picked, align 8, !dbg !183, !tbaa !6
    #dbg_declare(ptr %picked, !104, !DIExpression(), !184)
  br label %while.cond159, !dbg !185

while.end151:                                     ; preds = %merge256, %then245, %then192, %while.cond149
  %unit_done274 = load i64, ptr %unit_done, align 8, !dbg !186, !tbaa !6
  %not.cmp275 = icmp eq i64 %unit_done274, 0, !dbg !186
  %not276 = zext i1 %not.cmp275 to i64, !dbg !186
  %cond277 = trunc i64 %not276 to i1, !dbg !186
  br i1 %cond277, label %then278, label %else279, !dbg !186

while.cond159:                                    ; preds = %merge180, %while.body150
  %skipped162 = load i64, ptr %skipped, align 8, !dbg !185, !tbaa !6
  %lt163 = icmp slt i64 %skipped162, %call, !dbg !185
  %lt.i64164 = zext i1 %lt163 to i64, !dbg !185
  %cond165 = trunc i64 %lt.i64164 to i1, !dbg !185
  br i1 %cond165, label %while.body160, label %while.end161, !dbg !185

while.body160:                                    ; preds = %while.cond159
  %cluster166 = load i64, ptr %cluster, align 8, !dbg !187, !tbaa !6
  %w167 = load i64, ptr %w, align 8, !dbg !187, !tbaa !6
  %call168 = call i64 @rbe_cluster_worker_address_at(i64 %cluster166, i64 %w167), !dbg !187
  %cand_addr = alloca i64, align 8, !dbg !187
  store i64 %call168, ptr %cand_addr, align 8, !dbg !187
    #dbg_declare(ptr %cand_addr, !105, !DIExpression(), !188)
  %call169 = call i64 @brm_starts_with_loopback(i64 %call168), !dbg !187
  %not.cmp170 = icmp eq i64 %call169, 0, !dbg !187
  %not171 = zext i1 %not.cmp170 to i64, !dbg !187
  %and.l = trunc i64 %not171 to i1, !dbg !187
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !187

while.end161:                                     ; preds = %then178, %while.cond159
  %picked188 = load i64, ptr %picked, align 8, !dbg !189, !tbaa !6
  %not.cmp189 = icmp eq i64 %picked188, 0, !dbg !189
  %not190 = zext i1 %not.cmp189 to i64, !dbg !189
  %cond191 = trunc i64 %not190 to i1, !dbg !189
  br i1 %cond191, label %then192, label %else193, !dbg !189

and.rhs:                                          ; preds = %while.body160
  %health172 = load i64, ptr %health, align 8, !dbg !187, !tbaa !6
  %ref = load ptr, ptr %health, align 8, !dbg !187, !tbaa !190
  %w173 = load i64, ptr %w, align 8, !dbg !187, !tbaa !6
  %call174 = call i64 @cluster_health_is_down(ptr %ref, i64 %w173), !dbg !187
  %not.cmp175 = icmp eq i64 %call174, 0, !dbg !187
  %not176 = zext i1 %not.cmp175 to i64, !dbg !187
  %and.r = trunc i64 %not176 to i1, !dbg !187
  br label %and.merge, !dbg !187

and.merge:                                        ; preds = %and.rhs, %while.body160
  %and = phi i64 [ 0, %while.body160 ], [ %not176, %and.rhs ], !dbg !187
  %cond177 = trunc i64 %and to i1, !dbg !187
  br i1 %cond177, label %then178, label %else179, !dbg !187

then178:                                          ; preds = %and.merge
  store i64 1, ptr %picked, align 8, !dbg !192, !tbaa !6
  br label %while.end161, !dbg !193

else179:                                          ; preds = %and.merge
  br label %merge180, !dbg !193

merge180:                                         ; preds = %else179, %post.break181
  %ifval182 = phi i64 [ 0, %post.break181 ], [ 0, %else179 ], !dbg !193
  %w183 = load i64, ptr %w, align 8, !dbg !194, !tbaa !6
  %add184 = add i64 %w183, 1, !dbg !194
  %rem185 = srem i64 %add184, %call, !dbg !194
  store i64 %rem185, ptr %w, align 8, !dbg !194, !tbaa !6
  %skipped186 = load i64, ptr %skipped, align 8, !dbg !189, !tbaa !6
  %add187 = add i64 %skipped186, 1, !dbg !189
  store i64 %add187, ptr %skipped, align 8, !dbg !189, !tbaa !6
  br label %while.cond159, !dbg !189

post.break181:                                    ; No predecessors!
  br label %merge180, !dbg !193

then192:                                          ; preds = %while.end161
  %em195 = alloca i64, align 8, !dbg !195
  %call196 = call i64 @brm_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call26), !dbg !195
  store i64 %call196, ptr %em195, align 8, !dbg !195, !tbaa !6
    #dbg_declare(ptr %em195, !106, !DIExpression(), !196)
  %em197 = load i64, ptr %em195, align 8, !dbg !197, !tbaa !6
  %call198 = call i64 @brm_cat(i64 %em197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !197
  store i64 %call198, ptr %em195, align 8, !dbg !197, !tbaa !6
  %em199 = load i64, ptr %em195, align 8, !dbg !198, !tbaa !6
  %health200 = load i64, ptr %health, align 8, !dbg !198, !tbaa !6
  %ref201 = load ptr, ptr %health, align 8, !dbg !198, !tbaa !190
  %call202 = call i64 @cluster_health_format_summary(ptr %ref201), !dbg !198
  %call203 = call i64 @brm_cat(i64 %em199, i64 %call202), !dbg !198
  store i64 %call203, ptr %em195, align 8, !dbg !198, !tbaa !6
  %em204 = load i64, ptr %em195, align 8, !dbg !199, !tbaa !6
  %call205 = call i64 @brm_cat(i64 %em204, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !199
  store i64 %call205, ptr %em195, align 8, !dbg !199, !tbaa !6
  %em206 = load i64, ptr %em195, align 8, !dbg !200, !tbaa !6
  store i64 %em206, ptr %last_err, align 8, !dbg !200, !tbaa !6
  br label %while.end151, !dbg !201

else193:                                          ; preds = %while.end161
  br label %merge194, !dbg !201

merge194:                                         ; preds = %else193, %post.break207
  %ifval208 = phi i64 [ 0, %post.break207 ], [ 0, %else193 ], !dbg !201
  %hop209 = load i64, ptr %hop, align 8, !dbg !202, !tbaa !6
  %add210 = add i64 %hop209, 1, !dbg !202
  store i64 %add210, ptr %hop, align 8, !dbg !202, !tbaa !6
  %cluster211 = load i64, ptr %cluster, align 8, !dbg !203, !tbaa !6
  %w212 = load i64, ptr %w, align 8, !dbg !203, !tbaa !6
  %call213 = call i64 @rbe_cluster_worker_address_at(i64 %cluster211, i64 %w212), !dbg !203
  %cand_addr_s = alloca i64, align 8, !dbg !203
  store i64 %call213, ptr %cand_addr_s, align 8, !dbg !203
    #dbg_declare(ptr %cand_addr_s, !107, !DIExpression(), !204)
  %call214 = call i64 @brt_resolve_address(i64 %call213), !dbg !205
  %addr = alloca i64, align 8, !dbg !205
  store i64 %call214, ptr %addr, align 8, !dbg !205
    #dbg_declare(ptr %addr, !108, !DIExpression(), !206)
  %call215 = call i64 @brt_addr_ok(i64 %call214), !dbg !205
  %not.cmp216 = icmp eq i64 %call215, 0, !dbg !205
  %not217 = zext i1 %not.cmp216 to i64, !dbg !205
  %cond218 = trunc i64 %not217 to i1, !dbg !205
  br i1 %cond218, label %then219, label %else220, !dbg !205

post.break207:                                    ; No predecessors!
  br label %merge194, !dbg !201

then219:                                          ; preds = %merge194
  %em222 = alloca i64, align 8, !dbg !207
  %call223 = call i64 @brm_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call26), !dbg !207
  store i64 %call223, ptr %em222, align 8, !dbg !207, !tbaa !6
    #dbg_declare(ptr %em222, !109, !DIExpression(), !208)
  %em224 = load i64, ptr %em222, align 8, !dbg !209, !tbaa !6
  %call225 = call i64 @brm_cat(i64 %em224, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !209
  store i64 %call225, ptr %em222, align 8, !dbg !209, !tbaa !6
  %em226 = load i64, ptr %em222, align 8, !dbg !210, !tbaa !6
  %call227 = call i64 @brt_addr_error_msg(i64 %call214), !dbg !210
  %call228 = call i64 @brm_cat(i64 %em226, i64 %call227), !dbg !210
  store i64 %call228, ptr %em222, align 8, !dbg !210, !tbaa !6
  %em229 = load i64, ptr %em222, align 8, !dbg !211, !tbaa !6
  store i64 %em229, ptr %last_err, align 8, !dbg !211, !tbaa !6
  %health230 = load i64, ptr %health, align 8, !dbg !211, !tbaa !6
  %ref231 = load ptr, ptr %health, align 8, !dbg !211, !tbaa !190
  %w232 = load i64, ptr %w, align 8, !dbg !211, !tbaa !6
  %call233 = call i64 @brt_addr_error_msg(i64 %call214), !dbg !211
  %call234 = call i64 @cluster_health_mark_down(ptr %ref231, i64 %w232, i64 %call233), !dbg !211
  %attempts235 = load i64, ptr %attempts, align 8, !dbg !212, !tbaa !6
  %add236 = add i64 %attempts235, 1, !dbg !212
  store i64 %add236, ptr %attempts, align 8, !dbg !212, !tbaa !6
  br label %while.cond149, !dbg !213

else220:                                          ; preds = %merge194
  br label %merge221, !dbg !213

merge221:                                         ; preds = %else220, %post.cont
  %ifval237 = phi i64 [ 0, %post.cont ], [ 0, %else220 ], !dbg !213
  %plan238 = load i64, ptr %plan, align 8, !dbg !214, !tbaa !6
  %i239 = load i64, ptr %i, align 8, !dbg !214, !tbaa !6
  %verbose240 = load i64, ptr %verbose, align 8, !dbg !214, !tbaa !6
  %call241 = call i64 @brt_dispatch_one(i64 %plan238, i64 %i239, i64 %call214, i64 %call213, i64 %verbose240), !dbg !214
  %outc242 = alloca i64, align 8, !dbg !214
  store i64 %call241, ptr %outc242, align 8, !dbg !214
    #dbg_declare(ptr %outc242, !110, !DIExpression(), !215)
  %call243 = call i64 @brt_unit_outcome_ok(i64 %call241), !dbg !214
  %cond244 = trunc i64 %call243 to i1, !dbg !214
  br i1 %cond244, label %then245, label %else246, !dbg !214

post.cont:                                        ; No predecessors!
  br label %merge221, !dbg !213

then245:                                          ; preds = %merge221
  store i64 1, ptr %unit_done, align 8, !dbg !216, !tbaa !6
  br label %while.end151, !dbg !217

else246:                                          ; preds = %merge221
  br label %merge247, !dbg !217

merge247:                                         ; preds = %else246, %post.break248
  %ifval249 = phi i64 [ 0, %post.break248 ], [ 0, %else246 ], !dbg !217
  %call250 = call i64 @brt_unit_outcome_error_msg(i64 %call241), !dbg !218
  %em251 = alloca i64, align 8, !dbg !218
  store i64 %call250, ptr %em251, align 8, !dbg !218
    #dbg_declare(ptr %em251, !111, !DIExpression(), !219)
  store i64 %call250, ptr %last_err, align 8, !dbg !220, !tbaa !6
  %call252 = call i64 @cluster_health_is_network_failure(i64 %call250), !dbg !220
  %cond253 = trunc i64 %call252 to i1, !dbg !220
  br i1 %cond253, label %then254, label %else255, !dbg !220

post.break248:                                    ; No predecessors!
  br label %merge247, !dbg !217

then254:                                          ; preds = %merge247
  %health257 = load i64, ptr %health, align 8, !dbg !220, !tbaa !6
  %ref258 = load ptr, ptr %health, align 8, !dbg !220, !tbaa !190
  %w259 = load i64, ptr %w, align 8, !dbg !220, !tbaa !6
  %call260 = call i64 @cluster_health_mark_down(ptr %ref258, i64 %w259, i64 %call250), !dbg !220
  %verbose261 = load i64, ptr %verbose, align 8, !dbg !220, !tbaa !6
  %cond262 = trunc i64 %verbose261 to i1, !dbg !220
  br i1 %cond262, label %then263, label %else264, !dbg !220

else255:                                          ; preds = %merge247
  br label %merge256, !dbg !221

merge256:                                         ; preds = %else255, %post.cont271
  %ifval272 = phi i64 [ 0, %post.cont271 ], [ 0, %else255 ], !dbg !221
  br label %while.end151, !dbg !186

then263:                                          ; preds = %then254
  %call266 = call i64 @brm_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call213), !dbg !220
  %call267 = call i64 @eprintln(i64 %call266), !dbg !220
  br label %merge265, !dbg !220

else264:                                          ; preds = %then254
  br label %merge265, !dbg !220

merge265:                                         ; preds = %else264, %then263
  %ifval268 = phi i64 [ %call267, %then263 ], [ 0, %else264 ], !dbg !220
  %attempts269 = load i64, ptr %attempts, align 8, !dbg !222, !tbaa !6
  %add270 = add i64 %attempts269, 1, !dbg !222
  store i64 %add270, ptr %attempts, align 8, !dbg !222, !tbaa !6
  br label %while.cond149, !dbg !221

post.cont271:                                     ; No predecessors!
  br label %merge256, !dbg !221

post.break273:                                    ; No predecessors!
  br label %while.cond149, !dbg !186

then278:                                          ; preds = %while.end151
  %r281 = load i64, ptr %r, align 8, !dbg !223, !tbaa !6
  %s.ptr282 = inttoptr i64 %r281 to ptr, !dbg !223
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr282, i32 0, i32 2, !dbg !223
  %units_failed284 = load i64, ptr %field283, align 8, !dbg !223
  %add285 = add i64 %units_failed284, 1, !dbg !223
  %r286 = load i64, ptr %r, align 8, !dbg !223, !tbaa !6
  %s.ptr287 = inttoptr i64 %r286 to ptr, !dbg !223
  %field288 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr287, i32 0, i32 2, !dbg !223
  store i64 %add285, ptr %field288, align 8, !dbg !223
  %em289 = alloca i64, align 8, !dbg !224
  %last_err290 = load i64, ptr %last_err, align 8, !dbg !224, !tbaa !6
  store i64 %last_err290, ptr %em289, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %em289, !112, !DIExpression(), !225)
  %em291 = load i64, ptr %em289, align 8, !dbg !226, !tbaa !6
  %plan292 = load i64, ptr %plan, align 8, !dbg !226, !tbaa !6
  %i293 = load i64, ptr %i, align 8, !dbg !226, !tbaa !6
  %add294 = add i64 %i293, 1, !dbg !226
  %call295 = call i64 @brm_append_remaining_suffix(i64 %em291, i64 %plan292, i64 %add294, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !226
  store i64 %call295, ptr %em289, align 8, !dbg !226, !tbaa !6
  %r296 = load i64, ptr %r, align 8, !dbg !227, !tbaa !6
  %s.ptr297 = inttoptr i64 %r296 to ptr, !dbg !227
  %field298 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr297, i32 0, i32 0, !dbg !227
  store i64 0, ptr %field298, align 8, !dbg !227
  %em299 = load i64, ptr %em289, align 8, !dbg !228, !tbaa !6
  %r300 = load i64, ptr %r, align 8, !dbg !228, !tbaa !6
  %s.ptr301 = inttoptr i64 %r300 to ptr, !dbg !228
  %field302 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr301, i32 0, i32 3, !dbg !228
  store i64 %em299, ptr %field302, align 8, !dbg !228
  %verbose303 = load i64, ptr %verbose, align 8, !dbg !228, !tbaa !6
  %cond304 = trunc i64 %verbose303 to i1, !dbg !228
  br i1 %cond304, label %then305, label %else306, !dbg !228

else279:                                          ; preds = %while.end151
  br label %merge280, !dbg !229

merge280:                                         ; preds = %else279, %post.break311
  %ifval312 = phi i64 [ 0, %post.break311 ], [ 0, %else279 ], !dbg !229
  %r313 = load i64, ptr %r, align 8, !dbg !155, !tbaa !6
  %s.ptr314 = inttoptr i64 %r313 to ptr, !dbg !155
  %field315 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr314, i32 0, i32 1, !dbg !155
  %units_built316 = load i64, ptr %field315, align 8, !dbg !155
  %add317 = add i64 %units_built316, 1, !dbg !155
  %r318 = load i64, ptr %r, align 8, !dbg !155, !tbaa !6
  %s.ptr319 = inttoptr i64 %r318 to ptr, !dbg !155
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr319, i32 0, i32 1, !dbg !155
  store i64 %add317, ptr %field320, align 8, !dbg !155
  br label %merge36, !dbg !155

then305:                                          ; preds = %then278
  %em308 = load i64, ptr %em289, align 8, !dbg !228, !tbaa !6
  %call309 = call i64 @eprintln(i64 %em308), !dbg !228
  br label %merge307, !dbg !228

else306:                                          ; preds = %then278
  br label %merge307, !dbg !228

merge307:                                         ; preds = %else306, %then305
  %ifval310 = phi i64 [ %call309, %then305 ], [ 0, %else306 ], !dbg !228
  store i64 1, ptr %failed, align 8, !dbg !230, !tbaa !6
  br label %while.end, !dbg !229

post.break311:                                    ; No predecessors!
  br label %merge280, !dbg !229

then329:                                          ; preds = %while.end
  %r332 = load i64, ptr %r, align 8, !dbg !231, !tbaa !6
  %s.ptr333 = inttoptr i64 %r332 to ptr, !dbg !231
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr333, i32 0, i32 0, !dbg !231
  store i64 1, ptr %field334, align 8, !dbg !231
  %r335 = load i64, ptr %r, align 8, !dbg !232, !tbaa !6
  %s.ptr336 = inttoptr i64 %r335 to ptr, !dbg !232
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr336, i32 0, i32 3, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field337, align 8, !dbg !232
  br label %merge331, !dbg !232

else330:                                          ; preds = %while.end
  br label %merge331, !dbg !232

merge331:                                         ; preds = %else330, %then329
  %ifval338 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), %then329 ], [ 0, %else330 ], !dbg !232
  %r339 = load i64, ptr %r, align 8, !dbg !233, !tbaa !6
  ret i64 %r339, !dbg !233
}

declare noalias ptr @malloc(i32)

declare i64 @cluster_health_new(i64)

declare i64 @build_plan_unit_name(i64, i64)

declare i64 @brl_dispatch_one(i64, i64, i64, i64, i64, i64)

declare i64 @brl_unit_outcome_platform_unsupported(i64)

declare i64 @brl_unit_outcome_error_msg(i64)

declare i64 @brl_unit_outcome_ok(i64)

declare i64 @cluster_health_is_down(i64, i64)

declare i64 @cluster_health_format_summary(i64)

declare i64 @brt_addr_error_msg(i64)

declare i64 @cluster_health_mark_down(i64, i64, i64)

declare i64 @brt_dispatch_one(i64, i64, i64, i64, i64)

declare i64 @brt_unit_outcome_ok(i64)

declare i64 @brt_unit_outcome_error_msg(i64)

declare i64 @cluster_health_is_network_failure(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_remote_mixed.vl", directory: ".")
!2 = distinct !DISubprogram(name: "brm_cat", linkageName: "brm_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 28, column: 43, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "brm_dispatch_ok", linkageName: "brm_dispatch_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 41, column: 54, scope: !10)
!12 = distinct !DISubprogram(name: "brm_dispatch_units_built", linkageName: "brm_dispatch_units_built", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 42, column: 62, scope: !12)
!14 = distinct !DISubprogram(name: "brm_dispatch_units_failed", linkageName: "brm_dispatch_units_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 43, column: 63, scope: !14)
!16 = distinct !DISubprogram(name: "brm_dispatch_error_msg", linkageName: "brm_dispatch_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 44, column: 63, scope: !16)
!18 = distinct !DISubprogram(name: "brm_starts_with_loopback", linkageName: "brm_starts_with_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "prefix", scope: !18, file: !1, line: 51, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocation(line: 51, column: 5, scope: !18)
!23 = !DILocation(line: 51, scope: !18)
!24 = !DILocation(line: 52, column: 33, scope: !18)
!25 = !DILocation(line: 53, column: 5, scope: !18)
!26 = distinct !DISubprogram(name: "brm_is_mixed_cluster", linkageName: "brm_is_mixed_cluster", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29, !30, !31, !32, !33}
!28 = !DILocalVariable(name: "n", scope: !26, file: !1, line: 60, type: !21)
!29 = !DILocalVariable(name: "have_lb", scope: !26, file: !1, line: 62, type: !21)
!30 = !DILocalVariable(name: "have_tcp", scope: !26, file: !1, line: 63, type: !21)
!31 = !DILocalVariable(name: "i", scope: !26, file: !1, line: 64, type: !21)
!32 = !DILocalVariable(name: "addr", scope: !26, file: !1, line: 66, type: !21)
!33 = !DILocalVariable(name: "r", scope: !26, file: !1, line: 70, type: !21)
!34 = !DILocation(line: 60, column: 5, scope: !26)
!35 = !DILocation(line: 60, scope: !26)
!36 = !DILocation(line: 61, column: 16, scope: !26)
!37 = !DILocation(line: 62, column: 5, scope: !26)
!38 = !DILocation(line: 62, scope: !26)
!39 = !DILocation(line: 63, column: 5, scope: !26)
!40 = !DILocation(line: 63, scope: !26)
!41 = !DILocation(line: 64, column: 5, scope: !26)
!42 = !DILocation(line: 64, scope: !26)
!43 = !DILocation(line: 65, column: 5, scope: !26)
!44 = !DILocation(line: 66, column: 9, scope: !26)
!45 = !DILocation(line: 66, scope: !26)
!46 = !DILocation(line: 79, column: 5, scope: !26)
!47 = !DILocation(line: 68, column: 21, scope: !26)
!48 = !DILocation(line: 70, column: 13, scope: !26)
!49 = !DILocation(line: 70, scope: !26)
!50 = !DILocation(line: 74, column: 17, scope: !26)
!51 = !DILocation(line: 77, column: 11, scope: !26)
!52 = !DILocation(line: 72, column: 26, scope: !26)
!53 = distinct !DISubprogram(name: "brm_count_remaining_dispatch_units", linkageName: "brm_count_remaining_dispatch_units", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57}
!55 = !DILocalVariable(name: "n", scope: !53, file: !1, line: 87, type: !21)
!56 = !DILocalVariable(name: "remaining", scope: !53, file: !1, line: 88, type: !21)
!57 = !DILocalVariable(name: "i", scope: !53, file: !1, line: 89, type: !21)
!58 = !DILocation(line: 87, column: 5, scope: !53)
!59 = !DILocation(line: 87, scope: !53)
!60 = !DILocation(line: 88, column: 5, scope: !53)
!61 = !DILocation(line: 88, scope: !53)
!62 = !DILocation(line: 89, column: 5, scope: !53)
!63 = !DILocation(line: 89, scope: !53)
!64 = !DILocation(line: 90, column: 5, scope: !53)
!65 = !DILocation(line: 96, column: 5, scope: !53)
!66 = !DILocation(line: 92, column: 23, scope: !53)
!67 = !DILocation(line: 94, column: 11, scope: !53)
!68 = distinct !DISubprogram(name: "brm_append_remaining_suffix", linkageName: "brm_append_remaining_suffix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71}
!70 = !DILocalVariable(name: "remaining", scope: !68, file: !1, line: 100, type: !21)
!71 = !DILocalVariable(name: "out", scope: !68, file: !1, line: 102, type: !21)
!72 = !DILocation(line: 100, column: 5, scope: !68)
!73 = !DILocation(line: 100, scope: !68)
!74 = !DILocation(line: 101, column: 25, scope: !68)
!75 = !DILocation(line: 102, column: 5, scope: !68)
!76 = !DILocation(line: 102, scope: !68)
!77 = !DILocation(line: 103, column: 9, scope: !68)
!78 = !DILocation(line: 104, column: 9, scope: !68)
!79 = !DILocation(line: 105, column: 9, scope: !68)
!80 = !DILocation(line: 106, column: 5, scope: !68)
!81 = distinct !DISubprogram(name: "brm_dispatch_mixed", linkageName: "brm_dispatch_mixed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112}
!83 = !DILocalVariable(name: "r", scope: !81, file: !1, line: 120, type: !21)
!84 = !DILocalVariable(name: "wcount", scope: !81, file: !1, line: 127, type: !21)
!85 = !DILocalVariable(name: "health", scope: !81, file: !1, line: 133, type: !21)
!86 = !DILocalVariable(name: "n", scope: !81, file: !1, line: 134, type: !21)
!87 = !DILocalVariable(name: "i", scope: !81, file: !1, line: 135, type: !21)
!88 = !DILocalVariable(name: "unit_idx", scope: !81, file: !1, line: 136, type: !21)
!89 = !DILocalVariable(name: "lb_attempts", scope: !81, file: !1, line: 137, type: !21)
!90 = !DILocalVariable(name: "failed", scope: !81, file: !1, line: 138, type: !21)
!91 = !DILocalVariable(name: "action", scope: !81, file: !1, line: 140, type: !21)
!92 = !DILocalVariable(name: "unit_name", scope: !81, file: !1, line: 144, type: !21)
!93 = !DILocalVariable(name: "worker_i", scope: !81, file: !1, line: 145, type: !21)
!94 = !DILocalVariable(name: "addr_s", scope: !81, file: !1, line: 147, type: !21)
!95 = !DILocalVariable(name: "outc", scope: !81, file: !1, line: 151, type: !21)
!96 = !DILocalVariable(name: "em", scope: !81, file: !1, line: 160, type: !21)
!97 = !DILocalVariable(name: "em", scope: !81, file: !1, line: 172, type: !21)
!98 = !DILocalVariable(name: "attempts", scope: !81, file: !1, line: 185, type: !21)
!99 = !DILocalVariable(name: "unit_done", scope: !81, file: !1, line: 186, type: !21)
!100 = !DILocalVariable(name: "last_err", scope: !81, file: !1, line: 187, type: !21)
!101 = !DILocalVariable(name: "hop", scope: !81, file: !1, line: 188, type: !21)
!102 = !DILocalVariable(name: "w", scope: !81, file: !1, line: 190, type: !21)
!103 = !DILocalVariable(name: "skipped", scope: !81, file: !1, line: 191, type: !21)
!104 = !DILocalVariable(name: "picked", scope: !81, file: !1, line: 192, type: !21)
!105 = !DILocalVariable(name: "cand_addr", scope: !81, file: !1, line: 194, type: !21)
!106 = !DILocalVariable(name: "em", scope: !81, file: !1, line: 203, type: !21)
!107 = !DILocalVariable(name: "cand_addr_s", scope: !81, file: !1, line: 211, type: !21)
!108 = !DILocalVariable(name: "addr", scope: !81, file: !1, line: 212, type: !21)
!109 = !DILocalVariable(name: "em", scope: !81, file: !1, line: 214, type: !21)
!110 = !DILocalVariable(name: "outc", scope: !81, file: !1, line: 222, type: !21)
!111 = !DILocalVariable(name: "em", scope: !81, file: !1, line: 227, type: !21)
!112 = !DILocalVariable(name: "em", scope: !81, file: !1, line: 241, type: !21)
!113 = !DILocation(line: 120, column: 5, scope: !81)
!114 = !DILocation(line: 120, scope: !81)
!115 = !DILocation(line: 127, column: 5, scope: !81)
!116 = !DILocation(line: 127, scope: !81)
!117 = !DILocation(line: 129, column: 21, scope: !81)
!118 = !DILocation(line: 130, column: 9, scope: !81)
!119 = !DILocation(line: 133, column: 5, scope: !81)
!120 = !DILocation(line: 133, scope: !81)
!121 = !DILocation(line: 134, column: 5, scope: !81)
!122 = !DILocation(line: 134, scope: !81)
!123 = !DILocation(line: 135, column: 5, scope: !81)
!124 = !DILocation(line: 135, scope: !81)
!125 = !DILocation(line: 136, column: 5, scope: !81)
!126 = !DILocation(line: 136, scope: !81)
!127 = !DILocation(line: 137, column: 5, scope: !81)
!128 = !DILocation(line: 137, scope: !81)
!129 = !DILocation(line: 138, column: 5, scope: !81)
!130 = !DILocation(line: 138, scope: !81)
!131 = !DILocation(line: 139, column: 5, scope: !81)
!132 = !DILocation(line: 140, column: 9, scope: !81)
!133 = !DILocation(line: 140, scope: !81)
!134 = !DILocation(line: 251, column: 15, scope: !81)
!135 = !DILocation(line: 142, column: 15, scope: !81)
!136 = !DILocation(line: 144, column: 13, scope: !81)
!137 = !DILocation(line: 144, scope: !81)
!138 = !DILocation(line: 145, column: 13, scope: !81)
!139 = !DILocation(line: 145, scope: !81)
!140 = !DILocation(line: 146, column: 22, scope: !81)
!141 = !DILocation(line: 147, column: 13, scope: !81)
!142 = !DILocation(line: 147, scope: !81)
!143 = !DILocation(line: 150, column: 29, scope: !81)
!144 = !DILocation(line: 151, column: 17, scope: !81)
!145 = !DILocation(line: 151, scope: !81)
!146 = !DILocation(line: 185, column: 17, scope: !81)
!147 = !DILocation(line: 185, scope: !81)
!148 = !DILocation(line: 186, column: 17, scope: !81)
!149 = !DILocation(line: 186, scope: !81)
!150 = !DILocation(line: 187, column: 17, scope: !81)
!151 = !DILocation(line: 187, scope: !81)
!152 = !DILocation(line: 188, column: 17, scope: !81)
!153 = !DILocation(line: 188, scope: !81)
!154 = !DILocation(line: 189, column: 17, scope: !81)
!155 = !DILocation(line: 249, column: 31, scope: !81)
!156 = !DILocation(line: 168, column: 21, scope: !81)
!157 = !DILocation(line: 154, column: 30, scope: !81)
!158 = !DILocation(line: 155, column: 40, scope: !81)
!159 = !DILocation(line: 156, column: 37, scope: !81)
!160 = !DILocation(line: 157, column: 25, scope: !81)
!161 = !DILocation(line: 159, column: 36, scope: !81)
!162 = !DILocation(line: 160, column: 21, scope: !81)
!163 = !DILocation(line: 160, scope: !81)
!164 = !DILocation(line: 161, column: 24, scope: !81)
!165 = !DILocation(line: 162, column: 24, scope: !81)
!166 = !DILocation(line: 163, column: 24, scope: !81)
!167 = !DILocation(line: 164, column: 26, scope: !81)
!168 = !DILocation(line: 165, column: 33, scope: !81)
!169 = !DILocation(line: 167, column: 28, scope: !81)
!170 = !DILocation(line: 171, column: 36, scope: !81)
!171 = !DILocation(line: 172, column: 21, scope: !81)
!172 = !DILocation(line: 172, scope: !81)
!173 = !DILocation(line: 173, column: 24, scope: !81)
!174 = !DILocation(line: 174, column: 26, scope: !81)
!175 = !DILocation(line: 175, column: 33, scope: !81)
!176 = !DILocation(line: 178, column: 21, scope: !81)
!177 = !DILocation(line: 180, column: 31, scope: !81)
!178 = !DILocation(line: 177, column: 28, scope: !81)
!179 = !DILocation(line: 190, column: 21, scope: !81)
!180 = !DILocation(line: 190, scope: !81)
!181 = !DILocation(line: 191, column: 21, scope: !81)
!182 = !DILocation(line: 191, scope: !81)
!183 = !DILocation(line: 192, column: 21, scope: !81)
!184 = !DILocation(line: 192, scope: !81)
!185 = !DILocation(line: 193, column: 21, scope: !81)
!186 = !DILocation(line: 237, column: 21, scope: !81)
!187 = !DILocation(line: 194, column: 25, scope: !81)
!188 = !DILocation(line: 194, scope: !81)
!189 = !DILocation(line: 200, column: 33, scope: !81)
!190 = !{!191, !191, i64 0}
!191 = !{!"vela_ptr", !8, i64 0}
!192 = !DILocation(line: 196, column: 36, scope: !81)
!193 = !DILocation(line: 197, column: 29, scope: !81)
!194 = !DILocation(line: 199, column: 27, scope: !81)
!195 = !DILocation(line: 203, column: 25, scope: !81)
!196 = !DILocation(line: 203, scope: !81)
!197 = !DILocation(line: 204, column: 28, scope: !81)
!198 = !DILocation(line: 205, column: 28, scope: !81)
!199 = !DILocation(line: 206, column: 28, scope: !81)
!200 = !DILocation(line: 207, column: 34, scope: !81)
!201 = !DILocation(line: 208, column: 25, scope: !81)
!202 = !DILocation(line: 210, column: 25, scope: !81)
!203 = !DILocation(line: 211, column: 21, scope: !81)
!204 = !DILocation(line: 211, scope: !81)
!205 = !DILocation(line: 212, column: 21, scope: !81)
!206 = !DILocation(line: 212, scope: !81)
!207 = !DILocation(line: 214, column: 25, scope: !81)
!208 = !DILocation(line: 214, scope: !81)
!209 = !DILocation(line: 215, column: 28, scope: !81)
!210 = !DILocation(line: 216, column: 28, scope: !81)
!211 = !DILocation(line: 217, column: 34, scope: !81)
!212 = !DILocation(line: 219, column: 34, scope: !81)
!213 = !DILocation(line: 220, column: 25, scope: !81)
!214 = !DILocation(line: 222, column: 21, scope: !81)
!215 = !DILocation(line: 222, scope: !81)
!216 = !DILocation(line: 224, column: 35, scope: !81)
!217 = !DILocation(line: 225, column: 25, scope: !81)
!218 = !DILocation(line: 227, column: 21, scope: !81)
!219 = !DILocation(line: 227, scope: !81)
!220 = !DILocation(line: 228, column: 30, scope: !81)
!221 = !DILocation(line: 235, column: 25, scope: !81)
!222 = !DILocation(line: 234, column: 34, scope: !81)
!223 = !DILocation(line: 240, column: 36, scope: !81)
!224 = !DILocation(line: 241, column: 21, scope: !81)
!225 = !DILocation(line: 241, scope: !81)
!226 = !DILocation(line: 242, column: 24, scope: !81)
!227 = !DILocation(line: 243, column: 26, scope: !81)
!228 = !DILocation(line: 244, column: 33, scope: !81)
!229 = !DILocation(line: 247, column: 21, scope: !81)
!230 = !DILocation(line: 246, column: 28, scope: !81)
!231 = !DILocation(line: 256, column: 14, scope: !81)
!232 = !DILocation(line: 257, column: 21, scope: !81)
!233 = !DILocation(line: 259, column: 5, scope: !81)

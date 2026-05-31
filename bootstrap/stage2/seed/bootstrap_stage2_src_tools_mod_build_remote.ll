; ModuleID = 'bootstrap/stage2/src/tools/mod/build_remote.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_remote.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"rbe-add-worker: empty spec\00" }>
@.vstr.5 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"rbe-add-worker: missing id before '@' in '\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"worker-\00" }>
@.vstr.8 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"rbe-add-worker: missing host:port in '\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.10 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"rbe-add-worker: address must be host:port in '\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.12 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"rbe worker spec '\00" }>
@.vstr.13 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"': capacity must be a positive integer\00" }>
@.vstr.14 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"rbe worker spec '\00" }>
@.vstr.15 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"': capacity must be a positive integer\00" }>
@.vstr.16 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"rbe worker spec '\00" }>
@.vstr.17 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"': capacity must be > 0\00" }>
@.vstr.18 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"rbe-add-worker: empty address in '\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela mod build: \00" }>
@.vstr.22 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela mod build: invalid RBE config: \00" }>
@.vstr.23 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela mod build: \00" }>
@.vstr.24 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"vela mod build: --rbe enabled but cluster invalid: \00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.26 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"queued -> unassigned\00" }>
@.vstr.27 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"queued -> assigned\00" }>
@.vstr.28 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela mod build: RBE \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"\0Aqueued \00" }>
@.vstr.31 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c" remote jobs; assigned \00" }>
@.vstr.32 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"; unassigned \00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela mod build: RBE workers configured (\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c") and \00" }>
@.vstr.39 = internal constant <{ i64, [95 x i8] }> <{ i64 94, [95 x i8] c" jobs queued/assigned; cluster has unsupported worker addresses (no dispatch backend matched).\00" }>

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @empty_result()

define internal i64 @br_cat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @br_job_target(i64 %0, i64 %1) !dbg !10 {
entry:
  %plan = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %plan, align 8, !dbg !5
  %unit_i = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %unit_i, align 8, !dbg !5
  %plan1 = load i64, ptr %plan, align 8, !dbg !14, !tbaa !6
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !14, !tbaa !6
  %call = call i64 @build_plan_unit_out_ll_at(i64 %plan1, i64 %unit_i2, i64 0), !dbg !14
  %first = alloca i64, align 8, !dbg !14
  store i64 %call, ptr %first, align 8, !dbg !14
    #dbg_declare(ptr %first, !12, !DIExpression(), !15)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !14
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !14
  %strne = zext i1 %strne.cmp to i64, !dbg !14
  %cond = trunc i64 %strne to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 %call, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %plan3 = load i64, ptr %plan, align 8, !dbg !17, !tbaa !6
  %unit_i4 = load i64, ptr %unit_i, align 8, !dbg !17, !tbaa !6
  %call5 = call i64 @build_plan_unit_name(i64 %plan3, i64 %unit_i4), !dbg !17
  ret i64 %call5, !dbg !17
}

declare i64 @build_plan_unit_out_ll_at(i64, i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @build_plan_unit_name(i64, i64)

define i64 @BrWorkerSpec.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %ok = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %ok, !dbg !17
}

define i64 @BrWorkerSpec.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BrWorkerSpec.__field_get_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  %error = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %error, !dbg !17
}

define i64 @BrWorkerSpec.__field_set_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BrWorkerSpec.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  %id = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %id, !dbg !17
}

define i64 @BrWorkerSpec.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BrWorkerSpec.__field_get_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !17
  %address = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %address, !dbg !17
}

define i64 @BrWorkerSpec.__field_set_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @BrWorkerSpec.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !17
  %capacity = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %capacity, !dbg !17
}

define i64 @BrWorkerSpec.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define internal i64 @br_index_of_at(i64 %0) !dbg !18 {
entry:
  %s = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %s, align 8, !dbg !17
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21, !tbaa !6
    #dbg_declare(ptr %i, !20, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !23, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !23, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !23
  %lt = icmp slt i64 %i1, %call, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !23, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !23, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !23
  %eq = icmp eq i64 %chr, 64, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond5, label %then, label %else, !dbg !23

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !24

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !25, !tbaa !6
  ret i64 %i6, !dbg !25

else:                                             ; preds = %while.body
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !26, !tbaa !6
  %add = add i64 %i7, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !6
  br label %while.cond, !dbg !26
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @br_last_index_of_colon(i64 %0) !dbg !27 {
entry:
  %s = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %s, align 8, !dbg !24
  %i = alloca i64, align 8, !dbg !30
  %s1 = load i64, ptr %s, align 8, !dbg !30, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !30
  %sub = sub i64 %call, 1, !dbg !30
  store i64 %sub, ptr %i, align 8, !dbg !30, !tbaa !6
    #dbg_declare(ptr %i, !29, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %ge = icmp sge i64 %i2, 0, !dbg !32
  %ge.i64 = zext i1 %ge to i64, !dbg !32
  %cond = trunc i64 %ge.i64 to i1, !dbg !32
  br i1 %cond, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !32, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !32
  %eq = icmp eq i64 %chr, 58, !dbg !32
  %eq.i64 = zext i1 %eq to i64, !dbg !32
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !32
  br i1 %cond5, label %then, label %else, !dbg !32

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !33

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !34, !tbaa !6
  ret i64 %i6, !dbg !34

else:                                             ; preds = %while.body
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !35, !tbaa !6
  %sub8 = sub i64 %i7, 1, !dbg !35
  store i64 %sub8, ptr %i, align 8, !dbg !35, !tbaa !6
  br label %while.cond, !dbg !35
}

define internal i64 @br_count_colons(i64 %0) !dbg !36 {
entry:
  %s = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %s, align 8, !dbg !33
  %n = alloca i64, align 8, !dbg !40
  store i64 0, ptr %n, align 8, !dbg !40, !tbaa !6
    #dbg_declare(ptr %n, !38, !DIExpression(), !41)
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42, !tbaa !6
    #dbg_declare(ptr %i, !39, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !44, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !44, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !44
  %lt = icmp slt i64 %i1, %call, !dbg !44
  %lt.i64 = zext i1 %lt to i64, !dbg !44
  %cond = trunc i64 %lt.i64 to i1, !dbg !44
  br i1 %cond, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !44, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !44, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !44
  %eq = icmp eq i64 %chr, 58, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond5, label %then, label %else, !dbg !44

while.end:                                        ; preds = %while.cond
  %n9 = load i64, ptr %n, align 8, !dbg !45, !tbaa !6
  ret i64 %n9, !dbg !45

then:                                             ; preds = %while.body
  %n6 = load i64, ptr %n, align 8, !dbg !46, !tbaa !6
  %add = add i64 %n6, 1, !dbg !46
  store i64 %add, ptr %n, align 8, !dbg !46, !tbaa !6
  br label %merge, !dbg !46

else:                                             ; preds = %while.body
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !46
  %i7 = load i64, ptr %i, align 8, !dbg !47, !tbaa !6
  %add8 = add i64 %i7, 1, !dbg !47
  store i64 %add8, ptr %i, align 8, !dbg !47, !tbaa !6
  br label %while.cond, !dbg !47
}

define internal i64 @br_all_digits(i64 %0) !dbg !48 {
entry:
  %s = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %s, align 8, !dbg !45
  %s1 = load i64, ptr %s, align 8, !dbg !45, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !45
  %eq = icmp eq i64 %call, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 0, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !53
  store i64 0, ptr %i, align 8, !dbg !53, !tbaa !6
    #dbg_declare(ptr %i, !50, !DIExpression(), !54)
  br label %while.cond, !dbg !55

while.cond:                                       ; preds = %merge13, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !55, !tbaa !6
  %s3 = load i64, ptr %s, align 8, !dbg !55, !tbaa !6
  %call4 = call i64 @len(i64 %s3), !dbg !55
  %lt = icmp slt i64 %i2, %call4, !dbg !55
  %lt.i64 = zext i1 %lt to i64, !dbg !55
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !55
  br i1 %cond5, label %while.body, label %while.end, !dbg !55

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !56, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !56, !tbaa !6
  %chr = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !56
  %c = alloca i64, align 8, !dbg !56
  store i64 %chr, ptr %c, align 8, !dbg !56
    #dbg_declare(ptr %c, !51, !DIExpression(), !57)
  %lt8 = icmp slt i64 %chr, 48, !dbg !56
  %lt.i649 = zext i1 %lt8 to i64, !dbg !56
  %or.l = trunc i64 %lt.i649 to i1, !dbg !56
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !56

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !58

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %chr, 57, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  br label %or.merge, !dbg !56

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !56
  %cond10 = trunc i64 %or to i1, !dbg !56
  br i1 %cond10, label %then11, label %else12, !dbg !56

then11:                                           ; preds = %or.merge
  ret i64 0, !dbg !59

else12:                                           ; preds = %or.merge
  br label %merge13, !dbg !59

merge13:                                          ; preds = %else12
  %i14 = load i64, ptr %i, align 8, !dbg !60, !tbaa !6
  %add = add i64 %i14, 1, !dbg !60
  store i64 %add, ptr %i, align 8, !dbg !60, !tbaa !6
  br label %while.cond, !dbg !60
}

define internal i64 @br_parse_digits(i64 %0) !dbg !61 {
entry:
  %s = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %s, align 8, !dbg !58
  %v = alloca i64, align 8, !dbg !65
  store i64 0, ptr %v, align 8, !dbg !65, !tbaa !6
    #dbg_declare(ptr %v, !63, !DIExpression(), !66)
  %i = alloca i64, align 8, !dbg !67
  store i64 0, ptr %i, align 8, !dbg !67, !tbaa !6
    #dbg_declare(ptr %i, !64, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !69, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !69, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !69
  %lt = icmp slt i64 %i1, %call, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %v3 = load i64, ptr %v, align 8, !dbg !70, !tbaa !6
  %mul = mul i64 %v3, 10, !dbg !70
  %s4 = load i64, ptr %s, align 8, !dbg !70, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !70
  %sub = sub i64 %chr, 48, !dbg !70
  %add = add i64 %mul, %sub, !dbg !70
  store i64 %add, ptr %v, align 8, !dbg !70, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !71, !tbaa !6
  %add7 = add i64 %i6, 1, !dbg !71
  store i64 %add7, ptr %i, align 8, !dbg !71, !tbaa !6
  br label %while.cond, !dbg !71

while.end:                                        ; preds = %while.cond
  %v8 = load i64, ptr %v, align 8, !dbg !72, !tbaa !6
  ret i64 %v8, !dbg !72
}

define i64 @br_parse_worker_spec(i64 %0, i64 %1) !dbg !73 {
entry:
  %spec = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %spec, align 8, !dbg !72
  %idx = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %idx, align 8, !dbg !72
  %out = alloca i64, align 8, !dbg !83
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 0, ptr %field, align 8, !dbg !83
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !83
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !83
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !83
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !83
  store i64 1, ptr %field4, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !83
  store i64 %struct.i64, ptr %out, align 8, !dbg !83, !tbaa !6
    #dbg_declare(ptr %out, !75, !DIExpression(), !84)
  %spec5 = load i64, ptr %spec, align 8, !dbg !83, !tbaa !6
  %call = call i64 @len(i64 %spec5), !dbg !83
  %eq = icmp eq i64 %call, 0, !dbg !83
  %eq.i64 = zext i1 %eq to i64, !dbg !83
  %cond = trunc i64 %eq.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  %out6 = load i64, ptr %out, align 8, !dbg !85, !tbaa !6
  %s.ptr = inttoptr i64 %out6 to ptr, !dbg !85
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !85
  %out8 = load i64, ptr %out, align 8, !dbg !86, !tbaa !6
  ret i64 %out8, !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %rest = alloca i64, align 8, !dbg !87
  %spec9 = load i64, ptr %spec, align 8, !dbg !87, !tbaa !6
  store i64 %spec9, ptr %rest, align 8, !dbg !87, !tbaa !6
    #dbg_declare(ptr %rest, !76, !DIExpression(), !88)
  %spec10 = load i64, ptr %spec, align 8, !dbg !89, !tbaa !6
  %call11 = call i64 @br_index_of_at(i64 %spec10), !dbg !89
  %at = alloca i64, align 8, !dbg !89
  store i64 %call11, ptr %at, align 8, !dbg !89
    #dbg_declare(ptr %at, !77, !DIExpression(), !90)
  %ge = icmp sge i64 %call11, 0, !dbg !89
  %ge.i64 = zext i1 %ge to i64, !dbg !89
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !89
  br i1 %cond12, label %then13, label %else14, !dbg !89

then13:                                           ; preds = %merge
  %spec16 = load i64, ptr %spec, align 8, !dbg !91, !tbaa !6
  %call17 = call i64 @slice(i64 %spec16, i64 0, i64 %call11), !dbg !91
  %id_part = alloca i64, align 8, !dbg !91
  store i64 %call17, ptr %id_part, align 8, !dbg !91
    #dbg_declare(ptr %id_part, !78, !DIExpression(), !92)
  %call18 = call i64 @len(i64 %call17), !dbg !91
  %eq19 = icmp eq i64 %call18, 0, !dbg !91
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !91
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !91
  br i1 %cond21, label %then22, label %else23, !dbg !91

else14:                                           ; preds = %merge
  %idx39 = load i64, ptr %idx, align 8, !dbg !93, !tbaa !6
  %call40 = call i64 @__vela_i64_to_string(i64 %idx39), !dbg !93
  %call41 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call40), !dbg !93
  %out42 = load i64, ptr %out, align 8, !dbg !93, !tbaa !6
  %s.ptr43 = inttoptr i64 %out42 to ptr, !dbg !93
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !93
  store i64 %call41, ptr %field44, align 8, !dbg !93
  br label %merge15, !dbg !93

merge15:                                          ; preds = %else14, %merge24
  %ifval = phi i64 [ %call38, %merge24 ], [ %call41, %else14 ], !dbg !93
  %rest45 = load i64, ptr %rest, align 8, !dbg !93, !tbaa !6
  %call46 = call i64 @len(i64 %rest45), !dbg !93
  %eq47 = icmp eq i64 %call46, 0, !dbg !93
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !93
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !93
  br i1 %cond49, label %then50, label %else51, !dbg !93

then22:                                           ; preds = %then13
  %spec25 = load i64, ptr %spec, align 8, !dbg !94, !tbaa !6
  %call26 = call i64 @br_cat(i64 %spec25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !94
  %call27 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call26), !dbg !94
  %out28 = load i64, ptr %out, align 8, !dbg !94, !tbaa !6
  %s.ptr29 = inttoptr i64 %out28 to ptr, !dbg !94
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !94
  store i64 %call27, ptr %field30, align 8, !dbg !94
  %out31 = load i64, ptr %out, align 8, !dbg !95, !tbaa !6
  ret i64 %out31, !dbg !95

else23:                                           ; preds = %then13
  br label %merge24, !dbg !95

merge24:                                          ; preds = %else23
  %out32 = load i64, ptr %out, align 8, !dbg !96, !tbaa !6
  %s.ptr33 = inttoptr i64 %out32 to ptr, !dbg !96
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !96
  store i64 %call17, ptr %field34, align 8, !dbg !96
  %spec35 = load i64, ptr %spec, align 8, !dbg !97, !tbaa !6
  %add = add i64 %call11, 1, !dbg !97
  %spec36 = load i64, ptr %spec, align 8, !dbg !97, !tbaa !6
  %call37 = call i64 @len(i64 %spec36), !dbg !97
  %call38 = call i64 @slice(i64 %spec35, i64 %add, i64 %call37), !dbg !97
  store i64 %call38, ptr %rest, align 8, !dbg !97, !tbaa !6
  br label %merge15, !dbg !97

then50:                                           ; preds = %merge15
  %spec53 = load i64, ptr %spec, align 8, !dbg !98, !tbaa !6
  %call54 = call i64 @br_cat(i64 %spec53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !98
  %call55 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call54), !dbg !98
  %out56 = load i64, ptr %out, align 8, !dbg !98, !tbaa !6
  %s.ptr57 = inttoptr i64 %out56 to ptr, !dbg !98
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !98
  store i64 %call55, ptr %field58, align 8, !dbg !98
  %out59 = load i64, ptr %out, align 8, !dbg !99, !tbaa !6
  ret i64 %out59, !dbg !99

else51:                                           ; preds = %merge15
  br label %merge52, !dbg !99

merge52:                                          ; preds = %else51
  %rest60 = load i64, ptr %rest, align 8, !dbg !100, !tbaa !6
  %call61 = call i64 @br_count_colons(i64 %rest60), !dbg !100
  %colons = alloca i64, align 8, !dbg !100
  store i64 %call61, ptr %colons, align 8, !dbg !100
    #dbg_declare(ptr %colons, !79, !DIExpression(), !101)
  %eq62 = icmp eq i64 %call61, 0, !dbg !100
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !100
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !100
  br i1 %cond64, label %then65, label %else66, !dbg !100

then65:                                           ; preds = %merge52
  %spec68 = load i64, ptr %spec, align 8, !dbg !102, !tbaa !6
  %call69 = call i64 @br_cat(i64 %spec68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !102
  %call70 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call69), !dbg !102
  %out71 = load i64, ptr %out, align 8, !dbg !102, !tbaa !6
  %s.ptr72 = inttoptr i64 %out71 to ptr, !dbg !102
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 1, !dbg !102
  store i64 %call70, ptr %field73, align 8, !dbg !102
  %out74 = load i64, ptr %out, align 8, !dbg !103, !tbaa !6
  ret i64 %out74, !dbg !103

else66:                                           ; preds = %merge52
  br label %merge67, !dbg !103

merge67:                                          ; preds = %else66
  %ge75 = icmp sge i64 %call61, 2, !dbg !103
  %ge.i6476 = zext i1 %ge75 to i64, !dbg !103
  %cond77 = trunc i64 %ge.i6476 to i1, !dbg !103
  br i1 %cond77, label %then78, label %else79, !dbg !103

then78:                                           ; preds = %merge67
  %rest81 = load i64, ptr %rest, align 8, !dbg !104, !tbaa !6
  %call82 = call i64 @br_last_index_of_colon(i64 %rest81), !dbg !104
  %last_c = alloca i64, align 8, !dbg !104
  store i64 %call82, ptr %last_c, align 8, !dbg !104
    #dbg_declare(ptr %last_c, !80, !DIExpression(), !105)
  %rest83 = load i64, ptr %rest, align 8, !dbg !106, !tbaa !6
  %add84 = add i64 %call82, 1, !dbg !106
  %rest85 = load i64, ptr %rest, align 8, !dbg !106, !tbaa !6
  %call86 = call i64 @len(i64 %rest85), !dbg !106
  %call87 = call i64 @slice(i64 %rest83, i64 %add84, i64 %call86), !dbg !106
  %tail = alloca i64, align 8, !dbg !106
  store i64 %call87, ptr %tail, align 8, !dbg !106
    #dbg_declare(ptr %tail, !81, !DIExpression(), !107)
  %call88 = call i64 @len(i64 %call87), !dbg !106
  %eq89 = icmp eq i64 %call88, 0, !dbg !106
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !106
  %cond91 = trunc i64 %eq.i6490 to i1, !dbg !106
  br i1 %cond91, label %then92, label %else93, !dbg !106

else79:                                           ; preds = %merge67
  %rest134 = load i64, ptr %rest, align 8, !dbg !108, !tbaa !6
  %out135 = load i64, ptr %out, align 8, !dbg !108, !tbaa !6
  %s.ptr136 = inttoptr i64 %out135 to ptr, !dbg !108
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 3, !dbg !108
  store i64 %rest134, ptr %field137, align 8, !dbg !108
  %out138 = load i64, ptr %out, align 8, !dbg !109, !tbaa !6
  %s.ptr139 = inttoptr i64 %out138 to ptr, !dbg !109
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 4, !dbg !109
  store i64 1, ptr %field140, align 8, !dbg !109
  br label %merge80, !dbg !109

merge80:                                          ; preds = %else79, %merge118
  %ifval141 = phi i64 [ %call114, %merge118 ], [ 1, %else79 ], !dbg !109
  %out142 = load i64, ptr %out, align 8, !dbg !109, !tbaa !6
  %s.ptr143 = inttoptr i64 %out142 to ptr, !dbg !109
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 3, !dbg !109
  %address = load i64, ptr %field144, align 8, !dbg !109
  %call145 = call i64 @len(i64 %address), !dbg !109
  %eq146 = icmp eq i64 %call145, 0, !dbg !109
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !109
  %cond148 = trunc i64 %eq.i64147 to i1, !dbg !109
  br i1 %cond148, label %then149, label %else150, !dbg !109

then92:                                           ; preds = %then78
  %spec95 = load i64, ptr %spec, align 8, !dbg !110, !tbaa !6
  %call96 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %spec95), !dbg !110
  %call97 = call i64 @__vela_string_concat(i64 %call96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !110
  %out98 = load i64, ptr %out, align 8, !dbg !110, !tbaa !6
  %s.ptr99 = inttoptr i64 %out98 to ptr, !dbg !110
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !110
  store i64 %call97, ptr %field100, align 8, !dbg !110
  %out101 = load i64, ptr %out, align 8, !dbg !111, !tbaa !6
  ret i64 %out101, !dbg !111

else93:                                           ; preds = %then78
  br label %merge94, !dbg !111

merge94:                                          ; preds = %else93
  %call102 = call i64 @br_all_digits(i64 %call87), !dbg !111
  %not.cmp = icmp eq i64 %call102, 0, !dbg !111
  %not = zext i1 %not.cmp to i64, !dbg !111
  %cond103 = trunc i64 %not to i1, !dbg !111
  br i1 %cond103, label %then104, label %else105, !dbg !111

then104:                                          ; preds = %merge94
  %spec107 = load i64, ptr %spec, align 8, !dbg !112, !tbaa !6
  %call108 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %spec107), !dbg !112
  %call109 = call i64 @__vela_string_concat(i64 %call108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !112
  %out110 = load i64, ptr %out, align 8, !dbg !112, !tbaa !6
  %s.ptr111 = inttoptr i64 %out110 to ptr, !dbg !112
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !112
  store i64 %call109, ptr %field112, align 8, !dbg !112
  %out113 = load i64, ptr %out, align 8, !dbg !113, !tbaa !6
  ret i64 %out113, !dbg !113

else105:                                          ; preds = %merge94
  br label %merge106, !dbg !113

merge106:                                         ; preds = %else105
  %call114 = call i64 @br_parse_digits(i64 %call87), !dbg !114
  %cap_v = alloca i64, align 8, !dbg !114
  store i64 %call114, ptr %cap_v, align 8, !dbg !114
    #dbg_declare(ptr %cap_v, !82, !DIExpression(), !115)
  %le = icmp sle i64 %call114, 0, !dbg !114
  %le.i64 = zext i1 %le to i64, !dbg !114
  %cond115 = trunc i64 %le.i64 to i1, !dbg !114
  br i1 %cond115, label %then116, label %else117, !dbg !114

then116:                                          ; preds = %merge106
  %spec119 = load i64, ptr %spec, align 8, !dbg !116, !tbaa !6
  %call120 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %spec119), !dbg !116
  %call121 = call i64 @__vela_string_concat(i64 %call120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !116
  %out122 = load i64, ptr %out, align 8, !dbg !116, !tbaa !6
  %s.ptr123 = inttoptr i64 %out122 to ptr, !dbg !116
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 1, !dbg !116
  store i64 %call121, ptr %field124, align 8, !dbg !116
  %out125 = load i64, ptr %out, align 8, !dbg !117, !tbaa !6
  ret i64 %out125, !dbg !117

else117:                                          ; preds = %merge106
  br label %merge118, !dbg !117

merge118:                                         ; preds = %else117
  %rest126 = load i64, ptr %rest, align 8, !dbg !118, !tbaa !6
  %call127 = call i64 @slice(i64 %rest126, i64 0, i64 %call82), !dbg !118
  %out128 = load i64, ptr %out, align 8, !dbg !118, !tbaa !6
  %s.ptr129 = inttoptr i64 %out128 to ptr, !dbg !118
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 3, !dbg !118
  store i64 %call127, ptr %field130, align 8, !dbg !118
  %out131 = load i64, ptr %out, align 8, !dbg !119, !tbaa !6
  %s.ptr132 = inttoptr i64 %out131 to ptr, !dbg !119
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 4, !dbg !119
  store i64 %call114, ptr %field133, align 8, !dbg !119
  br label %merge80, !dbg !119

then149:                                          ; preds = %merge80
  %spec152 = load i64, ptr %spec, align 8, !dbg !120, !tbaa !6
  %call153 = call i64 @br_cat(i64 %spec152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !120
  %call154 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call153), !dbg !120
  %out155 = load i64, ptr %out, align 8, !dbg !120, !tbaa !6
  %s.ptr156 = inttoptr i64 %out155 to ptr, !dbg !120
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 1, !dbg !120
  store i64 %call154, ptr %field157, align 8, !dbg !120
  %out158 = load i64, ptr %out, align 8, !dbg !121, !tbaa !6
  ret i64 %out158, !dbg !121

else150:                                          ; preds = %merge80
  br label %merge151, !dbg !121

merge151:                                         ; preds = %else150
  %out159 = load i64, ptr %out, align 8, !dbg !122, !tbaa !6
  %s.ptr160 = inttoptr i64 %out159 to ptr, !dbg !122
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 0, !dbg !122
  store i64 1, ptr %field161, align 8, !dbg !122
  %out162 = load i64, ptr %out, align 8, !dbg !123, !tbaa !6
  ret i64 %out162, !dbg !123
}

declare noalias ptr @malloc(i32)

declare i64 @slice(i64, i64, i64)

define i64 @br_worker_spec_ok(i64 %0) !dbg !124 {
entry:
  %s = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %s, align 8, !dbg !123
  %s1 = load i64, ptr %s, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %ok = load i64, ptr %field, align 8, !dbg !123
  ret i64 %ok, !dbg !123
}

define i64 @br_worker_spec_error(i64 %0) !dbg !125 {
entry:
  %s = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %s, align 8, !dbg !123
  %s1 = load i64, ptr %s, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !123
  %error = load i64, ptr %field, align 8, !dbg !123
  ret i64 %error, !dbg !123
}

define i64 @br_worker_spec_id(i64 %0) !dbg !126 {
entry:
  %s = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %s, align 8, !dbg !123
  %s1 = load i64, ptr %s, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !123
  %id = load i64, ptr %field, align 8, !dbg !123
  ret i64 %id, !dbg !123
}

define i64 @br_worker_spec_address(i64 %0) !dbg !127 {
entry:
  %s = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %s, align 8, !dbg !123
  %s1 = load i64, ptr %s, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %address = load i64, ptr %field, align 8, !dbg !123
  ret i64 %address, !dbg !123
}

define i64 @br_worker_spec_capacity(i64 %0) !dbg !128 {
entry:
  %s = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %s, align 8, !dbg !123
  %s1 = load i64, ptr %s, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !123
  %capacity = load i64, ptr %field, align 8, !dbg !123
  ret i64 %capacity, !dbg !123
}

define i64 @execute_plan_remote(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !129 {
entry:
  %plan = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %plan, align 8, !dbg !123
  %velac_path = alloca i64, align 8, !dbg !123
  store i64 %1, ptr %velac_path, align 8, !dbg !123
  %cache_dir = alloca i64, align 8, !dbg !123
  store i64 %2, ptr %cache_dir, align 8, !dbg !123
  %rbe_config_path = alloca i64, align 8, !dbg !123
  store i64 %3, ptr %rbe_config_path, align 8, !dbg !123
  %cli_worker_specs = alloca i64, align 8, !dbg !123
  store i64 %4, ptr %cli_worker_specs, align 8, !dbg !123
  %jobs = alloca i64, align 8, !dbg !123
  store i64 %5, ptr %jobs, align 8, !dbg !123
  %verbose = alloca i64, align 8, !dbg !123
  store i64 %6, ptr %verbose, align 8, !dbg !123
  %r = alloca i64, align 8, !dbg !165
  %call = call i64 @empty_result(), !dbg !165
  store i64 %call, ptr %r, align 8, !dbg !165, !tbaa !6
    #dbg_declare(ptr %r, !131, !DIExpression(), !166)
  %cfg = alloca i64, align 8, !dbg !167
  %call1 = call i64 @rbe_default_config(), !dbg !167
  store i64 %call1, ptr %cfg, align 8, !dbg !167, !tbaa !6
    #dbg_declare(ptr %cfg, !132, !DIExpression(), !168)
  %cfg_worker_ids = alloca i64, align 8, !dbg !169
  %call2 = call i64 @List.new(), !dbg !169
  store i64 %call2, ptr %cfg_worker_ids, align 8, !dbg !169, !tbaa !6
    #dbg_declare(ptr %cfg_worker_ids, !133, !DIExpression(), !170)
  %cfg_worker_addrs = alloca i64, align 8, !dbg !171
  %call3 = call i64 @List.new(), !dbg !171
  store i64 %call3, ptr %cfg_worker_addrs, align 8, !dbg !171, !tbaa !6
    #dbg_declare(ptr %cfg_worker_addrs, !134, !DIExpression(), !172)
  %cfg_worker_caps = alloca i64, align 8, !dbg !173
  %call4 = call i64 @List.new(), !dbg !173
  store i64 %call4, ptr %cfg_worker_caps, align 8, !dbg !173, !tbaa !6
    #dbg_declare(ptr %cfg_worker_caps, !135, !DIExpression(), !174)
  %rbe_config_path5 = load i64, ptr %rbe_config_path, align 8, !dbg !173, !tbaa !6
  %streq = call i64 @str_eq(i64 %rbe_config_path5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !173
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !173
  %strne = zext i1 %strne.cmp to i64, !dbg !173
  %cond = trunc i64 %strne to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  %rbe_config_path6 = load i64, ptr %rbe_config_path, align 8, !dbg !175, !tbaa !6
  %call7 = call i64 @parse_rbe_config_from_path(i64 %rbe_config_path6), !dbg !175
  %pr = alloca i64, align 8, !dbg !175
  store i64 %call7, ptr %pr, align 8, !dbg !175
    #dbg_declare(ptr %pr, !136, !DIExpression(), !176)
  %call8 = call i64 @rbe_config_parse_ok(i64 %call7), !dbg !175
  %not.cmp = icmp eq i64 %call8, 0, !dbg !175
  %not = zext i1 %not.cmp to i64, !dbg !175
  %cond9 = trunc i64 %not to i1, !dbg !175
  br i1 %cond9, label %then10, label %else11, !dbg !175

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else, %while.end
  %ifval = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !177
  %cfg34 = load i64, ptr %cfg, align 8, !dbg !178, !tbaa !6
  %ref = load ptr, ptr %cfg, align 8, !dbg !178, !tbaa !179
  %call35 = call i64 @rbe_validate_config(ptr %ref), !dbg !178
  %cfg_v = alloca i64, align 8, !dbg !178
  store i64 %call35, ptr %cfg_v, align 8, !dbg !178
    #dbg_declare(ptr %cfg_v, !139, !DIExpression(), !181)
  %call36 = call i64 @rbe_validation_ok(i64 %call35), !dbg !178
  %not.cmp37 = icmp eq i64 %call36, 0, !dbg !178
  %not38 = zext i1 %not.cmp37 to i64, !dbg !178
  %cond39 = trunc i64 %not38 to i1, !dbg !178
  br i1 %cond39, label %then40, label %else41, !dbg !178

then10:                                           ; preds = %then
  %call13 = call i64 @rbe_config_parse_error_msg(i64 %call7), !dbg !182
  %call14 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call13), !dbg !182
  %r15 = load i64, ptr %r, align 8, !dbg !182, !tbaa !6
  %s.ptr = inttoptr i64 %r15 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !182
  store i64 %call14, ptr %field, align 8, !dbg !182
  %r16 = load i64, ptr %r, align 8, !dbg !183, !tbaa !6
  ret i64 %r16, !dbg !183

else11:                                           ; preds = %then
  br label %merge12, !dbg !183

merge12:                                          ; preds = %else11
  %call17 = call i64 @rbe_config_parse_get_config(i64 %call7), !dbg !184
  store i64 %call17, ptr %cfg, align 8, !dbg !184, !tbaa !6
  %call18 = call i64 @rbe_config_parse_worker_count(i64 %call7), !dbg !185
  %wn = alloca i64, align 8, !dbg !185
  store i64 %call18, ptr %wn, align 8, !dbg !185
    #dbg_declare(ptr %wn, !137, !DIExpression(), !186)
  %wi = alloca i64, align 8, !dbg !187
  store i64 0, ptr %wi, align 8, !dbg !187, !tbaa !6
    #dbg_declare(ptr %wi, !138, !DIExpression(), !188)
  br label %while.cond, !dbg !189

while.cond:                                       ; preds = %while.body, %merge12
  %wi19 = load i64, ptr %wi, align 8, !dbg !189, !tbaa !6
  %lt = icmp slt i64 %wi19, %call18, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond20, label %while.body, label %while.end, !dbg !189

while.body:                                       ; preds = %while.cond
  %cfg_worker_ids21 = load i64, ptr %cfg_worker_ids, align 8, !dbg !189, !tbaa !6
  %wi22 = load i64, ptr %wi, align 8, !dbg !189, !tbaa !6
  %call23 = call i64 @rbe_config_parse_worker_id_at(i64 %call7, i64 %wi22), !dbg !189
  %call24 = call i64 @List.push(i64 %cfg_worker_ids21, i64 %call23), !dbg !189
  %cfg_worker_addrs25 = load i64, ptr %cfg_worker_addrs, align 8, !dbg !189, !tbaa !6
  %wi26 = load i64, ptr %wi, align 8, !dbg !189, !tbaa !6
  %call27 = call i64 @rbe_config_parse_worker_address_at(i64 %call7, i64 %wi26), !dbg !189
  %call28 = call i64 @List.push(i64 %cfg_worker_addrs25, i64 %call27), !dbg !189
  %cfg_worker_caps29 = load i64, ptr %cfg_worker_caps, align 8, !dbg !189, !tbaa !6
  %wi30 = load i64, ptr %wi, align 8, !dbg !189, !tbaa !6
  %call31 = call i64 @rbe_config_parse_worker_capacity_at(i64 %call7, i64 %wi30), !dbg !189
  %call32 = call i64 @List.push(i64 %cfg_worker_caps29, i64 %call31), !dbg !189
  %wi33 = load i64, ptr %wi, align 8, !dbg !177, !tbaa !6
  %add = add i64 %wi33, 1, !dbg !177
  store i64 %add, ptr %wi, align 8, !dbg !177, !tbaa !6
  br label %while.cond, !dbg !177

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !177

then40:                                           ; preds = %merge
  %call43 = call i64 @rbe_validation_first_error(i64 %call35), !dbg !190
  %call44 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call43), !dbg !190
  %r45 = load i64, ptr %r, align 8, !dbg !190, !tbaa !6
  %s.ptr46 = inttoptr i64 %r45 to ptr, !dbg !190
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !190
  store i64 %call44, ptr %field47, align 8, !dbg !190
  %r48 = load i64, ptr %r, align 8, !dbg !191, !tbaa !6
  ret i64 %r48, !dbg !191

else41:                                           ; preds = %merge
  br label %merge42, !dbg !191

merge42:                                          ; preds = %else41
  %cluster = alloca i64, align 8, !dbg !192
  %cfg49 = load i64, ptr %cfg, align 8, !dbg !192, !tbaa !6
  %call50 = call i64 @rbe_create_cluster(i64 %cfg49), !dbg !192
  store i64 %call50, ptr %cluster, align 8, !dbg !192, !tbaa !6
    #dbg_declare(ptr %cluster, !140, !DIExpression(), !193)
  %ci = alloca i64, align 8, !dbg !194
  store i64 0, ptr %ci, align 8, !dbg !194, !tbaa !6
    #dbg_declare(ptr %ci, !141, !DIExpression(), !195)
  br label %while.cond51, !dbg !196

while.cond51:                                     ; preds = %while.body52, %merge42
  %ci54 = load i64, ptr %ci, align 8, !dbg !196, !tbaa !6
  %cfg_worker_ids55 = load i64, ptr %cfg_worker_ids, align 8, !dbg !196, !tbaa !6
  %call56 = call i64 @List.len(i64 %cfg_worker_ids55), !dbg !196
  %lt57 = icmp slt i64 %ci54, %call56, !dbg !196
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !196
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !196
  br i1 %cond59, label %while.body52, label %while.end53, !dbg !196

while.body52:                                     ; preds = %while.cond51
  %cluster60 = load i64, ptr %cluster, align 8, !dbg !196, !tbaa !6
  %ref61 = load ptr, ptr %cluster, align 8, !dbg !196, !tbaa !179
  %cfg_worker_ids62 = load i64, ptr %cfg_worker_ids, align 8, !dbg !196, !tbaa !6
  %ci63 = load i64, ptr %ci, align 8, !dbg !196, !tbaa !6
  %idx = call i64 @List.__index(i64 %cfg_worker_ids62, i64 %ci63), !dbg !196
  %cfg_worker_addrs64 = load i64, ptr %cfg_worker_addrs, align 8, !dbg !196, !tbaa !6
  %ci65 = load i64, ptr %ci, align 8, !dbg !196, !tbaa !6
  %idx66 = call i64 @List.__index(i64 %cfg_worker_addrs64, i64 %ci65), !dbg !196
  %cfg_worker_caps67 = load i64, ptr %cfg_worker_caps, align 8, !dbg !196, !tbaa !6
  %ci68 = load i64, ptr %ci, align 8, !dbg !196, !tbaa !6
  %idx69 = call i64 @List.__index(i64 %cfg_worker_caps67, i64 %ci68), !dbg !196
  %call70 = call i64 @rbe_add_worker(ptr %ref61, i64 %idx, i64 %idx66, i64 %idx69), !dbg !196
  %ci71 = load i64, ptr %ci, align 8, !dbg !197, !tbaa !6
  %add72 = add i64 %ci71, 1, !dbg !197
  store i64 %add72, ptr %ci, align 8, !dbg !197, !tbaa !6
  br label %while.cond51, !dbg !197

while.end53:                                      ; preds = %while.cond51
  %si = alloca i64, align 8, !dbg !198
  store i64 0, ptr %si, align 8, !dbg !198, !tbaa !6
    #dbg_declare(ptr %si, !142, !DIExpression(), !199)
  br label %while.cond73, !dbg !200

while.cond73:                                     ; preds = %merge92, %while.end53
  %si76 = load i64, ptr %si, align 8, !dbg !200, !tbaa !6
  %cli_worker_specs77 = load i64, ptr %cli_worker_specs, align 8, !dbg !200, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %cli_worker_specs77), !dbg !200
  %lt78 = icmp slt i64 %si76, %tlen, !dbg !200
  %lt.i6479 = zext i1 %lt78 to i64, !dbg !200
  %cond80 = trunc i64 %lt.i6479 to i1, !dbg !200
  br i1 %cond80, label %while.body74, label %while.end75, !dbg !200

while.body74:                                     ; preds = %while.cond73
  %cli_worker_specs81 = load i64, ptr %cli_worker_specs, align 8, !dbg !201, !tbaa !6
  %si82 = load i64, ptr %si, align 8, !dbg !201, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %cli_worker_specs81, i64 %si82), !dbg !201
  %spec_str = alloca i64, align 8, !dbg !201
  store i64 %tget, ptr %spec_str, align 8, !dbg !201
    #dbg_declare(ptr %spec_str, !143, !DIExpression(), !202)
  %si83 = load i64, ptr %si, align 8, !dbg !203, !tbaa !6
  %call84 = call i64 @br_parse_worker_spec(i64 %tget, i64 %si83), !dbg !203
  %spec = alloca i64, align 8, !dbg !203
  store i64 %call84, ptr %spec, align 8, !dbg !203
    #dbg_declare(ptr %spec, !144, !DIExpression(), !204)
  %s.ptr85 = inttoptr i64 %call84 to ptr, !dbg !203
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 0, !dbg !203
  %ok = load i64, ptr %field86, align 8, !dbg !203
  %not.cmp87 = icmp eq i64 %ok, 0, !dbg !203
  %not88 = zext i1 %not.cmp87 to i64, !dbg !203
  %cond89 = trunc i64 %not88 to i1, !dbg !203
  br i1 %cond89, label %then90, label %else91, !dbg !203

while.end75:                                      ; preds = %while.cond73
  %cluster111 = load i64, ptr %cluster, align 8, !dbg !205, !tbaa !6
  %ref112 = load ptr, ptr %cluster, align 8, !dbg !205, !tbaa !179
  %call113 = call i64 @rbe_format_cluster_text(ptr %ref112), !dbg !205
  %cluster_text = alloca i64, align 8, !dbg !205
  store i64 %call113, ptr %cluster_text, align 8, !dbg !205
    #dbg_declare(ptr %cluster_text, !145, !DIExpression(), !206)
  %verbose114 = load i64, ptr %verbose, align 8, !dbg !205, !tbaa !6
  %cond115 = trunc i64 %verbose114 to i1, !dbg !205
  br i1 %cond115, label %then116, label %else117, !dbg !205

then90:                                           ; preds = %while.body74
  %s.ptr93 = inttoptr i64 %call84 to ptr, !dbg !207
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 1, !dbg !207
  %error = load i64, ptr %field94, align 8, !dbg !207
  %call95 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %error), !dbg !207
  %r96 = load i64, ptr %r, align 8, !dbg !207, !tbaa !6
  %s.ptr97 = inttoptr i64 %r96 to ptr, !dbg !207
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 1, !dbg !207
  store i64 %call95, ptr %field98, align 8, !dbg !207
  %r99 = load i64, ptr %r, align 8, !dbg !208, !tbaa !6
  ret i64 %r99, !dbg !208

else91:                                           ; preds = %while.body74
  br label %merge92, !dbg !208

merge92:                                          ; preds = %else91
  %cluster100 = load i64, ptr %cluster, align 8, !dbg !208, !tbaa !6
  %ref101 = load ptr, ptr %cluster, align 8, !dbg !208, !tbaa !179
  %s.ptr102 = inttoptr i64 %call84 to ptr, !dbg !208
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 2, !dbg !208
  %id = load i64, ptr %field103, align 8, !dbg !208
  %s.ptr104 = inttoptr i64 %call84 to ptr, !dbg !208
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !208
  %address = load i64, ptr %field105, align 8, !dbg !208
  %s.ptr106 = inttoptr i64 %call84 to ptr, !dbg !208
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 4, !dbg !208
  %capacity = load i64, ptr %field107, align 8, !dbg !208
  %call108 = call i64 @rbe_add_worker(ptr %ref101, i64 %id, i64 %address, i64 %capacity), !dbg !208
  %si109 = load i64, ptr %si, align 8, !dbg !209, !tbaa !6
  %add110 = add i64 %si109, 1, !dbg !209
  store i64 %add110, ptr %si, align 8, !dbg !209, !tbaa !6
  br label %while.cond73, !dbg !209

then116:                                          ; preds = %while.end75
  %call119 = call i64 @eprintln(i64 %call113), !dbg !205
  br label %merge118, !dbg !205

else117:                                          ; preds = %while.end75
  br label %merge118, !dbg !205

merge118:                                         ; preds = %else117, %then116
  %ifval120 = phi i64 [ %call119, %then116 ], [ 0, %else117 ], !dbg !205
  %cluster121 = load i64, ptr %cluster, align 8, !dbg !210, !tbaa !6
  %ref122 = load ptr, ptr %cluster, align 8, !dbg !210, !tbaa !179
  %call123 = call i64 @rbe_validate_cluster(ptr %ref122), !dbg !210
  %cluster_v = alloca i64, align 8, !dbg !210
  store i64 %call123, ptr %cluster_v, align 8, !dbg !210
    #dbg_declare(ptr %cluster_v, !146, !DIExpression(), !211)
  %call124 = call i64 @rbe_validation_ok(i64 %call123), !dbg !212
  %not.cmp125 = icmp eq i64 %call124, 0, !dbg !212
  %not126 = zext i1 %not.cmp125 to i64, !dbg !212
  %invalid_cluster = alloca i64, align 8, !dbg !212
  store i64 %not126, ptr %invalid_cluster, align 8, !dbg !212
    #dbg_declare(ptr %invalid_cluster, !147, !DIExpression(), !213)
  %cond127 = trunc i64 %not126 to i1, !dbg !212
  br i1 %cond127, label %then128, label %else129, !dbg !212

then128:                                          ; preds = %merge118
  %call131 = call i64 @rbe_validation_first_error(i64 %call123), !dbg !214
  %call132 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call131), !dbg !214
  %r133 = load i64, ptr %r, align 8, !dbg !214, !tbaa !6
  %s.ptr134 = inttoptr i64 %r133 to ptr, !dbg !214
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 1, !dbg !214
  store i64 %call132, ptr %field135, align 8, !dbg !214
  %r136 = load i64, ptr %r, align 8, !dbg !215, !tbaa !6
  %s.ptr137 = inttoptr i64 %r136 to ptr, !dbg !215
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 1, !dbg !215
  %error_msg = load i64, ptr %field138, align 8, !dbg !215
  %call139 = call i64 @br_cat(i64 %error_msg, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !215
  %r140 = load i64, ptr %r, align 8, !dbg !215, !tbaa !6
  %s.ptr141 = inttoptr i64 %r140 to ptr, !dbg !215
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 1, !dbg !215
  store i64 %call139, ptr %field142, align 8, !dbg !215
  %r143 = load i64, ptr %r, align 8, !dbg !216, !tbaa !6
  %s.ptr144 = inttoptr i64 %r143 to ptr, !dbg !216
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 1, !dbg !216
  %error_msg146 = load i64, ptr %field145, align 8, !dbg !216
  %call147 = call i64 @br_cat(i64 %error_msg146, i64 %call113), !dbg !216
  %r148 = load i64, ptr %r, align 8, !dbg !216, !tbaa !6
  %s.ptr149 = inttoptr i64 %r148 to ptr, !dbg !216
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 1, !dbg !216
  store i64 %call147, ptr %field150, align 8, !dbg !216
  br label %merge130, !dbg !216

else129:                                          ; preds = %merge118
  br label %merge130, !dbg !216

merge130:                                         ; preds = %else129, %then128
  %ifval151 = phi i64 [ %call147, %then128 ], [ 0, %else129 ], !dbg !216
  %queued_jobs = alloca i64, align 8, !dbg !217
  store i64 0, ptr %queued_jobs, align 8, !dbg !217, !tbaa !6
    #dbg_declare(ptr %queued_jobs, !148, !DIExpression(), !218)
  %assigned_jobs = alloca i64, align 8, !dbg !219
  store i64 0, ptr %assigned_jobs, align 8, !dbg !219, !tbaa !6
    #dbg_declare(ptr %assigned_jobs, !149, !DIExpression(), !220)
  %unassigned_jobs = alloca i64, align 8, !dbg !221
  store i64 0, ptr %unassigned_jobs, align 8, !dbg !221, !tbaa !6
    #dbg_declare(ptr %unassigned_jobs, !150, !DIExpression(), !222)
  %plan152 = load i64, ptr %plan, align 8, !dbg !223, !tbaa !6
  %call153 = call i64 @build_plan_unit_count(i64 %plan152), !dbg !223
  %n = alloca i64, align 8, !dbg !223
  store i64 %call153, ptr %n, align 8, !dbg !223
    #dbg_declare(ptr %n, !151, !DIExpression(), !224)
  %i = alloca i64, align 8, !dbg !225
  store i64 0, ptr %i, align 8, !dbg !225, !tbaa !6
    #dbg_declare(ptr %i, !152, !DIExpression(), !226)
  br label %while.cond154, !dbg !227

while.cond154:                                    ; preds = %merge168, %merge130
  %i157 = load i64, ptr %i, align 8, !dbg !227, !tbaa !6
  %lt158 = icmp slt i64 %i157, %call153, !dbg !227
  %lt.i64159 = zext i1 %lt158 to i64, !dbg !227
  %cond160 = trunc i64 %lt.i64159 to i1, !dbg !227
  br i1 %cond160, label %while.body155, label %while.end156, !dbg !227

while.body155:                                    ; preds = %while.cond154
  %plan161 = load i64, ptr %plan, align 8, !dbg !228, !tbaa !6
  %i162 = load i64, ptr %i, align 8, !dbg !228, !tbaa !6
  %call163 = call i64 @build_plan_unit_action(i64 %plan161, i64 %i162), !dbg !228
  %action = alloca i64, align 8, !dbg !228
  store i64 %call163, ptr %action, align 8, !dbg !228
    #dbg_declare(ptr %action, !153, !DIExpression(), !229)
  %call164 = call i64 @build_action_cache_hit(), !dbg !228
  %eq = icmp eq i64 %call163, %call164, !dbg !228
  %eq.i64 = zext i1 %eq to i64, !dbg !228
  %cond165 = trunc i64 %eq.i64 to i1, !dbg !228
  br i1 %cond165, label %then166, label %else167, !dbg !228

while.end156:                                     ; preds = %while.cond154
  %summary = alloca i64, align 8, !dbg !230
  %queued_jobs232 = load i64, ptr %queued_jobs, align 8, !dbg !230, !tbaa !6
  %call233 = call i64 @__vela_i64_to_string(i64 %queued_jobs232), !dbg !230
  %call234 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call233), !dbg !230
  store i64 %call234, ptr %summary, align 8, !dbg !230, !tbaa !6
    #dbg_declare(ptr %summary, !158, !DIExpression(), !231)
  %summary235 = load i64, ptr %summary, align 8, !dbg !232, !tbaa !6
  %call236 = call i64 @br_cat(i64 %summary235, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !232
  store i64 %call236, ptr %summary, align 8, !dbg !232, !tbaa !6
  %summary237 = load i64, ptr %summary, align 8, !dbg !233, !tbaa !6
  %assigned_jobs238 = load i64, ptr %assigned_jobs, align 8, !dbg !233, !tbaa !6
  %call239 = call i64 @__vela_i64_to_string(i64 %assigned_jobs238), !dbg !233
  %call240 = call i64 @br_cat(i64 %summary237, i64 %call239), !dbg !233
  store i64 %call240, ptr %summary, align 8, !dbg !233, !tbaa !6
  %summary241 = load i64, ptr %summary, align 8, !dbg !234, !tbaa !6
  %call242 = call i64 @br_cat(i64 %summary241, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !234
  store i64 %call242, ptr %summary, align 8, !dbg !234, !tbaa !6
  %summary243 = load i64, ptr %summary, align 8, !dbg !235, !tbaa !6
  %unassigned_jobs244 = load i64, ptr %unassigned_jobs, align 8, !dbg !235, !tbaa !6
  %call245 = call i64 @__vela_i64_to_string(i64 %unassigned_jobs244), !dbg !235
  %call246 = call i64 @br_cat(i64 %summary243, i64 %call245), !dbg !235
  store i64 %call246, ptr %summary, align 8, !dbg !235, !tbaa !6
  %cond247 = trunc i64 %not126 to i1, !dbg !235
  br i1 %cond247, label %then248, label %else249, !dbg !235

then166:                                          ; preds = %while.body155
  %r169 = load i64, ptr %r, align 8, !dbg !236, !tbaa !6
  %s.ptr170 = inttoptr i64 %r169 to ptr, !dbg !236
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 3, !dbg !236
  %units_skipped = load i64, ptr %field171, align 8, !dbg !236
  %add172 = add i64 %units_skipped, 1, !dbg !236
  %r173 = load i64, ptr %r, align 8, !dbg !236, !tbaa !6
  %s.ptr174 = inttoptr i64 %r173 to ptr, !dbg !236
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr174, i32 0, i32 3, !dbg !236
  store i64 %add172, ptr %field175, align 8, !dbg !236
  br label %merge168, !dbg !236

else167:                                          ; preds = %while.body155
  %plan176 = load i64, ptr %plan, align 8, !dbg !237, !tbaa !6
  %i177 = load i64, ptr %i, align 8, !dbg !237, !tbaa !6
  %call178 = call i64 @build_plan_unit_name(i64 %plan176, i64 %i177), !dbg !237
  %unit_name = alloca i64, align 8, !dbg !237
  store i64 %call178, ptr %unit_name, align 8, !dbg !237
    #dbg_declare(ptr %unit_name, !154, !DIExpression(), !238)
  %plan179 = load i64, ptr %plan, align 8, !dbg !239, !tbaa !6
  %i180 = load i64, ptr %i, align 8, !dbg !239, !tbaa !6
  %call181 = call i64 @br_job_target(i64 %plan179, i64 %i180), !dbg !239
  %call182 = call i64 @rbe_create_job(i64 %call178, i64 %call181), !dbg !239
  %job = alloca i64, align 8, !dbg !239
  store i64 %call182, ptr %job, align 8, !dbg !239
    #dbg_declare(ptr %job, !155, !DIExpression(), !240)
  %cluster183 = load i64, ptr %cluster, align 8, !dbg !241, !tbaa !6
  %ref184 = load ptr, ptr %cluster, align 8, !dbg !241, !tbaa !179
  %call185 = call i64 @rbe_assign_job(ptr %ref184, i64 %call182), !dbg !241
  %assigned = alloca i64, align 8, !dbg !241
  store i64 %call185, ptr %assigned, align 8, !dbg !241
    #dbg_declare(ptr %assigned, !156, !DIExpression(), !242)
  %queued_jobs186 = load i64, ptr %queued_jobs, align 8, !dbg !243, !tbaa !6
  %add187 = add i64 %queued_jobs186, 1, !dbg !243
  store i64 %add187, ptr %queued_jobs, align 8, !dbg !243, !tbaa !6
  %eq188 = icmp eq i64 %call185, 1, !dbg !243
  %eq.i64189 = zext i1 %eq188 to i64, !dbg !243
  %cond190 = trunc i64 %eq.i64189 to i1, !dbg !243
  br i1 %cond190, label %then191, label %else192, !dbg !243

merge168:                                         ; preds = %merge215, %then166
  %ifval229 = phi i64 [ %add172, %then166 ], [ %ifval228, %merge215 ], !dbg !244
  %i230 = load i64, ptr %i, align 8, !dbg !245, !tbaa !6
  %add231 = add i64 %i230, 1, !dbg !245
  store i64 %add231, ptr %i, align 8, !dbg !245, !tbaa !6
  br label %while.cond154, !dbg !245

then191:                                          ; preds = %else167
  %assigned_jobs194 = load i64, ptr %assigned_jobs, align 8, !dbg !246, !tbaa !6
  %add195 = add i64 %assigned_jobs194, 1, !dbg !246
  store i64 %add195, ptr %assigned_jobs, align 8, !dbg !246, !tbaa !6
  br label %merge193, !dbg !246

else192:                                          ; preds = %else167
  %unassigned_jobs196 = load i64, ptr %unassigned_jobs, align 8, !dbg !247, !tbaa !6
  %add197 = add i64 %unassigned_jobs196, 1, !dbg !247
  store i64 %add197, ptr %unassigned_jobs, align 8, !dbg !247, !tbaa !6
  %cond198 = trunc i64 %not126 to i1, !dbg !247
  br i1 %cond198, label %then199, label %else200, !dbg !247

merge193:                                         ; preds = %merge201, %then191
  %ifval210 = phi i64 [ %add195, %then191 ], [ %ifval209, %merge201 ], !dbg !248
  %verbose211 = load i64, ptr %verbose, align 8, !dbg !248, !tbaa !6
  %cond212 = trunc i64 %verbose211 to i1, !dbg !248
  br i1 %cond212, label %then213, label %else214, !dbg !248

then199:                                          ; preds = %else192
  %r202 = load i64, ptr %r, align 8, !dbg !248, !tbaa !6
  %s.ptr203 = inttoptr i64 %r202 to ptr, !dbg !248
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr203, i32 0, i32 4, !dbg !248
  %units_failed = load i64, ptr %field204, align 8, !dbg !248
  %add205 = add i64 %units_failed, 1, !dbg !248
  %r206 = load i64, ptr %r, align 8, !dbg !248, !tbaa !6
  %s.ptr207 = inttoptr i64 %r206 to ptr, !dbg !248
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 4, !dbg !248
  store i64 %add205, ptr %field208, align 8, !dbg !248
  br label %merge201, !dbg !248

else200:                                          ; preds = %else192
  br label %merge201, !dbg !248

merge201:                                         ; preds = %else200, %then199
  %ifval209 = phi i64 [ %add205, %then199 ], [ 0, %else200 ], !dbg !248
  br label %merge193, !dbg !248

then213:                                          ; preds = %merge193
  %status = alloca i64, align 8, !dbg !249
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %status, align 8, !dbg !249, !tbaa !6
    #dbg_declare(ptr %status, !157, !DIExpression(), !250)
  %eq216 = icmp eq i64 %call185, 1, !dbg !249
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !249
  %cond218 = trunc i64 %eq.i64217 to i1, !dbg !249
  br i1 %cond218, label %then219, label %else220, !dbg !249

else214:                                          ; preds = %merge193
  br label %merge215, !dbg !244

merge215:                                         ; preds = %else214, %merge221
  %ifval228 = phi i64 [ %call227, %merge221 ], [ 0, %else214 ], !dbg !244
  br label %merge168, !dbg !244

then219:                                          ; preds = %then213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %status, align 8, !dbg !244, !tbaa !6
  br label %merge221, !dbg !244

else220:                                          ; preds = %then213
  br label %merge221, !dbg !244

merge221:                                         ; preds = %else220, %then219
  %ifval222 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), %then219 ], [ 0, %else220 ], !dbg !244
  %call223 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call178), !dbg !244
  %status224 = load i64, ptr %status, align 8, !dbg !244, !tbaa !6
  %call225 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %status224), !dbg !244
  %call226 = call i64 @br_cat(i64 %call223, i64 %call225), !dbg !244
  %call227 = call i64 @eprintln(i64 %call226), !dbg !244
  br label %merge215, !dbg !244

then248:                                          ; preds = %while.end156
  %r251 = load i64, ptr %r, align 8, !dbg !251, !tbaa !6
  %s.ptr252 = inttoptr i64 %r251 to ptr, !dbg !251
  %field253 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr252, i32 0, i32 1, !dbg !251
  %error_msg254 = load i64, ptr %field253, align 8, !dbg !251
  %summary255 = load i64, ptr %summary, align 8, !dbg !251, !tbaa !6
  %call256 = call i64 @br_cat(i64 %error_msg254, i64 %summary255), !dbg !251
  %r257 = load i64, ptr %r, align 8, !dbg !251, !tbaa !6
  %s.ptr258 = inttoptr i64 %r257 to ptr, !dbg !251
  %field259 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr258, i32 0, i32 1, !dbg !251
  store i64 %call256, ptr %field259, align 8, !dbg !251
  %r260 = load i64, ptr %r, align 8, !dbg !252, !tbaa !6
  ret i64 %r260, !dbg !252

else249:                                          ; preds = %while.end156
  br label %merge250, !dbg !252

merge250:                                         ; preds = %else249
  %cluster261 = load i64, ptr %cluster, align 8, !dbg !252, !tbaa !6
  %ref262 = load ptr, ptr %cluster, align 8, !dbg !252, !tbaa !179
  %call263 = call i64 @brl_all_workers_loopback(ptr %ref262), !dbg !252
  %cond264 = trunc i64 %call263 to i1, !dbg !252
  br i1 %cond264, label %then265, label %else266, !dbg !252

then265:                                          ; preds = %merge250
  %plan268 = load i64, ptr %plan, align 8, !dbg !253, !tbaa !6
  %velac_path269 = load i64, ptr %velac_path, align 8, !dbg !253, !tbaa !6
  %cache_dir270 = load i64, ptr %cache_dir, align 8, !dbg !253, !tbaa !6
  %cluster271 = load i64, ptr %cluster, align 8, !dbg !253, !tbaa !6
  %ref272 = load ptr, ptr %cluster, align 8, !dbg !253, !tbaa !179
  %verbose273 = load i64, ptr %verbose, align 8, !dbg !253, !tbaa !6
  %call274 = call i64 @brl_dispatch_loopback(i64 %plan268, i64 %velac_path269, i64 %cache_dir270, ptr %ref272, i64 %verbose273), !dbg !253
  %dr = alloca i64, align 8, !dbg !253
  store i64 %call274, ptr %dr, align 8, !dbg !253
    #dbg_declare(ptr %dr, !159, !DIExpression(), !254)
  %call275 = call i64 @brl_dispatch_units_built(i64 %call274), !dbg !255
  %r276 = load i64, ptr %r, align 8, !dbg !255, !tbaa !6
  %s.ptr277 = inttoptr i64 %r276 to ptr, !dbg !255
  %field278 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr277, i32 0, i32 2, !dbg !255
  store i64 %call275, ptr %field278, align 8, !dbg !255
  %call279 = call i64 @brl_dispatch_units_failed(i64 %call274), !dbg !256
  %r280 = load i64, ptr %r, align 8, !dbg !256, !tbaa !6
  %s.ptr281 = inttoptr i64 %r280 to ptr, !dbg !256
  %field282 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr281, i32 0, i32 4, !dbg !256
  store i64 %call279, ptr %field282, align 8, !dbg !256
  %call283 = call i64 @brl_dispatch_ok(i64 %call274), !dbg !257
  %r284 = load i64, ptr %r, align 8, !dbg !257, !tbaa !6
  %s.ptr285 = inttoptr i64 %r284 to ptr, !dbg !257
  %field286 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr285, i32 0, i32 0, !dbg !257
  store i64 %call283, ptr %field286, align 8, !dbg !257
  %r287 = load i64, ptr %r, align 8, !dbg !257, !tbaa !6
  %s.ptr288 = inttoptr i64 %r287 to ptr, !dbg !257
  %field289 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr288, i32 0, i32 0, !dbg !257
  %ok290 = load i64, ptr %field289, align 8, !dbg !257
  %cond291 = trunc i64 %ok290 to i1, !dbg !257
  br i1 %cond291, label %then292, label %else293, !dbg !257

else266:                                          ; preds = %merge250
  br label %merge267, !dbg !258

merge267:                                         ; preds = %else266
  %cluster304 = load i64, ptr %cluster, align 8, !dbg !258, !tbaa !6
  %ref305 = load ptr, ptr %cluster, align 8, !dbg !258, !tbaa !179
  %call306 = call i64 @brt_all_workers_tcp(ptr %ref305), !dbg !258
  %cond307 = trunc i64 %call306 to i1, !dbg !258
  br i1 %cond307, label %then308, label %else309, !dbg !258

then292:                                          ; preds = %then265
  %r295 = load i64, ptr %r, align 8, !dbg !259, !tbaa !6
  %s.ptr296 = inttoptr i64 %r295 to ptr, !dbg !259
  %field297 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr296, i32 0, i32 1, !dbg !259
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field297, align 8, !dbg !259
  br label %merge294, !dbg !259

else293:                                          ; preds = %then265
  %call298 = call i64 @brl_dispatch_error_msg(i64 %call274), !dbg !260
  %r299 = load i64, ptr %r, align 8, !dbg !260, !tbaa !6
  %s.ptr300 = inttoptr i64 %r299 to ptr, !dbg !260
  %field301 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr300, i32 0, i32 1, !dbg !260
  store i64 %call298, ptr %field301, align 8, !dbg !260
  br label %merge294, !dbg !260

merge294:                                         ; preds = %else293, %then292
  %ifval302 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), %then292 ], [ %call298, %else293 ], !dbg !260
  %r303 = load i64, ptr %r, align 8, !dbg !258, !tbaa !6
  ret i64 %r303, !dbg !258

then308:                                          ; preds = %merge267
  %jobs311 = load i64, ptr %jobs, align 8, !dbg !258, !tbaa !6
  %gt = icmp sgt i64 %jobs311, 1, !dbg !258
  %gt.i64 = zext i1 %gt to i64, !dbg !258
  %cond312 = trunc i64 %gt.i64 to i1, !dbg !258
  br i1 %cond312, label %then313, label %else314, !dbg !258

else309:                                          ; preds = %merge267
  br label %merge310, !dbg !261

merge310:                                         ; preds = %else309
  %cluster391 = load i64, ptr %cluster, align 8, !dbg !261, !tbaa !6
  %ref392 = load ptr, ptr %cluster, align 8, !dbg !261, !tbaa !179
  %call393 = call i64 @brm_is_mixed_cluster(ptr %ref392), !dbg !261
  %cond394 = trunc i64 %call393 to i1, !dbg !261
  br i1 %cond394, label %then395, label %else396, !dbg !261

then313:                                          ; preds = %then308
  %plan316 = load i64, ptr %plan, align 8, !dbg !262, !tbaa !6
  %velac_path317 = load i64, ptr %velac_path, align 8, !dbg !262, !tbaa !6
  %cache_dir318 = load i64, ptr %cache_dir, align 8, !dbg !262, !tbaa !6
  %cluster319 = load i64, ptr %cluster, align 8, !dbg !262, !tbaa !6
  %ref320 = load ptr, ptr %cluster, align 8, !dbg !262, !tbaa !179
  %jobs321 = load i64, ptr %jobs, align 8, !dbg !262, !tbaa !6
  %verbose322 = load i64, ptr %verbose, align 8, !dbg !262, !tbaa !6
  %call323 = call i64 @brp_dispatch_tcp_parallel(i64 %plan316, i64 %velac_path317, i64 %cache_dir318, ptr %ref320, i64 %jobs321, i64 %verbose322), !dbg !262
  %dr324 = alloca i64, align 8, !dbg !262
  store i64 %call323, ptr %dr324, align 8, !dbg !262
    #dbg_declare(ptr %dr324, !160, !DIExpression(), !263)
  %call325 = call i64 @brp_dispatch_units_built(i64 %call323), !dbg !264
  %r326 = load i64, ptr %r, align 8, !dbg !264, !tbaa !6
  %s.ptr327 = inttoptr i64 %r326 to ptr, !dbg !264
  %field328 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr327, i32 0, i32 2, !dbg !264
  store i64 %call325, ptr %field328, align 8, !dbg !264
  %call329 = call i64 @brp_dispatch_units_failed(i64 %call323), !dbg !265
  %r330 = load i64, ptr %r, align 8, !dbg !265, !tbaa !6
  %s.ptr331 = inttoptr i64 %r330 to ptr, !dbg !265
  %field332 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr331, i32 0, i32 4, !dbg !265
  store i64 %call329, ptr %field332, align 8, !dbg !265
  %call333 = call i64 @brp_dispatch_ok(i64 %call323), !dbg !266
  %r334 = load i64, ptr %r, align 8, !dbg !266, !tbaa !6
  %s.ptr335 = inttoptr i64 %r334 to ptr, !dbg !266
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr335, i32 0, i32 0, !dbg !266
  store i64 %call333, ptr %field336, align 8, !dbg !266
  %r337 = load i64, ptr %r, align 8, !dbg !266, !tbaa !6
  %s.ptr338 = inttoptr i64 %r337 to ptr, !dbg !266
  %field339 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr338, i32 0, i32 0, !dbg !266
  %ok340 = load i64, ptr %field339, align 8, !dbg !266
  %cond341 = trunc i64 %ok340 to i1, !dbg !266
  br i1 %cond341, label %then342, label %else343, !dbg !266

else314:                                          ; preds = %then308
  br label %merge315, !dbg !267

merge315:                                         ; preds = %else314
  %plan354 = load i64, ptr %plan, align 8, !dbg !268, !tbaa !6
  %velac_path355 = load i64, ptr %velac_path, align 8, !dbg !268, !tbaa !6
  %cache_dir356 = load i64, ptr %cache_dir, align 8, !dbg !268, !tbaa !6
  %cluster357 = load i64, ptr %cluster, align 8, !dbg !268, !tbaa !6
  %ref358 = load ptr, ptr %cluster, align 8, !dbg !268, !tbaa !179
  %verbose359 = load i64, ptr %verbose, align 8, !dbg !268, !tbaa !6
  %call360 = call i64 @brt_dispatch_tcp(i64 %plan354, i64 %velac_path355, i64 %cache_dir356, ptr %ref358, i64 %verbose359), !dbg !268
  %dr361 = alloca i64, align 8, !dbg !268
  store i64 %call360, ptr %dr361, align 8, !dbg !268
    #dbg_declare(ptr %dr361, !161, !DIExpression(), !269)
  %call362 = call i64 @brt_dispatch_units_built(i64 %call360), !dbg !270
  %r363 = load i64, ptr %r, align 8, !dbg !270, !tbaa !6
  %s.ptr364 = inttoptr i64 %r363 to ptr, !dbg !270
  %field365 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr364, i32 0, i32 2, !dbg !270
  store i64 %call362, ptr %field365, align 8, !dbg !270
  %call366 = call i64 @brt_dispatch_units_failed(i64 %call360), !dbg !271
  %r367 = load i64, ptr %r, align 8, !dbg !271, !tbaa !6
  %s.ptr368 = inttoptr i64 %r367 to ptr, !dbg !271
  %field369 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr368, i32 0, i32 4, !dbg !271
  store i64 %call366, ptr %field369, align 8, !dbg !271
  %call370 = call i64 @brt_dispatch_ok(i64 %call360), !dbg !272
  %r371 = load i64, ptr %r, align 8, !dbg !272, !tbaa !6
  %s.ptr372 = inttoptr i64 %r371 to ptr, !dbg !272
  %field373 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr372, i32 0, i32 0, !dbg !272
  store i64 %call370, ptr %field373, align 8, !dbg !272
  %r374 = load i64, ptr %r, align 8, !dbg !272, !tbaa !6
  %s.ptr375 = inttoptr i64 %r374 to ptr, !dbg !272
  %field376 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr375, i32 0, i32 0, !dbg !272
  %ok377 = load i64, ptr %field376, align 8, !dbg !272
  %cond378 = trunc i64 %ok377 to i1, !dbg !272
  br i1 %cond378, label %then379, label %else380, !dbg !272

then342:                                          ; preds = %then313
  %r345 = load i64, ptr %r, align 8, !dbg !273, !tbaa !6
  %s.ptr346 = inttoptr i64 %r345 to ptr, !dbg !273
  %field347 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr346, i32 0, i32 1, !dbg !273
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field347, align 8, !dbg !273
  br label %merge344, !dbg !273

else343:                                          ; preds = %then313
  %call348 = call i64 @brp_dispatch_error_msg(i64 %call323), !dbg !274
  %r349 = load i64, ptr %r, align 8, !dbg !274, !tbaa !6
  %s.ptr350 = inttoptr i64 %r349 to ptr, !dbg !274
  %field351 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr350, i32 0, i32 1, !dbg !274
  store i64 %call348, ptr %field351, align 8, !dbg !274
  br label %merge344, !dbg !274

merge344:                                         ; preds = %else343, %then342
  %ifval352 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), %then342 ], [ %call348, %else343 ], !dbg !274
  %r353 = load i64, ptr %r, align 8, !dbg !267, !tbaa !6
  ret i64 %r353, !dbg !267

then379:                                          ; preds = %merge315
  %r382 = load i64, ptr %r, align 8, !dbg !275, !tbaa !6
  %s.ptr383 = inttoptr i64 %r382 to ptr, !dbg !275
  %field384 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr383, i32 0, i32 1, !dbg !275
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field384, align 8, !dbg !275
  br label %merge381, !dbg !275

else380:                                          ; preds = %merge315
  %call385 = call i64 @brt_dispatch_error_msg(i64 %call360), !dbg !276
  %r386 = load i64, ptr %r, align 8, !dbg !276, !tbaa !6
  %s.ptr387 = inttoptr i64 %r386 to ptr, !dbg !276
  %field388 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr387, i32 0, i32 1, !dbg !276
  store i64 %call385, ptr %field388, align 8, !dbg !276
  br label %merge381, !dbg !276

merge381:                                         ; preds = %else380, %then379
  %ifval389 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), %then379 ], [ %call385, %else380 ], !dbg !276
  %r390 = load i64, ptr %r, align 8, !dbg !261, !tbaa !6
  ret i64 %r390, !dbg !261

then395:                                          ; preds = %merge310
  %plan398 = load i64, ptr %plan, align 8, !dbg !277, !tbaa !6
  %velac_path399 = load i64, ptr %velac_path, align 8, !dbg !277, !tbaa !6
  %cache_dir400 = load i64, ptr %cache_dir, align 8, !dbg !277, !tbaa !6
  %cluster401 = load i64, ptr %cluster, align 8, !dbg !277, !tbaa !6
  %ref402 = load ptr, ptr %cluster, align 8, !dbg !277, !tbaa !179
  %verbose403 = load i64, ptr %verbose, align 8, !dbg !277, !tbaa !6
  %call404 = call i64 @brm_dispatch_mixed(i64 %plan398, i64 %velac_path399, i64 %cache_dir400, ptr %ref402, i64 %verbose403), !dbg !277
  %dr405 = alloca i64, align 8, !dbg !277
  store i64 %call404, ptr %dr405, align 8, !dbg !277
    #dbg_declare(ptr %dr405, !162, !DIExpression(), !278)
  %call406 = call i64 @brm_dispatch_units_built(i64 %call404), !dbg !279
  %r407 = load i64, ptr %r, align 8, !dbg !279, !tbaa !6
  %s.ptr408 = inttoptr i64 %r407 to ptr, !dbg !279
  %field409 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr408, i32 0, i32 2, !dbg !279
  store i64 %call406, ptr %field409, align 8, !dbg !279
  %call410 = call i64 @brm_dispatch_units_failed(i64 %call404), !dbg !280
  %r411 = load i64, ptr %r, align 8, !dbg !280, !tbaa !6
  %s.ptr412 = inttoptr i64 %r411 to ptr, !dbg !280
  %field413 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr412, i32 0, i32 4, !dbg !280
  store i64 %call410, ptr %field413, align 8, !dbg !280
  %call414 = call i64 @brm_dispatch_ok(i64 %call404), !dbg !281
  %r415 = load i64, ptr %r, align 8, !dbg !281, !tbaa !6
  %s.ptr416 = inttoptr i64 %r415 to ptr, !dbg !281
  %field417 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr416, i32 0, i32 0, !dbg !281
  store i64 %call414, ptr %field417, align 8, !dbg !281
  %r418 = load i64, ptr %r, align 8, !dbg !281, !tbaa !6
  %s.ptr419 = inttoptr i64 %r418 to ptr, !dbg !281
  %field420 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr419, i32 0, i32 0, !dbg !281
  %ok421 = load i64, ptr %field420, align 8, !dbg !281
  %cond422 = trunc i64 %ok421 to i1, !dbg !281
  br i1 %cond422, label %then423, label %else424, !dbg !281

else396:                                          ; preds = %merge310
  br label %merge397, !dbg !282

merge397:                                         ; preds = %else396
  %cluster435 = load i64, ptr %cluster, align 8, !dbg !283, !tbaa !6
  %ref436 = load ptr, ptr %cluster, align 8, !dbg !283, !tbaa !179
  %call437 = call i64 @rbe_worker_count(ptr %ref436), !dbg !283
  %worker_n = alloca i64, align 8, !dbg !283
  store i64 %call437, ptr %worker_n, align 8, !dbg !283
    #dbg_declare(ptr %worker_n, !163, !DIExpression(), !284)
  %msg = alloca i64, align 8, !dbg !285
  %call438 = call i64 @__vela_i64_to_string(i64 %call437), !dbg !285
  %call439 = call i64 @br_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call438), !dbg !285
  store i64 %call439, ptr %msg, align 8, !dbg !285, !tbaa !6
    #dbg_declare(ptr %msg, !164, !DIExpression(), !286)
  %msg440 = load i64, ptr %msg, align 8, !dbg !287, !tbaa !6
  %call441 = call i64 @br_cat(i64 %msg440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !287
  store i64 %call441, ptr %msg, align 8, !dbg !287, !tbaa !6
  %msg442 = load i64, ptr %msg, align 8, !dbg !288, !tbaa !6
  %queued_jobs443 = load i64, ptr %queued_jobs, align 8, !dbg !288, !tbaa !6
  %call444 = call i64 @__vela_i64_to_string(i64 %queued_jobs443), !dbg !288
  %call445 = call i64 @br_cat(i64 %msg442, i64 %call444), !dbg !288
  store i64 %call445, ptr %msg, align 8, !dbg !288, !tbaa !6
  %msg446 = load i64, ptr %msg, align 8, !dbg !289, !tbaa !6
  %call447 = call i64 @br_cat(i64 %msg446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [95 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !289
  store i64 %call447, ptr %msg, align 8, !dbg !289, !tbaa !6
  %msg448 = load i64, ptr %msg, align 8, !dbg !290, !tbaa !6
  %summary449 = load i64, ptr %summary, align 8, !dbg !290, !tbaa !6
  %call450 = call i64 @br_cat(i64 %msg448, i64 %summary449), !dbg !290
  store i64 %call450, ptr %msg, align 8, !dbg !290, !tbaa !6
  %msg451 = load i64, ptr %msg, align 8, !dbg !291, !tbaa !6
  %r452 = load i64, ptr %r, align 8, !dbg !291, !tbaa !6
  %s.ptr453 = inttoptr i64 %r452 to ptr, !dbg !291
  %field454 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr453, i32 0, i32 1, !dbg !291
  store i64 %msg451, ptr %field454, align 8, !dbg !291
  %r455 = load i64, ptr %r, align 8, !dbg !292, !tbaa !6
  ret i64 %r455, !dbg !292

then423:                                          ; preds = %then395
  %r426 = load i64, ptr %r, align 8, !dbg !293, !tbaa !6
  %s.ptr427 = inttoptr i64 %r426 to ptr, !dbg !293
  %field428 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr427, i32 0, i32 1, !dbg !293
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %field428, align 8, !dbg !293
  br label %merge425, !dbg !293

else424:                                          ; preds = %then395
  %call429 = call i64 @brm_dispatch_error_msg(i64 %call404), !dbg !294
  %r430 = load i64, ptr %r, align 8, !dbg !294, !tbaa !6
  %s.ptr431 = inttoptr i64 %r430 to ptr, !dbg !294
  %field432 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr431, i32 0, i32 1, !dbg !294
  store i64 %call429, ptr %field432, align 8, !dbg !294
  br label %merge425, !dbg !294

merge425:                                         ; preds = %else424, %then423
  %ifval433 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), %then423 ], [ %call429, %else424 ], !dbg !294
  %r434 = load i64, ptr %r, align 8, !dbg !282, !tbaa !6
  ret i64 %r434, !dbg !282
}

declare i64 @rbe_default_config()

declare i64 @List.new()

declare i64 @parse_rbe_config_from_path(i64)

declare i64 @rbe_config_parse_ok(i64)

declare i64 @rbe_config_parse_error_msg(i64)

declare i64 @rbe_config_parse_get_config(i64)

declare i64 @rbe_config_parse_worker_count(i64)

declare i64 @List.push(i64, i64)

declare i64 @rbe_config_parse_worker_id_at(i64, i64)

declare i64 @rbe_config_parse_worker_address_at(i64, i64)

declare i64 @rbe_config_parse_worker_capacity_at(i64, i64)

declare i64 @rbe_validate_config(i64)

declare i64 @rbe_validation_ok(i64)

declare i64 @rbe_validation_first_error(i64)

declare i64 @rbe_create_cluster(i64)

declare i64 @List.len(i64)

declare i64 @rbe_add_worker(i64, i64, i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @rbe_format_cluster_text(i64)

declare i64 @rbe_validate_cluster(i64)

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_cache_hit()

declare i64 @rbe_create_job(i64, i64)

declare i64 @rbe_assign_job(i64, i64)

declare i64 @brl_all_workers_loopback(i64)

declare i64 @brl_dispatch_loopback(i64, i64, i64, i64, i64)

declare i64 @brl_dispatch_units_built(i64)

declare i64 @brl_dispatch_units_failed(i64)

declare i64 @brl_dispatch_ok(i64)

declare i64 @brl_dispatch_error_msg(i64)

declare i64 @brt_all_workers_tcp(i64)

declare i64 @brp_dispatch_tcp_parallel(i64, i64, i64, i64, i64, i64)

declare i64 @brp_dispatch_units_built(i64)

declare i64 @brp_dispatch_units_failed(i64)

declare i64 @brp_dispatch_ok(i64)

declare i64 @brp_dispatch_error_msg(i64)

declare i64 @brt_dispatch_tcp(i64, i64, i64, i64, i64)

declare i64 @brt_dispatch_units_built(i64)

declare i64 @brt_dispatch_units_failed(i64)

declare i64 @brt_dispatch_ok(i64)

declare i64 @brt_dispatch_error_msg(i64)

declare i64 @brm_is_mixed_cluster(i64)

declare i64 @brm_dispatch_mixed(i64, i64, i64, i64, i64)

declare i64 @brm_dispatch_units_built(i64)

declare i64 @brm_dispatch_units_failed(i64)

declare i64 @brm_dispatch_ok(i64)

declare i64 @brm_dispatch_error_msg(i64)

declare i64 @rbe_worker_count(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_remote.vl", directory: ".")
!2 = distinct !DISubprogram(name: "br_cat", linkageName: "br_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 42, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "br_job_target", linkageName: "br_job_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "first", scope: !10, file: !1, line: 29, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 29, column: 5, scope: !10)
!15 = !DILocation(line: 29, scope: !10)
!16 = !DILocation(line: 30, column: 22, scope: !10)
!17 = !DILocation(line: 31, column: 5, scope: !10)
!18 = distinct !DISubprogram(name: "br_index_of_at", linkageName: "br_index_of_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "i", scope: !18, file: !1, line: 55, type: !13)
!21 = !DILocation(line: 55, column: 5, scope: !18)
!22 = !DILocation(line: 55, scope: !18)
!23 = !DILocation(line: 56, column: 5, scope: !18)
!24 = !DILocation(line: 60, column: 5, scope: !18)
!25 = !DILocation(line: 57, column: 25, scope: !18)
!26 = !DILocation(line: 58, column: 11, scope: !18)
!27 = distinct !DISubprogram(name: "br_last_index_of_colon", linkageName: "br_last_index_of_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "i", scope: !27, file: !1, line: 64, type: !13)
!30 = !DILocation(line: 64, column: 5, scope: !27)
!31 = !DILocation(line: 64, scope: !27)
!32 = !DILocation(line: 65, column: 5, scope: !27)
!33 = !DILocation(line: 69, column: 5, scope: !27)
!34 = !DILocation(line: 66, column: 25, scope: !27)
!35 = !DILocation(line: 67, column: 11, scope: !27)
!36 = distinct !DISubprogram(name: "br_count_colons", linkageName: "br_count_colons", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "n", scope: !36, file: !1, line: 73, type: !13)
!39 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 74, type: !13)
!40 = !DILocation(line: 73, column: 5, scope: !36)
!41 = !DILocation(line: 73, scope: !36)
!42 = !DILocation(line: 74, column: 5, scope: !36)
!43 = !DILocation(line: 74, scope: !36)
!44 = !DILocation(line: 75, column: 5, scope: !36)
!45 = !DILocation(line: 79, column: 5, scope: !36)
!46 = !DILocation(line: 76, column: 27, scope: !36)
!47 = !DILocation(line: 77, column: 11, scope: !36)
!48 = distinct !DISubprogram(name: "br_all_digits", linkageName: "br_all_digits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51}
!50 = !DILocalVariable(name: "i", scope: !48, file: !1, line: 84, type: !13)
!51 = !DILocalVariable(name: "c", scope: !48, file: !1, line: 86, type: !13)
!52 = !DILocation(line: 83, column: 23, scope: !48)
!53 = !DILocation(line: 84, column: 5, scope: !48)
!54 = !DILocation(line: 84, scope: !48)
!55 = !DILocation(line: 85, column: 5, scope: !48)
!56 = !DILocation(line: 86, column: 9, scope: !48)
!57 = !DILocation(line: 86, scope: !48)
!58 = !DILocation(line: 90, column: 5, scope: !48)
!59 = !DILocation(line: 87, column: 31, scope: !48)
!60 = !DILocation(line: 88, column: 11, scope: !48)
!61 = distinct !DISubprogram(name: "br_parse_digits", linkageName: "br_parse_digits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64}
!63 = !DILocalVariable(name: "v", scope: !61, file: !1, line: 94, type: !13)
!64 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 95, type: !13)
!65 = !DILocation(line: 94, column: 5, scope: !61)
!66 = !DILocation(line: 94, scope: !61)
!67 = !DILocation(line: 95, column: 5, scope: !61)
!68 = !DILocation(line: 95, scope: !61)
!69 = !DILocation(line: 96, column: 5, scope: !61)
!70 = !DILocation(line: 97, column: 11, scope: !61)
!71 = !DILocation(line: 98, column: 11, scope: !61)
!72 = !DILocation(line: 100, column: 5, scope: !61)
!73 = distinct !DISubprogram(name: "br_parse_worker_spec", linkageName: "br_parse_worker_spec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77, !78, !79, !80, !81, !82}
!75 = !DILocalVariable(name: "out", scope: !73, file: !1, line: 105, type: !13)
!76 = !DILocalVariable(name: "rest", scope: !73, file: !1, line: 110, type: !13)
!77 = !DILocalVariable(name: "at", scope: !73, file: !1, line: 111, type: !13)
!78 = !DILocalVariable(name: "id_part", scope: !73, file: !1, line: 113, type: !13)
!79 = !DILocalVariable(name: "colons", scope: !73, file: !1, line: 128, type: !13)
!80 = !DILocalVariable(name: "last_c", scope: !73, file: !1, line: 134, type: !13)
!81 = !DILocalVariable(name: "tail", scope: !73, file: !1, line: 135, type: !13)
!82 = !DILocalVariable(name: "cap_v", scope: !73, file: !1, line: 144, type: !13)
!83 = !DILocation(line: 105, column: 5, scope: !73)
!84 = !DILocation(line: 105, scope: !73)
!85 = !DILocation(line: 107, column: 19, scope: !73)
!86 = !DILocation(line: 108, column: 9, scope: !73)
!87 = !DILocation(line: 110, column: 5, scope: !73)
!88 = !DILocation(line: 110, scope: !73)
!89 = !DILocation(line: 111, column: 5, scope: !73)
!90 = !DILocation(line: 111, scope: !73)
!91 = !DILocation(line: 113, column: 9, scope: !73)
!92 = !DILocation(line: 113, scope: !73)
!93 = !DILocation(line: 121, column: 16, scope: !73)
!94 = !DILocation(line: 115, column: 23, scope: !73)
!95 = !DILocation(line: 116, column: 13, scope: !73)
!96 = !DILocation(line: 118, column: 16, scope: !73)
!97 = !DILocation(line: 119, column: 14, scope: !73)
!98 = !DILocation(line: 124, column: 19, scope: !73)
!99 = !DILocation(line: 125, column: 9, scope: !73)
!100 = !DILocation(line: 128, column: 5, scope: !73)
!101 = !DILocation(line: 128, scope: !73)
!102 = !DILocation(line: 130, column: 19, scope: !73)
!103 = !DILocation(line: 131, column: 9, scope: !73)
!104 = !DILocation(line: 134, column: 9, scope: !73)
!105 = !DILocation(line: 134, scope: !73)
!106 = !DILocation(line: 135, column: 9, scope: !73)
!107 = !DILocation(line: 135, scope: !73)
!108 = !DILocation(line: 152, column: 21, scope: !73)
!109 = !DILocation(line: 153, column: 22, scope: !73)
!110 = !DILocation(line: 137, column: 23, scope: !73)
!111 = !DILocation(line: 138, column: 13, scope: !73)
!112 = !DILocation(line: 141, column: 23, scope: !73)
!113 = !DILocation(line: 142, column: 13, scope: !73)
!114 = !DILocation(line: 144, column: 9, scope: !73)
!115 = !DILocation(line: 144, scope: !73)
!116 = !DILocation(line: 146, column: 23, scope: !73)
!117 = !DILocation(line: 147, column: 13, scope: !73)
!118 = !DILocation(line: 149, column: 21, scope: !73)
!119 = !DILocation(line: 150, column: 22, scope: !73)
!120 = !DILocation(line: 156, column: 19, scope: !73)
!121 = !DILocation(line: 157, column: 9, scope: !73)
!122 = !DILocation(line: 159, column: 12, scope: !73)
!123 = !DILocation(line: 160, column: 5, scope: !73)
!124 = distinct !DISubprogram(name: "br_worker_spec_ok", linkageName: "br_worker_spec_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = distinct !DISubprogram(name: "br_worker_spec_error", linkageName: "br_worker_spec_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = distinct !DISubprogram(name: "br_worker_spec_id", linkageName: "br_worker_spec_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = distinct !DISubprogram(name: "br_worker_spec_address", linkageName: "br_worker_spec_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = distinct !DISubprogram(name: "br_worker_spec_capacity", linkageName: "br_worker_spec_capacity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = distinct !DISubprogram(name: "execute_plan_remote", linkageName: "execute_plan_remote", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164}
!131 = !DILocalVariable(name: "r", scope: !129, file: !1, line: 178, type: !13)
!132 = !DILocalVariable(name: "cfg", scope: !129, file: !1, line: 179, type: !13)
!133 = !DILocalVariable(name: "cfg_worker_ids", scope: !129, file: !1, line: 181, type: !13)
!134 = !DILocalVariable(name: "cfg_worker_addrs", scope: !129, file: !1, line: 182, type: !13)
!135 = !DILocalVariable(name: "cfg_worker_caps", scope: !129, file: !1, line: 183, type: !13)
!136 = !DILocalVariable(name: "pr", scope: !129, file: !1, line: 186, type: !13)
!137 = !DILocalVariable(name: "wn", scope: !129, file: !1, line: 192, type: !13)
!138 = !DILocalVariable(name: "wi", scope: !129, file: !1, line: 193, type: !13)
!139 = !DILocalVariable(name: "cfg_v", scope: !129, file: !1, line: 202, type: !13)
!140 = !DILocalVariable(name: "cluster", scope: !129, file: !1, line: 208, type: !13)
!141 = !DILocalVariable(name: "ci", scope: !129, file: !1, line: 211, type: !13)
!142 = !DILocalVariable(name: "si", scope: !129, file: !1, line: 218, type: !13)
!143 = !DILocalVariable(name: "spec_str", scope: !129, file: !1, line: 220, type: !13)
!144 = !DILocalVariable(name: "spec", scope: !129, file: !1, line: 221, type: !13)
!145 = !DILocalVariable(name: "cluster_text", scope: !129, file: !1, line: 230, type: !13)
!146 = !DILocalVariable(name: "cluster_v", scope: !129, file: !1, line: 233, type: !13)
!147 = !DILocalVariable(name: "invalid_cluster", scope: !129, file: !1, line: 234, type: !13)
!148 = !DILocalVariable(name: "queued_jobs", scope: !129, file: !1, line: 241, type: !13)
!149 = !DILocalVariable(name: "assigned_jobs", scope: !129, file: !1, line: 242, type: !13)
!150 = !DILocalVariable(name: "unassigned_jobs", scope: !129, file: !1, line: 243, type: !13)
!151 = !DILocalVariable(name: "n", scope: !129, file: !1, line: 244, type: !13)
!152 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 245, type: !13)
!153 = !DILocalVariable(name: "action", scope: !129, file: !1, line: 247, type: !13)
!154 = !DILocalVariable(name: "unit_name", scope: !129, file: !1, line: 251, type: !13)
!155 = !DILocalVariable(name: "job", scope: !129, file: !1, line: 252, type: !13)
!156 = !DILocalVariable(name: "assigned", scope: !129, file: !1, line: 253, type: !13)
!157 = !DILocalVariable(name: "status", scope: !129, file: !1, line: 262, type: !13)
!158 = !DILocalVariable(name: "summary", scope: !129, file: !1, line: 270, type: !13)
!159 = !DILocalVariable(name: "dr", scope: !129, file: !1, line: 283, type: !13)
!160 = !DILocalVariable(name: "dr", scope: !129, file: !1, line: 301, type: !13)
!161 = !DILocalVariable(name: "dr", scope: !129, file: !1, line: 312, type: !13)
!162 = !DILocalVariable(name: "dr", scope: !129, file: !1, line: 326, type: !13)
!163 = !DILocalVariable(name: "worker_n", scope: !129, file: !1, line: 341, type: !13)
!164 = !DILocalVariable(name: "msg", scope: !129, file: !1, line: 342, type: !13)
!165 = !DILocation(line: 178, column: 5, scope: !129)
!166 = !DILocation(line: 178, scope: !129)
!167 = !DILocation(line: 179, column: 5, scope: !129)
!168 = !DILocation(line: 179, scope: !129)
!169 = !DILocation(line: 181, column: 5, scope: !129)
!170 = !DILocation(line: 181, scope: !129)
!171 = !DILocation(line: 182, column: 5, scope: !129)
!172 = !DILocation(line: 182, scope: !129)
!173 = !DILocation(line: 183, column: 5, scope: !129)
!174 = !DILocation(line: 183, scope: !129)
!175 = !DILocation(line: 186, column: 9, scope: !129)
!176 = !DILocation(line: 186, scope: !129)
!177 = !DILocation(line: 198, column: 16, scope: !129)
!178 = !DILocation(line: 202, column: 5, scope: !129)
!179 = !{!180, !180, i64 0}
!180 = !{!"vela_ptr", !8, i64 0}
!181 = !DILocation(line: 202, scope: !129)
!182 = !DILocation(line: 188, column: 25, scope: !129)
!183 = !DILocation(line: 189, column: 13, scope: !129)
!184 = !DILocation(line: 191, column: 13, scope: !129)
!185 = !DILocation(line: 192, column: 9, scope: !129)
!186 = !DILocation(line: 192, scope: !129)
!187 = !DILocation(line: 193, column: 9, scope: !129)
!188 = !DILocation(line: 193, scope: !129)
!189 = !DILocation(line: 194, column: 9, scope: !129)
!190 = !DILocation(line: 204, column: 21, scope: !129)
!191 = !DILocation(line: 205, column: 9, scope: !129)
!192 = !DILocation(line: 208, column: 5, scope: !129)
!193 = !DILocation(line: 208, scope: !129)
!194 = !DILocation(line: 211, column: 5, scope: !129)
!195 = !DILocation(line: 211, scope: !129)
!196 = !DILocation(line: 212, column: 5, scope: !129)
!197 = !DILocation(line: 214, column: 12, scope: !129)
!198 = !DILocation(line: 218, column: 5, scope: !129)
!199 = !DILocation(line: 218, scope: !129)
!200 = !DILocation(line: 219, column: 5, scope: !129)
!201 = !DILocation(line: 220, column: 9, scope: !129)
!202 = !DILocation(line: 220, scope: !129)
!203 = !DILocation(line: 221, column: 9, scope: !129)
!204 = !DILocation(line: 221, scope: !129)
!205 = !DILocation(line: 230, column: 5, scope: !129)
!206 = !DILocation(line: 230, scope: !129)
!207 = !DILocation(line: 223, column: 25, scope: !129)
!208 = !DILocation(line: 224, column: 13, scope: !129)
!209 = !DILocation(line: 227, column: 12, scope: !129)
!210 = !DILocation(line: 233, column: 5, scope: !129)
!211 = !DILocation(line: 233, scope: !129)
!212 = !DILocation(line: 234, column: 5, scope: !129)
!213 = !DILocation(line: 234, scope: !129)
!214 = !DILocation(line: 236, column: 21, scope: !129)
!215 = !DILocation(line: 237, column: 21, scope: !129)
!216 = !DILocation(line: 238, column: 21, scope: !129)
!217 = !DILocation(line: 241, column: 5, scope: !129)
!218 = !DILocation(line: 241, scope: !129)
!219 = !DILocation(line: 242, column: 5, scope: !129)
!220 = !DILocation(line: 242, scope: !129)
!221 = !DILocation(line: 243, column: 5, scope: !129)
!222 = !DILocation(line: 243, scope: !129)
!223 = !DILocation(line: 244, column: 5, scope: !129)
!224 = !DILocation(line: 244, scope: !129)
!225 = !DILocation(line: 245, column: 5, scope: !129)
!226 = !DILocation(line: 245, scope: !129)
!227 = !DILocation(line: 246, column: 5, scope: !129)
!228 = !DILocation(line: 247, column: 9, scope: !129)
!229 = !DILocation(line: 247, scope: !129)
!230 = !DILocation(line: 270, column: 5, scope: !129)
!231 = !DILocation(line: 270, scope: !129)
!232 = !DILocation(line: 271, column: 13, scope: !129)
!233 = !DILocation(line: 272, column: 13, scope: !129)
!234 = !DILocation(line: 273, column: 13, scope: !129)
!235 = !DILocation(line: 274, column: 13, scope: !129)
!236 = !DILocation(line: 249, column: 29, scope: !129)
!237 = !DILocation(line: 251, column: 13, scope: !129)
!238 = !DILocation(line: 251, scope: !129)
!239 = !DILocation(line: 252, column: 13, scope: !129)
!240 = !DILocation(line: 252, scope: !129)
!241 = !DILocation(line: 253, column: 13, scope: !129)
!242 = !DILocation(line: 253, scope: !129)
!243 = !DILocation(line: 254, column: 25, scope: !129)
!244 = !DILocation(line: 263, column: 43, scope: !129)
!245 = !DILocation(line: 267, column: 11, scope: !129)
!246 = !DILocation(line: 256, column: 31, scope: !129)
!247 = !DILocation(line: 258, column: 33, scope: !129)
!248 = !DILocation(line: 259, column: 53, scope: !129)
!249 = !DILocation(line: 262, column: 17, scope: !129)
!250 = !DILocation(line: 262, scope: !129)
!251 = !DILocation(line: 277, column: 21, scope: !129)
!252 = !DILocation(line: 278, column: 9, scope: !129)
!253 = !DILocation(line: 283, column: 9, scope: !129)
!254 = !DILocation(line: 283, scope: !129)
!255 = !DILocation(line: 284, column: 23, scope: !129)
!256 = !DILocation(line: 285, column: 24, scope: !129)
!257 = !DILocation(line: 286, column: 14, scope: !129)
!258 = !DILocation(line: 292, column: 9, scope: !129)
!259 = !DILocation(line: 288, column: 25, scope: !129)
!260 = !DILocation(line: 290, column: 25, scope: !129)
!261 = !DILocation(line: 321, column: 9, scope: !129)
!262 = !DILocation(line: 301, column: 13, scope: !129)
!263 = !DILocation(line: 301, scope: !129)
!264 = !DILocation(line: 302, column: 27, scope: !129)
!265 = !DILocation(line: 303, column: 28, scope: !129)
!266 = !DILocation(line: 304, column: 18, scope: !129)
!267 = !DILocation(line: 310, column: 13, scope: !129)
!268 = !DILocation(line: 312, column: 9, scope: !129)
!269 = !DILocation(line: 312, scope: !129)
!270 = !DILocation(line: 313, column: 23, scope: !129)
!271 = !DILocation(line: 314, column: 24, scope: !129)
!272 = !DILocation(line: 315, column: 14, scope: !129)
!273 = !DILocation(line: 306, column: 29, scope: !129)
!274 = !DILocation(line: 308, column: 29, scope: !129)
!275 = !DILocation(line: 317, column: 25, scope: !129)
!276 = !DILocation(line: 319, column: 25, scope: !129)
!277 = !DILocation(line: 326, column: 9, scope: !129)
!278 = !DILocation(line: 326, scope: !129)
!279 = !DILocation(line: 327, column: 23, scope: !129)
!280 = !DILocation(line: 328, column: 24, scope: !129)
!281 = !DILocation(line: 329, column: 14, scope: !129)
!282 = !DILocation(line: 335, column: 9, scope: !129)
!283 = !DILocation(line: 341, column: 5, scope: !129)
!284 = !DILocation(line: 341, scope: !129)
!285 = !DILocation(line: 342, column: 5, scope: !129)
!286 = !DILocation(line: 342, scope: !129)
!287 = !DILocation(line: 343, column: 9, scope: !129)
!288 = !DILocation(line: 344, column: 9, scope: !129)
!289 = !DILocation(line: 345, column: 9, scope: !129)
!290 = !DILocation(line: 346, column: 9, scope: !129)
!291 = !DILocation(line: 347, column: 17, scope: !129)
!292 = !DILocation(line: 348, column: 5, scope: !129)
!293 = !DILocation(line: 331, column: 25, scope: !129)
!294 = !DILocation(line: 333, column: 25, scope: !129)

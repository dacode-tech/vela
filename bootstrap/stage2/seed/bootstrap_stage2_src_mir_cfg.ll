; ModuleID = 'bootstrap/stage2/src/mir/cfg.vl'
source_filename = "bootstrap/stage2/src/mir/cfg.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirTermKind = type { i8, i64 }

@_cfg_num_blocks = global i64 0
@_cfg_loop_count = global i64 0
@_cfg_reachable_count = global i64 0

define i64 @CfgInfo.__field_get_num_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %num_blocks = load i64, ptr %f.ptr, align 8
  ret i64 %num_blocks
}

define i64 @CfgInfo.__field_set_num_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_succ_offsets(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %succ_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %succ_offsets
}

define i64 @CfgInfo.__field_set_succ_offsets(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_succ_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %succ_counts = load i64, ptr %f.ptr, align 8
  ret i64 %succ_counts
}

define i64 @CfgInfo.__field_set_succ_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_succ_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %succ_ids = load i64, ptr %f.ptr, align 8
  ret i64 %succ_ids
}

define i64 @CfgInfo.__field_set_succ_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_pred_offsets(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %pred_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %pred_offsets
}

define i64 @CfgInfo.__field_set_pred_offsets(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_pred_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %pred_counts = load i64, ptr %f.ptr, align 8
  ret i64 %pred_counts
}

define i64 @CfgInfo.__field_set_pred_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_pred_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %pred_ids = load i64, ptr %f.ptr, align 8
  ret i64 %pred_ids
}

define i64 @CfgInfo.__field_set_pred_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_idom(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %idom = load i64, ptr %f.ptr, align 8
  ret i64 %idom
}

define i64 @CfgInfo.__field_set_idom(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_rpo_order(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %rpo_order = load i64, ptr %f.ptr, align 8
  ret i64 %rpo_order
}

define i64 @CfgInfo.__field_set_rpo_order(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_rpo_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %rpo_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rpo_pos
}

define i64 @CfgInfo.__field_set_rpo_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_reachable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %reachable = load i64, ptr %f.ptr, align 8
  ret i64 %reachable
}

define i64 @CfgInfo.__field_set_reachable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %loop_count = load i64, ptr %f.ptr, align 8
  ret i64 %loop_count
}

define i64 @CfgInfo.__field_set_loop_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_headers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %loop_headers = load i64, ptr %f.ptr, align 8
  ret i64 %loop_headers
}

define i64 @CfgInfo.__field_set_loop_headers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_offsets(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %loop_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %loop_offsets
}

define i64 @CfgInfo.__field_set_loop_offsets(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_sizes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %loop_sizes = load i64, ptr %f.ptr, align 8
  ret i64 %loop_sizes
}

define i64 @CfgInfo.__field_set_loop_sizes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_body_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %loop_body_ids = load i64, ptr %f.ptr, align 8
  ret i64 %loop_body_ids
}

define i64 @CfgInfo.__field_set_loop_body_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @analyze_cfg(ptr %0) !dbg !2 {
entry:
  %body = alloca ptr, align 8
  store ptr %0, ptr %body, align 8
  %body1 = load i64, ptr %body, align 8, !dbg !26
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !26
  %fget = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr), !dbg !26
  %call = call i64 @List.len(i64 %fget), !dbg !26
  %n = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %n, align 8, !dbg !26
    #dbg_declare(ptr %n, !6, !DIExpression(), !27)
  %eq = icmp eq i64 %call, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %call2 = call i64 @empty_cfg(), !dbg !28
  %ret.ptr = inttoptr i64 %call2 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %succ_offsets = alloca i64, align 8, !dbg !29
  %call3 = call i64 @List.new(), !dbg !29
  store i64 %call3, ptr %succ_offsets, align 8, !dbg !29
    #dbg_declare(ptr %succ_offsets, !8, !DIExpression(), !30)
  %succ_counts = alloca i64, align 8, !dbg !31
  %call4 = call i64 @List.new(), !dbg !31
  store i64 %call4, ptr %succ_counts, align 8, !dbg !31
    #dbg_declare(ptr %succ_counts, !9, !DIExpression(), !32)
  %succ_ids = alloca i64, align 8, !dbg !33
  %call5 = call i64 @List.new(), !dbg !33
  store i64 %call5, ptr %succ_ids, align 8, !dbg !33
    #dbg_declare(ptr %succ_ids, !10, !DIExpression(), !34)
  %bid = alloca i64, align 8, !dbg !35
  store i64 0, ptr %bid, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !35
  %cmp = icmp slt i64 %i, %call, !dbg !35
  br i1 %cmp, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %body6 = load i64, ptr %body, align 8, !dbg !36
  %xm.ptr7 = inttoptr i64 %body6 to ptr, !dbg !36
  %fget8 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr7), !dbg !36
  %bid9 = load i64, ptr %bid, align 8, !dbg !36
  %idx = call i64 @List.__index(i64 %fget8, i64 %bid9), !dbg !36
  %blk = alloca i64, align 8, !dbg !36
  store i64 %idx, ptr %blk, align 8, !dbg !36
    #dbg_declare(ptr %blk, !11, !DIExpression(), !37)
  %succ_ids10 = load i64, ptr %succ_ids, align 8, !dbg !38
  %call11 = call i64 @List.len(i64 %succ_ids10), !dbg !38
  %offset = alloca i64, align 8, !dbg !38
  store i64 %call11, ptr %offset, align 8, !dbg !38
    #dbg_declare(ptr %offset, !12, !DIExpression(), !39)
  %succ_offsets12 = load i64, ptr %succ_offsets, align 8, !dbg !38
  %call13 = call i64 @List.push(i64 %succ_offsets12, i64 %call11), !dbg !38
  %call14 = call i64 @MirBlock.__field_get_terminator(i64 %idx), !dbg !40
  %blk_term = alloca i64, align 8, !dbg !40
  store i64 %call14, ptr %blk_term, align 8, !dbg !40
    #dbg_declare(ptr %blk_term, !13, !DIExpression(), !41)
  %succ_ids15 = load i64, ptr %succ_ids, align 8, !dbg !42
  %a.ptr = inttoptr i64 %call14 to ptr, !dbg !42
  %a.ptr16 = inttoptr i64 %succ_ids15 to ptr, !dbg !42
  %call17 = call i64 @extract_succs(ptr %a.ptr, ptr %a.ptr16), !dbg !42
  %count = alloca i64, align 8, !dbg !42
  store i64 %call17, ptr %count, align 8, !dbg !42
    #dbg_declare(ptr %count, !14, !DIExpression(), !43)
  %succ_counts18 = load i64, ptr %succ_counts, align 8, !dbg !42
  %call19 = call i64 @List.push(i64 %succ_counts18, i64 %call17), !dbg !42
  br label %for.inc, !dbg !42

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !42
  %i.next = add i64 %i.cur, 1, !dbg !42
  store i64 %i.next, ptr %bid, align 8, !dbg !42
  br label %for.cond, !dbg !42

for.end:                                          ; preds = %for.cond
  %pred_offsets = alloca i64, align 8, !dbg !44
  %call20 = call i64 @List.new(), !dbg !44
  store i64 %call20, ptr %pred_offsets, align 8, !dbg !44
    #dbg_declare(ptr %pred_offsets, !15, !DIExpression(), !45)
  %pred_counts = alloca i64, align 8, !dbg !46
  %call21 = call i64 @List.new(), !dbg !46
  store i64 %call21, ptr %pred_counts, align 8, !dbg !46
    #dbg_declare(ptr %pred_counts, !16, !DIExpression(), !47)
  %pred_ids = alloca i64, align 8, !dbg !48
  %call22 = call i64 @List.new(), !dbg !48
  store i64 %call22, ptr %pred_ids, align 8, !dbg !48
    #dbg_declare(ptr %pred_ids, !17, !DIExpression(), !49)
  %succ_offsets23 = load i64, ptr %succ_offsets, align 8, !dbg !48
  %succ_counts24 = load i64, ptr %succ_counts, align 8, !dbg !48
  %succ_ids25 = load i64, ptr %succ_ids, align 8, !dbg !48
  %pred_offsets26 = load i64, ptr %pred_offsets, align 8, !dbg !48
  %pred_counts27 = load i64, ptr %pred_counts, align 8, !dbg !48
  %pred_ids28 = load i64, ptr %pred_ids, align 8, !dbg !48
  %a.ptr29 = inttoptr i64 %succ_offsets23 to ptr, !dbg !48
  %a.ptr30 = inttoptr i64 %succ_counts24 to ptr, !dbg !48
  %a.ptr31 = inttoptr i64 %succ_ids25 to ptr, !dbg !48
  %a.ptr32 = inttoptr i64 %pred_offsets26 to ptr, !dbg !48
  %a.ptr33 = inttoptr i64 %pred_counts27 to ptr, !dbg !48
  %a.ptr34 = inttoptr i64 %pred_ids28 to ptr, !dbg !48
  call void @build_preds(i64 %call, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34), !dbg !48
  %reachable = alloca i64, align 8, !dbg !50
  %succ_offsets35 = load i64, ptr %succ_offsets, align 8, !dbg !50
  %succ_counts36 = load i64, ptr %succ_counts, align 8, !dbg !50
  %succ_ids37 = load i64, ptr %succ_ids, align 8, !dbg !50
  %a.ptr38 = inttoptr i64 %succ_offsets35 to ptr, !dbg !50
  %a.ptr39 = inttoptr i64 %succ_counts36 to ptr, !dbg !50
  %a.ptr40 = inttoptr i64 %succ_ids37 to ptr, !dbg !50
  %call41 = call ptr @compute_reachable(i64 %call, ptr %a.ptr38, ptr %a.ptr39, ptr %a.ptr40), !dbg !50
  %r.nat = ptrtoint ptr %call41 to i64, !dbg !50
  store i64 %r.nat, ptr %reachable, align 8, !dbg !50
    #dbg_declare(ptr %reachable, !18, !DIExpression(), !51)
  %rpo_order = alloca i64, align 8, !dbg !52
  %call42 = call i64 @List.new(), !dbg !52
  store i64 %call42, ptr %rpo_order, align 8, !dbg !52
    #dbg_declare(ptr %rpo_order, !19, !DIExpression(), !53)
  %rpo_pos = alloca i64, align 8, !dbg !54
  %call43 = call i64 @List.new(), !dbg !54
  store i64 %call43, ptr %rpo_pos, align 8, !dbg !54
    #dbg_declare(ptr %rpo_pos, !20, !DIExpression(), !55)
  %succ_offsets44 = load i64, ptr %succ_offsets, align 8, !dbg !54
  %succ_counts45 = load i64, ptr %succ_counts, align 8, !dbg !54
  %succ_ids46 = load i64, ptr %succ_ids, align 8, !dbg !54
  %rpo_order47 = load i64, ptr %rpo_order, align 8, !dbg !54
  %rpo_pos48 = load i64, ptr %rpo_pos, align 8, !dbg !54
  %a.ptr49 = inttoptr i64 %succ_offsets44 to ptr, !dbg !54
  %a.ptr50 = inttoptr i64 %succ_counts45 to ptr, !dbg !54
  %a.ptr51 = inttoptr i64 %succ_ids46 to ptr, !dbg !54
  %a.ptr52 = inttoptr i64 %rpo_order47 to ptr, !dbg !54
  %a.ptr53 = inttoptr i64 %rpo_pos48 to ptr, !dbg !54
  call void @compute_rpo(i64 %call, ptr %a.ptr49, ptr %a.ptr50, ptr %a.ptr51, ptr %a.ptr52, ptr %a.ptr53), !dbg !54
  %idom = alloca i64, align 8, !dbg !56
  %pred_offsets54 = load i64, ptr %pred_offsets, align 8, !dbg !56
  %pred_counts55 = load i64, ptr %pred_counts, align 8, !dbg !56
  %pred_ids56 = load i64, ptr %pred_ids, align 8, !dbg !56
  %rpo_order57 = load i64, ptr %rpo_order, align 8, !dbg !56
  %rpo_pos58 = load i64, ptr %rpo_pos, align 8, !dbg !56
  %a.ptr59 = inttoptr i64 %pred_offsets54 to ptr, !dbg !56
  %a.ptr60 = inttoptr i64 %pred_counts55 to ptr, !dbg !56
  %a.ptr61 = inttoptr i64 %pred_ids56 to ptr, !dbg !56
  %a.ptr62 = inttoptr i64 %rpo_order57 to ptr, !dbg !56
  %a.ptr63 = inttoptr i64 %rpo_pos58 to ptr, !dbg !56
  %call64 = call ptr @compute_dominators(i64 %call, ptr %a.ptr59, ptr %a.ptr60, ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63), !dbg !56
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !56
  store i64 %r.nat65, ptr %idom, align 8, !dbg !56
    #dbg_declare(ptr %idom, !21, !DIExpression(), !57)
  %loop_headers = alloca i64, align 8, !dbg !58
  %call66 = call i64 @List.new(), !dbg !58
  store i64 %call66, ptr %loop_headers, align 8, !dbg !58
    #dbg_declare(ptr %loop_headers, !22, !DIExpression(), !59)
  %loop_offsets = alloca i64, align 8, !dbg !60
  %call67 = call i64 @List.new(), !dbg !60
  store i64 %call67, ptr %loop_offsets, align 8, !dbg !60
    #dbg_declare(ptr %loop_offsets, !23, !DIExpression(), !61)
  %loop_sizes = alloca i64, align 8, !dbg !62
  %call68 = call i64 @List.new(), !dbg !62
  store i64 %call68, ptr %loop_sizes, align 8, !dbg !62
    #dbg_declare(ptr %loop_sizes, !24, !DIExpression(), !63)
  %loop_body_ids = alloca i64, align 8, !dbg !64
  %call69 = call i64 @List.new(), !dbg !64
  store i64 %call69, ptr %loop_body_ids, align 8, !dbg !64
    #dbg_declare(ptr %loop_body_ids, !25, !DIExpression(), !65)
  %succ_offsets70 = load i64, ptr %succ_offsets, align 8, !dbg !64
  %succ_counts71 = load i64, ptr %succ_counts, align 8, !dbg !64
  %succ_ids72 = load i64, ptr %succ_ids, align 8, !dbg !64
  %idom73 = load i64, ptr %idom, align 8, !dbg !64
  %pred_offsets74 = load i64, ptr %pred_offsets, align 8, !dbg !64
  %pred_counts75 = load i64, ptr %pred_counts, align 8, !dbg !64
  %pred_ids76 = load i64, ptr %pred_ids, align 8, !dbg !64
  %loop_headers77 = load i64, ptr %loop_headers, align 8, !dbg !64
  %loop_offsets78 = load i64, ptr %loop_offsets, align 8, !dbg !64
  %loop_sizes79 = load i64, ptr %loop_sizes, align 8, !dbg !64
  %loop_body_ids80 = load i64, ptr %loop_body_ids, align 8, !dbg !64
  %a.ptr81 = inttoptr i64 %succ_offsets70 to ptr, !dbg !64
  %a.ptr82 = inttoptr i64 %succ_counts71 to ptr, !dbg !64
  %a.ptr83 = inttoptr i64 %succ_ids72 to ptr, !dbg !64
  %a.ptr84 = inttoptr i64 %idom73 to ptr, !dbg !64
  %a.ptr85 = inttoptr i64 %pred_offsets74 to ptr, !dbg !64
  %a.ptr86 = inttoptr i64 %pred_counts75 to ptr, !dbg !64
  %a.ptr87 = inttoptr i64 %pred_ids76 to ptr, !dbg !64
  %a.ptr88 = inttoptr i64 %loop_headers77 to ptr, !dbg !64
  %a.ptr89 = inttoptr i64 %loop_offsets78 to ptr, !dbg !64
  call void @detect_loops(i64 %call, ptr %a.ptr81, ptr %a.ptr82, ptr %a.ptr83, ptr %a.ptr84, ptr %a.ptr85, ptr %a.ptr86, ptr %a.ptr87, ptr %a.ptr88, ptr %a.ptr89, i64 %loop_sizes79, i64 %loop_body_ids80), !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %call, ptr %field, align 8, !dbg !66
  %succ_offsets90 = load i64, ptr %succ_offsets, align 8, !dbg !66
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %succ_offsets90, ptr %field91, align 8, !dbg !66
  %succ_counts92 = load i64, ptr %succ_counts, align 8, !dbg !66
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 %succ_counts92, ptr %field93, align 8, !dbg !66
  %succ_ids94 = load i64, ptr %succ_ids, align 8, !dbg !66
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 %succ_ids94, ptr %field95, align 8, !dbg !66
  %pred_offsets96 = load i64, ptr %pred_offsets, align 8, !dbg !66
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !66
  store i64 %pred_offsets96, ptr %field97, align 8, !dbg !66
  %pred_counts98 = load i64, ptr %pred_counts, align 8, !dbg !66
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !66
  store i64 %pred_counts98, ptr %field99, align 8, !dbg !66
  %pred_ids100 = load i64, ptr %pred_ids, align 8, !dbg !66
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !66
  store i64 %pred_ids100, ptr %field101, align 8, !dbg !66
  %idom102 = load i64, ptr %idom, align 8, !dbg !66
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !66
  store i64 %idom102, ptr %field103, align 8, !dbg !66
  %rpo_order104 = load i64, ptr %rpo_order, align 8, !dbg !66
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !66
  store i64 %rpo_order104, ptr %field105, align 8, !dbg !66
  %rpo_pos106 = load i64, ptr %rpo_pos, align 8, !dbg !66
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !66
  store i64 %rpo_pos106, ptr %field107, align 8, !dbg !66
  %reachable108 = load i64, ptr %reachable, align 8, !dbg !66
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !66
  store i64 %reachable108, ptr %field109, align 8, !dbg !66
  %loop_headers110 = load i64, ptr %loop_headers, align 8, !dbg !66
  %call111 = call i64 @List.len(i64 %loop_headers110), !dbg !66
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !66
  store i64 %call111, ptr %field112, align 8, !dbg !66
  %loop_headers113 = load i64, ptr %loop_headers, align 8, !dbg !66
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !66
  store i64 %loop_headers113, ptr %field114, align 8, !dbg !66
  %loop_offsets115 = load i64, ptr %loop_offsets, align 8, !dbg !66
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !66
  store i64 %loop_offsets115, ptr %field116, align 8, !dbg !66
  %loop_sizes117 = load i64, ptr %loop_sizes, align 8, !dbg !66
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !66
  store i64 %loop_sizes117, ptr %field118, align 8, !dbg !66
  %loop_body_ids119 = load i64, ptr %loop_body_ids, align 8, !dbg !66
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !66
  store i64 %loop_body_ids119, ptr %field120, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr121 = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr121, !dbg !66
}

declare i64 @List.len(i64)

declare i64 @MirBody.__field_get_blocks(i64)

define internal i64 @empty_cfg() !dbg !67 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !68
  store i64 0, ptr %field, align 8, !dbg !68
  %call = call i64 @List.new(), !dbg !68
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !68
  store i64 %call, ptr %field1, align 8, !dbg !68
  %call2 = call i64 @List.new(), !dbg !68
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !68
  store i64 %call2, ptr %field3, align 8, !dbg !68
  %call4 = call i64 @List.new(), !dbg !68
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !68
  store i64 %call4, ptr %field5, align 8, !dbg !68
  %call6 = call i64 @List.new(), !dbg !68
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !68
  store i64 %call6, ptr %field7, align 8, !dbg !68
  %call8 = call i64 @List.new(), !dbg !68
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !68
  store i64 %call8, ptr %field9, align 8, !dbg !68
  %call10 = call i64 @List.new(), !dbg !68
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !68
  store i64 %call10, ptr %field11, align 8, !dbg !68
  %call12 = call i64 @List.new(), !dbg !68
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !68
  store i64 %call12, ptr %field13, align 8, !dbg !68
  %call14 = call i64 @List.new(), !dbg !68
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !68
  store i64 %call14, ptr %field15, align 8, !dbg !68
  %call16 = call i64 @List.new(), !dbg !68
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !68
  store i64 %call16, ptr %field17, align 8, !dbg !68
  %call18 = call i64 @List.new(), !dbg !68
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !68
  store i64 %call18, ptr %field19, align 8, !dbg !68
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !68
  store i64 0, ptr %field20, align 8, !dbg !68
  %call21 = call i64 @List.new(), !dbg !68
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !68
  store i64 %call21, ptr %field22, align 8, !dbg !68
  %call23 = call i64 @List.new(), !dbg !68
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !68
  store i64 %call23, ptr %field24, align 8, !dbg !68
  %call25 = call i64 @List.new(), !dbg !68
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !68
  store i64 %call25, ptr %field26, align 8, !dbg !68
  %call27 = call i64 @List.new(), !dbg !68
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !68
  store i64 %call27, ptr %field28, align 8, !dbg !68
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !68
  ret i64 %struct.i64, !dbg !68
}

declare i64 @List.new()

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @extract_succs(ptr %0, ptr %1) !dbg !69 {
entry:
  %term = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %term, align 8, !dbg !68
  %out = alloca ptr, align 8, !dbg !68
  store ptr %1, ptr %out, align 8, !dbg !68
  %term1 = load i64, ptr %term, align 8, !dbg !68
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !68
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !68
  %match.res = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res, align 8, !dbg !68
  %is.null = icmp eq i64 %fget, 0, !dbg !68
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !68

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !68
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !68
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !68
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !68
  br label %tag.done, !dbg !68

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !68
  br label %tag.done, !dbg !68

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !68
  %ctor.ptr = call ptr @MirTermKind.Goto(), !dbg !68
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !68
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !68
  %ctag = zext i8 %ctag.i8 to i64, !dbg !68
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !68
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !68

match.end:                                        ; preds = %match.next56
  %match.val = load i64, ptr %match.res, align 8, !dbg !72
  ret i64 %match.val, !dbg !72

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !68
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !68
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !68
  %out2 = load i64, ptr %out, align 8, !dbg !68
  %xm.ptr3 = inttoptr i64 %payload to ptr, !dbg !68
  %fget4 = call i64 @GotoMirTermKind.__field_get_target(ptr %xm.ptr3), !dbg !68
  %call = call i64 @List.push(i64 %out2, i64 %fget4), !dbg !68
  ret i64 1, !dbg !73

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirTermKind.Branch(), !dbg !73
  %ctag.ptr7 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr6, i32 0, i32 0, !dbg !73
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !73
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !73
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !73
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !73

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %fget to ptr, !dbg !73
  %pay.ptr13 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr212, i32 0, i32 1, !dbg !73
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !73
  %out15 = load i64, ptr %out, align 8, !dbg !73
  %xm.ptr16 = inttoptr i64 %payload14 to ptr, !dbg !73
  %fget17 = call i64 @BranchMirTermKind.__field_get_then_block(ptr %xm.ptr16), !dbg !73
  %call18 = call i64 @List.push(i64 %out15, i64 %fget17), !dbg !73
  %out19 = load i64, ptr %out, align 8, !dbg !73
  %xm.ptr20 = inttoptr i64 %payload14 to ptr, !dbg !73
  %fget21 = call i64 @BranchMirTermKind.__field_get_else_block(ptr %xm.ptr20), !dbg !73
  %call22 = call i64 @List.push(i64 %out19, i64 %fget21), !dbg !73
  ret i64 2, !dbg !74

match.next11:                                     ; preds = %match.next
  %ctor.ptr24 = call ptr @MirTermKind.Switch(), !dbg !74
  %ctag.ptr25 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr24, i32 0, i32 0, !dbg !74
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !74
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !74
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !74
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !74

match.arm23:                                      ; preds = %match.next11
  %subj.ptr230 = inttoptr i64 %fget to ptr, !dbg !74
  %pay.ptr31 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr230, i32 0, i32 1, !dbg !74
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !74
  %count = alloca i64, align 8, !dbg !75
  store i64 0, ptr %count, align 8, !dbg !75
    #dbg_declare(ptr %count, !71, !DIExpression(), !76)
  %out33 = load i64, ptr %out, align 8, !dbg !75
  %xm.ptr34 = inttoptr i64 %payload32 to ptr, !dbg !75
  %fget35 = call i64 @SwitchMirTermKind.__field_get_otherwise(ptr %xm.ptr34), !dbg !75
  %call36 = call i64 @List.push(i64 %out33, i64 %fget35), !dbg !75
  %count37 = load i64, ptr %count, align 8, !dbg !77
  %add = add i64 %count37, 1, !dbg !77
  store i64 %add, ptr %count, align 8, !dbg !77
  %xm.ptr38 = inttoptr i64 %payload32 to ptr, !dbg !78
  %fget39 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr38), !dbg !78
  %call40 = call i64 @List.len(i64 %fget39), !dbg !78
  %i = alloca i64, align 8, !dbg !78
  store i64 0, ptr %i, align 8, !dbg !78
  br label %for.cond, !dbg !78

match.next29:                                     ; preds = %match.next11
  %ctor.ptr51 = call ptr @MirTermKind.Return(), !dbg !79
  %ctag.ptr52 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr51, i32 0, i32 0, !dbg !79
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !79
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !79
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !79
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !79

for.cond:                                         ; preds = %for.inc, %match.arm23
  %i41 = load i64, ptr %i, align 8, !dbg !78
  %cmp = icmp slt i64 %i41, %call40, !dbg !78
  br i1 %cmp, label %for.body, label %for.end, !dbg !78

for.body:                                         ; preds = %for.cond
  %out42 = load i64, ptr %out, align 8, !dbg !78
  %xm.ptr43 = inttoptr i64 %payload32 to ptr, !dbg !78
  %fget44 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr43), !dbg !78
  %i45 = load i64, ptr %i, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %fget44, i64 %i45), !dbg !78
  %call46 = call i64 @List.push(i64 %out42, i64 %idx), !dbg !78
  %count47 = load i64, ptr %count, align 8, !dbg !80
  %add48 = add i64 %count47, 1, !dbg !80
  store i64 %add48, ptr %count, align 8, !dbg !80
  br label %for.inc, !dbg !80

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !80
  %i.next = add i64 %i.cur, 1, !dbg !80
  store i64 %i.next, ptr %i, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.end:                                          ; preds = %for.cond
  %count49 = load i64, ptr %count, align 8, !dbg !79
  ret i64 %count49, !dbg !79

match.arm50:                                      ; preds = %match.next29
  %subj.ptr257 = inttoptr i64 %fget to ptr, !dbg !79
  %pay.ptr58 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr257, i32 0, i32 1, !dbg !79
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !79
  ret i64 0, !dbg !81

match.next56:                                     ; preds = %match.next29
  %ctor.ptr61 = call ptr @MirTermKind.Unreachable(), !dbg !81
  %ctag.ptr62 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr61, i32 0, i32 0, !dbg !81
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !81
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !81
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !81
  br i1 %match.cmp65, label %match.arm60, label %match.end, !dbg !81

match.arm60:                                      ; preds = %match.next56
  ret i64 0, !dbg !72
}

define internal void @build_preds(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6) !dbg !82 {
entry:
  %n = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %n, align 8, !dbg !72
  %s_off = alloca ptr, align 8, !dbg !72
  store ptr %1, ptr %s_off, align 8, !dbg !72
  %s_cnt = alloca ptr, align 8, !dbg !72
  store ptr %2, ptr %s_cnt, align 8, !dbg !72
  %s_ids = alloca ptr, align 8, !dbg !72
  store ptr %3, ptr %s_ids, align 8, !dbg !72
  %p_off = alloca ptr, align 8, !dbg !72
  store ptr %4, ptr %p_off, align 8, !dbg !72
  %p_cnt = alloca ptr, align 8, !dbg !72
  store ptr %5, ptr %p_cnt, align 8, !dbg !72
  %p_ids = alloca ptr, align 8, !dbg !72
  store ptr %6, ptr %p_ids, align 8, !dbg !72
  %n1 = load i64, ptr %n, align 8, !dbg !88
  %bid = alloca i64, align 8, !dbg !88
  store i64 0, ptr %bid, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !88
  %cmp = icmp slt i64 %i, %n1, !dbg !88
  br i1 %cmp, label %for.body, label %for.end, !dbg !88

for.body:                                         ; preds = %for.cond
  %p_ids2 = load i64, ptr %p_ids, align 8, !dbg !89
  %call = call i64 @List.len(i64 %p_ids2), !dbg !89
  %offset = alloca i64, align 8, !dbg !89
  store i64 %call, ptr %offset, align 8, !dbg !89
    #dbg_declare(ptr %offset, !84, !DIExpression(), !90)
  %p_off3 = load i64, ptr %p_off, align 8, !dbg !89
  %call4 = call i64 @List.push(i64 %p_off3, i64 %call), !dbg !89
  %count = alloca i64, align 8, !dbg !91
  store i64 0, ptr %count, align 8, !dbg !91
    #dbg_declare(ptr %count, !85, !DIExpression(), !92)
  %n5 = load i64, ptr %n, align 8, !dbg !93
  %src = alloca i64, align 8, !dbg !93
  store i64 0, ptr %src, align 8, !dbg !93
  br label %for.cond6, !dbg !93

for.inc:                                          ; preds = %for.end9
  %i.cur37 = load i64, ptr %bid, align 8, !dbg !94
  %i.next38 = add i64 %i.cur37, 1, !dbg !94
  store i64 %i.next38, ptr %bid, align 8, !dbg !94
  br label %for.cond, !dbg !94

for.end:                                          ; preds = %for.cond
  ret void, !dbg !94

for.cond6:                                        ; preds = %for.inc8, %for.body
  %i10 = load i64, ptr %src, align 8, !dbg !93
  %cmp11 = icmp slt i64 %i10, %n5, !dbg !93
  br i1 %cmp11, label %for.body7, label %for.end9, !dbg !93

for.body7:                                        ; preds = %for.cond6
  %s_off12 = load i64, ptr %s_off, align 8, !dbg !95
  %src13 = load i64, ptr %src, align 8, !dbg !95
  %idx = call i64 @List.__index(i64 %s_off12, i64 %src13), !dbg !95
  %so = alloca i64, align 8, !dbg !95
  store i64 %idx, ptr %so, align 8, !dbg !95
    #dbg_declare(ptr %so, !86, !DIExpression(), !96)
  %s_cnt14 = load i64, ptr %s_cnt, align 8, !dbg !97
  %src15 = load i64, ptr %src, align 8, !dbg !97
  %idx16 = call i64 @List.__index(i64 %s_cnt14, i64 %src15), !dbg !97
  %sc = alloca i64, align 8, !dbg !97
  store i64 %idx16, ptr %sc, align 8, !dbg !97
    #dbg_declare(ptr %sc, !87, !DIExpression(), !98)
  %j = alloca i64, align 8, !dbg !99
  store i64 0, ptr %j, align 8, !dbg !99
  br label %for.cond17, !dbg !99

for.inc8:                                         ; preds = %for.end20
  %i.cur32 = load i64, ptr %src, align 8, !dbg !94
  %i.next33 = add i64 %i.cur32, 1, !dbg !94
  store i64 %i.next33, ptr %src, align 8, !dbg !94
  br label %for.cond6, !dbg !94

for.end9:                                         ; preds = %for.cond6
  %p_cnt34 = load i64, ptr %p_cnt, align 8, !dbg !94
  %count35 = load i64, ptr %count, align 8, !dbg !94
  %call36 = call i64 @List.push(i64 %p_cnt34, i64 %count35), !dbg !94
  br label %for.inc, !dbg !94

for.cond17:                                       ; preds = %for.inc19, %for.body7
  %i21 = load i64, ptr %j, align 8, !dbg !99
  %cmp22 = icmp slt i64 %i21, %idx16, !dbg !99
  br i1 %cmp22, label %for.body18, label %for.end20, !dbg !99

for.body18:                                       ; preds = %for.cond17
  %s_ids23 = load i64, ptr %s_ids, align 8, !dbg !99
  %j24 = load i64, ptr %j, align 8, !dbg !99
  %add = add i64 %idx, %j24, !dbg !99
  %idx25 = call i64 @List.__index(i64 %s_ids23, i64 %add), !dbg !99
  %bid26 = load i64, ptr %bid, align 8, !dbg !99
  %eq = icmp eq i64 %idx25, %bid26, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

for.inc19:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !94
  %i.next = add i64 %i.cur, 1, !dbg !94
  store i64 %i.next, ptr %j, align 8, !dbg !94
  br label %for.cond17, !dbg !94

for.end20:                                        ; preds = %for.cond17
  br label %for.inc8, !dbg !94

then:                                             ; preds = %for.body18
  %p_ids27 = load i64, ptr %p_ids, align 8, !dbg !99
  %src28 = load i64, ptr %src, align 8, !dbg !99
  %call29 = call i64 @List.push(i64 %p_ids27, i64 %src28), !dbg !99
  %count30 = load i64, ptr %count, align 8, !dbg !100
  %add31 = add i64 %count30, 1, !dbg !100
  store i64 %add31, ptr %count, align 8, !dbg !100
  br label %merge, !dbg !94

else:                                             ; preds = %for.body18
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !94
  br label %for.inc19, !dbg !94
}

define internal ptr @compute_reachable(i64 %0, ptr %1, ptr %2, ptr %3) !dbg !101 {
entry:
  %n = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %n, align 8, !dbg !94
  %s_off = alloca ptr, align 8, !dbg !94
  store ptr %1, ptr %s_off, align 8, !dbg !94
  %s_cnt = alloca ptr, align 8, !dbg !94
  store ptr %2, ptr %s_cnt, align 8, !dbg !94
  %s_ids = alloca ptr, align 8, !dbg !94
  store ptr %3, ptr %s_ids, align 8, !dbg !94
  %reached = alloca i64, align 8, !dbg !111
  %call = call i64 @List.new(), !dbg !111
  store i64 %call, ptr %reached, align 8, !dbg !111
    #dbg_declare(ptr %reached, !103, !DIExpression(), !112)
  %n1 = load i64, ptr %n, align 8, !dbg !113
  %i = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !113
  %cmp = icmp slt i64 %i2, %n1, !dbg !113
  br i1 %cmp, label %for.body, label %for.end, !dbg !113

for.body:                                         ; preds = %for.cond
  %reached3 = load i64, ptr %reached, align 8, !dbg !113
  %call4 = call i64 @List.push(i64 %reached3, i64 0), !dbg !113
  br label %for.inc, !dbg !113

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !113
  %i.next = add i64 %i.cur, 1, !dbg !113
  store i64 %i.next, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.end:                                          ; preds = %for.cond
  %n5 = load i64, ptr %n, align 8, !dbg !113
  %eq = icmp eq i64 %n5, 0, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %for.end
  %reached6 = load i64, ptr %reached, align 8, !dbg !114
  %ret.ptr = inttoptr i64 %reached6 to ptr, !dbg !114
  ret ptr %ret.ptr, !dbg !114

else:                                             ; preds = %for.end
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %reached7 = load i64, ptr %reached, align 8, !dbg !115
  %n8 = load i64, ptr %n, align 8, !dbg !115
  %call9 = call i64 @set_bool(i64 %reached7, i64 0, i64 1, i64 %n8), !dbg !115
  store i64 %call9, ptr %reached, align 8, !dbg !115
  %queue = alloca i64, align 8, !dbg !116
  %call10 = call i64 @List.new(), !dbg !116
  store i64 %call10, ptr %queue, align 8, !dbg !116
    #dbg_declare(ptr %queue, !104, !DIExpression(), !117)
  %queue11 = load i64, ptr %queue, align 8, !dbg !116
  %call12 = call i64 @List.push(i64 %queue11, i64 0), !dbg !116
  %front = alloca i64, align 8, !dbg !118
  store i64 0, ptr %front, align 8, !dbg !118
    #dbg_declare(ptr %front, !105, !DIExpression(), !119)
  %steps = alloca i64, align 8, !dbg !120
  store i64 0, ptr %steps, align 8, !dbg !120
    #dbg_declare(ptr %steps, !106, !DIExpression(), !121)
  br label %while.cond, !dbg !122

while.cond:                                       ; preds = %for.end34, %merge
  %front13 = load i64, ptr %front, align 8, !dbg !122
  %queue14 = load i64, ptr %queue, align 8, !dbg !122
  %call15 = call i64 @List.len(i64 %queue14), !dbg !122
  %lt = icmp slt i64 %front13, %call15, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !122
  br i1 %cond16, label %while.body, label %while.end, !dbg !122

while.body:                                       ; preds = %while.cond
  %steps17 = load i64, ptr %steps, align 8, !dbg !122
  %gt = icmp sgt i64 %steps17, 100000, !dbg !122
  %gt.i64 = zext i1 %gt to i64, !dbg !122
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !122
  br i1 %cond18, label %then19, label %else20, !dbg !122

while.end:                                        ; preds = %then19, %while.cond
  %reached63 = load i64, ptr %reached, align 8, !dbg !123
  %ret.ptr64 = inttoptr i64 %reached63 to ptr, !dbg !123
  ret ptr %ret.ptr64, !dbg !123

then19:                                           ; preds = %while.body
  br label %while.end, !dbg !124

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !124

merge21:                                          ; preds = %else20, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else20 ], !dbg !124
  %steps22 = load i64, ptr %steps, align 8, !dbg !125
  %add = add i64 %steps22, 1, !dbg !125
  store i64 %add, ptr %steps, align 8, !dbg !125
  %queue23 = load i64, ptr %queue, align 8, !dbg !126
  %front24 = load i64, ptr %front, align 8, !dbg !126
  %idx = call i64 @List.__index(i64 %queue23, i64 %front24), !dbg !126
  %bid = alloca i64, align 8, !dbg !126
  store i64 %idx, ptr %bid, align 8, !dbg !126
    #dbg_declare(ptr %bid, !107, !DIExpression(), !127)
  %front25 = load i64, ptr %front, align 8, !dbg !128
  %add26 = add i64 %front25, 1, !dbg !128
  store i64 %add26, ptr %front, align 8, !dbg !128
  %s_off27 = load i64, ptr %s_off, align 8, !dbg !129
  %idx28 = call i64 @List.__index(i64 %s_off27, i64 %idx), !dbg !129
  %so = alloca i64, align 8, !dbg !129
  store i64 %idx28, ptr %so, align 8, !dbg !129
    #dbg_declare(ptr %so, !108, !DIExpression(), !130)
  %s_cnt29 = load i64, ptr %s_cnt, align 8, !dbg !131
  %idx30 = call i64 @List.__index(i64 %s_cnt29, i64 %idx), !dbg !131
  %sc = alloca i64, align 8, !dbg !131
  store i64 %idx30, ptr %sc, align 8, !dbg !131
    #dbg_declare(ptr %sc, !109, !DIExpression(), !132)
  %j = alloca i64, align 8, !dbg !133
  store i64 0, ptr %j, align 8, !dbg !133
  br label %for.cond31, !dbg !133

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !124

for.cond31:                                       ; preds = %for.inc33, %merge21
  %i35 = load i64, ptr %j, align 8, !dbg !133
  %cmp36 = icmp slt i64 %i35, %idx30, !dbg !133
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !133

for.body32:                                       ; preds = %for.cond31
  %s_ids37 = load i64, ptr %s_ids, align 8, !dbg !134
  %j38 = load i64, ptr %j, align 8, !dbg !134
  %add39 = add i64 %idx28, %j38, !dbg !134
  %idx40 = call i64 @List.__index(i64 %s_ids37, i64 %add39), !dbg !134
  %succ = alloca i64, align 8, !dbg !134
  store i64 %idx40, ptr %succ, align 8, !dbg !134
    #dbg_declare(ptr %succ, !110, !DIExpression(), !135)
  %n41 = load i64, ptr %n, align 8, !dbg !134
  %lt42 = icmp slt i64 %idx40, %n41, !dbg !134
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !134
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !134
  br i1 %cond44, label %then45, label %else46, !dbg !134

for.inc33:                                        ; preds = %merge47
  %i.cur61 = load i64, ptr %j, align 8, !dbg !136
  %i.next62 = add i64 %i.cur61, 1, !dbg !136
  store i64 %i.next62, ptr %j, align 8, !dbg !136
  br label %for.cond31, !dbg !136

for.end34:                                        ; preds = %for.cond31
  br label %while.cond, !dbg !136

then45:                                           ; preds = %for.body32
  %reached48 = load i64, ptr %reached, align 8, !dbg !134
  %idx49 = call i64 @List.__index(i64 %reached48, i64 %idx40), !dbg !134
  %not.cmp = icmp eq i64 %idx49, 0, !dbg !134
  %not = zext i1 %not.cmp to i64, !dbg !134
  %cond50 = trunc i64 %not to i1, !dbg !134
  br i1 %cond50, label %then51, label %else52, !dbg !134

else46:                                           ; preds = %for.body32
  br label %merge47, !dbg !136

merge47:                                          ; preds = %else46, %merge53
  %ifval60 = phi i64 [ %ifval59, %merge53 ], [ 0, %else46 ], !dbg !136
  br label %for.inc33, !dbg !136

then51:                                           ; preds = %then45
  %reached54 = load i64, ptr %reached, align 8, !dbg !136
  %n55 = load i64, ptr %n, align 8, !dbg !136
  %call56 = call i64 @set_bool(i64 %reached54, i64 %idx40, i64 1, i64 %n55), !dbg !136
  store i64 %call56, ptr %reached, align 8, !dbg !136
  %queue57 = load i64, ptr %queue, align 8, !dbg !136
  %call58 = call i64 @List.push(i64 %queue57, i64 %idx40), !dbg !136
  br label %merge53, !dbg !136

else52:                                           ; preds = %then45
  br label %merge53, !dbg !136

merge53:                                          ; preds = %else52, %then51
  %ifval59 = phi i64 [ %call58, %then51 ], [ 0, %else52 ], !dbg !136
  br label %merge47, !dbg !136
}

define internal void @compute_rpo(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5) !dbg !137 {
entry:
  %n = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %n, align 8, !dbg !123
  %s_off = alloca ptr, align 8, !dbg !123
  store ptr %1, ptr %s_off, align 8, !dbg !123
  %s_cnt = alloca ptr, align 8, !dbg !123
  store ptr %2, ptr %s_cnt, align 8, !dbg !123
  %s_ids = alloca ptr, align 8, !dbg !123
  store ptr %3, ptr %s_ids, align 8, !dbg !123
  %rpo_order = alloca ptr, align 8, !dbg !123
  store ptr %4, ptr %rpo_order, align 8, !dbg !123
  %rpo_pos = alloca ptr, align 8, !dbg !123
  store ptr %5, ptr %rpo_pos, align 8, !dbg !123
  %visited = alloca i64, align 8, !dbg !152
  %call = call i64 @List.new(), !dbg !152
  store i64 %call, ptr %visited, align 8, !dbg !152
    #dbg_declare(ptr %visited, !139, !DIExpression(), !153)
  %post_order = alloca i64, align 8, !dbg !154
  %call1 = call i64 @List.new(), !dbg !154
  store i64 %call1, ptr %post_order, align 8, !dbg !154
    #dbg_declare(ptr %post_order, !140, !DIExpression(), !155)
  %n2 = load i64, ptr %n, align 8, !dbg !156
  %i = alloca i64, align 8, !dbg !156
  store i64 0, ptr %i, align 8, !dbg !156
  br label %for.cond, !dbg !156

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !156
  %cmp = icmp slt i64 %i3, %n2, !dbg !156
  br i1 %cmp, label %for.body, label %for.end, !dbg !156

for.body:                                         ; preds = %for.cond
  %visited4 = load i64, ptr %visited, align 8, !dbg !156
  %call5 = call i64 @List.push(i64 %visited4, i64 0), !dbg !156
  %rpo_pos6 = load i64, ptr %rpo_pos, align 8, !dbg !156
  %n7 = load i64, ptr %n, align 8, !dbg !156
  %call8 = call i64 @List.push(i64 %rpo_pos6, i64 %n7), !dbg !156
  br label %for.inc, !dbg !156

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !156
  %i.next = add i64 %i.cur, 1, !dbg !156
  store i64 %i.next, ptr %i, align 8, !dbg !156
  br label %for.cond, !dbg !156

for.end:                                          ; preds = %for.cond
  %stack_bid = alloca i64, align 8, !dbg !157
  %call9 = call i64 @List.new(), !dbg !157
  store i64 %call9, ptr %stack_bid, align 8, !dbg !157
    #dbg_declare(ptr %stack_bid, !141, !DIExpression(), !158)
  %stack_idx = alloca i64, align 8, !dbg !159
  %call10 = call i64 @List.new(), !dbg !159
  store i64 %call10, ptr %stack_idx, align 8, !dbg !159
    #dbg_declare(ptr %stack_idx, !142, !DIExpression(), !160)
  %n11 = load i64, ptr %n, align 8, !dbg !159
  %eq = icmp eq i64 %n11, 0, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %cond = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

then:                                             ; preds = %for.end
  ret void, !dbg !161

else:                                             ; preds = %for.end
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %visited12 = load i64, ptr %visited, align 8, !dbg !162
  %n13 = load i64, ptr %n, align 8, !dbg !162
  %call14 = call i64 @set_bool(i64 %visited12, i64 0, i64 1, i64 %n13), !dbg !162
  store i64 %call14, ptr %visited, align 8, !dbg !162
  %stack_bid15 = load i64, ptr %stack_bid, align 8, !dbg !162
  %call16 = call i64 @List.push(i64 %stack_bid15, i64 0), !dbg !162
  %stack_idx17 = load i64, ptr %stack_idx, align 8, !dbg !162
  %call18 = call i64 @List.push(i64 %stack_idx17, i64 0), !dbg !162
  %steps = alloca i64, align 8, !dbg !163
  store i64 0, ptr %steps, align 8, !dbg !163
    #dbg_declare(ptr %steps, !143, !DIExpression(), !164)
  br label %while.cond, !dbg !165

while.cond:                                       ; preds = %merge43, %merge
  %stack_bid19 = load i64, ptr %stack_bid, align 8, !dbg !165
  %call20 = call i64 @List.len(i64 %stack_bid19), !dbg !165
  %gt = icmp sgt i64 %call20, 0, !dbg !165
  %gt.i64 = zext i1 %gt to i64, !dbg !165
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !165
  br i1 %cond21, label %while.body, label %while.end, !dbg !165

while.body:                                       ; preds = %while.cond
  %steps22 = load i64, ptr %steps, align 8, !dbg !165
  %gt23 = icmp sgt i64 %steps22, 100000, !dbg !165
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !165
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !165
  br i1 %cond25, label %then26, label %else27, !dbg !165

while.end:                                        ; preds = %then26, %while.cond
  %post_order81 = load i64, ptr %post_order, align 8, !dbg !166
  %call82 = call i64 @List.len(i64 %post_order81), !dbg !166
  %po_len = alloca i64, align 8, !dbg !166
  store i64 %call82, ptr %po_len, align 8, !dbg !166
    #dbg_declare(ptr %po_len, !150, !DIExpression(), !167)
  %i83 = alloca i64, align 8, !dbg !168
  store i64 0, ptr %i83, align 8, !dbg !168
  br label %for.cond84, !dbg !168

then26:                                           ; preds = %while.body
  br label %while.end, !dbg !169

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !169

merge28:                                          ; preds = %else27, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !169
  %steps29 = load i64, ptr %steps, align 8, !dbg !170
  %add = add i64 %steps29, 1, !dbg !170
  store i64 %add, ptr %steps, align 8, !dbg !170
  %stack_bid30 = load i64, ptr %stack_bid, align 8, !dbg !171
  %call31 = call i64 @List.len(i64 %stack_bid30), !dbg !171
  %sub = sub i64 %call31, 1, !dbg !171
  %top = alloca i64, align 8, !dbg !171
  store i64 %sub, ptr %top, align 8, !dbg !171
    #dbg_declare(ptr %top, !144, !DIExpression(), !172)
  %stack_bid32 = load i64, ptr %stack_bid, align 8, !dbg !173
  %idx = call i64 @List.__index(i64 %stack_bid32, i64 %sub), !dbg !173
  %bid = alloca i64, align 8, !dbg !173
  store i64 %idx, ptr %bid, align 8, !dbg !173
    #dbg_declare(ptr %bid, !145, !DIExpression(), !174)
  %stack_idx33 = load i64, ptr %stack_idx, align 8, !dbg !175
  %idx34 = call i64 @List.__index(i64 %stack_idx33, i64 %sub), !dbg !175
  %idx35 = alloca i64, align 8, !dbg !175
  store i64 %idx34, ptr %idx35, align 8, !dbg !175
    #dbg_declare(ptr %idx35, !146, !DIExpression(), !176)
  %s_off36 = load i64, ptr %s_off, align 8, !dbg !177
  %idx37 = call i64 @List.__index(i64 %s_off36, i64 %idx), !dbg !177
  %so = alloca i64, align 8, !dbg !177
  store i64 %idx37, ptr %so, align 8, !dbg !177
    #dbg_declare(ptr %so, !147, !DIExpression(), !178)
  %s_cnt38 = load i64, ptr %s_cnt, align 8, !dbg !179
  %idx39 = call i64 @List.__index(i64 %s_cnt38, i64 %idx), !dbg !179
  %sc = alloca i64, align 8, !dbg !179
  store i64 %idx39, ptr %sc, align 8, !dbg !179
    #dbg_declare(ptr %sc, !148, !DIExpression(), !180)
  %ge = icmp sge i64 %idx34, %idx39, !dbg !179
  %ge.i64 = zext i1 %ge to i64, !dbg !179
  %cond40 = trunc i64 %ge.i64 to i1, !dbg !179
  br i1 %cond40, label %then41, label %else42, !dbg !179

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !169

then41:                                           ; preds = %merge28
  %post_order44 = load i64, ptr %post_order, align 8, !dbg !179
  %call45 = call i64 @List.push(i64 %post_order44, i64 %idx), !dbg !179
  %stack_bid46 = load i64, ptr %stack_bid, align 8, !dbg !181
  %a.ptr = inttoptr i64 %stack_bid46 to ptr, !dbg !181
  %call47 = call ptr @pop_u64(ptr %a.ptr), !dbg !181
  %r.nat = ptrtoint ptr %call47 to i64, !dbg !181
  store i64 %r.nat, ptr %stack_bid, align 8, !dbg !181
  %stack_idx48 = load i64, ptr %stack_idx, align 8, !dbg !182
  %a.ptr49 = inttoptr i64 %stack_idx48 to ptr, !dbg !182
  %call50 = call ptr @pop_u64(ptr %a.ptr49), !dbg !182
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !182
  store i64 %r.nat51, ptr %stack_idx, align 8, !dbg !182
  br label %merge43, !dbg !182

else42:                                           ; preds = %merge28
  %stack_idx52 = load i64, ptr %stack_idx, align 8, !dbg !183
  %add53 = add i64 %idx34, 1, !dbg !183
  %stack_bid54 = load i64, ptr %stack_bid, align 8, !dbg !183
  %call55 = call i64 @List.len(i64 %stack_bid54), !dbg !183
  %call56 = call i64 @set_u64(i64 %stack_idx52, i64 %sub, i64 %add53, i64 %call55), !dbg !183
  store i64 %call56, ptr %stack_idx, align 8, !dbg !183
  %s_ids57 = load i64, ptr %s_ids, align 8, !dbg !184
  %add58 = add i64 %idx37, %idx34, !dbg !184
  %idx59 = call i64 @List.__index(i64 %s_ids57, i64 %add58), !dbg !184
  %child = alloca i64, align 8, !dbg !184
  store i64 %idx59, ptr %child, align 8, !dbg !184
    #dbg_declare(ptr %child, !149, !DIExpression(), !185)
  %n60 = load i64, ptr %n, align 8, !dbg !184
  %lt = icmp slt i64 %idx59, %n60, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %cond61 = trunc i64 %lt.i64 to i1, !dbg !184
  br i1 %cond61, label %then62, label %else63, !dbg !184

merge43:                                          ; preds = %merge64, %then41
  %ifval80 = phi i64 [ %r.nat51, %then41 ], [ %ifval79, %merge64 ], !dbg !186
  br label %while.cond, !dbg !186

then62:                                           ; preds = %else42
  %visited65 = load i64, ptr %visited, align 8, !dbg !184
  %idx66 = call i64 @List.__index(i64 %visited65, i64 %idx59), !dbg !184
  %not.cmp = icmp eq i64 %idx66, 0, !dbg !184
  %not = zext i1 %not.cmp to i64, !dbg !184
  %cond67 = trunc i64 %not to i1, !dbg !184
  br i1 %cond67, label %then68, label %else69, !dbg !184

else63:                                           ; preds = %else42
  br label %merge64, !dbg !186

merge64:                                          ; preds = %else63, %merge70
  %ifval79 = phi i64 [ %ifval78, %merge70 ], [ 0, %else63 ], !dbg !186
  br label %merge43, !dbg !186

then68:                                           ; preds = %then62
  %visited71 = load i64, ptr %visited, align 8, !dbg !186
  %n72 = load i64, ptr %n, align 8, !dbg !186
  %call73 = call i64 @set_bool(i64 %visited71, i64 %idx59, i64 1, i64 %n72), !dbg !186
  store i64 %call73, ptr %visited, align 8, !dbg !186
  %stack_bid74 = load i64, ptr %stack_bid, align 8, !dbg !186
  %call75 = call i64 @List.push(i64 %stack_bid74, i64 %idx59), !dbg !186
  %stack_idx76 = load i64, ptr %stack_idx, align 8, !dbg !186
  %call77 = call i64 @List.push(i64 %stack_idx76, i64 0), !dbg !186
  br label %merge70, !dbg !186

else69:                                           ; preds = %then62
  br label %merge70, !dbg !186

merge70:                                          ; preds = %else69, %then68
  %ifval78 = phi i64 [ %call77, %then68 ], [ 0, %else69 ], !dbg !186
  br label %merge64, !dbg !186

for.cond84:                                       ; preds = %for.inc86, %while.end
  %i88 = load i64, ptr %i83, align 8, !dbg !168
  %cmp89 = icmp slt i64 %i88, %call82, !dbg !168
  br i1 %cmp89, label %for.body85, label %for.end87, !dbg !168

for.body85:                                       ; preds = %for.cond84
  %post_order90 = load i64, ptr %post_order, align 8, !dbg !187
  %sub91 = sub i64 %call82, 1, !dbg !187
  %i92 = load i64, ptr %i83, align 8, !dbg !187
  %sub93 = sub i64 %sub91, %i92, !dbg !187
  %idx94 = call i64 @List.__index(i64 %post_order90, i64 %sub93), !dbg !187
  %bid95 = alloca i64, align 8, !dbg !187
  store i64 %idx94, ptr %bid95, align 8, !dbg !187
    #dbg_declare(ptr %bid95, !151, !DIExpression(), !188)
  %rpo_order96 = load i64, ptr %rpo_order, align 8, !dbg !187
  %call97 = call i64 @List.push(i64 %rpo_order96, i64 %idx94), !dbg !187
  %rpo_pos98 = load i64, ptr %rpo_pos, align 8, !dbg !189
  %i99 = load i64, ptr %i83, align 8, !dbg !189
  %n100 = load i64, ptr %n, align 8, !dbg !189
  %call101 = call i64 @set_u64(i64 %rpo_pos98, i64 %idx94, i64 %i99, i64 %n100), !dbg !189
  store i64 %call101, ptr %rpo_pos, align 8, !dbg !189
  br label %for.inc86, !dbg !189

for.inc86:                                        ; preds = %for.body85
  %i.cur102 = load i64, ptr %i83, align 8, !dbg !189
  %i.next103 = add i64 %i.cur102, 1, !dbg !189
  store i64 %i.next103, ptr %i83, align 8, !dbg !189
  br label %for.cond84, !dbg !189

for.end87:                                        ; preds = %for.cond84
  ret void, !dbg !189
}

define internal ptr @compute_dominators(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5) !dbg !190 {
entry:
  %n = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %n, align 8, !dbg !189
  %p_off = alloca ptr, align 8, !dbg !189
  store ptr %1, ptr %p_off, align 8, !dbg !189
  %p_cnt = alloca ptr, align 8, !dbg !189
  store ptr %2, ptr %p_cnt, align 8, !dbg !189
  %p_ids = alloca ptr, align 8, !dbg !189
  store ptr %3, ptr %p_ids, align 8, !dbg !189
  %rpo_order = alloca ptr, align 8, !dbg !189
  store ptr %4, ptr %rpo_order, align 8, !dbg !189
  %rpo_pos = alloca ptr, align 8, !dbg !189
  store ptr %5, ptr %rpo_pos, align 8, !dbg !189
  %n1 = load i64, ptr %n, align 8, !dbg !202
  %sentinel = alloca i64, align 8, !dbg !202
  store i64 %n1, ptr %sentinel, align 8, !dbg !202
    #dbg_declare(ptr %sentinel, !192, !DIExpression(), !203)
  %idom = alloca i64, align 8, !dbg !204
  %call = call i64 @List.new(), !dbg !204
  store i64 %call, ptr %idom, align 8, !dbg !204
    #dbg_declare(ptr %idom, !193, !DIExpression(), !205)
  %n2 = load i64, ptr %n, align 8, !dbg !206
  %i = alloca i64, align 8, !dbg !206
  store i64 0, ptr %i, align 8, !dbg !206
  br label %for.cond, !dbg !206

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !206
  %cmp = icmp slt i64 %i3, %n2, !dbg !206
  br i1 %cmp, label %for.body, label %for.end, !dbg !206

for.body:                                         ; preds = %for.cond
  %idom4 = load i64, ptr %idom, align 8, !dbg !206
  %call5 = call i64 @List.push(i64 %idom4, i64 %n1), !dbg !206
  br label %for.inc, !dbg !206

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !206
  %i.next = add i64 %i.cur, 1, !dbg !206
  store i64 %i.next, ptr %i, align 8, !dbg !206
  br label %for.cond, !dbg !206

for.end:                                          ; preds = %for.cond
  %n6 = load i64, ptr %n, align 8, !dbg !206
  %eq = icmp eq i64 %n6, 0, !dbg !206
  %eq.i64 = zext i1 %eq to i64, !dbg !206
  %cond = trunc i64 %eq.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %for.end
  %idom7 = load i64, ptr %idom, align 8, !dbg !207
  %ret.ptr = inttoptr i64 %idom7 to ptr, !dbg !207
  ret ptr %ret.ptr, !dbg !207

else:                                             ; preds = %for.end
  br label %merge, !dbg !207

merge:                                            ; preds = %else
  %idom8 = load i64, ptr %idom, align 8, !dbg !208
  %n9 = load i64, ptr %n, align 8, !dbg !208
  %call10 = call i64 @set_u64(i64 %idom8, i64 0, i64 0, i64 %n9), !dbg !208
  store i64 %call10, ptr %idom, align 8, !dbg !208
  %changed = alloca i64, align 8, !dbg !209
  store i64 1, ptr %changed, align 8, !dbg !209
    #dbg_declare(ptr %changed, !194, !DIExpression(), !210)
  %outer_steps = alloca i64, align 8, !dbg !211
  store i64 0, ptr %outer_steps, align 8, !dbg !211
    #dbg_declare(ptr %outer_steps, !195, !DIExpression(), !212)
  br label %while.cond, !dbg !213

while.cond:                                       ; preds = %for.end24, %then85, %then64, %then32, %merge
  %changed11 = load i64, ptr %changed, align 8, !dbg !213
  %cond12 = trunc i64 %changed11 to i1, !dbg !213
  br i1 %cond12, label %while.body, label %while.end, !dbg !213

while.body:                                       ; preds = %while.cond
  %outer_steps13 = load i64, ptr %outer_steps, align 8, !dbg !213
  %gt = icmp sgt i64 %outer_steps13, 1000, !dbg !213
  %gt.i64 = zext i1 %gt to i64, !dbg !213
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !213
  br i1 %cond14, label %then15, label %else16, !dbg !213

while.end:                                        ; preds = %then53, %then15, %while.cond
  %idom123 = load i64, ptr %idom, align 8, !dbg !214
  %ret.ptr124 = inttoptr i64 %idom123 to ptr, !dbg !214
  ret ptr %ret.ptr124, !dbg !214

then15:                                           ; preds = %while.body
  br label %while.end, !dbg !215

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !215

merge17:                                          ; preds = %else16, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else16 ], !dbg !215
  %outer_steps18 = load i64, ptr %outer_steps, align 8, !dbg !216
  %add = add i64 %outer_steps18, 1, !dbg !216
  store i64 %add, ptr %outer_steps, align 8, !dbg !216
  store i64 0, ptr %changed, align 8, !dbg !217
  %rpo_order19 = load i64, ptr %rpo_order, align 8, !dbg !218
  %call20 = call i64 @List.len(i64 %rpo_order19), !dbg !218
  %ri = alloca i64, align 8, !dbg !218
  store i64 0, ptr %ri, align 8, !dbg !218
  br label %for.cond21, !dbg !218

post.break:                                       ; No predecessors!
  br label %merge17, !dbg !215

for.cond21:                                       ; preds = %for.inc23, %merge17
  %i25 = load i64, ptr %ri, align 8, !dbg !218
  %cmp26 = icmp slt i64 %i25, %call20, !dbg !218
  br i1 %cmp26, label %for.body22, label %for.end24, !dbg !218

for.body22:                                       ; preds = %for.cond21
  %rpo_order27 = load i64, ptr %rpo_order, align 8, !dbg !219
  %ri28 = load i64, ptr %ri, align 8, !dbg !219
  %idx = call i64 @List.__index(i64 %rpo_order27, i64 %ri28), !dbg !219
  %bid = alloca i64, align 8, !dbg !219
  store i64 %idx, ptr %bid, align 8, !dbg !219
    #dbg_declare(ptr %bid, !196, !DIExpression(), !220)
  %eq29 = icmp eq i64 %idx, 0, !dbg !219
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !219
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !219
  br i1 %cond31, label %then32, label %else33, !dbg !219

for.inc23:                                        ; preds = %merge115
  %i.cur121 = load i64, ptr %ri, align 8, !dbg !221
  %i.next122 = add i64 %i.cur121, 1, !dbg !221
  store i64 %i.next122, ptr %ri, align 8, !dbg !221
  br label %for.cond21, !dbg !221

for.end24:                                        ; preds = %for.cond21
  br label %while.cond, !dbg !221

then32:                                           ; preds = %for.body22
  br label %while.cond, !dbg !222

else33:                                           ; preds = %for.body22
  br label %merge34, !dbg !222

merge34:                                          ; preds = %else33, %post.cont
  %ifval35 = phi i64 [ 0, %post.cont ], [ 0, %else33 ], !dbg !222
  %new_idom = alloca i64, align 8, !dbg !223
  store i64 %n1, ptr %new_idom, align 8, !dbg !223
    #dbg_declare(ptr %new_idom, !197, !DIExpression(), !224)
  %p_off36 = load i64, ptr %p_off, align 8, !dbg !225
  %idx37 = call i64 @List.__index(i64 %p_off36, i64 %idx), !dbg !225
  %po = alloca i64, align 8, !dbg !225
  store i64 %idx37, ptr %po, align 8, !dbg !225
    #dbg_declare(ptr %po, !198, !DIExpression(), !226)
  %p_cnt38 = load i64, ptr %p_cnt, align 8, !dbg !227
  %idx39 = call i64 @List.__index(i64 %p_cnt38, i64 %idx), !dbg !227
  %pc = alloca i64, align 8, !dbg !227
  store i64 %idx39, ptr %pc, align 8, !dbg !227
    #dbg_declare(ptr %pc, !199, !DIExpression(), !228)
  %j = alloca i64, align 8, !dbg !229
  store i64 0, ptr %j, align 8, !dbg !229
  br label %for.cond40, !dbg !229

post.cont:                                        ; No predecessors!
  br label %merge34, !dbg !222

for.cond40:                                       ; preds = %for.inc42, %merge34
  %i44 = load i64, ptr %j, align 8, !dbg !229
  %cmp45 = icmp slt i64 %i44, %idx39, !dbg !229
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !229

for.body41:                                       ; preds = %for.cond40
  %p_ids46 = load i64, ptr %p_ids, align 8, !dbg !230
  %j47 = load i64, ptr %j, align 8, !dbg !230
  %add48 = add i64 %idx37, %j47, !dbg !230
  %idx49 = call i64 @List.__index(i64 %p_ids46, i64 %add48), !dbg !230
  %pred = alloca i64, align 8, !dbg !230
  store i64 %idx49, ptr %pred, align 8, !dbg !230
    #dbg_declare(ptr %pred, !200, !DIExpression(), !231)
  %idom50 = load i64, ptr %idom, align 8, !dbg !230
  %idx51 = call i64 @List.__index(i64 %idom50, i64 %idx49), !dbg !230
  %ne = icmp ne i64 %idx51, %n1, !dbg !230
  %ne.i64 = zext i1 %ne to i64, !dbg !230
  %cond52 = trunc i64 %ne.i64 to i1, !dbg !230
  br i1 %cond52, label %then53, label %else54, !dbg !230

for.inc42:                                        ; preds = %merge55
  %i.cur58 = load i64, ptr %j, align 8, !dbg !232
  %i.next59 = add i64 %i.cur58, 1, !dbg !232
  store i64 %i.next59, ptr %j, align 8, !dbg !232
  br label %for.cond40, !dbg !232

for.end43:                                        ; preds = %for.cond40
  %new_idom60 = load i64, ptr %new_idom, align 8, !dbg !232
  %eq61 = icmp eq i64 %new_idom60, %n1, !dbg !232
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !232
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !232
  br i1 %cond63, label %then64, label %else65, !dbg !232

then53:                                           ; preds = %for.body41
  store i64 %idx49, ptr %new_idom, align 8, !dbg !233
  br label %while.end, !dbg !232

else54:                                           ; preds = %for.body41
  br label %merge55, !dbg !232

merge55:                                          ; preds = %else54, %post.break56
  %ifval57 = phi i64 [ 0, %post.break56 ], [ 0, %else54 ], !dbg !232
  br label %for.inc42, !dbg !232

post.break56:                                     ; No predecessors!
  br label %merge55, !dbg !232

then64:                                           ; preds = %for.end43
  br label %while.cond, !dbg !234

else65:                                           ; preds = %for.end43
  br label %merge66, !dbg !234

merge66:                                          ; preds = %else65, %post.cont67
  %ifval68 = phi i64 [ 0, %post.cont67 ], [ 0, %else65 ], !dbg !234
  %j69 = alloca i64, align 8, !dbg !235
  store i64 0, ptr %j69, align 8, !dbg !235
  br label %for.cond70, !dbg !235

post.cont67:                                      ; No predecessors!
  br label %merge66, !dbg !234

for.cond70:                                       ; preds = %for.inc72, %merge66
  %i74 = load i64, ptr %j69, align 8, !dbg !235
  %cmp75 = icmp slt i64 %i74, %idx39, !dbg !235
  br i1 %cmp75, label %for.body71, label %for.end73, !dbg !235

for.body71:                                       ; preds = %for.cond70
  %p_ids76 = load i64, ptr %p_ids, align 8, !dbg !236
  %j77 = load i64, ptr %j69, align 8, !dbg !236
  %add78 = add i64 %idx37, %j77, !dbg !236
  %idx79 = call i64 @List.__index(i64 %p_ids76, i64 %add78), !dbg !236
  %pred80 = alloca i64, align 8, !dbg !236
  store i64 %idx79, ptr %pred80, align 8, !dbg !236
    #dbg_declare(ptr %pred80, !201, !DIExpression(), !237)
  %new_idom81 = load i64, ptr %new_idom, align 8, !dbg !236
  %eq82 = icmp eq i64 %idx79, %new_idom81, !dbg !236
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !236
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !236
  br i1 %cond84, label %then85, label %else86, !dbg !236

for.inc72:                                        ; preds = %merge97
  %i.cur105 = load i64, ptr %j69, align 8, !dbg !238
  %i.next106 = add i64 %i.cur105, 1, !dbg !238
  store i64 %i.next106, ptr %j69, align 8, !dbg !238
  br label %for.cond70, !dbg !238

for.end73:                                        ; preds = %for.cond70
  %new_idom107 = load i64, ptr %new_idom, align 8, !dbg !238
  %idom108 = load i64, ptr %idom, align 8, !dbg !238
  %idx109 = call i64 @List.__index(i64 %idom108, i64 %idx), !dbg !238
  %ne110 = icmp ne i64 %new_idom107, %idx109, !dbg !238
  %ne.i64111 = zext i1 %ne110 to i64, !dbg !238
  %cond112 = trunc i64 %ne.i64111 to i1, !dbg !238
  br i1 %cond112, label %then113, label %else114, !dbg !238

then85:                                           ; preds = %for.body71
  br label %while.cond, !dbg !239

else86:                                           ; preds = %for.body71
  br label %merge87, !dbg !239

merge87:                                          ; preds = %else86, %post.cont88
  %ifval89 = phi i64 [ 0, %post.cont88 ], [ 0, %else86 ], !dbg !239
  %idom90 = load i64, ptr %idom, align 8, !dbg !239
  %idx91 = call i64 @List.__index(i64 %idom90, i64 %idx79), !dbg !239
  %ne92 = icmp ne i64 %idx91, %n1, !dbg !239
  %ne.i6493 = zext i1 %ne92 to i64, !dbg !239
  %cond94 = trunc i64 %ne.i6493 to i1, !dbg !239
  br i1 %cond94, label %then95, label %else96, !dbg !239

post.cont88:                                      ; No predecessors!
  br label %merge87, !dbg !239

then95:                                           ; preds = %merge87
  %new_idom98 = load i64, ptr %new_idom, align 8, !dbg !238
  %idom99 = load i64, ptr %idom, align 8, !dbg !238
  %rpo_pos100 = load i64, ptr %rpo_pos, align 8, !dbg !238
  %n101 = load i64, ptr %n, align 8, !dbg !238
  %a.ptr = inttoptr i64 %idom99 to ptr, !dbg !238
  %a.ptr102 = inttoptr i64 %rpo_pos100 to ptr, !dbg !238
  %call103 = call i64 @intersect(i64 %new_idom98, i64 %idx79, ptr %a.ptr, ptr %a.ptr102, i64 %n101), !dbg !238
  store i64 %call103, ptr %new_idom, align 8, !dbg !238
  br label %merge97, !dbg !238

else96:                                           ; preds = %merge87
  br label %merge97, !dbg !238

merge97:                                          ; preds = %else96, %then95
  %ifval104 = phi i64 [ %call103, %then95 ], [ 0, %else96 ], !dbg !238
  br label %for.inc72, !dbg !238

then113:                                          ; preds = %for.end73
  %idom116 = load i64, ptr %idom, align 8, !dbg !240
  %new_idom117 = load i64, ptr %new_idom, align 8, !dbg !240
  %n118 = load i64, ptr %n, align 8, !dbg !240
  %call119 = call i64 @set_u64(i64 %idom116, i64 %idx, i64 %new_idom117, i64 %n118), !dbg !240
  store i64 %call119, ptr %idom, align 8, !dbg !240
  store i64 1, ptr %changed, align 8, !dbg !221
  br label %merge115, !dbg !221

else114:                                          ; preds = %for.end73
  br label %merge115, !dbg !221

merge115:                                         ; preds = %else114, %then113
  %ifval120 = phi i64 [ 1, %then113 ], [ 0, %else114 ], !dbg !221
  br label %for.inc23, !dbg !221
}

define internal void @detect_loops(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, ptr %8, ptr %9, ptr %10, ptr %11) !dbg !241 {
entry:
  %n = alloca i64, align 8, !dbg !248
  store i64 %0, ptr %n, align 8, !dbg !248
  %s_off = alloca ptr, align 8, !dbg !248
  store ptr %1, ptr %s_off, align 8, !dbg !248
  %s_cnt = alloca ptr, align 8, !dbg !248
  store ptr %2, ptr %s_cnt, align 8, !dbg !248
  %s_ids = alloca ptr, align 8, !dbg !248
  store ptr %3, ptr %s_ids, align 8, !dbg !248
  %idom = alloca ptr, align 8, !dbg !248
  store ptr %4, ptr %idom, align 8, !dbg !248
  %p_off = alloca ptr, align 8, !dbg !248
  store ptr %5, ptr %p_off, align 8, !dbg !248
  %p_cnt = alloca ptr, align 8, !dbg !248
  store ptr %6, ptr %p_cnt, align 8, !dbg !248
  %p_ids = alloca ptr, align 8, !dbg !248
  store ptr %7, ptr %p_ids, align 8, !dbg !248
  %out_headers = alloca ptr, align 8, !dbg !248
  store ptr %8, ptr %out_headers, align 8, !dbg !248
  %out_offsets = alloca ptr, align 8, !dbg !248
  store ptr %9, ptr %out_offsets, align 8, !dbg !248
  %out_sizes = alloca ptr, align 8, !dbg !248
  store ptr %10, ptr %out_sizes, align 8, !dbg !248
  %out_body = alloca ptr, align 8, !dbg !248
  store ptr %11, ptr %out_body, align 8, !dbg !248
  %n1 = load i64, ptr %n, align 8, !dbg !254
  %bid = alloca i64, align 8, !dbg !254
  store i64 0, ptr %bid, align 8, !dbg !254
  br label %for.cond, !dbg !254

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !254
  %cmp = icmp slt i64 %i, %n1, !dbg !254
  br i1 %cmp, label %for.body, label %for.end, !dbg !254

for.body:                                         ; preds = %for.cond
  %s_off2 = load i64, ptr %s_off, align 8, !dbg !255
  %bid3 = load i64, ptr %bid, align 8, !dbg !255
  %idx = call i64 @List.__index(i64 %s_off2, i64 %bid3), !dbg !255
  %so = alloca i64, align 8, !dbg !255
  store i64 %idx, ptr %so, align 8, !dbg !255
    #dbg_declare(ptr %so, !243, !DIExpression(), !256)
  %s_cnt4 = load i64, ptr %s_cnt, align 8, !dbg !257
  %bid5 = load i64, ptr %bid, align 8, !dbg !257
  %idx6 = call i64 @List.__index(i64 %s_cnt4, i64 %bid5), !dbg !257
  %sc = alloca i64, align 8, !dbg !257
  store i64 %idx6, ptr %sc, align 8, !dbg !257
    #dbg_declare(ptr %sc, !244, !DIExpression(), !258)
  %j = alloca i64, align 8, !dbg !259
  store i64 0, ptr %j, align 8, !dbg !259
  br label %for.cond7, !dbg !259

for.inc:                                          ; preds = %for.end10
  %i.cur44 = load i64, ptr %bid, align 8, !dbg !260
  %i.next45 = add i64 %i.cur44, 1, !dbg !260
  store i64 %i.next45, ptr %bid, align 8, !dbg !260
  br label %for.cond, !dbg !260

for.end:                                          ; preds = %for.cond
  ret void, !dbg !260

for.cond7:                                        ; preds = %for.inc9, %for.body
  %i11 = load i64, ptr %j, align 8, !dbg !259
  %cmp12 = icmp slt i64 %i11, %idx6, !dbg !259
  br i1 %cmp12, label %for.body8, label %for.end10, !dbg !259

for.body8:                                        ; preds = %for.cond7
  %s_ids13 = load i64, ptr %s_ids, align 8, !dbg !261
  %j14 = load i64, ptr %j, align 8, !dbg !261
  %add = add i64 %idx, %j14, !dbg !261
  %idx15 = call i64 @List.__index(i64 %s_ids13, i64 %add), !dbg !261
  %target = alloca i64, align 8, !dbg !261
  store i64 %idx15, ptr %target, align 8, !dbg !261
    #dbg_declare(ptr %target, !245, !DIExpression(), !262)
  %n16 = load i64, ptr %n, align 8, !dbg !261
  %lt = icmp slt i64 %idx15, %n16, !dbg !261
  %lt.i64 = zext i1 %lt to i64, !dbg !261
  %cond = trunc i64 %lt.i64 to i1, !dbg !261
  br i1 %cond, label %then, label %else, !dbg !261

for.inc9:                                         ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !260
  %i.next = add i64 %i.cur, 1, !dbg !260
  store i64 %i.next, ptr %j, align 8, !dbg !260
  br label %for.cond7, !dbg !260

for.end10:                                        ; preds = %for.cond7
  br label %for.inc, !dbg !260

then:                                             ; preds = %for.body8
  %idom17 = load i64, ptr %idom, align 8, !dbg !261
  %bid18 = load i64, ptr %bid, align 8, !dbg !261
  %n19 = load i64, ptr %n, align 8, !dbg !261
  %a.ptr = inttoptr i64 %idom17 to ptr, !dbg !261
  %call = call i1 @dom_query(ptr %a.ptr, i64 %idx15, i64 %bid18, i64 %n19), !dbg !261
  %p.nat = zext i1 %call to i64, !dbg !261
  %cond20 = trunc i64 %p.nat to i1, !dbg !261
  br i1 %cond20, label %then21, label %else22, !dbg !261

else:                                             ; preds = %for.body8
  br label %merge, !dbg !260

merge:                                            ; preds = %else, %merge23
  %ifval43 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !260
  br label %for.inc9, !dbg !260

then21:                                           ; preds = %then
  %out_headers24 = load i64, ptr %out_headers, align 8, !dbg !261
  %call25 = call i64 @List.push(i64 %out_headers24, i64 %idx15), !dbg !261
  %out_body26 = load i64, ptr %out_body, align 8, !dbg !263
  %call27 = call i64 @List.len(i64 %out_body26), !dbg !263
  %body_offset = alloca i64, align 8, !dbg !263
  store i64 %call27, ptr %body_offset, align 8, !dbg !263
    #dbg_declare(ptr %body_offset, !246, !DIExpression(), !264)
  %out_offsets28 = load i64, ptr %out_offsets, align 8, !dbg !263
  %call29 = call i64 @List.push(i64 %out_offsets28, i64 %call27), !dbg !263
  %bid30 = load i64, ptr %bid, align 8, !dbg !260
  %n31 = load i64, ptr %n, align 8, !dbg !260
  %p_off32 = load i64, ptr %p_off, align 8, !dbg !260
  %p_cnt33 = load i64, ptr %p_cnt, align 8, !dbg !260
  %p_ids34 = load i64, ptr %p_ids, align 8, !dbg !260
  %out_body35 = load i64, ptr %out_body, align 8, !dbg !260
  %a.ptr36 = inttoptr i64 %p_off32 to ptr, !dbg !260
  %a.ptr37 = inttoptr i64 %p_cnt33 to ptr, !dbg !260
  %a.ptr38 = inttoptr i64 %p_ids34 to ptr, !dbg !260
  %a.ptr39 = inttoptr i64 %out_body35 to ptr, !dbg !260
  %call40 = call i64 @collect_loop_body(i64 %idx15, i64 %bid30, i64 %n31, ptr %a.ptr36, ptr %a.ptr37, ptr %a.ptr38, ptr %a.ptr39), !dbg !260
  %body_size = alloca i64, align 8, !dbg !260
  store i64 %call40, ptr %body_size, align 8, !dbg !260
    #dbg_declare(ptr %body_size, !247, !DIExpression(), !265)
  %out_sizes41 = load i64, ptr %out_sizes, align 8, !dbg !260
  %call42 = call i64 @List.push(i64 %out_sizes41, i64 %call40), !dbg !260
  br label %merge23, !dbg !260

else22:                                           ; preds = %then
  br label %merge23, !dbg !260

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call42, %then21 ], [ 0, %else22 ], !dbg !260
  br label %merge, !dbg !260
}

declare noalias ptr @malloc(i32)

declare i64 @MirTerminator.__field_get_kind(i64)

declare i64 @MirTermKind.Goto()

declare i64 @GotoMirTermKind.__field_get_target(i64)

declare i64 @MirTermKind.Branch()

declare i64 @BranchMirTermKind.__field_get_then_block(i64)

declare i64 @BranchMirTermKind.__field_get_else_block(i64)

declare i64 @MirTermKind.Switch()

declare i64 @SwitchMirTermKind.__field_get_otherwise(i64)

declare i64 @SwitchMirTermKind.__field_get_targets(i64)

declare i64 @MirTermKind.Return()

declare i64 @MirTermKind.Unreachable()

declare i64 @set_bool(i64, i64, i64, i64)

define internal ptr @pop_u64(ptr %0) !dbg !266 {
entry:
  %list = alloca i64, align 8, !dbg !270
  store ptr %0, ptr %list, align 8, !dbg !270
  %result = alloca i64, align 8, !dbg !272
  %call = call i64 @List.new(), !dbg !272
  store i64 %call, ptr %result, align 8, !dbg !272
    #dbg_declare(ptr %result, !268, !DIExpression(), !273)
  %list1 = load i64, ptr %list, align 8, !dbg !274
  %call2 = call i64 @List.len(i64 %list1), !dbg !274
  %len = alloca i64, align 8, !dbg !274
  store i64 %call2, ptr %len, align 8, !dbg !274
    #dbg_declare(ptr %len, !269, !DIExpression(), !275)
  %eq = icmp eq i64 %call2, 0, !dbg !274
  %eq.i64 = zext i1 %eq to i64, !dbg !274
  %cond = trunc i64 %eq.i64 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !276
  %ret.ptr = inttoptr i64 %result3 to ptr, !dbg !276
  ret ptr %ret.ptr, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else
  %sub = sub i64 %call2, 1, !dbg !277
  %i = alloca i64, align 8, !dbg !277
  store i64 0, ptr %i, align 8, !dbg !277
  br label %for.cond, !dbg !277

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !277
  %cmp = icmp slt i64 %i4, %sub, !dbg !277
  br i1 %cmp, label %for.body, label %for.end, !dbg !277

for.body:                                         ; preds = %for.cond
  %result5 = load i64, ptr %result, align 8, !dbg !277
  %list6 = load i64, ptr %list, align 8, !dbg !277
  %i7 = load i64, ptr %i, align 8, !dbg !277
  %idx = call i64 @List.__index(i64 %list6, i64 %i7), !dbg !277
  %call8 = call i64 @List.push(i64 %result5, i64 %idx), !dbg !277
  br label %for.inc, !dbg !277

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !277
  %i.next = add i64 %i.cur, 1, !dbg !277
  store i64 %i.next, ptr %i, align 8, !dbg !277
  br label %for.cond, !dbg !277

for.end:                                          ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !278
  %ret.ptr10 = inttoptr i64 %result9 to ptr, !dbg !278
  ret ptr %ret.ptr10, !dbg !278
}

declare i64 @set_u64(i64, i64, i64, i64)

define internal i64 @intersect(i64 %0, i64 %1, ptr %2, ptr %3, i64 %4) !dbg !249 {
entry:
  %a = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %a, align 8, !dbg !214
  %b = alloca i64, align 8, !dbg !214
  store i64 %1, ptr %b, align 8, !dbg !214
  %idom = alloca ptr, align 8, !dbg !214
  store ptr %2, ptr %idom, align 8, !dbg !214
  %rpo_pos = alloca ptr, align 8, !dbg !214
  store ptr %3, ptr %rpo_pos, align 8, !dbg !214
  %n = alloca i64, align 8, !dbg !214
  store i64 %4, ptr %n, align 8, !dbg !214
  %fa = alloca i64, align 8, !dbg !279
  %a1 = load i64, ptr %a, align 8, !dbg !279
  store i64 %a1, ptr %fa, align 8, !dbg !279
    #dbg_declare(ptr %fa, !251, !DIExpression(), !280)
  %fb = alloca i64, align 8, !dbg !281
  %b2 = load i64, ptr %b, align 8, !dbg !281
  store i64 %b2, ptr %fb, align 8, !dbg !281
    #dbg_declare(ptr %fb, !252, !DIExpression(), !282)
  %steps = alloca i64, align 8, !dbg !283
  store i64 0, ptr %steps, align 8, !dbg !283
    #dbg_declare(ptr %steps, !253, !DIExpression(), !284)
  br label %while.cond, !dbg !285

while.cond:                                       ; preds = %while.end31, %entry
  %fa3 = load i64, ptr %fa, align 8, !dbg !285
  %fb4 = load i64, ptr %fb, align 8, !dbg !285
  %ne = icmp ne i64 %fa3, %fb4, !dbg !285
  %ne.i64 = zext i1 %ne to i64, !dbg !285
  %cond = trunc i64 %ne.i64 to i1, !dbg !285
  br i1 %cond, label %while.body, label %while.end, !dbg !285

while.body:                                       ; preds = %while.cond
  %steps5 = load i64, ptr %steps, align 8, !dbg !285
  %gt = icmp sgt i64 %steps5, 100000, !dbg !285
  %gt.i64 = zext i1 %gt to i64, !dbg !285
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !285
  br i1 %cond6, label %then, label %else, !dbg !285

while.end:                                        ; preds = %then, %while.cond
  %fa53 = load i64, ptr %fa, align 8, !dbg !248
  ret i64 %fa53, !dbg !248

then:                                             ; preds = %while.body
  br label %while.end, !dbg !286

else:                                             ; preds = %while.body
  br label %merge, !dbg !286

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !286
  %steps7 = load i64, ptr %steps, align 8, !dbg !287
  %add = add i64 %steps7, 1, !dbg !287
  store i64 %add, ptr %steps, align 8, !dbg !287
  br label %while.cond8, !dbg !288

post.break:                                       ; No predecessors!
  br label %merge, !dbg !286

while.cond8:                                      ; preds = %merge27, %merge
  %rpo_pos11 = load i64, ptr %rpo_pos, align 8, !dbg !288
  %fa12 = load i64, ptr %fa, align 8, !dbg !288
  %idx = call i64 @List.__index(i64 %rpo_pos11, i64 %fa12), !dbg !288
  %rpo_pos13 = load i64, ptr %rpo_pos, align 8, !dbg !288
  %fb14 = load i64, ptr %fb, align 8, !dbg !288
  %idx15 = call i64 @List.__index(i64 %rpo_pos13, i64 %fb14), !dbg !288
  %gt16 = icmp sgt i64 %idx, %idx15, !dbg !288
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !288
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !288
  br i1 %cond18, label %while.body9, label %while.end10, !dbg !288

while.body9:                                      ; preds = %while.cond8
  %idom19 = load i64, ptr %idom, align 8, !dbg !289
  %fa20 = load i64, ptr %fa, align 8, !dbg !289
  %idx21 = call i64 @List.__index(i64 %idom19, i64 %fa20), !dbg !289
  store i64 %idx21, ptr %fa, align 8, !dbg !289
  %fa22 = load i64, ptr %fa, align 8, !dbg !289
  %n23 = load i64, ptr %n, align 8, !dbg !289
  %ge = icmp sge i64 %fa22, %n23, !dbg !289
  %ge.i64 = zext i1 %ge to i64, !dbg !289
  %cond24 = trunc i64 %ge.i64 to i1, !dbg !289
  br i1 %cond24, label %then25, label %else26, !dbg !289

while.end10:                                      ; preds = %while.cond8
  br label %while.cond29, !dbg !290

then25:                                           ; preds = %while.body9
  %fb28 = load i64, ptr %fb, align 8, !dbg !291
  ret i64 %fb28, !dbg !291

else26:                                           ; preds = %while.body9
  br label %merge27, !dbg !291

merge27:                                          ; preds = %else26
  br label %while.cond8, !dbg !291

while.cond29:                                     ; preds = %merge51, %while.end10
  %rpo_pos32 = load i64, ptr %rpo_pos, align 8, !dbg !290
  %fb33 = load i64, ptr %fb, align 8, !dbg !290
  %idx34 = call i64 @List.__index(i64 %rpo_pos32, i64 %fb33), !dbg !290
  %rpo_pos35 = load i64, ptr %rpo_pos, align 8, !dbg !290
  %fa36 = load i64, ptr %fa, align 8, !dbg !290
  %idx37 = call i64 @List.__index(i64 %rpo_pos35, i64 %fa36), !dbg !290
  %gt38 = icmp sgt i64 %idx34, %idx37, !dbg !290
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !290
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !290
  br i1 %cond40, label %while.body30, label %while.end31, !dbg !290

while.body30:                                     ; preds = %while.cond29
  %idom41 = load i64, ptr %idom, align 8, !dbg !292
  %fb42 = load i64, ptr %fb, align 8, !dbg !292
  %idx43 = call i64 @List.__index(i64 %idom41, i64 %fb42), !dbg !292
  store i64 %idx43, ptr %fb, align 8, !dbg !292
  %fb44 = load i64, ptr %fb, align 8, !dbg !292
  %n45 = load i64, ptr %n, align 8, !dbg !292
  %ge46 = icmp sge i64 %fb44, %n45, !dbg !292
  %ge.i6447 = zext i1 %ge46 to i64, !dbg !292
  %cond48 = trunc i64 %ge.i6447 to i1, !dbg !292
  br i1 %cond48, label %then49, label %else50, !dbg !292

while.end31:                                      ; preds = %while.cond29
  br label %while.cond, !dbg !293

then49:                                           ; preds = %while.body30
  %fa52 = load i64, ptr %fa, align 8, !dbg !293
  ret i64 %fa52, !dbg !293

else50:                                           ; preds = %while.body30
  br label %merge51, !dbg !293

merge51:                                          ; preds = %else50
  br label %while.cond29, !dbg !293
}

define internal i1 @dom_query(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !294 {
entry:
  %idom = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %idom, align 8, !dbg !298
  %a = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %a, align 8, !dbg !298
  %b = alloca i64, align 8, !dbg !298
  store i64 %2, ptr %b, align 8, !dbg !298
  %n = alloca i64, align 8, !dbg !298
  store i64 %3, ptr %n, align 8, !dbg !298
  %a1 = load i64, ptr %a, align 8, !dbg !298
  %b2 = load i64, ptr %b, align 8, !dbg !298
  %eq = icmp eq i64 %a1, %b2, !dbg !298
  %eq.i64 = zext i1 %eq to i64, !dbg !298
  %cond = trunc i64 %eq.i64 to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  ret i1 true, !dbg !310

else:                                             ; preds = %entry
  br label %merge, !dbg !310

merge:                                            ; preds = %else
  %cur = alloca i64, align 8, !dbg !311
  %b3 = load i64, ptr %b, align 8, !dbg !311
  store i64 %b3, ptr %cur, align 8, !dbg !311
    #dbg_declare(ptr %cur, !296, !DIExpression(), !312)
  %steps = alloca i64, align 8, !dbg !313
  store i64 0, ptr %steps, align 8, !dbg !313
    #dbg_declare(ptr %steps, !297, !DIExpression(), !314)
  br label %while.cond, !dbg !315

while.cond:                                       ; preds = %merge30, %merge
  %cur4 = load i64, ptr %cur, align 8, !dbg !315
  %idom5 = load i64, ptr %idom, align 8, !dbg !315
  %cur6 = load i64, ptr %cur, align 8, !dbg !315
  %idx = call i64 @List.__index(i64 %idom5, i64 %cur6), !dbg !315
  %ne = icmp ne i64 %cur4, %idx, !dbg !315
  %ne.i64 = zext i1 %ne to i64, !dbg !315
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !315
  br i1 %cond7, label %while.body, label %while.end, !dbg !315

while.body:                                       ; preds = %while.cond
  %steps8 = load i64, ptr %steps, align 8, !dbg !315
  %gt = icmp sgt i64 %steps8, 100000, !dbg !315
  %gt.i64 = zext i1 %gt to i64, !dbg !315
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !315
  br i1 %cond9, label %then10, label %else11, !dbg !315

while.end:                                        ; preds = %then10, %while.cond
  ret i1 false, !dbg !316

then10:                                           ; preds = %while.body
  br label %while.end, !dbg !317

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !317

merge12:                                          ; preds = %else11, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else11 ], !dbg !317
  %steps13 = load i64, ptr %steps, align 8, !dbg !318
  %add = add i64 %steps13, 1, !dbg !318
  store i64 %add, ptr %steps, align 8, !dbg !318
  %idom14 = load i64, ptr %idom, align 8, !dbg !319
  %cur15 = load i64, ptr %cur, align 8, !dbg !319
  %idx16 = call i64 @List.__index(i64 %idom14, i64 %cur15), !dbg !319
  store i64 %idx16, ptr %cur, align 8, !dbg !319
  %cur17 = load i64, ptr %cur, align 8, !dbg !319
  %n18 = load i64, ptr %n, align 8, !dbg !319
  %ge = icmp sge i64 %cur17, %n18, !dbg !319
  %ge.i64 = zext i1 %ge to i64, !dbg !319
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !319
  br i1 %cond19, label %then20, label %else21, !dbg !319

post.break:                                       ; No predecessors!
  br label %merge12, !dbg !317

then20:                                           ; preds = %merge12
  ret i1 false, !dbg !320

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !320

merge22:                                          ; preds = %else21
  %cur23 = load i64, ptr %cur, align 8, !dbg !320
  %a24 = load i64, ptr %a, align 8, !dbg !320
  %eq25 = icmp eq i64 %cur23, %a24, !dbg !320
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !320
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !320
  br i1 %cond27, label %then28, label %else29, !dbg !320

then28:                                           ; preds = %merge22
  ret i1 true, !dbg !321

else29:                                           ; preds = %merge22
  br label %merge30, !dbg !321

merge30:                                          ; preds = %else29
  br label %while.cond, !dbg !321
}

define internal i64 @collect_loop_body(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6) !dbg !299 {
entry:
  %header = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %header, align 8, !dbg !260
  %tail = alloca i64, align 8, !dbg !260
  store i64 %1, ptr %tail, align 8, !dbg !260
  %n = alloca i64, align 8, !dbg !260
  store i64 %2, ptr %n, align 8, !dbg !260
  %p_off = alloca ptr, align 8, !dbg !260
  store ptr %3, ptr %p_off, align 8, !dbg !260
  %p_cnt = alloca ptr, align 8, !dbg !260
  store ptr %4, ptr %p_cnt, align 8, !dbg !260
  %p_ids = alloca ptr, align 8, !dbg !260
  store ptr %5, ptr %p_ids, align 8, !dbg !260
  %out = alloca ptr, align 8, !dbg !260
  store ptr %6, ptr %out, align 8, !dbg !260
  %in_loop = alloca i64, align 8, !dbg !322
  %call = call i64 @List.new(), !dbg !322
  store i64 %call, ptr %in_loop, align 8, !dbg !322
    #dbg_declare(ptr %in_loop, !301, !DIExpression(), !323)
  %n1 = load i64, ptr %n, align 8, !dbg !324
  %i = alloca i64, align 8, !dbg !324
  store i64 0, ptr %i, align 8, !dbg !324
  br label %for.cond, !dbg !324

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !324
  %cmp = icmp slt i64 %i2, %n1, !dbg !324
  br i1 %cmp, label %for.body, label %for.end, !dbg !324

for.body:                                         ; preds = %for.cond
  %in_loop3 = load i64, ptr %in_loop, align 8, !dbg !324
  %call4 = call i64 @List.push(i64 %in_loop3, i64 0), !dbg !324
  br label %for.inc, !dbg !324

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !324
  %i.next = add i64 %i.cur, 1, !dbg !324
  store i64 %i.next, ptr %i, align 8, !dbg !324
  br label %for.cond, !dbg !324

for.end:                                          ; preds = %for.cond
  %in_loop5 = load i64, ptr %in_loop, align 8, !dbg !325
  %header6 = load i64, ptr %header, align 8, !dbg !325
  %n7 = load i64, ptr %n, align 8, !dbg !325
  %call8 = call i64 @set_bool(i64 %in_loop5, i64 %header6, i64 1, i64 %n7), !dbg !325
  store i64 %call8, ptr %in_loop, align 8, !dbg !325
  %out9 = load i64, ptr %out, align 8, !dbg !325
  %header10 = load i64, ptr %header, align 8, !dbg !325
  %call11 = call i64 @List.push(i64 %out9, i64 %header10), !dbg !325
  %count = alloca i64, align 8, !dbg !326
  store i64 1, ptr %count, align 8, !dbg !326
    #dbg_declare(ptr %count, !302, !DIExpression(), !327)
  %header12 = load i64, ptr %header, align 8, !dbg !326
  %tail13 = load i64, ptr %tail, align 8, !dbg !326
  %eq = icmp eq i64 %header12, %tail13, !dbg !326
  %eq.i64 = zext i1 %eq to i64, !dbg !326
  %cond = trunc i64 %eq.i64 to i1, !dbg !326
  br i1 %cond, label %then, label %else, !dbg !326

then:                                             ; preds = %for.end
  %count14 = load i64, ptr %count, align 8, !dbg !328
  ret i64 %count14, !dbg !328

else:                                             ; preds = %for.end
  br label %merge, !dbg !328

merge:                                            ; preds = %else
  %in_loop15 = load i64, ptr %in_loop, align 8, !dbg !329
  %tail16 = load i64, ptr %tail, align 8, !dbg !329
  %n17 = load i64, ptr %n, align 8, !dbg !329
  %call18 = call i64 @set_bool(i64 %in_loop15, i64 %tail16, i64 1, i64 %n17), !dbg !329
  store i64 %call18, ptr %in_loop, align 8, !dbg !329
  %out19 = load i64, ptr %out, align 8, !dbg !329
  %tail20 = load i64, ptr %tail, align 8, !dbg !329
  %call21 = call i64 @List.push(i64 %out19, i64 %tail20), !dbg !329
  %count22 = load i64, ptr %count, align 8, !dbg !330
  %add = add i64 %count22, 1, !dbg !330
  store i64 %add, ptr %count, align 8, !dbg !330
  %worklist = alloca i64, align 8, !dbg !331
  %call23 = call i64 @List.new(), !dbg !331
  store i64 %call23, ptr %worklist, align 8, !dbg !331
    #dbg_declare(ptr %worklist, !303, !DIExpression(), !332)
  %worklist24 = load i64, ptr %worklist, align 8, !dbg !331
  %tail25 = load i64, ptr %tail, align 8, !dbg !331
  %call26 = call i64 @List.push(i64 %worklist24, i64 %tail25), !dbg !331
  %front = alloca i64, align 8, !dbg !333
  store i64 0, ptr %front, align 8, !dbg !333
    #dbg_declare(ptr %front, !304, !DIExpression(), !334)
  %steps = alloca i64, align 8, !dbg !335
  store i64 0, ptr %steps, align 8, !dbg !335
    #dbg_declare(ptr %steps, !305, !DIExpression(), !336)
  br label %while.cond, !dbg !337

while.cond:                                       ; preds = %for.end49, %merge
  %front27 = load i64, ptr %front, align 8, !dbg !337
  %worklist28 = load i64, ptr %worklist, align 8, !dbg !337
  %call29 = call i64 @List.len(i64 %worklist28), !dbg !337
  %lt = icmp slt i64 %front27, %call29, !dbg !337
  %lt.i64 = zext i1 %lt to i64, !dbg !337
  %cond30 = trunc i64 %lt.i64 to i1, !dbg !337
  br i1 %cond30, label %while.body, label %while.end, !dbg !337

while.body:                                       ; preds = %while.cond
  %steps31 = load i64, ptr %steps, align 8, !dbg !337
  %gt = icmp sgt i64 %steps31, 100000, !dbg !337
  %gt.i64 = zext i1 %gt to i64, !dbg !337
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !337
  br i1 %cond32, label %then33, label %else34, !dbg !337

while.end:                                        ; preds = %then33, %while.cond
  %count82 = load i64, ptr %count, align 8, !dbg !298
  ret i64 %count82, !dbg !298

then33:                                           ; preds = %while.body
  br label %while.end, !dbg !338

else34:                                           ; preds = %while.body
  br label %merge35, !dbg !338

merge35:                                          ; preds = %else34, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else34 ], !dbg !338
  %steps36 = load i64, ptr %steps, align 8, !dbg !339
  %add37 = add i64 %steps36, 1, !dbg !339
  store i64 %add37, ptr %steps, align 8, !dbg !339
  %worklist38 = load i64, ptr %worklist, align 8, !dbg !340
  %front39 = load i64, ptr %front, align 8, !dbg !340
  %idx = call i64 @List.__index(i64 %worklist38, i64 %front39), !dbg !340
  %bid = alloca i64, align 8, !dbg !340
  store i64 %idx, ptr %bid, align 8, !dbg !340
    #dbg_declare(ptr %bid, !306, !DIExpression(), !341)
  %front40 = load i64, ptr %front, align 8, !dbg !342
  %add41 = add i64 %front40, 1, !dbg !342
  store i64 %add41, ptr %front, align 8, !dbg !342
  %p_off42 = load i64, ptr %p_off, align 8, !dbg !343
  %idx43 = call i64 @List.__index(i64 %p_off42, i64 %idx), !dbg !343
  %po = alloca i64, align 8, !dbg !343
  store i64 %idx43, ptr %po, align 8, !dbg !343
    #dbg_declare(ptr %po, !307, !DIExpression(), !344)
  %p_cnt44 = load i64, ptr %p_cnt, align 8, !dbg !345
  %idx45 = call i64 @List.__index(i64 %p_cnt44, i64 %idx), !dbg !345
  %pc = alloca i64, align 8, !dbg !345
  store i64 %idx45, ptr %pc, align 8, !dbg !345
    #dbg_declare(ptr %pc, !308, !DIExpression(), !346)
  %j = alloca i64, align 8, !dbg !347
  store i64 0, ptr %j, align 8, !dbg !347
  br label %for.cond46, !dbg !347

post.break:                                       ; No predecessors!
  br label %merge35, !dbg !338

for.cond46:                                       ; preds = %for.inc48, %merge35
  %i50 = load i64, ptr %j, align 8, !dbg !347
  %cmp51 = icmp slt i64 %i50, %idx45, !dbg !347
  br i1 %cmp51, label %for.body47, label %for.end49, !dbg !347

for.body47:                                       ; preds = %for.cond46
  %p_ids52 = load i64, ptr %p_ids, align 8, !dbg !348
  %j53 = load i64, ptr %j, align 8, !dbg !348
  %add54 = add i64 %idx43, %j53, !dbg !348
  %idx55 = call i64 @List.__index(i64 %p_ids52, i64 %add54), !dbg !348
  %pred = alloca i64, align 8, !dbg !348
  store i64 %idx55, ptr %pred, align 8, !dbg !348
    #dbg_declare(ptr %pred, !309, !DIExpression(), !349)
  %n56 = load i64, ptr %n, align 8, !dbg !348
  %lt57 = icmp slt i64 %idx55, %n56, !dbg !348
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !348
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !348
  br i1 %cond59, label %then60, label %else61, !dbg !348

for.inc48:                                        ; preds = %merge62
  %i.cur80 = load i64, ptr %j, align 8, !dbg !350
  %i.next81 = add i64 %i.cur80, 1, !dbg !350
  store i64 %i.next81, ptr %j, align 8, !dbg !350
  br label %for.cond46, !dbg !350

for.end49:                                        ; preds = %for.cond46
  br label %while.cond, !dbg !350

then60:                                           ; preds = %for.body47
  %in_loop63 = load i64, ptr %in_loop, align 8, !dbg !348
  %idx64 = call i64 @List.__index(i64 %in_loop63, i64 %idx55), !dbg !348
  %not.cmp = icmp eq i64 %idx64, 0, !dbg !348
  %not = zext i1 %not.cmp to i64, !dbg !348
  %cond65 = trunc i64 %not to i1, !dbg !348
  br i1 %cond65, label %then66, label %else67, !dbg !348

else61:                                           ; preds = %for.body47
  br label %merge62, !dbg !350

merge62:                                          ; preds = %else61, %merge68
  %ifval79 = phi i64 [ %ifval78, %merge68 ], [ 0, %else61 ], !dbg !350
  br label %for.inc48, !dbg !350

then66:                                           ; preds = %then60
  %in_loop69 = load i64, ptr %in_loop, align 8, !dbg !351
  %n70 = load i64, ptr %n, align 8, !dbg !351
  %call71 = call i64 @set_bool(i64 %in_loop69, i64 %idx55, i64 1, i64 %n70), !dbg !351
  store i64 %call71, ptr %in_loop, align 8, !dbg !351
  %out72 = load i64, ptr %out, align 8, !dbg !351
  %call73 = call i64 @List.push(i64 %out72, i64 %idx55), !dbg !351
  %count74 = load i64, ptr %count, align 8, !dbg !350
  %add75 = add i64 %count74, 1, !dbg !350
  store i64 %add75, ptr %count, align 8, !dbg !350
  %worklist76 = load i64, ptr %worklist, align 8, !dbg !350
  %call77 = call i64 @List.push(i64 %worklist76, i64 %idx55), !dbg !350
  br label %merge68, !dbg !350

else67:                                           ; preds = %then60
  br label %merge68, !dbg !350

merge68:                                          ; preds = %else67, %then66
  %ifval78 = phi i64 [ %call77, %then66 ], [ 0, %else67 ], !dbg !350
  br label %merge62, !dbg !350
}

define ptr @get_preds(ptr %0, i64 %1) !dbg !352 {
entry:
  %cfg = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %cfg, align 8, !dbg !316
  %block_id = alloca i64, align 8, !dbg !316
  store i64 %1, ptr %block_id, align 8, !dbg !316
  %result = alloca i64, align 8, !dbg !357
  %call = call i64 @List.new(), !dbg !357
  store i64 %call, ptr %result, align 8, !dbg !357
    #dbg_declare(ptr %result, !354, !DIExpression(), !358)
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !357
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !357
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !357
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !357
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !357
  %num_blocks = load i64, ptr %field, align 8, !dbg !357
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !357
  %ge.i64 = zext i1 %ge to i64, !dbg !357
  %cond = trunc i64 %ge.i64 to i1, !dbg !357
  br i1 %cond, label %then, label %else, !dbg !357

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !359
  %ret.ptr = inttoptr i64 %result3 to ptr, !dbg !359
  ret ptr %ret.ptr, !dbg !359

else:                                             ; preds = %entry
  br label %merge, !dbg !359

merge:                                            ; preds = %else
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !360
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !360
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !360
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !360
  %pred_offsets = load i64, ptr %field7, align 8, !dbg !360
  %block_id8 = load i64, ptr %block_id, align 8, !dbg !360
  %idx = call i64 @List.__index(i64 %pred_offsets, i64 %block_id8), !dbg !360
  %off = alloca i64, align 8, !dbg !360
  store i64 %idx, ptr %off, align 8, !dbg !360
    #dbg_declare(ptr %off, !355, !DIExpression(), !361)
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !362
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !362
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !362
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !362
  %pred_counts = load i64, ptr %field12, align 8, !dbg !362
  %block_id13 = load i64, ptr %block_id, align 8, !dbg !362
  %idx14 = call i64 @List.__index(i64 %pred_counts, i64 %block_id13), !dbg !362
  %cnt = alloca i64, align 8, !dbg !362
  store i64 %idx14, ptr %cnt, align 8, !dbg !362
    #dbg_declare(ptr %cnt, !356, !DIExpression(), !363)
  %i = alloca i64, align 8, !dbg !364
  store i64 0, ptr %i, align 8, !dbg !364
  br label %for.cond, !dbg !364

for.cond:                                         ; preds = %for.inc, %merge
  %i15 = load i64, ptr %i, align 8, !dbg !364
  %cmp = icmp slt i64 %i15, %idx14, !dbg !364
  br i1 %cmp, label %for.body, label %for.end, !dbg !364

for.body:                                         ; preds = %for.cond
  %result16 = load i64, ptr %result, align 8, !dbg !364
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !364
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !364
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !364
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !364
  %pred_ids = load i64, ptr %field20, align 8, !dbg !364
  %i21 = load i64, ptr %i, align 8, !dbg !364
  %add = add i64 %idx, %i21, !dbg !364
  %idx22 = call i64 @List.__index(i64 %pred_ids, i64 %add), !dbg !364
  %call23 = call i64 @List.push(i64 %result16, i64 %idx22), !dbg !364
  br label %for.inc, !dbg !364

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !364
  %i.next = add i64 %i.cur, 1, !dbg !364
  store i64 %i.next, ptr %i, align 8, !dbg !364
  br label %for.cond, !dbg !364

for.end:                                          ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !365
  %ret.ptr25 = inttoptr i64 %result24 to ptr, !dbg !365
  ret ptr %ret.ptr25, !dbg !365
}

define ptr @get_succs(ptr %0, i64 %1) !dbg !366 {
entry:
  %cfg = alloca ptr, align 8, !dbg !365
  store ptr %0, ptr %cfg, align 8, !dbg !365
  %block_id = alloca i64, align 8, !dbg !365
  store i64 %1, ptr %block_id, align 8, !dbg !365
  %result = alloca i64, align 8, !dbg !371
  %call = call i64 @List.new(), !dbg !371
  store i64 %call, ptr %result, align 8, !dbg !371
    #dbg_declare(ptr %result, !368, !DIExpression(), !372)
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !371
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !371
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !371
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !371
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !371
  %num_blocks = load i64, ptr %field, align 8, !dbg !371
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !371
  %ge.i64 = zext i1 %ge to i64, !dbg !371
  %cond = trunc i64 %ge.i64 to i1, !dbg !371
  br i1 %cond, label %then, label %else, !dbg !371

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !373
  %ret.ptr = inttoptr i64 %result3 to ptr, !dbg !373
  ret ptr %ret.ptr, !dbg !373

else:                                             ; preds = %entry
  br label %merge, !dbg !373

merge:                                            ; preds = %else
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !374
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !374
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !374
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !374
  %succ_offsets = load i64, ptr %field7, align 8, !dbg !374
  %block_id8 = load i64, ptr %block_id, align 8, !dbg !374
  %idx = call i64 @List.__index(i64 %succ_offsets, i64 %block_id8), !dbg !374
  %off = alloca i64, align 8, !dbg !374
  store i64 %idx, ptr %off, align 8, !dbg !374
    #dbg_declare(ptr %off, !369, !DIExpression(), !375)
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !376
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !376
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !376
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !376
  %succ_counts = load i64, ptr %field12, align 8, !dbg !376
  %block_id13 = load i64, ptr %block_id, align 8, !dbg !376
  %idx14 = call i64 @List.__index(i64 %succ_counts, i64 %block_id13), !dbg !376
  %cnt = alloca i64, align 8, !dbg !376
  store i64 %idx14, ptr %cnt, align 8, !dbg !376
    #dbg_declare(ptr %cnt, !370, !DIExpression(), !377)
  %i = alloca i64, align 8, !dbg !378
  store i64 0, ptr %i, align 8, !dbg !378
  br label %for.cond, !dbg !378

for.cond:                                         ; preds = %for.inc, %merge
  %i15 = load i64, ptr %i, align 8, !dbg !378
  %cmp = icmp slt i64 %i15, %idx14, !dbg !378
  br i1 %cmp, label %for.body, label %for.end, !dbg !378

for.body:                                         ; preds = %for.cond
  %result16 = load i64, ptr %result, align 8, !dbg !378
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !378
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !378
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !378
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !378
  %succ_ids = load i64, ptr %field20, align 8, !dbg !378
  %i21 = load i64, ptr %i, align 8, !dbg !378
  %add = add i64 %idx, %i21, !dbg !378
  %idx22 = call i64 @List.__index(i64 %succ_ids, i64 %add), !dbg !378
  %call23 = call i64 @List.push(i64 %result16, i64 %idx22), !dbg !378
  br label %for.inc, !dbg !378

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !378
  %i.next = add i64 %i.cur, 1, !dbg !378
  store i64 %i.next, ptr %i, align 8, !dbg !378
  br label %for.cond, !dbg !378

for.end:                                          ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !379
  %ret.ptr25 = inttoptr i64 %result24 to ptr, !dbg !379
  ret ptr %ret.ptr25, !dbg !379
}

define i1 @dominates(ptr %0, i64 %1, i64 %2) !dbg !380 {
entry:
  %cfg = alloca ptr, align 8, !dbg !379
  store ptr %0, ptr %cfg, align 8, !dbg !379
  %a = alloca i64, align 8, !dbg !379
  store i64 %1, ptr %a, align 8, !dbg !379
  %b = alloca i64, align 8, !dbg !379
  store i64 %2, ptr %b, align 8, !dbg !379
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !381
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !381
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !381
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !381
  %idom = load i64, ptr %field, align 8, !dbg !381
  %a2 = load i64, ptr %a, align 8, !dbg !381
  %b3 = load i64, ptr %b, align 8, !dbg !381
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !381
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !381
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !381
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !381
  %num_blocks = load i64, ptr %field7, align 8, !dbg !381
  %a.ptr = inttoptr i64 %idom to ptr, !dbg !381
  %call = call i1 @dom_query(ptr %a.ptr, i64 %a2, i64 %b3, i64 %num_blocks), !dbg !381
  %p.nat = zext i1 %call to i64, !dbg !381
  %r.i1 = trunc i64 %p.nat to i1, !dbg !381
  ret i1 %r.i1, !dbg !381
}

define i1 @is_loop_header(ptr %0, i64 %1) !dbg !382 {
entry:
  %cfg = alloca ptr, align 8, !dbg !381
  store ptr %0, ptr %cfg, align 8, !dbg !381
  %block_id = alloca i64, align 8, !dbg !381
  store i64 %1, ptr %block_id, align 8, !dbg !381
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !383
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !383
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !383
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !383
  %loop_headers = load i64, ptr %field, align 8, !dbg !383
  %call = call i64 @List.len(i64 %loop_headers), !dbg !383
  %i = alloca i64, align 8, !dbg !383
  store i64 0, ptr %i, align 8, !dbg !383
  br label %for.cond, !dbg !383

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !383
  %cmp = icmp slt i64 %i2, %call, !dbg !383
  br i1 %cmp, label %for.body, label %for.end, !dbg !383

for.body:                                         ; preds = %for.cond
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !383
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !383
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !383
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 12, !dbg !383
  %loop_headers7 = load i64, ptr %field6, align 8, !dbg !383
  %i8 = load i64, ptr %i, align 8, !dbg !383
  %idx = call i64 @List.__index(i64 %loop_headers7, i64 %i8), !dbg !383
  %block_id9 = load i64, ptr %block_id, align 8, !dbg !383
  %eq = icmp eq i64 %idx, %block_id9, !dbg !383
  %eq.i64 = zext i1 %eq to i64, !dbg !383
  %cond = trunc i64 %eq.i64 to i1, !dbg !383
  br i1 %cond, label %then, label %else, !dbg !383

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !384
  %i.next = add i64 %i.cur, 1, !dbg !384
  store i64 %i.next, ptr %i, align 8, !dbg !384
  br label %for.cond, !dbg !384

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !385

then:                                             ; preds = %for.body
  ret i1 true, !dbg !384

else:                                             ; preds = %for.body
  br label %merge, !dbg !384

merge:                                            ; preds = %else
  br label %for.inc, !dbg !384
}

define ptr @get_loop_blocks(ptr %0, i64 %1) !dbg !386 {
entry:
  %cfg = alloca ptr, align 8, !dbg !385
  store ptr %0, ptr %cfg, align 8, !dbg !385
  %header = alloca i64, align 8, !dbg !385
  store i64 %1, ptr %header, align 8, !dbg !385
  %result = alloca i64, align 8, !dbg !391
  %call = call i64 @List.new(), !dbg !391
  store i64 %call, ptr %result, align 8, !dbg !391
    #dbg_declare(ptr %result, !388, !DIExpression(), !392)
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !393
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !393
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !393
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !393
  %loop_headers = load i64, ptr %field, align 8, !dbg !393
  %call2 = call i64 @List.len(i64 %loop_headers), !dbg !393
  %i = alloca i64, align 8, !dbg !393
  store i64 0, ptr %i, align 8, !dbg !393
  br label %for.cond, !dbg !393

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !393
  %cmp = icmp slt i64 %i3, %call2, !dbg !393
  br i1 %cmp, label %for.body, label %for.end, !dbg !393

for.body:                                         ; preds = %for.cond
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !393
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !393
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !393
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 12, !dbg !393
  %loop_headers8 = load i64, ptr %field7, align 8, !dbg !393
  %i9 = load i64, ptr %i, align 8, !dbg !393
  %idx = call i64 @List.__index(i64 %loop_headers8, i64 %i9), !dbg !393
  %header10 = load i64, ptr %header, align 8, !dbg !393
  %eq = icmp eq i64 %idx, %header10, !dbg !393
  %eq.i64 = zext i1 %eq to i64, !dbg !393
  %cond = trunc i64 %eq.i64 to i1, !dbg !393
  br i1 %cond, label %then, label %else, !dbg !393

for.inc:                                          ; preds = %merge
  %i.cur38 = load i64, ptr %i, align 8, !dbg !394
  %i.next39 = add i64 %i.cur38, 1, !dbg !394
  store i64 %i.next39, ptr %i, align 8, !dbg !394
  br label %for.cond, !dbg !394

for.end:                                          ; preds = %for.cond
  %result40 = load i64, ptr %result, align 8, !dbg !395
  %ret.ptr41 = inttoptr i64 %result40 to ptr, !dbg !395
  ret ptr %ret.ptr41, !dbg !395

then:                                             ; preds = %for.body
  %cfg11 = load ptr, ptr %cfg, align 8, !dbg !396
  %v.i6412 = ptrtoint ptr %cfg11 to i64, !dbg !396
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !396
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 13, !dbg !396
  %loop_offsets = load i64, ptr %field14, align 8, !dbg !396
  %i15 = load i64, ptr %i, align 8, !dbg !396
  %idx16 = call i64 @List.__index(i64 %loop_offsets, i64 %i15), !dbg !396
  %off = alloca i64, align 8, !dbg !396
  store i64 %idx16, ptr %off, align 8, !dbg !396
    #dbg_declare(ptr %off, !389, !DIExpression(), !397)
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !398
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !398
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !398
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 14, !dbg !398
  %loop_sizes = load i64, ptr %field20, align 8, !dbg !398
  %i21 = load i64, ptr %i, align 8, !dbg !398
  %idx22 = call i64 @List.__index(i64 %loop_sizes, i64 %i21), !dbg !398
  %sz = alloca i64, align 8, !dbg !398
  store i64 %idx22, ptr %sz, align 8, !dbg !398
    #dbg_declare(ptr %sz, !390, !DIExpression(), !399)
  %j = alloca i64, align 8, !dbg !400
  store i64 0, ptr %j, align 8, !dbg !400
  br label %for.cond23, !dbg !400

else:                                             ; preds = %for.body
  br label %merge, !dbg !394

merge:                                            ; preds = %else
  br label %for.inc, !dbg !394

for.cond23:                                       ; preds = %for.inc25, %then
  %i27 = load i64, ptr %j, align 8, !dbg !400
  %cmp28 = icmp slt i64 %i27, %idx22, !dbg !400
  br i1 %cmp28, label %for.body24, label %for.end26, !dbg !400

for.body24:                                       ; preds = %for.cond23
  %result29 = load i64, ptr %result, align 8, !dbg !400
  %cfg30 = load ptr, ptr %cfg, align 8, !dbg !400
  %v.i6431 = ptrtoint ptr %cfg30 to i64, !dbg !400
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !400
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 15, !dbg !400
  %loop_body_ids = load i64, ptr %field33, align 8, !dbg !400
  %j34 = load i64, ptr %j, align 8, !dbg !400
  %add = add i64 %idx16, %j34, !dbg !400
  %idx35 = call i64 @List.__index(i64 %loop_body_ids, i64 %add), !dbg !400
  %call36 = call i64 @List.push(i64 %result29, i64 %idx35), !dbg !400
  br label %for.inc25, !dbg !400

for.inc25:                                        ; preds = %for.body24
  %i.cur = load i64, ptr %j, align 8, !dbg !400
  %i.next = add i64 %i.cur, 1, !dbg !400
  store i64 %i.next, ptr %j, align 8, !dbg !400
  br label %for.cond23, !dbg !400

for.end26:                                        ; preds = %for.cond23
  %result37 = load i64, ptr %result, align 8, !dbg !394
  %ret.ptr = inttoptr i64 %result37 to ptr, !dbg !394
  ret ptr %ret.ptr, !dbg !394
}

define i1 @is_reachable(ptr %0, i64 %1) !dbg !271 {
entry:
  %cfg = alloca ptr, align 8, !dbg !395
  store ptr %0, ptr %cfg, align 8, !dbg !395
  %block_id = alloca i64, align 8, !dbg !395
  store i64 %1, ptr %block_id, align 8, !dbg !395
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !395
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !395
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !395
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !395
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !395
  %num_blocks = load i64, ptr %field, align 8, !dbg !395
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !395
  %ge.i64 = zext i1 %ge to i64, !dbg !395
  %cond = trunc i64 %ge.i64 to i1, !dbg !395
  br i1 %cond, label %then, label %else, !dbg !395

then:                                             ; preds = %entry
  ret i1 false, !dbg !401

else:                                             ; preds = %entry
  br label %merge, !dbg !401

merge:                                            ; preds = %else
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !270
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !270
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !270
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 10, !dbg !270
  %reachable = load i64, ptr %field6, align 8, !dbg !270
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !270
  %idx = call i64 @List.__index(i64 %reachable, i64 %block_id7), !dbg !270
  %r.i1 = trunc i64 %idx to i1, !dbg !270
  ret i1 %r.i1, !dbg !270
}

define void @cfg_analyze_edges(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !402 {
entry:
  %succ_offsets = alloca ptr, align 8, !dbg !278
  store ptr %0, ptr %succ_offsets, align 8, !dbg !278
  %succ_counts = alloca ptr, align 8, !dbg !278
  store ptr %1, ptr %succ_counts, align 8, !dbg !278
  %succ_ids = alloca ptr, align 8, !dbg !278
  store ptr %2, ptr %succ_ids, align 8, !dbg !278
  %n = alloca i64, align 8, !dbg !278
  store i64 %3, ptr %n, align 8, !dbg !278
  %n1 = load i64, ptr %n, align 8, !dbg !416
  store i64 %n1, ptr @_cfg_num_blocks, align 8, !dbg !416
  store i64 0, ptr @_cfg_loop_count, align 8, !dbg !417
  store i64 0, ptr @_cfg_reachable_count, align 8, !dbg !418
  %n2 = load i64, ptr %n, align 8, !dbg !418
  %eq = icmp eq i64 %n2, 0, !dbg !418
  %eq.i64 = zext i1 %eq to i64, !dbg !418
  %cond = trunc i64 %eq.i64 to i1, !dbg !418
  br i1 %cond, label %then, label %else, !dbg !418

then:                                             ; preds = %entry
  ret void, !dbg !419

else:                                             ; preds = %entry
  br label %merge, !dbg !419

merge:                                            ; preds = %else
  %pred_offsets = alloca i64, align 8, !dbg !420
  %call = call i64 @List.new(), !dbg !420
  store i64 %call, ptr %pred_offsets, align 8, !dbg !420
    #dbg_declare(ptr %pred_offsets, !404, !DIExpression(), !421)
  %pred_counts = alloca i64, align 8, !dbg !422
  %call3 = call i64 @List.new(), !dbg !422
  store i64 %call3, ptr %pred_counts, align 8, !dbg !422
    #dbg_declare(ptr %pred_counts, !405, !DIExpression(), !423)
  %pred_ids = alloca i64, align 8, !dbg !424
  %call4 = call i64 @List.new(), !dbg !424
  store i64 %call4, ptr %pred_ids, align 8, !dbg !424
    #dbg_declare(ptr %pred_ids, !406, !DIExpression(), !425)
  %n5 = load i64, ptr %n, align 8, !dbg !424
  %succ_offsets6 = load i64, ptr %succ_offsets, align 8, !dbg !424
  %succ_counts7 = load i64, ptr %succ_counts, align 8, !dbg !424
  %succ_ids8 = load i64, ptr %succ_ids, align 8, !dbg !424
  %pred_offsets9 = load i64, ptr %pred_offsets, align 8, !dbg !424
  %pred_counts10 = load i64, ptr %pred_counts, align 8, !dbg !424
  %pred_ids11 = load i64, ptr %pred_ids, align 8, !dbg !424
  %a.ptr = inttoptr i64 %succ_offsets6 to ptr, !dbg !424
  %a.ptr12 = inttoptr i64 %succ_counts7 to ptr, !dbg !424
  %a.ptr13 = inttoptr i64 %succ_ids8 to ptr, !dbg !424
  %a.ptr14 = inttoptr i64 %pred_offsets9 to ptr, !dbg !424
  %a.ptr15 = inttoptr i64 %pred_counts10 to ptr, !dbg !424
  %a.ptr16 = inttoptr i64 %pred_ids11 to ptr, !dbg !424
  call void @build_preds(i64 %n5, ptr %a.ptr, ptr %a.ptr12, ptr %a.ptr13, ptr %a.ptr14, ptr %a.ptr15, ptr %a.ptr16), !dbg !424
  %reachable = alloca i64, align 8, !dbg !426
  %n17 = load i64, ptr %n, align 8, !dbg !426
  %succ_offsets18 = load i64, ptr %succ_offsets, align 8, !dbg !426
  %succ_counts19 = load i64, ptr %succ_counts, align 8, !dbg !426
  %succ_ids20 = load i64, ptr %succ_ids, align 8, !dbg !426
  %a.ptr21 = inttoptr i64 %succ_offsets18 to ptr, !dbg !426
  %a.ptr22 = inttoptr i64 %succ_counts19 to ptr, !dbg !426
  %a.ptr23 = inttoptr i64 %succ_ids20 to ptr, !dbg !426
  %call24 = call ptr @compute_reachable(i64 %n17, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23), !dbg !426
  %r.nat = ptrtoint ptr %call24 to i64, !dbg !426
  store i64 %r.nat, ptr %reachable, align 8, !dbg !426
    #dbg_declare(ptr %reachable, !407, !DIExpression(), !427)
  %reach_count = alloca i64, align 8, !dbg !428
  store i64 0, ptr %reach_count, align 8, !dbg !428
    #dbg_declare(ptr %reach_count, !408, !DIExpression(), !429)
  %n25 = load i64, ptr %n, align 8, !dbg !430
  %i = alloca i64, align 8, !dbg !430
  store i64 0, ptr %i, align 8, !dbg !430
  br label %for.cond, !dbg !430

for.cond:                                         ; preds = %for.inc, %merge
  %i26 = load i64, ptr %i, align 8, !dbg !430
  %cmp = icmp slt i64 %i26, %n25, !dbg !430
  br i1 %cmp, label %for.body, label %for.end, !dbg !430

for.body:                                         ; preds = %for.cond
  %reachable27 = load i64, ptr %reachable, align 8, !dbg !430
  %i28 = load i64, ptr %i, align 8, !dbg !430
  %idx = call i64 @List.__index(i64 %reachable27, i64 %i28), !dbg !430
  %cond29 = trunc i64 %idx to i1, !dbg !430
  br i1 %cond29, label %then30, label %else31, !dbg !430

for.inc:                                          ; preds = %merge32
  %i.cur = load i64, ptr %i, align 8, !dbg !431
  %i.next = add i64 %i.cur, 1, !dbg !431
  store i64 %i.next, ptr %i, align 8, !dbg !431
  br label %for.cond, !dbg !431

for.end:                                          ; preds = %for.cond
  %reach_count34 = load i64, ptr %reach_count, align 8, !dbg !432
  store i64 %reach_count34, ptr @_cfg_reachable_count, align 8, !dbg !432
  %rpo_order = alloca i64, align 8, !dbg !433
  %call35 = call i64 @List.new(), !dbg !433
  store i64 %call35, ptr %rpo_order, align 8, !dbg !433
    #dbg_declare(ptr %rpo_order, !409, !DIExpression(), !434)
  %rpo_pos = alloca i64, align 8, !dbg !435
  %call36 = call i64 @List.new(), !dbg !435
  store i64 %call36, ptr %rpo_pos, align 8, !dbg !435
    #dbg_declare(ptr %rpo_pos, !410, !DIExpression(), !436)
  %n37 = load i64, ptr %n, align 8, !dbg !435
  %succ_offsets38 = load i64, ptr %succ_offsets, align 8, !dbg !435
  %succ_counts39 = load i64, ptr %succ_counts, align 8, !dbg !435
  %succ_ids40 = load i64, ptr %succ_ids, align 8, !dbg !435
  %rpo_order41 = load i64, ptr %rpo_order, align 8, !dbg !435
  %rpo_pos42 = load i64, ptr %rpo_pos, align 8, !dbg !435
  %a.ptr43 = inttoptr i64 %succ_offsets38 to ptr, !dbg !435
  %a.ptr44 = inttoptr i64 %succ_counts39 to ptr, !dbg !435
  %a.ptr45 = inttoptr i64 %succ_ids40 to ptr, !dbg !435
  %a.ptr46 = inttoptr i64 %rpo_order41 to ptr, !dbg !435
  %a.ptr47 = inttoptr i64 %rpo_pos42 to ptr, !dbg !435
  call void @compute_rpo(i64 %n37, ptr %a.ptr43, ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46, ptr %a.ptr47), !dbg !435
  %idom = alloca i64, align 8, !dbg !437
  %n48 = load i64, ptr %n, align 8, !dbg !437
  %pred_offsets49 = load i64, ptr %pred_offsets, align 8, !dbg !437
  %pred_counts50 = load i64, ptr %pred_counts, align 8, !dbg !437
  %pred_ids51 = load i64, ptr %pred_ids, align 8, !dbg !437
  %rpo_order52 = load i64, ptr %rpo_order, align 8, !dbg !437
  %rpo_pos53 = load i64, ptr %rpo_pos, align 8, !dbg !437
  %a.ptr54 = inttoptr i64 %pred_offsets49 to ptr, !dbg !437
  %a.ptr55 = inttoptr i64 %pred_counts50 to ptr, !dbg !437
  %a.ptr56 = inttoptr i64 %pred_ids51 to ptr, !dbg !437
  %a.ptr57 = inttoptr i64 %rpo_order52 to ptr, !dbg !437
  %a.ptr58 = inttoptr i64 %rpo_pos53 to ptr, !dbg !437
  %call59 = call ptr @compute_dominators(i64 %n48, ptr %a.ptr54, ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57, ptr %a.ptr58), !dbg !437
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !437
  store i64 %r.nat60, ptr %idom, align 8, !dbg !437
    #dbg_declare(ptr %idom, !411, !DIExpression(), !438)
  %loop_headers = alloca i64, align 8, !dbg !439
  %call61 = call i64 @List.new(), !dbg !439
  store i64 %call61, ptr %loop_headers, align 8, !dbg !439
    #dbg_declare(ptr %loop_headers, !412, !DIExpression(), !440)
  %loop_offsets = alloca i64, align 8, !dbg !441
  %call62 = call i64 @List.new(), !dbg !441
  store i64 %call62, ptr %loop_offsets, align 8, !dbg !441
    #dbg_declare(ptr %loop_offsets, !413, !DIExpression(), !442)
  %loop_sizes = alloca i64, align 8, !dbg !443
  %call63 = call i64 @List.new(), !dbg !443
  store i64 %call63, ptr %loop_sizes, align 8, !dbg !443
    #dbg_declare(ptr %loop_sizes, !414, !DIExpression(), !444)
  %loop_body_ids = alloca i64, align 8, !dbg !445
  %call64 = call i64 @List.new(), !dbg !445
  store i64 %call64, ptr %loop_body_ids, align 8, !dbg !445
    #dbg_declare(ptr %loop_body_ids, !415, !DIExpression(), !446)
  %n65 = load i64, ptr %n, align 8, !dbg !445
  %succ_offsets66 = load i64, ptr %succ_offsets, align 8, !dbg !445
  %succ_counts67 = load i64, ptr %succ_counts, align 8, !dbg !445
  %succ_ids68 = load i64, ptr %succ_ids, align 8, !dbg !445
  %idom69 = load i64, ptr %idom, align 8, !dbg !445
  %pred_offsets70 = load i64, ptr %pred_offsets, align 8, !dbg !445
  %pred_counts71 = load i64, ptr %pred_counts, align 8, !dbg !445
  %pred_ids72 = load i64, ptr %pred_ids, align 8, !dbg !445
  %loop_headers73 = load i64, ptr %loop_headers, align 8, !dbg !445
  %loop_offsets74 = load i64, ptr %loop_offsets, align 8, !dbg !445
  %loop_sizes75 = load i64, ptr %loop_sizes, align 8, !dbg !445
  %loop_body_ids76 = load i64, ptr %loop_body_ids, align 8, !dbg !445
  %a.ptr77 = inttoptr i64 %succ_offsets66 to ptr, !dbg !445
  %a.ptr78 = inttoptr i64 %succ_counts67 to ptr, !dbg !445
  %a.ptr79 = inttoptr i64 %succ_ids68 to ptr, !dbg !445
  %a.ptr80 = inttoptr i64 %idom69 to ptr, !dbg !445
  %a.ptr81 = inttoptr i64 %pred_offsets70 to ptr, !dbg !445
  %a.ptr82 = inttoptr i64 %pred_counts71 to ptr, !dbg !445
  %a.ptr83 = inttoptr i64 %pred_ids72 to ptr, !dbg !445
  %a.ptr84 = inttoptr i64 %loop_headers73 to ptr, !dbg !445
  %a.ptr85 = inttoptr i64 %loop_offsets74 to ptr, !dbg !445
  call void @detect_loops(i64 %n65, ptr %a.ptr77, ptr %a.ptr78, ptr %a.ptr79, ptr %a.ptr80, ptr %a.ptr81, ptr %a.ptr82, ptr %a.ptr83, ptr %a.ptr84, ptr %a.ptr85, i64 %loop_sizes75, i64 %loop_body_ids76), !dbg !445
  %loop_headers86 = load i64, ptr %loop_headers, align 8, !dbg !447
  %call87 = call i64 @List.len(i64 %loop_headers86), !dbg !447
  store i64 %call87, ptr @_cfg_loop_count, align 8, !dbg !447
  ret void, !dbg !447

then30:                                           ; preds = %for.body
  %reach_count33 = load i64, ptr %reach_count, align 8, !dbg !431
  %add = add i64 %reach_count33, 1, !dbg !431
  store i64 %add, ptr %reach_count, align 8, !dbg !431
  br label %merge32, !dbg !431

else31:                                           ; preds = %for.body
  br label %merge32, !dbg !431

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %add, %then30 ], [ 0, %else31 ], !dbg !431
  br label %for.inc, !dbg !431
}

define i64 @cfg_result_blocks() !dbg !448 {
entry:
  %_cfg_num_blocks = load i64, ptr @_cfg_num_blocks, align 8, !dbg !449
  ret i64 %_cfg_num_blocks, !dbg !449
}

define i64 @cfg_result_loops() !dbg !450 {
entry:
  %_cfg_loop_count = load i64, ptr @_cfg_loop_count, align 8, !dbg !451
  ret i64 %_cfg_loop_count, !dbg !451
}

define i64 @cfg_result_reachable() !dbg !452 {
entry:
  %_cfg_reachable_count = load i64, ptr @_cfg_reachable_count, align 8, !dbg !453
  ret i64 %_cfg_reachable_count, !dbg !453
}

define void @cfg_analyze_full(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4, ptr %5) !dbg !454 {
entry:
  %succ_offsets = alloca ptr, align 8, !dbg !453
  store ptr %0, ptr %succ_offsets, align 8, !dbg !453
  %succ_counts = alloca ptr, align 8, !dbg !453
  store ptr %1, ptr %succ_counts, align 8, !dbg !453
  %succ_ids = alloca ptr, align 8, !dbg !453
  store ptr %2, ptr %succ_ids, align 8, !dbg !453
  %n = alloca i64, align 8, !dbg !453
  store i64 %3, ptr %n, align 8, !dbg !453
  %reachable_out = alloca ptr, align 8, !dbg !453
  store ptr %4, ptr %reachable_out, align 8, !dbg !453
  %rpo_order_out = alloca ptr, align 8, !dbg !453
  store ptr %5, ptr %rpo_order_out, align 8, !dbg !453
  %n1 = load i64, ptr %n, align 8, !dbg !468
  store i64 %n1, ptr @_cfg_num_blocks, align 8, !dbg !468
  store i64 0, ptr @_cfg_loop_count, align 8, !dbg !469
  store i64 0, ptr @_cfg_reachable_count, align 8, !dbg !470
  %n2 = load i64, ptr %n, align 8, !dbg !470
  %eq = icmp eq i64 %n2, 0, !dbg !470
  %eq.i64 = zext i1 %eq to i64, !dbg !470
  %cond = trunc i64 %eq.i64 to i1, !dbg !470
  br i1 %cond, label %then, label %else, !dbg !470

then:                                             ; preds = %entry
  ret void, !dbg !471

else:                                             ; preds = %entry
  br label %merge, !dbg !471

merge:                                            ; preds = %else
  %pred_offsets = alloca i64, align 8, !dbg !472
  %call = call i64 @List.new(), !dbg !472
  store i64 %call, ptr %pred_offsets, align 8, !dbg !472
    #dbg_declare(ptr %pred_offsets, !456, !DIExpression(), !473)
  %pred_counts = alloca i64, align 8, !dbg !474
  %call3 = call i64 @List.new(), !dbg !474
  store i64 %call3, ptr %pred_counts, align 8, !dbg !474
    #dbg_declare(ptr %pred_counts, !457, !DIExpression(), !475)
  %pred_ids = alloca i64, align 8, !dbg !476
  %call4 = call i64 @List.new(), !dbg !476
  store i64 %call4, ptr %pred_ids, align 8, !dbg !476
    #dbg_declare(ptr %pred_ids, !458, !DIExpression(), !477)
  %n5 = load i64, ptr %n, align 8, !dbg !476
  %succ_offsets6 = load i64, ptr %succ_offsets, align 8, !dbg !476
  %succ_counts7 = load i64, ptr %succ_counts, align 8, !dbg !476
  %succ_ids8 = load i64, ptr %succ_ids, align 8, !dbg !476
  %pred_offsets9 = load i64, ptr %pred_offsets, align 8, !dbg !476
  %pred_counts10 = load i64, ptr %pred_counts, align 8, !dbg !476
  %pred_ids11 = load i64, ptr %pred_ids, align 8, !dbg !476
  %a.ptr = inttoptr i64 %succ_offsets6 to ptr, !dbg !476
  %a.ptr12 = inttoptr i64 %succ_counts7 to ptr, !dbg !476
  %a.ptr13 = inttoptr i64 %succ_ids8 to ptr, !dbg !476
  %a.ptr14 = inttoptr i64 %pred_offsets9 to ptr, !dbg !476
  %a.ptr15 = inttoptr i64 %pred_counts10 to ptr, !dbg !476
  %a.ptr16 = inttoptr i64 %pred_ids11 to ptr, !dbg !476
  call void @build_preds(i64 %n5, ptr %a.ptr, ptr %a.ptr12, ptr %a.ptr13, ptr %a.ptr14, ptr %a.ptr15, ptr %a.ptr16), !dbg !476
  %reachable = alloca i64, align 8, !dbg !478
  %n17 = load i64, ptr %n, align 8, !dbg !478
  %succ_offsets18 = load i64, ptr %succ_offsets, align 8, !dbg !478
  %succ_counts19 = load i64, ptr %succ_counts, align 8, !dbg !478
  %succ_ids20 = load i64, ptr %succ_ids, align 8, !dbg !478
  %a.ptr21 = inttoptr i64 %succ_offsets18 to ptr, !dbg !478
  %a.ptr22 = inttoptr i64 %succ_counts19 to ptr, !dbg !478
  %a.ptr23 = inttoptr i64 %succ_ids20 to ptr, !dbg !478
  %call24 = call ptr @compute_reachable(i64 %n17, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23), !dbg !478
  %r.nat = ptrtoint ptr %call24 to i64, !dbg !478
  store i64 %r.nat, ptr %reachable, align 8, !dbg !478
    #dbg_declare(ptr %reachable, !459, !DIExpression(), !479)
  %reach_count = alloca i64, align 8, !dbg !480
  store i64 0, ptr %reach_count, align 8, !dbg !480
    #dbg_declare(ptr %reach_count, !460, !DIExpression(), !481)
  %n25 = load i64, ptr %n, align 8, !dbg !482
  %i = alloca i64, align 8, !dbg !482
  store i64 0, ptr %i, align 8, !dbg !482
  br label %for.cond, !dbg !482

for.cond:                                         ; preds = %for.inc, %merge
  %i26 = load i64, ptr %i, align 8, !dbg !482
  %cmp = icmp slt i64 %i26, %n25, !dbg !482
  br i1 %cmp, label %for.body, label %for.end, !dbg !482

for.body:                                         ; preds = %for.cond
  %reachable27 = load i64, ptr %reachable, align 8, !dbg !482
  %i28 = load i64, ptr %i, align 8, !dbg !482
  %idx = call i64 @List.__index(i64 %reachable27, i64 %i28), !dbg !482
  %cond29 = trunc i64 %idx to i1, !dbg !482
  br i1 %cond29, label %then30, label %else31, !dbg !482

for.inc:                                          ; preds = %merge32
  %i.cur = load i64, ptr %i, align 8, !dbg !483
  %i.next = add i64 %i.cur, 1, !dbg !483
  store i64 %i.next, ptr %i, align 8, !dbg !483
  br label %for.cond, !dbg !483

for.end:                                          ; preds = %for.cond
  %reach_count39 = load i64, ptr %reach_count, align 8, !dbg !484
  store i64 %reach_count39, ptr @_cfg_reachable_count, align 8, !dbg !484
  %rpo_order = alloca i64, align 8, !dbg !485
  %call40 = call i64 @List.new(), !dbg !485
  store i64 %call40, ptr %rpo_order, align 8, !dbg !485
    #dbg_declare(ptr %rpo_order, !461, !DIExpression(), !486)
  %rpo_pos = alloca i64, align 8, !dbg !487
  %call41 = call i64 @List.new(), !dbg !487
  store i64 %call41, ptr %rpo_pos, align 8, !dbg !487
    #dbg_declare(ptr %rpo_pos, !462, !DIExpression(), !488)
  %n42 = load i64, ptr %n, align 8, !dbg !487
  %succ_offsets43 = load i64, ptr %succ_offsets, align 8, !dbg !487
  %succ_counts44 = load i64, ptr %succ_counts, align 8, !dbg !487
  %succ_ids45 = load i64, ptr %succ_ids, align 8, !dbg !487
  %rpo_order46 = load i64, ptr %rpo_order, align 8, !dbg !487
  %rpo_pos47 = load i64, ptr %rpo_pos, align 8, !dbg !487
  %a.ptr48 = inttoptr i64 %succ_offsets43 to ptr, !dbg !487
  %a.ptr49 = inttoptr i64 %succ_counts44 to ptr, !dbg !487
  %a.ptr50 = inttoptr i64 %succ_ids45 to ptr, !dbg !487
  %a.ptr51 = inttoptr i64 %rpo_order46 to ptr, !dbg !487
  %a.ptr52 = inttoptr i64 %rpo_pos47 to ptr, !dbg !487
  call void @compute_rpo(i64 %n42, ptr %a.ptr48, ptr %a.ptr49, ptr %a.ptr50, ptr %a.ptr51, ptr %a.ptr52), !dbg !487
  %rpo_order53 = load i64, ptr %rpo_order, align 8, !dbg !489
  %call54 = call i64 @List.len(i64 %rpo_order53), !dbg !489
  %i55 = alloca i64, align 8, !dbg !489
  store i64 0, ptr %i55, align 8, !dbg !489
  br label %for.cond56, !dbg !489

then30:                                           ; preds = %for.body
  %reach_count33 = load i64, ptr %reach_count, align 8, !dbg !483
  %add = add i64 %reach_count33, 1, !dbg !483
  store i64 %add, ptr %reach_count, align 8, !dbg !483
  br label %merge32, !dbg !483

else31:                                           ; preds = %for.body
  br label %merge32, !dbg !483

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %add, %then30 ], [ 0, %else31 ], !dbg !483
  %reachable_out34 = load i64, ptr %reachable_out, align 8, !dbg !483
  %reachable35 = load i64, ptr %reachable, align 8, !dbg !483
  %i36 = load i64, ptr %i, align 8, !dbg !483
  %idx37 = call i64 @List.__index(i64 %reachable35, i64 %i36), !dbg !483
  %call38 = call i64 @List.push(i64 %reachable_out34, i64 %idx37), !dbg !483
  br label %for.inc, !dbg !483

for.cond56:                                       ; preds = %for.inc58, %for.end
  %i60 = load i64, ptr %i55, align 8, !dbg !489
  %cmp61 = icmp slt i64 %i60, %call54, !dbg !489
  br i1 %cmp61, label %for.body57, label %for.end59, !dbg !489

for.body57:                                       ; preds = %for.cond56
  %rpo_order_out62 = load i64, ptr %rpo_order_out, align 8, !dbg !489
  %rpo_order63 = load i64, ptr %rpo_order, align 8, !dbg !489
  %i64 = load i64, ptr %i55, align 8, !dbg !489
  %idx65 = call i64 @List.__index(i64 %rpo_order63, i64 %i64), !dbg !489
  %call66 = call i64 @List.push(i64 %rpo_order_out62, i64 %idx65), !dbg !489
  br label %for.inc58, !dbg !489

for.inc58:                                        ; preds = %for.body57
  %i.cur67 = load i64, ptr %i55, align 8, !dbg !489
  %i.next68 = add i64 %i.cur67, 1, !dbg !489
  store i64 %i.next68, ptr %i55, align 8, !dbg !489
  br label %for.cond56, !dbg !489

for.end59:                                        ; preds = %for.cond56
  %idom = alloca i64, align 8, !dbg !490
  %n69 = load i64, ptr %n, align 8, !dbg !490
  %pred_offsets70 = load i64, ptr %pred_offsets, align 8, !dbg !490
  %pred_counts71 = load i64, ptr %pred_counts, align 8, !dbg !490
  %pred_ids72 = load i64, ptr %pred_ids, align 8, !dbg !490
  %rpo_order73 = load i64, ptr %rpo_order, align 8, !dbg !490
  %rpo_pos74 = load i64, ptr %rpo_pos, align 8, !dbg !490
  %a.ptr75 = inttoptr i64 %pred_offsets70 to ptr, !dbg !490
  %a.ptr76 = inttoptr i64 %pred_counts71 to ptr, !dbg !490
  %a.ptr77 = inttoptr i64 %pred_ids72 to ptr, !dbg !490
  %a.ptr78 = inttoptr i64 %rpo_order73 to ptr, !dbg !490
  %a.ptr79 = inttoptr i64 %rpo_pos74 to ptr, !dbg !490
  %call80 = call ptr @compute_dominators(i64 %n69, ptr %a.ptr75, ptr %a.ptr76, ptr %a.ptr77, ptr %a.ptr78, ptr %a.ptr79), !dbg !490
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !490
  store i64 %r.nat81, ptr %idom, align 8, !dbg !490
    #dbg_declare(ptr %idom, !463, !DIExpression(), !491)
  %loop_headers = alloca i64, align 8, !dbg !492
  %call82 = call i64 @List.new(), !dbg !492
  store i64 %call82, ptr %loop_headers, align 8, !dbg !492
    #dbg_declare(ptr %loop_headers, !464, !DIExpression(), !493)
  %loop_offsets = alloca i64, align 8, !dbg !494
  %call83 = call i64 @List.new(), !dbg !494
  store i64 %call83, ptr %loop_offsets, align 8, !dbg !494
    #dbg_declare(ptr %loop_offsets, !465, !DIExpression(), !495)
  %loop_sizes = alloca i64, align 8, !dbg !496
  %call84 = call i64 @List.new(), !dbg !496
  store i64 %call84, ptr %loop_sizes, align 8, !dbg !496
    #dbg_declare(ptr %loop_sizes, !466, !DIExpression(), !497)
  %loop_body_ids = alloca i64, align 8, !dbg !498
  %call85 = call i64 @List.new(), !dbg !498
  store i64 %call85, ptr %loop_body_ids, align 8, !dbg !498
    #dbg_declare(ptr %loop_body_ids, !467, !DIExpression(), !499)
  %n86 = load i64, ptr %n, align 8, !dbg !498
  %succ_offsets87 = load i64, ptr %succ_offsets, align 8, !dbg !498
  %succ_counts88 = load i64, ptr %succ_counts, align 8, !dbg !498
  %succ_ids89 = load i64, ptr %succ_ids, align 8, !dbg !498
  %idom90 = load i64, ptr %idom, align 8, !dbg !498
  %pred_offsets91 = load i64, ptr %pred_offsets, align 8, !dbg !498
  %pred_counts92 = load i64, ptr %pred_counts, align 8, !dbg !498
  %pred_ids93 = load i64, ptr %pred_ids, align 8, !dbg !498
  %loop_headers94 = load i64, ptr %loop_headers, align 8, !dbg !498
  %loop_offsets95 = load i64, ptr %loop_offsets, align 8, !dbg !498
  %loop_sizes96 = load i64, ptr %loop_sizes, align 8, !dbg !498
  %loop_body_ids97 = load i64, ptr %loop_body_ids, align 8, !dbg !498
  %a.ptr98 = inttoptr i64 %succ_offsets87 to ptr, !dbg !498
  %a.ptr99 = inttoptr i64 %succ_counts88 to ptr, !dbg !498
  %a.ptr100 = inttoptr i64 %succ_ids89 to ptr, !dbg !498
  %a.ptr101 = inttoptr i64 %idom90 to ptr, !dbg !498
  %a.ptr102 = inttoptr i64 %pred_offsets91 to ptr, !dbg !498
  %a.ptr103 = inttoptr i64 %pred_counts92 to ptr, !dbg !498
  %a.ptr104 = inttoptr i64 %pred_ids93 to ptr, !dbg !498
  %a.ptr105 = inttoptr i64 %loop_headers94 to ptr, !dbg !498
  %a.ptr106 = inttoptr i64 %loop_offsets95 to ptr, !dbg !498
  call void @detect_loops(i64 %n86, ptr %a.ptr98, ptr %a.ptr99, ptr %a.ptr100, ptr %a.ptr101, ptr %a.ptr102, ptr %a.ptr103, ptr %a.ptr104, ptr %a.ptr105, ptr %a.ptr106, i64 %loop_sizes96, i64 %loop_body_ids97), !dbg !498
  %loop_headers107 = load i64, ptr %loop_headers, align 8, !dbg !500
  %call108 = call i64 @List.len(i64 %loop_headers107), !dbg !500
  store i64 %call108, ptr @_cfg_loop_count, align 8, !dbg !500
  ret void, !dbg !500
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/cfg.vl", directory: ".")
!2 = distinct !DISubprogram(name: "analyze_cfg", linkageName: "analyze_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25}
!6 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 49, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "succ_offsets", scope: !2, file: !1, line: 54, type: !7)
!9 = !DILocalVariable(name: "succ_counts", scope: !2, file: !1, line: 55, type: !7)
!10 = !DILocalVariable(name: "succ_ids", scope: !2, file: !1, line: 56, type: !7)
!11 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 58, type: !7)
!12 = !DILocalVariable(name: "offset", scope: !2, file: !1, line: 59, type: !7)
!13 = !DILocalVariable(name: "blk_term", scope: !2, file: !1, line: 62, type: !7)
!14 = !DILocalVariable(name: "count", scope: !2, file: !1, line: 63, type: !7)
!15 = !DILocalVariable(name: "pred_offsets", scope: !2, file: !1, line: 67, type: !7)
!16 = !DILocalVariable(name: "pred_counts", scope: !2, file: !1, line: 68, type: !7)
!17 = !DILocalVariable(name: "pred_ids", scope: !2, file: !1, line: 69, type: !7)
!18 = !DILocalVariable(name: "reachable", scope: !2, file: !1, line: 73, type: !7)
!19 = !DILocalVariable(name: "rpo_order", scope: !2, file: !1, line: 75, type: !7)
!20 = !DILocalVariable(name: "rpo_pos", scope: !2, file: !1, line: 76, type: !7)
!21 = !DILocalVariable(name: "idom", scope: !2, file: !1, line: 80, type: !7)
!22 = !DILocalVariable(name: "loop_headers", scope: !2, file: !1, line: 83, type: !7)
!23 = !DILocalVariable(name: "loop_offsets", scope: !2, file: !1, line: 84, type: !7)
!24 = !DILocalVariable(name: "loop_sizes", scope: !2, file: !1, line: 85, type: !7)
!25 = !DILocalVariable(name: "loop_body_ids", scope: !2, file: !1, line: 86, type: !7)
!26 = !DILocation(line: 49, column: 5, scope: !2)
!27 = !DILocation(line: 49, scope: !2)
!28 = !DILocation(line: 51, column: 9, scope: !2)
!29 = !DILocation(line: 54, column: 5, scope: !2)
!30 = !DILocation(line: 54, scope: !2)
!31 = !DILocation(line: 55, column: 5, scope: !2)
!32 = !DILocation(line: 55, scope: !2)
!33 = !DILocation(line: 56, column: 5, scope: !2)
!34 = !DILocation(line: 56, scope: !2)
!35 = !DILocation(line: 57, column: 5, scope: !2)
!36 = !DILocation(line: 58, column: 9, scope: !2)
!37 = !DILocation(line: 58, scope: !2)
!38 = !DILocation(line: 59, column: 9, scope: !2)
!39 = !DILocation(line: 59, scope: !2)
!40 = !DILocation(line: 62, column: 9, scope: !2)
!41 = !DILocation(line: 62, scope: !2)
!42 = !DILocation(line: 63, column: 9, scope: !2)
!43 = !DILocation(line: 63, scope: !2)
!44 = !DILocation(line: 67, column: 5, scope: !2)
!45 = !DILocation(line: 67, scope: !2)
!46 = !DILocation(line: 68, column: 5, scope: !2)
!47 = !DILocation(line: 68, scope: !2)
!48 = !DILocation(line: 69, column: 5, scope: !2)
!49 = !DILocation(line: 69, scope: !2)
!50 = !DILocation(line: 73, column: 5, scope: !2)
!51 = !DILocation(line: 73, scope: !2)
!52 = !DILocation(line: 75, column: 5, scope: !2)
!53 = !DILocation(line: 75, scope: !2)
!54 = !DILocation(line: 76, column: 5, scope: !2)
!55 = !DILocation(line: 76, scope: !2)
!56 = !DILocation(line: 80, column: 5, scope: !2)
!57 = !DILocation(line: 80, scope: !2)
!58 = !DILocation(line: 83, column: 5, scope: !2)
!59 = !DILocation(line: 83, scope: !2)
!60 = !DILocation(line: 84, column: 5, scope: !2)
!61 = !DILocation(line: 84, scope: !2)
!62 = !DILocation(line: 85, column: 5, scope: !2)
!63 = !DILocation(line: 85, scope: !2)
!64 = !DILocation(line: 86, column: 5, scope: !2)
!65 = !DILocation(line: 86, scope: !2)
!66 = !DILocation(line: 92, column: 5, scope: !2)
!67 = distinct !DISubprogram(name: "empty_cfg", linkageName: "empty_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 113, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "extract_succs", linkageName: "extract_succs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71}
!71 = !DILocalVariable(name: "count", scope: !69, file: !1, line: 149, type: !7)
!72 = !DILocation(line: 162, column: 13, scope: !69)
!73 = !DILocation(line: 141, column: 13, scope: !69)
!74 = !DILocation(line: 146, column: 13, scope: !69)
!75 = !DILocation(line: 149, column: 13, scope: !69)
!76 = !DILocation(line: 149, scope: !69)
!77 = !DILocation(line: 151, column: 19, scope: !69)
!78 = !DILocation(line: 152, column: 13, scope: !69)
!79 = !DILocation(line: 156, column: 13, scope: !69)
!80 = !DILocation(line: 154, column: 23, scope: !69)
!81 = !DILocation(line: 159, column: 13, scope: !69)
!82 = distinct !DISubprogram(name: "build_preds", linkageName: "build_preds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87}
!84 = !DILocalVariable(name: "offset", scope: !82, file: !1, line: 175, type: !7)
!85 = !DILocalVariable(name: "count", scope: !82, file: !1, line: 177, type: !7)
!86 = !DILocalVariable(name: "so", scope: !82, file: !1, line: 180, type: !7)
!87 = !DILocalVariable(name: "sc", scope: !82, file: !1, line: 181, type: !7)
!88 = !DILocation(line: 174, column: 5, scope: !82)
!89 = !DILocation(line: 175, column: 9, scope: !82)
!90 = !DILocation(line: 175, scope: !82)
!91 = !DILocation(line: 177, column: 9, scope: !82)
!92 = !DILocation(line: 177, scope: !82)
!93 = !DILocation(line: 179, column: 9, scope: !82)
!94 = !DILocation(line: 186, column: 21, scope: !82)
!95 = !DILocation(line: 180, column: 13, scope: !82)
!96 = !DILocation(line: 180, scope: !82)
!97 = !DILocation(line: 181, column: 13, scope: !82)
!98 = !DILocation(line: 181, scope: !82)
!99 = !DILocation(line: 182, column: 13, scope: !82)
!100 = !DILocation(line: 185, column: 27, scope: !82)
!101 = distinct !DISubprogram(name: "compute_reachable", linkageName: "compute_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107, !108, !109, !110}
!103 = !DILocalVariable(name: "reached", scope: !101, file: !1, line: 200, type: !7)
!104 = !DILocalVariable(name: "queue", scope: !101, file: !1, line: 209, type: !7)
!105 = !DILocalVariable(name: "front", scope: !101, file: !1, line: 211, type: !7)
!106 = !DILocalVariable(name: "steps", scope: !101, file: !1, line: 212, type: !7)
!107 = !DILocalVariable(name: "bid", scope: !101, file: !1, line: 218, type: !7)
!108 = !DILocalVariable(name: "so", scope: !101, file: !1, line: 220, type: !7)
!109 = !DILocalVariable(name: "sc", scope: !101, file: !1, line: 221, type: !7)
!110 = !DILocalVariable(name: "succ", scope: !101, file: !1, line: 223, type: !7)
!111 = !DILocation(line: 200, column: 5, scope: !101)
!112 = !DILocation(line: 200, scope: !101)
!113 = !DILocation(line: 201, column: 5, scope: !101)
!114 = !DILocation(line: 205, column: 9, scope: !101)
!115 = !DILocation(line: 207, column: 13, scope: !101)
!116 = !DILocation(line: 209, column: 5, scope: !101)
!117 = !DILocation(line: 209, scope: !101)
!118 = !DILocation(line: 211, column: 5, scope: !101)
!119 = !DILocation(line: 211, scope: !101)
!120 = !DILocation(line: 212, column: 5, scope: !101)
!121 = !DILocation(line: 212, scope: !101)
!122 = !DILocation(line: 213, column: 5, scope: !101)
!123 = !DILocation(line: 232, column: 5, scope: !101)
!124 = !DILocation(line: 215, column: 13, scope: !101)
!125 = !DILocation(line: 217, column: 15, scope: !101)
!126 = !DILocation(line: 218, column: 9, scope: !101)
!127 = !DILocation(line: 218, scope: !101)
!128 = !DILocation(line: 219, column: 15, scope: !101)
!129 = !DILocation(line: 220, column: 9, scope: !101)
!130 = !DILocation(line: 220, scope: !101)
!131 = !DILocation(line: 221, column: 9, scope: !101)
!132 = !DILocation(line: 221, scope: !101)
!133 = !DILocation(line: 222, column: 9, scope: !101)
!134 = !DILocation(line: 223, column: 13, scope: !101)
!135 = !DILocation(line: 223, scope: !101)
!136 = !DILocation(line: 226, column: 29, scope: !101)
!137 = distinct !DISubprogram(name: "compute_rpo", linkageName: "compute_rpo", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151}
!139 = !DILocalVariable(name: "visited", scope: !137, file: !1, line: 243, type: !7)
!140 = !DILocalVariable(name: "post_order", scope: !137, file: !1, line: 244, type: !7)
!141 = !DILocalVariable(name: "stack_bid", scope: !137, file: !1, line: 251, type: !7)
!142 = !DILocalVariable(name: "stack_idx", scope: !137, file: !1, line: 252, type: !7)
!143 = !DILocalVariable(name: "steps", scope: !137, file: !1, line: 259, type: !7)
!144 = !DILocalVariable(name: "top", scope: !137, file: !1, line: 265, type: !7)
!145 = !DILocalVariable(name: "bid", scope: !137, file: !1, line: 266, type: !7)
!146 = !DILocalVariable(name: "idx", scope: !137, file: !1, line: 267, type: !7)
!147 = !DILocalVariable(name: "so", scope: !137, file: !1, line: 268, type: !7)
!148 = !DILocalVariable(name: "sc", scope: !137, file: !1, line: 269, type: !7)
!149 = !DILocalVariable(name: "child", scope: !137, file: !1, line: 278, type: !7)
!150 = !DILocalVariable(name: "po_len", scope: !137, file: !1, line: 289, type: !7)
!151 = !DILocalVariable(name: "bid", scope: !137, file: !1, line: 291, type: !7)
!152 = !DILocation(line: 243, column: 5, scope: !137)
!153 = !DILocation(line: 243, scope: !137)
!154 = !DILocation(line: 244, column: 5, scope: !137)
!155 = !DILocation(line: 244, scope: !137)
!156 = !DILocation(line: 245, column: 5, scope: !137)
!157 = !DILocation(line: 251, column: 5, scope: !137)
!158 = !DILocation(line: 251, scope: !137)
!159 = !DILocation(line: 252, column: 5, scope: !137)
!160 = !DILocation(line: 252, scope: !137)
!161 = !DILocation(line: 254, column: 9, scope: !137)
!162 = !DILocation(line: 256, column: 13, scope: !137)
!163 = !DILocation(line: 259, column: 5, scope: !137)
!164 = !DILocation(line: 259, scope: !137)
!165 = !DILocation(line: 260, column: 5, scope: !137)
!166 = !DILocation(line: 289, column: 5, scope: !137)
!167 = !DILocation(line: 289, scope: !137)
!168 = !DILocation(line: 290, column: 5, scope: !137)
!169 = !DILocation(line: 262, column: 13, scope: !137)
!170 = !DILocation(line: 264, column: 15, scope: !137)
!171 = !DILocation(line: 265, column: 9, scope: !137)
!172 = !DILocation(line: 265, scope: !137)
!173 = !DILocation(line: 266, column: 9, scope: !137)
!174 = !DILocation(line: 266, scope: !137)
!175 = !DILocation(line: 267, column: 9, scope: !137)
!176 = !DILocation(line: 267, scope: !137)
!177 = !DILocation(line: 268, column: 9, scope: !137)
!178 = !DILocation(line: 268, scope: !137)
!179 = !DILocation(line: 269, column: 9, scope: !137)
!180 = !DILocation(line: 269, scope: !137)
!181 = !DILocation(line: 273, column: 23, scope: !137)
!182 = !DILocation(line: 274, column: 23, scope: !137)
!183 = !DILocation(line: 277, column: 23, scope: !137)
!184 = !DILocation(line: 278, column: 13, scope: !137)
!185 = !DILocation(line: 278, scope: !137)
!186 = !DILocation(line: 281, column: 29, scope: !137)
!187 = !DILocation(line: 291, column: 9, scope: !137)
!188 = !DILocation(line: 291, scope: !137)
!189 = !DILocation(line: 293, column: 17, scope: !137)
!190 = distinct !DISubprogram(name: "compute_dominators", linkageName: "compute_dominators", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195, !196, !197, !198, !199, !200, !201}
!192 = !DILocalVariable(name: "sentinel", scope: !190, file: !1, line: 304, type: !7)
!193 = !DILocalVariable(name: "idom", scope: !190, file: !1, line: 305, type: !7)
!194 = !DILocalVariable(name: "changed", scope: !190, file: !1, line: 314, type: !7)
!195 = !DILocalVariable(name: "outer_steps", scope: !190, file: !1, line: 315, type: !7)
!196 = !DILocalVariable(name: "bid", scope: !190, file: !1, line: 324, type: !7)
!197 = !DILocalVariable(name: "new_idom", scope: !190, file: !1, line: 329, type: !7)
!198 = !DILocalVariable(name: "po", scope: !190, file: !1, line: 330, type: !7)
!199 = !DILocalVariable(name: "pc", scope: !190, file: !1, line: 331, type: !7)
!200 = !DILocalVariable(name: "pred", scope: !190, file: !1, line: 333, type: !7)
!201 = !DILocalVariable(name: "pred", scope: !190, file: !1, line: 344, type: !7)
!202 = !DILocation(line: 304, column: 5, scope: !190)
!203 = !DILocation(line: 304, scope: !190)
!204 = !DILocation(line: 305, column: 5, scope: !190)
!205 = !DILocation(line: 305, scope: !190)
!206 = !DILocation(line: 306, column: 5, scope: !190)
!207 = !DILocation(line: 310, column: 9, scope: !190)
!208 = !DILocation(line: 313, column: 10, scope: !190)
!209 = !DILocation(line: 314, column: 5, scope: !190)
!210 = !DILocation(line: 314, scope: !190)
!211 = !DILocation(line: 315, column: 5, scope: !190)
!212 = !DILocation(line: 315, scope: !190)
!213 = !DILocation(line: 316, column: 5, scope: !190)
!214 = !DILocation(line: 358, column: 5, scope: !190)
!215 = !DILocation(line: 318, column: 13, scope: !190)
!216 = !DILocation(line: 320, column: 21, scope: !190)
!217 = !DILocation(line: 321, column: 17, scope: !190)
!218 = !DILocation(line: 323, column: 9, scope: !190)
!219 = !DILocation(line: 324, column: 13, scope: !190)
!220 = !DILocation(line: 324, scope: !190)
!221 = !DILocation(line: 354, column: 25, scope: !190)
!222 = !DILocation(line: 326, column: 17, scope: !190)
!223 = !DILocation(line: 329, column: 13, scope: !190)
!224 = !DILocation(line: 329, scope: !190)
!225 = !DILocation(line: 330, column: 13, scope: !190)
!226 = !DILocation(line: 330, scope: !190)
!227 = !DILocation(line: 331, column: 13, scope: !190)
!228 = !DILocation(line: 331, scope: !190)
!229 = !DILocation(line: 332, column: 13, scope: !190)
!230 = !DILocation(line: 333, column: 17, scope: !190)
!231 = !DILocation(line: 333, scope: !190)
!232 = !DILocation(line: 336, column: 21, scope: !190)
!233 = !DILocation(line: 335, column: 30, scope: !190)
!234 = !DILocation(line: 340, column: 17, scope: !190)
!235 = !DILocation(line: 343, column: 13, scope: !190)
!236 = !DILocation(line: 344, column: 17, scope: !190)
!237 = !DILocation(line: 344, scope: !190)
!238 = !DILocation(line: 349, column: 30, scope: !190)
!239 = !DILocation(line: 346, column: 21, scope: !190)
!240 = !DILocation(line: 353, column: 22, scope: !190)
!241 = distinct !DISubprogram(name: "detect_loops", linkageName: "detect_loops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245, !246, !247}
!243 = !DILocalVariable(name: "so", scope: !241, file: !1, line: 398, type: !7)
!244 = !DILocalVariable(name: "sc", scope: !241, file: !1, line: 399, type: !7)
!245 = !DILocalVariable(name: "target", scope: !241, file: !1, line: 401, type: !7)
!246 = !DILocalVariable(name: "body_offset", scope: !241, file: !1, line: 406, type: !7)
!247 = !DILocalVariable(name: "body_size", scope: !241, file: !1, line: 408, type: !7)
!248 = !DILocation(line: 383, column: 5, scope: !249)
!249 = distinct !DISubprogram(name: "intersect", linkageName: "intersect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252, !253}
!251 = !DILocalVariable(name: "fa", scope: !249, file: !1, line: 362, type: !7)
!252 = !DILocalVariable(name: "fb", scope: !249, file: !1, line: 363, type: !7)
!253 = !DILocalVariable(name: "steps", scope: !249, file: !1, line: 364, type: !7)
!254 = !DILocation(line: 397, column: 5, scope: !241)
!255 = !DILocation(line: 398, column: 9, scope: !241)
!256 = !DILocation(line: 398, scope: !241)
!257 = !DILocation(line: 399, column: 9, scope: !241)
!258 = !DILocation(line: 399, scope: !241)
!259 = !DILocation(line: 400, column: 9, scope: !241)
!260 = !DILocation(line: 408, column: 21, scope: !241)
!261 = !DILocation(line: 401, column: 13, scope: !241)
!262 = !DILocation(line: 401, scope: !241)
!263 = !DILocation(line: 406, column: 21, scope: !241)
!264 = !DILocation(line: 406, scope: !241)
!265 = !DILocation(line: 408, scope: !241)
!266 = distinct !DISubprogram(name: "pop_u64", linkageName: "pop_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !267)
!267 = !{!268, !269}
!268 = !DILocalVariable(name: "result", scope: !266, file: !1, line: 560, type: !7)
!269 = !DILocalVariable(name: "len", scope: !266, file: !1, line: 561, type: !7)
!270 = !DILocation(line: 552, column: 5, scope: !271)
!271 = distinct !DISubprogram(name: "is_reachable", linkageName: "is_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!272 = !DILocation(line: 560, column: 5, scope: !266)
!273 = !DILocation(line: 560, scope: !266)
!274 = !DILocation(line: 561, column: 5, scope: !266)
!275 = !DILocation(line: 561, scope: !266)
!276 = !DILocation(line: 563, column: 9, scope: !266)
!277 = !DILocation(line: 565, column: 5, scope: !266)
!278 = !DILocation(line: 568, column: 5, scope: !266)
!279 = !DILocation(line: 362, column: 5, scope: !249)
!280 = !DILocation(line: 362, scope: !249)
!281 = !DILocation(line: 363, column: 5, scope: !249)
!282 = !DILocation(line: 363, scope: !249)
!283 = !DILocation(line: 364, column: 5, scope: !249)
!284 = !DILocation(line: 364, scope: !249)
!285 = !DILocation(line: 365, column: 5, scope: !249)
!286 = !DILocation(line: 367, column: 13, scope: !249)
!287 = !DILocation(line: 369, column: 15, scope: !249)
!288 = !DILocation(line: 370, column: 9, scope: !249)
!289 = !DILocation(line: 371, column: 16, scope: !249)
!290 = !DILocation(line: 376, column: 9, scope: !249)
!291 = !DILocation(line: 373, column: 17, scope: !249)
!292 = !DILocation(line: 377, column: 16, scope: !249)
!293 = !DILocation(line: 379, column: 17, scope: !249)
!294 = distinct !DISubprogram(name: "dom_query", linkageName: "dom_query", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !295)
!295 = !{!296, !297}
!296 = !DILocalVariable(name: "cur", scope: !294, file: !1, line: 472, type: !7)
!297 = !DILocalVariable(name: "steps", scope: !294, file: !1, line: 473, type: !7)
!298 = !DILocation(line: 464, column: 5, scope: !299)
!299 = distinct !DISubprogram(name: "collect_loop_body", linkageName: "collect_loop_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !300)
!300 = !{!301, !302, !303, !304, !305, !306, !307, !308, !309}
!301 = !DILocalVariable(name: "in_loop", scope: !299, file: !1, line: 425, type: !7)
!302 = !DILocalVariable(name: "count", scope: !299, file: !1, line: 431, type: !7)
!303 = !DILocalVariable(name: "worklist", scope: !299, file: !1, line: 439, type: !7)
!304 = !DILocalVariable(name: "front", scope: !299, file: !1, line: 441, type: !7)
!305 = !DILocalVariable(name: "steps", scope: !299, file: !1, line: 442, type: !7)
!306 = !DILocalVariable(name: "bid", scope: !299, file: !1, line: 448, type: !7)
!307 = !DILocalVariable(name: "po", scope: !299, file: !1, line: 450, type: !7)
!308 = !DILocalVariable(name: "pc", scope: !299, file: !1, line: 451, type: !7)
!309 = !DILocalVariable(name: "pred", scope: !299, file: !1, line: 453, type: !7)
!310 = !DILocation(line: 470, column: 9, scope: !294)
!311 = !DILocation(line: 472, column: 5, scope: !294)
!312 = !DILocation(line: 472, scope: !294)
!313 = !DILocation(line: 473, column: 5, scope: !294)
!314 = !DILocation(line: 473, scope: !294)
!315 = !DILocation(line: 474, column: 5, scope: !294)
!316 = !DILocation(line: 487, column: 5, scope: !294)
!317 = !DILocation(line: 476, column: 13, scope: !294)
!318 = !DILocation(line: 478, column: 15, scope: !294)
!319 = !DILocation(line: 479, column: 13, scope: !294)
!320 = !DILocation(line: 481, column: 13, scope: !294)
!321 = !DILocation(line: 484, column: 13, scope: !294)
!322 = !DILocation(line: 425, column: 5, scope: !299)
!323 = !DILocation(line: 425, scope: !299)
!324 = !DILocation(line: 426, column: 5, scope: !299)
!325 = !DILocation(line: 429, column: 13, scope: !299)
!326 = !DILocation(line: 431, column: 5, scope: !299)
!327 = !DILocation(line: 431, scope: !299)
!328 = !DILocation(line: 433, column: 9, scope: !299)
!329 = !DILocation(line: 435, column: 13, scope: !299)
!330 = !DILocation(line: 437, column: 11, scope: !299)
!331 = !DILocation(line: 439, column: 5, scope: !299)
!332 = !DILocation(line: 439, scope: !299)
!333 = !DILocation(line: 441, column: 5, scope: !299)
!334 = !DILocation(line: 441, scope: !299)
!335 = !DILocation(line: 442, column: 5, scope: !299)
!336 = !DILocation(line: 442, scope: !299)
!337 = !DILocation(line: 443, column: 5, scope: !299)
!338 = !DILocation(line: 445, column: 13, scope: !299)
!339 = !DILocation(line: 447, column: 15, scope: !299)
!340 = !DILocation(line: 448, column: 9, scope: !299)
!341 = !DILocation(line: 448, scope: !299)
!342 = !DILocation(line: 449, column: 15, scope: !299)
!343 = !DILocation(line: 450, column: 9, scope: !299)
!344 = !DILocation(line: 450, scope: !299)
!345 = !DILocation(line: 451, column: 9, scope: !299)
!346 = !DILocation(line: 451, scope: !299)
!347 = !DILocation(line: 452, column: 9, scope: !299)
!348 = !DILocation(line: 453, column: 13, scope: !299)
!349 = !DILocation(line: 453, scope: !299)
!350 = !DILocation(line: 458, column: 27, scope: !299)
!351 = !DILocation(line: 456, column: 29, scope: !299)
!352 = distinct !DISubprogram(name: "get_preds", linkageName: "get_preds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !353)
!353 = !{!354, !355, !356}
!354 = !DILocalVariable(name: "result", scope: !352, file: !1, line: 495, type: !7)
!355 = !DILocalVariable(name: "off", scope: !352, file: !1, line: 499, type: !7)
!356 = !DILocalVariable(name: "cnt", scope: !352, file: !1, line: 500, type: !7)
!357 = !DILocation(line: 495, column: 5, scope: !352)
!358 = !DILocation(line: 495, scope: !352)
!359 = !DILocation(line: 497, column: 9, scope: !352)
!360 = !DILocation(line: 499, column: 5, scope: !352)
!361 = !DILocation(line: 499, scope: !352)
!362 = !DILocation(line: 500, column: 5, scope: !352)
!363 = !DILocation(line: 500, scope: !352)
!364 = !DILocation(line: 501, column: 5, scope: !352)
!365 = !DILocation(line: 504, column: 5, scope: !352)
!366 = distinct !DISubprogram(name: "get_succs", linkageName: "get_succs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !367)
!367 = !{!368, !369, !370}
!368 = !DILocalVariable(name: "result", scope: !366, file: !1, line: 508, type: !7)
!369 = !DILocalVariable(name: "off", scope: !366, file: !1, line: 512, type: !7)
!370 = !DILocalVariable(name: "cnt", scope: !366, file: !1, line: 513, type: !7)
!371 = !DILocation(line: 508, column: 5, scope: !366)
!372 = !DILocation(line: 508, scope: !366)
!373 = !DILocation(line: 510, column: 9, scope: !366)
!374 = !DILocation(line: 512, column: 5, scope: !366)
!375 = !DILocation(line: 512, scope: !366)
!376 = !DILocation(line: 513, column: 5, scope: !366)
!377 = !DILocation(line: 513, scope: !366)
!378 = !DILocation(line: 514, column: 5, scope: !366)
!379 = !DILocation(line: 517, column: 5, scope: !366)
!380 = distinct !DISubprogram(name: "dominates", linkageName: "dominates", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!381 = !DILocation(line: 521, column: 5, scope: !380)
!382 = distinct !DISubprogram(name: "is_loop_header", linkageName: "is_loop_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!383 = !DILocation(line: 525, column: 5, scope: !382)
!384 = !DILocation(line: 527, column: 13, scope: !382)
!385 = !DILocation(line: 530, column: 5, scope: !382)
!386 = distinct !DISubprogram(name: "get_loop_blocks", linkageName: "get_loop_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !387)
!387 = !{!388, !389, !390}
!388 = !DILocalVariable(name: "result", scope: !386, file: !1, line: 534, type: !7)
!389 = !DILocalVariable(name: "off", scope: !386, file: !1, line: 537, type: !7)
!390 = !DILocalVariable(name: "sz", scope: !386, file: !1, line: 538, type: !7)
!391 = !DILocation(line: 534, column: 5, scope: !386)
!392 = !DILocation(line: 534, scope: !386)
!393 = !DILocation(line: 535, column: 5, scope: !386)
!394 = !DILocation(line: 542, column: 13, scope: !386)
!395 = !DILocation(line: 545, column: 5, scope: !386)
!396 = !DILocation(line: 537, column: 13, scope: !386)
!397 = !DILocation(line: 537, scope: !386)
!398 = !DILocation(line: 538, column: 13, scope: !386)
!399 = !DILocation(line: 538, scope: !386)
!400 = !DILocation(line: 539, column: 13, scope: !386)
!401 = !DILocation(line: 550, column: 9, scope: !271)
!402 = distinct !DISubprogram(name: "cfg_analyze_edges", linkageName: "cfg_analyze_edges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !403)
!403 = !{!404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415}
!404 = !DILocalVariable(name: "pred_offsets", scope: !402, file: !1, line: 590, type: !7)
!405 = !DILocalVariable(name: "pred_counts", scope: !402, file: !1, line: 591, type: !7)
!406 = !DILocalVariable(name: "pred_ids", scope: !402, file: !1, line: 592, type: !7)
!407 = !DILocalVariable(name: "reachable", scope: !402, file: !1, line: 597, type: !7)
!408 = !DILocalVariable(name: "reach_count", scope: !402, file: !1, line: 598, type: !7)
!409 = !DILocalVariable(name: "rpo_order", scope: !402, file: !1, line: 607, type: !7)
!410 = !DILocalVariable(name: "rpo_pos", scope: !402, file: !1, line: 608, type: !7)
!411 = !DILocalVariable(name: "idom", scope: !402, file: !1, line: 611, type: !7)
!412 = !DILocalVariable(name: "loop_headers", scope: !402, file: !1, line: 613, type: !7)
!413 = !DILocalVariable(name: "loop_offsets", scope: !402, file: !1, line: 614, type: !7)
!414 = !DILocalVariable(name: "loop_sizes", scope: !402, file: !1, line: 615, type: !7)
!415 = !DILocalVariable(name: "loop_body_ids", scope: !402, file: !1, line: 616, type: !7)
!416 = !DILocation(line: 582, column: 21, scope: !402)
!417 = !DILocation(line: 583, column: 21, scope: !402)
!418 = !DILocation(line: 584, column: 26, scope: !402)
!419 = !DILocation(line: 586, column: 9, scope: !402)
!420 = !DILocation(line: 590, column: 5, scope: !402)
!421 = !DILocation(line: 590, scope: !402)
!422 = !DILocation(line: 591, column: 5, scope: !402)
!423 = !DILocation(line: 591, scope: !402)
!424 = !DILocation(line: 592, column: 5, scope: !402)
!425 = !DILocation(line: 592, scope: !402)
!426 = !DILocation(line: 597, column: 5, scope: !402)
!427 = !DILocation(line: 597, scope: !402)
!428 = !DILocation(line: 598, column: 5, scope: !402)
!429 = !DILocation(line: 598, scope: !402)
!430 = !DILocation(line: 599, column: 5, scope: !402)
!431 = !DILocation(line: 601, column: 25, scope: !402)
!432 = !DILocation(line: 604, column: 26, scope: !402)
!433 = !DILocation(line: 607, column: 5, scope: !402)
!434 = !DILocation(line: 607, scope: !402)
!435 = !DILocation(line: 608, column: 5, scope: !402)
!436 = !DILocation(line: 608, scope: !402)
!437 = !DILocation(line: 611, column: 5, scope: !402)
!438 = !DILocation(line: 611, scope: !402)
!439 = !DILocation(line: 613, column: 5, scope: !402)
!440 = !DILocation(line: 613, scope: !402)
!441 = !DILocation(line: 614, column: 5, scope: !402)
!442 = !DILocation(line: 614, scope: !402)
!443 = !DILocation(line: 615, column: 5, scope: !402)
!444 = !DILocation(line: 615, scope: !402)
!445 = !DILocation(line: 616, column: 5, scope: !402)
!446 = !DILocation(line: 616, scope: !402)
!447 = !DILocation(line: 621, column: 21, scope: !402)
!448 = distinct !DISubprogram(name: "cfg_result_blocks", linkageName: "cfg_result_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!449 = !DILocation(line: 624, column: 34, scope: !448)
!450 = distinct !DISubprogram(name: "cfg_result_loops", linkageName: "cfg_result_loops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!451 = !DILocation(line: 625, column: 33, scope: !450)
!452 = distinct !DISubprogram(name: "cfg_result_reachable", linkageName: "cfg_result_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!453 = !DILocation(line: 626, column: 37, scope: !452)
!454 = distinct !DISubprogram(name: "cfg_analyze_full", linkageName: "cfg_analyze_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !455)
!455 = !{!456, !457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467}
!456 = !DILocalVariable(name: "pred_offsets", scope: !454, file: !1, line: 641, type: !7)
!457 = !DILocalVariable(name: "pred_counts", scope: !454, file: !1, line: 642, type: !7)
!458 = !DILocalVariable(name: "pred_ids", scope: !454, file: !1, line: 643, type: !7)
!459 = !DILocalVariable(name: "reachable", scope: !454, file: !1, line: 647, type: !7)
!460 = !DILocalVariable(name: "reach_count", scope: !454, file: !1, line: 648, type: !7)
!461 = !DILocalVariable(name: "rpo_order", scope: !454, file: !1, line: 657, type: !7)
!462 = !DILocalVariable(name: "rpo_pos", scope: !454, file: !1, line: 658, type: !7)
!463 = !DILocalVariable(name: "idom", scope: !454, file: !1, line: 664, type: !7)
!464 = !DILocalVariable(name: "loop_headers", scope: !454, file: !1, line: 666, type: !7)
!465 = !DILocalVariable(name: "loop_offsets", scope: !454, file: !1, line: 667, type: !7)
!466 = !DILocalVariable(name: "loop_sizes", scope: !454, file: !1, line: 668, type: !7)
!467 = !DILocalVariable(name: "loop_body_ids", scope: !454, file: !1, line: 669, type: !7)
!468 = !DILocation(line: 634, column: 21, scope: !454)
!469 = !DILocation(line: 635, column: 21, scope: !454)
!470 = !DILocation(line: 636, column: 26, scope: !454)
!471 = !DILocation(line: 638, column: 9, scope: !454)
!472 = !DILocation(line: 641, column: 5, scope: !454)
!473 = !DILocation(line: 641, scope: !454)
!474 = !DILocation(line: 642, column: 5, scope: !454)
!475 = !DILocation(line: 642, scope: !454)
!476 = !DILocation(line: 643, column: 5, scope: !454)
!477 = !DILocation(line: 643, scope: !454)
!478 = !DILocation(line: 647, column: 5, scope: !454)
!479 = !DILocation(line: 647, scope: !454)
!480 = !DILocation(line: 648, column: 5, scope: !454)
!481 = !DILocation(line: 648, scope: !454)
!482 = !DILocation(line: 649, column: 5, scope: !454)
!483 = !DILocation(line: 651, column: 25, scope: !454)
!484 = !DILocation(line: 655, column: 26, scope: !454)
!485 = !DILocation(line: 657, column: 5, scope: !454)
!486 = !DILocation(line: 657, scope: !454)
!487 = !DILocation(line: 658, column: 5, scope: !454)
!488 = !DILocation(line: 658, scope: !454)
!489 = !DILocation(line: 661, column: 5, scope: !454)
!490 = !DILocation(line: 664, column: 5, scope: !454)
!491 = !DILocation(line: 664, scope: !454)
!492 = !DILocation(line: 666, column: 5, scope: !454)
!493 = !DILocation(line: 666, scope: !454)
!494 = !DILocation(line: 667, column: 5, scope: !454)
!495 = !DILocation(line: 667, scope: !454)
!496 = !DILocation(line: 668, column: 5, scope: !454)
!497 = !DILocation(line: 668, scope: !454)
!498 = !DILocation(line: 669, column: 5, scope: !454)
!499 = !DILocation(line: 669, scope: !454)
!500 = !DILocation(line: 674, column: 21, scope: !454)

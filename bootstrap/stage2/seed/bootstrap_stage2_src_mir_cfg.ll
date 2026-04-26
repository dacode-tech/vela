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

match.end:                                        ; preds = %match.next57
  %match.val = load i64, ptr %match.res, align 8, !dbg !73
  ret i64 %match.val, !dbg !73

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !68
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !68
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !68
  %out2 = load i64, ptr %out, align 8, !dbg !68
  %xm.ptr3 = inttoptr i64 %payload to ptr, !dbg !68
  %fget4 = call i64 @GotoMirTermKind.__field_get_target(ptr %xm.ptr3), !dbg !68
  %call = call i64 @List.push(i64 %out2, i64 %fget4), !dbg !68
  ret i64 1, !dbg !74

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirTermKind.Branch(), !dbg !74
  %ctag.ptr7 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr6, i32 0, i32 0, !dbg !74
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !74
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !74
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !74
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !74

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %fget to ptr, !dbg !74
  %pay.ptr13 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr212, i32 0, i32 1, !dbg !74
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !74
  %out15 = load i64, ptr %out, align 8, !dbg !74
  %xm.ptr16 = inttoptr i64 %payload14 to ptr, !dbg !74
  %fget17 = call i64 @BranchMirTermKind.__field_get_then_block(ptr %xm.ptr16), !dbg !74
  %call18 = call i64 @List.push(i64 %out15, i64 %fget17), !dbg !74
  %out19 = load i64, ptr %out, align 8, !dbg !74
  %xm.ptr20 = inttoptr i64 %payload14 to ptr, !dbg !74
  %fget21 = call i64 @BranchMirTermKind.__field_get_else_block(ptr %xm.ptr20), !dbg !74
  %call22 = call i64 @List.push(i64 %out19, i64 %fget21), !dbg !74
  ret i64 2, !dbg !75

match.next11:                                     ; preds = %match.next
  %ctor.ptr24 = call ptr @MirTermKind.Switch(), !dbg !75
  %ctag.ptr25 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr24, i32 0, i32 0, !dbg !75
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !75
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !75
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !75
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !75

match.arm23:                                      ; preds = %match.next11
  %subj.ptr230 = inttoptr i64 %fget to ptr, !dbg !75
  %pay.ptr31 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr230, i32 0, i32 1, !dbg !75
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !75
  %count = alloca i64, align 8, !dbg !76
  store i64 0, ptr %count, align 8, !dbg !76
    #dbg_declare(ptr %count, !71, !DIExpression(), !77)
  %out33 = load i64, ptr %out, align 8, !dbg !76
  %xm.ptr34 = inttoptr i64 %payload32 to ptr, !dbg !76
  %fget35 = call i64 @SwitchMirTermKind.__field_get_otherwise(ptr %xm.ptr34), !dbg !76
  %call36 = call i64 @List.push(i64 %out33, i64 %fget35), !dbg !76
  %count37 = load i64, ptr %count, align 8, !dbg !78
  %add = add i64 %count37, 1, !dbg !78
  store i64 %add, ptr %count, align 8, !dbg !78
  %xm.ptr38 = inttoptr i64 %payload32 to ptr, !dbg !79
  %fget39 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr38), !dbg !79
  %call40 = call i64 @List.len(i64 %fget39), !dbg !79
  %i = alloca i64, align 8, !dbg !79
  store i64 0, ptr %i, align 8, !dbg !79
  br label %for.cond, !dbg !79

match.next29:                                     ; preds = %match.next11
  %ctor.ptr52 = call ptr @MirTermKind.Return(), !dbg !80
  %ctag.ptr53 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr52, i32 0, i32 0, !dbg !80
  %ctag.i854 = load i8, ptr %ctag.ptr53, align 1, !dbg !80
  %ctag55 = zext i8 %ctag.i854 to i64, !dbg !80
  %match.cmp56 = icmp eq i64 %tag, %ctag55, !dbg !80
  br i1 %match.cmp56, label %match.arm51, label %match.next57, !dbg !80

for.cond:                                         ; preds = %for.inc, %match.arm23
  %i41 = load i64, ptr %i, align 8, !dbg !79
  %cmp = icmp slt i64 %i41, %call40, !dbg !79
  br i1 %cmp, label %for.body, label %for.end, !dbg !79

for.body:                                         ; preds = %for.cond
  %xm.ptr42 = inttoptr i64 %payload32 to ptr, !dbg !81
  %fget43 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr42), !dbg !81
  %i44 = load i64, ptr %i, align 8, !dbg !81
  %idx = call i64 @List.__index(i64 %fget43, i64 %i44), !dbg !81
  %tgt = alloca i64, align 8, !dbg !81
  store i64 %idx, ptr %tgt, align 8, !dbg !81
    #dbg_declare(ptr %tgt, !72, !DIExpression(), !82)
  %out45 = load i64, ptr %out, align 8, !dbg !81
  %call46 = call i64 @SwitchTargetMirTermKind.__field_get_block(i64 %idx), !dbg !81
  %call47 = call i64 @List.push(i64 %out45, i64 %call46), !dbg !81
  %count48 = load i64, ptr %count, align 8, !dbg !83
  %add49 = add i64 %count48, 1, !dbg !83
  store i64 %add49, ptr %count, align 8, !dbg !83
  br label %for.inc, !dbg !83

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !83
  %i.next = add i64 %i.cur, 1, !dbg !83
  store i64 %i.next, ptr %i, align 8, !dbg !83
  br label %for.cond, !dbg !83

for.end:                                          ; preds = %for.cond
  %count50 = load i64, ptr %count, align 8, !dbg !80
  ret i64 %count50, !dbg !80

match.arm51:                                      ; preds = %match.next29
  %subj.ptr258 = inttoptr i64 %fget to ptr, !dbg !80
  %pay.ptr59 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr258, i32 0, i32 1, !dbg !80
  %payload60 = load i64, ptr %pay.ptr59, align 8, !dbg !80
  ret i64 0, !dbg !84

match.next57:                                     ; preds = %match.next29
  %ctor.ptr62 = call ptr @MirTermKind.Unreachable(), !dbg !84
  %ctag.ptr63 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr62, i32 0, i32 0, !dbg !84
  %ctag.i864 = load i8, ptr %ctag.ptr63, align 1, !dbg !84
  %ctag65 = zext i8 %ctag.i864 to i64, !dbg !84
  %match.cmp66 = icmp eq i64 %tag, %ctag65, !dbg !84
  br i1 %match.cmp66, label %match.arm61, label %match.end, !dbg !84

match.arm61:                                      ; preds = %match.next57
  ret i64 0, !dbg !73
}

define internal void @build_preds(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6) !dbg !85 {
entry:
  %n = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %n, align 8, !dbg !73
  %s_off = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %s_off, align 8, !dbg !73
  %s_cnt = alloca ptr, align 8, !dbg !73
  store ptr %2, ptr %s_cnt, align 8, !dbg !73
  %s_ids = alloca ptr, align 8, !dbg !73
  store ptr %3, ptr %s_ids, align 8, !dbg !73
  %p_off = alloca ptr, align 8, !dbg !73
  store ptr %4, ptr %p_off, align 8, !dbg !73
  %p_cnt = alloca ptr, align 8, !dbg !73
  store ptr %5, ptr %p_cnt, align 8, !dbg !73
  %p_ids = alloca ptr, align 8, !dbg !73
  store ptr %6, ptr %p_ids, align 8, !dbg !73
  %n1 = load i64, ptr %n, align 8, !dbg !91
  %bid = alloca i64, align 8, !dbg !91
  store i64 0, ptr %bid, align 8, !dbg !91
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !91
  %cmp = icmp slt i64 %i, %n1, !dbg !91
  br i1 %cmp, label %for.body, label %for.end, !dbg !91

for.body:                                         ; preds = %for.cond
  %p_ids2 = load i64, ptr %p_ids, align 8, !dbg !92
  %call = call i64 @List.len(i64 %p_ids2), !dbg !92
  %offset = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %offset, align 8, !dbg !92
    #dbg_declare(ptr %offset, !87, !DIExpression(), !93)
  %p_off3 = load i64, ptr %p_off, align 8, !dbg !92
  %call4 = call i64 @List.push(i64 %p_off3, i64 %call), !dbg !92
  %count = alloca i64, align 8, !dbg !94
  store i64 0, ptr %count, align 8, !dbg !94
    #dbg_declare(ptr %count, !88, !DIExpression(), !95)
  %n5 = load i64, ptr %n, align 8, !dbg !96
  %src = alloca i64, align 8, !dbg !96
  store i64 0, ptr %src, align 8, !dbg !96
  br label %for.cond6, !dbg !96

for.inc:                                          ; preds = %for.end9
  %i.cur37 = load i64, ptr %bid, align 8, !dbg !97
  %i.next38 = add i64 %i.cur37, 1, !dbg !97
  store i64 %i.next38, ptr %bid, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.end:                                          ; preds = %for.cond
  ret void, !dbg !97

for.cond6:                                        ; preds = %for.inc8, %for.body
  %i10 = load i64, ptr %src, align 8, !dbg !96
  %cmp11 = icmp slt i64 %i10, %n5, !dbg !96
  br i1 %cmp11, label %for.body7, label %for.end9, !dbg !96

for.body7:                                        ; preds = %for.cond6
  %s_off12 = load i64, ptr %s_off, align 8, !dbg !98
  %src13 = load i64, ptr %src, align 8, !dbg !98
  %idx = call i64 @List.__index(i64 %s_off12, i64 %src13), !dbg !98
  %so = alloca i64, align 8, !dbg !98
  store i64 %idx, ptr %so, align 8, !dbg !98
    #dbg_declare(ptr %so, !89, !DIExpression(), !99)
  %s_cnt14 = load i64, ptr %s_cnt, align 8, !dbg !100
  %src15 = load i64, ptr %src, align 8, !dbg !100
  %idx16 = call i64 @List.__index(i64 %s_cnt14, i64 %src15), !dbg !100
  %sc = alloca i64, align 8, !dbg !100
  store i64 %idx16, ptr %sc, align 8, !dbg !100
    #dbg_declare(ptr %sc, !90, !DIExpression(), !101)
  %j = alloca i64, align 8, !dbg !102
  store i64 0, ptr %j, align 8, !dbg !102
  br label %for.cond17, !dbg !102

for.inc8:                                         ; preds = %for.end20
  %i.cur32 = load i64, ptr %src, align 8, !dbg !97
  %i.next33 = add i64 %i.cur32, 1, !dbg !97
  store i64 %i.next33, ptr %src, align 8, !dbg !97
  br label %for.cond6, !dbg !97

for.end9:                                         ; preds = %for.cond6
  %p_cnt34 = load i64, ptr %p_cnt, align 8, !dbg !97
  %count35 = load i64, ptr %count, align 8, !dbg !97
  %call36 = call i64 @List.push(i64 %p_cnt34, i64 %count35), !dbg !97
  br label %for.inc, !dbg !97

for.cond17:                                       ; preds = %for.inc19, %for.body7
  %i21 = load i64, ptr %j, align 8, !dbg !102
  %cmp22 = icmp slt i64 %i21, %idx16, !dbg !102
  br i1 %cmp22, label %for.body18, label %for.end20, !dbg !102

for.body18:                                       ; preds = %for.cond17
  %s_ids23 = load i64, ptr %s_ids, align 8, !dbg !102
  %j24 = load i64, ptr %j, align 8, !dbg !102
  %add = add i64 %idx, %j24, !dbg !102
  %idx25 = call i64 @List.__index(i64 %s_ids23, i64 %add), !dbg !102
  %bid26 = load i64, ptr %bid, align 8, !dbg !102
  %eq = icmp eq i64 %idx25, %bid26, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

for.inc19:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !97
  %i.next = add i64 %i.cur, 1, !dbg !97
  store i64 %i.next, ptr %j, align 8, !dbg !97
  br label %for.cond17, !dbg !97

for.end20:                                        ; preds = %for.cond17
  br label %for.inc8, !dbg !97

then:                                             ; preds = %for.body18
  %p_ids27 = load i64, ptr %p_ids, align 8, !dbg !102
  %src28 = load i64, ptr %src, align 8, !dbg !102
  %call29 = call i64 @List.push(i64 %p_ids27, i64 %src28), !dbg !102
  %count30 = load i64, ptr %count, align 8, !dbg !103
  %add31 = add i64 %count30, 1, !dbg !103
  store i64 %add31, ptr %count, align 8, !dbg !103
  br label %merge, !dbg !97

else:                                             ; preds = %for.body18
  br label %merge, !dbg !97

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !97
  br label %for.inc19, !dbg !97
}

define internal ptr @compute_reachable(i64 %0, ptr %1, ptr %2, ptr %3) !dbg !104 {
entry:
  %n = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %n, align 8, !dbg !97
  %s_off = alloca ptr, align 8, !dbg !97
  store ptr %1, ptr %s_off, align 8, !dbg !97
  %s_cnt = alloca ptr, align 8, !dbg !97
  store ptr %2, ptr %s_cnt, align 8, !dbg !97
  %s_ids = alloca ptr, align 8, !dbg !97
  store ptr %3, ptr %s_ids, align 8, !dbg !97
  %reached = alloca i64, align 8, !dbg !114
  %call = call i64 @List.new(), !dbg !114
  store i64 %call, ptr %reached, align 8, !dbg !114
    #dbg_declare(ptr %reached, !106, !DIExpression(), !115)
  %n1 = load i64, ptr %n, align 8, !dbg !116
  %i = alloca i64, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !116
  %cmp = icmp slt i64 %i2, %n1, !dbg !116
  br i1 %cmp, label %for.body, label %for.end, !dbg !116

for.body:                                         ; preds = %for.cond
  %reached3 = load i64, ptr %reached, align 8, !dbg !116
  %call4 = call i64 @List.push(i64 %reached3, i64 0), !dbg !116
  br label %for.inc, !dbg !116

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !116
  %i.next = add i64 %i.cur, 1, !dbg !116
  store i64 %i.next, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.end:                                          ; preds = %for.cond
  %n5 = load i64, ptr %n, align 8, !dbg !116
  %eq = icmp eq i64 %n5, 0, !dbg !116
  %eq.i64 = zext i1 %eq to i64, !dbg !116
  %cond = trunc i64 %eq.i64 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %for.end
  %reached6 = load i64, ptr %reached, align 8, !dbg !117
  %ret.ptr = inttoptr i64 %reached6 to ptr, !dbg !117
  ret ptr %ret.ptr, !dbg !117

else:                                             ; preds = %for.end
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %reached7 = load i64, ptr %reached, align 8, !dbg !118
  %n8 = load i64, ptr %n, align 8, !dbg !118
  %call9 = call i64 @set_bool(i64 %reached7, i64 0, i64 1, i64 %n8), !dbg !118
  store i64 %call9, ptr %reached, align 8, !dbg !118
  %queue = alloca i64, align 8, !dbg !119
  %call10 = call i64 @List.new(), !dbg !119
  store i64 %call10, ptr %queue, align 8, !dbg !119
    #dbg_declare(ptr %queue, !107, !DIExpression(), !120)
  %queue11 = load i64, ptr %queue, align 8, !dbg !119
  %call12 = call i64 @List.push(i64 %queue11, i64 0), !dbg !119
  %front = alloca i64, align 8, !dbg !121
  store i64 0, ptr %front, align 8, !dbg !121
    #dbg_declare(ptr %front, !108, !DIExpression(), !122)
  %steps = alloca i64, align 8, !dbg !123
  store i64 0, ptr %steps, align 8, !dbg !123
    #dbg_declare(ptr %steps, !109, !DIExpression(), !124)
  br label %while.cond, !dbg !125

while.cond:                                       ; preds = %for.end34, %merge
  %front13 = load i64, ptr %front, align 8, !dbg !125
  %queue14 = load i64, ptr %queue, align 8, !dbg !125
  %call15 = call i64 @List.len(i64 %queue14), !dbg !125
  %lt = icmp slt i64 %front13, %call15, !dbg !125
  %lt.i64 = zext i1 %lt to i64, !dbg !125
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !125
  br i1 %cond16, label %while.body, label %while.end, !dbg !125

while.body:                                       ; preds = %while.cond
  %steps17 = load i64, ptr %steps, align 8, !dbg !125
  %gt = icmp sgt i64 %steps17, 100000, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond18, label %then19, label %else20, !dbg !125

while.end:                                        ; preds = %then19, %while.cond
  %reached63 = load i64, ptr %reached, align 8, !dbg !126
  %ret.ptr64 = inttoptr i64 %reached63 to ptr, !dbg !126
  ret ptr %ret.ptr64, !dbg !126

then19:                                           ; preds = %while.body
  br label %while.end, !dbg !127

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !127

merge21:                                          ; preds = %else20, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else20 ], !dbg !127
  %steps22 = load i64, ptr %steps, align 8, !dbg !128
  %add = add i64 %steps22, 1, !dbg !128
  store i64 %add, ptr %steps, align 8, !dbg !128
  %queue23 = load i64, ptr %queue, align 8, !dbg !129
  %front24 = load i64, ptr %front, align 8, !dbg !129
  %idx = call i64 @List.__index(i64 %queue23, i64 %front24), !dbg !129
  %bid = alloca i64, align 8, !dbg !129
  store i64 %idx, ptr %bid, align 8, !dbg !129
    #dbg_declare(ptr %bid, !110, !DIExpression(), !130)
  %front25 = load i64, ptr %front, align 8, !dbg !131
  %add26 = add i64 %front25, 1, !dbg !131
  store i64 %add26, ptr %front, align 8, !dbg !131
  %s_off27 = load i64, ptr %s_off, align 8, !dbg !132
  %idx28 = call i64 @List.__index(i64 %s_off27, i64 %idx), !dbg !132
  %so = alloca i64, align 8, !dbg !132
  store i64 %idx28, ptr %so, align 8, !dbg !132
    #dbg_declare(ptr %so, !111, !DIExpression(), !133)
  %s_cnt29 = load i64, ptr %s_cnt, align 8, !dbg !134
  %idx30 = call i64 @List.__index(i64 %s_cnt29, i64 %idx), !dbg !134
  %sc = alloca i64, align 8, !dbg !134
  store i64 %idx30, ptr %sc, align 8, !dbg !134
    #dbg_declare(ptr %sc, !112, !DIExpression(), !135)
  %j = alloca i64, align 8, !dbg !136
  store i64 0, ptr %j, align 8, !dbg !136
  br label %for.cond31, !dbg !136

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !127

for.cond31:                                       ; preds = %for.inc33, %merge21
  %i35 = load i64, ptr %j, align 8, !dbg !136
  %cmp36 = icmp slt i64 %i35, %idx30, !dbg !136
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !136

for.body32:                                       ; preds = %for.cond31
  %s_ids37 = load i64, ptr %s_ids, align 8, !dbg !137
  %j38 = load i64, ptr %j, align 8, !dbg !137
  %add39 = add i64 %idx28, %j38, !dbg !137
  %idx40 = call i64 @List.__index(i64 %s_ids37, i64 %add39), !dbg !137
  %succ = alloca i64, align 8, !dbg !137
  store i64 %idx40, ptr %succ, align 8, !dbg !137
    #dbg_declare(ptr %succ, !113, !DIExpression(), !138)
  %n41 = load i64, ptr %n, align 8, !dbg !137
  %lt42 = icmp slt i64 %idx40, %n41, !dbg !137
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !137
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !137
  br i1 %cond44, label %then45, label %else46, !dbg !137

for.inc33:                                        ; preds = %merge47
  %i.cur61 = load i64, ptr %j, align 8, !dbg !139
  %i.next62 = add i64 %i.cur61, 1, !dbg !139
  store i64 %i.next62, ptr %j, align 8, !dbg !139
  br label %for.cond31, !dbg !139

for.end34:                                        ; preds = %for.cond31
  br label %while.cond, !dbg !139

then45:                                           ; preds = %for.body32
  %reached48 = load i64, ptr %reached, align 8, !dbg !137
  %idx49 = call i64 @List.__index(i64 %reached48, i64 %idx40), !dbg !137
  %not.cmp = icmp eq i64 %idx49, 0, !dbg !137
  %not = zext i1 %not.cmp to i64, !dbg !137
  %cond50 = trunc i64 %not to i1, !dbg !137
  br i1 %cond50, label %then51, label %else52, !dbg !137

else46:                                           ; preds = %for.body32
  br label %merge47, !dbg !139

merge47:                                          ; preds = %else46, %merge53
  %ifval60 = phi i64 [ %ifval59, %merge53 ], [ 0, %else46 ], !dbg !139
  br label %for.inc33, !dbg !139

then51:                                           ; preds = %then45
  %reached54 = load i64, ptr %reached, align 8, !dbg !139
  %n55 = load i64, ptr %n, align 8, !dbg !139
  %call56 = call i64 @set_bool(i64 %reached54, i64 %idx40, i64 1, i64 %n55), !dbg !139
  store i64 %call56, ptr %reached, align 8, !dbg !139
  %queue57 = load i64, ptr %queue, align 8, !dbg !139
  %call58 = call i64 @List.push(i64 %queue57, i64 %idx40), !dbg !139
  br label %merge53, !dbg !139

else52:                                           ; preds = %then45
  br label %merge53, !dbg !139

merge53:                                          ; preds = %else52, %then51
  %ifval59 = phi i64 [ %call58, %then51 ], [ 0, %else52 ], !dbg !139
  br label %merge47, !dbg !139
}

define internal void @compute_rpo(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5) !dbg !140 {
entry:
  %n = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %n, align 8, !dbg !126
  %s_off = alloca ptr, align 8, !dbg !126
  store ptr %1, ptr %s_off, align 8, !dbg !126
  %s_cnt = alloca ptr, align 8, !dbg !126
  store ptr %2, ptr %s_cnt, align 8, !dbg !126
  %s_ids = alloca ptr, align 8, !dbg !126
  store ptr %3, ptr %s_ids, align 8, !dbg !126
  %rpo_order = alloca ptr, align 8, !dbg !126
  store ptr %4, ptr %rpo_order, align 8, !dbg !126
  %rpo_pos = alloca ptr, align 8, !dbg !126
  store ptr %5, ptr %rpo_pos, align 8, !dbg !126
  %visited = alloca i64, align 8, !dbg !155
  %call = call i64 @List.new(), !dbg !155
  store i64 %call, ptr %visited, align 8, !dbg !155
    #dbg_declare(ptr %visited, !142, !DIExpression(), !156)
  %post_order = alloca i64, align 8, !dbg !157
  %call1 = call i64 @List.new(), !dbg !157
  store i64 %call1, ptr %post_order, align 8, !dbg !157
    #dbg_declare(ptr %post_order, !143, !DIExpression(), !158)
  %n2 = load i64, ptr %n, align 8, !dbg !159
  %i = alloca i64, align 8, !dbg !159
  store i64 0, ptr %i, align 8, !dbg !159
  br label %for.cond, !dbg !159

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !159
  %cmp = icmp slt i64 %i3, %n2, !dbg !159
  br i1 %cmp, label %for.body, label %for.end, !dbg !159

for.body:                                         ; preds = %for.cond
  %visited4 = load i64, ptr %visited, align 8, !dbg !159
  %call5 = call i64 @List.push(i64 %visited4, i64 0), !dbg !159
  %rpo_pos6 = load i64, ptr %rpo_pos, align 8, !dbg !159
  %n7 = load i64, ptr %n, align 8, !dbg !159
  %call8 = call i64 @List.push(i64 %rpo_pos6, i64 %n7), !dbg !159
  br label %for.inc, !dbg !159

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !159
  %i.next = add i64 %i.cur, 1, !dbg !159
  store i64 %i.next, ptr %i, align 8, !dbg !159
  br label %for.cond, !dbg !159

for.end:                                          ; preds = %for.cond
  %stack_bid = alloca i64, align 8, !dbg !160
  %call9 = call i64 @List.new(), !dbg !160
  store i64 %call9, ptr %stack_bid, align 8, !dbg !160
    #dbg_declare(ptr %stack_bid, !144, !DIExpression(), !161)
  %stack_idx = alloca i64, align 8, !dbg !162
  %call10 = call i64 @List.new(), !dbg !162
  store i64 %call10, ptr %stack_idx, align 8, !dbg !162
    #dbg_declare(ptr %stack_idx, !145, !DIExpression(), !163)
  %n11 = load i64, ptr %n, align 8, !dbg !162
  %eq = icmp eq i64 %n11, 0, !dbg !162
  %eq.i64 = zext i1 %eq to i64, !dbg !162
  %cond = trunc i64 %eq.i64 to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

then:                                             ; preds = %for.end
  ret void, !dbg !164

else:                                             ; preds = %for.end
  br label %merge, !dbg !164

merge:                                            ; preds = %else
  %visited12 = load i64, ptr %visited, align 8, !dbg !165
  %n13 = load i64, ptr %n, align 8, !dbg !165
  %call14 = call i64 @set_bool(i64 %visited12, i64 0, i64 1, i64 %n13), !dbg !165
  store i64 %call14, ptr %visited, align 8, !dbg !165
  %stack_bid15 = load i64, ptr %stack_bid, align 8, !dbg !165
  %call16 = call i64 @List.push(i64 %stack_bid15, i64 0), !dbg !165
  %stack_idx17 = load i64, ptr %stack_idx, align 8, !dbg !165
  %call18 = call i64 @List.push(i64 %stack_idx17, i64 0), !dbg !165
  %steps = alloca i64, align 8, !dbg !166
  store i64 0, ptr %steps, align 8, !dbg !166
    #dbg_declare(ptr %steps, !146, !DIExpression(), !167)
  br label %while.cond, !dbg !168

while.cond:                                       ; preds = %merge43, %merge
  %stack_bid19 = load i64, ptr %stack_bid, align 8, !dbg !168
  %call20 = call i64 @List.len(i64 %stack_bid19), !dbg !168
  %gt = icmp sgt i64 %call20, 0, !dbg !168
  %gt.i64 = zext i1 %gt to i64, !dbg !168
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !168
  br i1 %cond21, label %while.body, label %while.end, !dbg !168

while.body:                                       ; preds = %while.cond
  %steps22 = load i64, ptr %steps, align 8, !dbg !168
  %gt23 = icmp sgt i64 %steps22, 100000, !dbg !168
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !168
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !168
  br i1 %cond25, label %then26, label %else27, !dbg !168

while.end:                                        ; preds = %then26, %while.cond
  %post_order81 = load i64, ptr %post_order, align 8, !dbg !169
  %call82 = call i64 @List.len(i64 %post_order81), !dbg !169
  %po_len = alloca i64, align 8, !dbg !169
  store i64 %call82, ptr %po_len, align 8, !dbg !169
    #dbg_declare(ptr %po_len, !153, !DIExpression(), !170)
  %i83 = alloca i64, align 8, !dbg !171
  store i64 0, ptr %i83, align 8, !dbg !171
  br label %for.cond84, !dbg !171

then26:                                           ; preds = %while.body
  br label %while.end, !dbg !172

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !172

merge28:                                          ; preds = %else27, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !172
  %steps29 = load i64, ptr %steps, align 8, !dbg !173
  %add = add i64 %steps29, 1, !dbg !173
  store i64 %add, ptr %steps, align 8, !dbg !173
  %stack_bid30 = load i64, ptr %stack_bid, align 8, !dbg !174
  %call31 = call i64 @List.len(i64 %stack_bid30), !dbg !174
  %sub = sub i64 %call31, 1, !dbg !174
  %top = alloca i64, align 8, !dbg !174
  store i64 %sub, ptr %top, align 8, !dbg !174
    #dbg_declare(ptr %top, !147, !DIExpression(), !175)
  %stack_bid32 = load i64, ptr %stack_bid, align 8, !dbg !176
  %idx = call i64 @List.__index(i64 %stack_bid32, i64 %sub), !dbg !176
  %bid = alloca i64, align 8, !dbg !176
  store i64 %idx, ptr %bid, align 8, !dbg !176
    #dbg_declare(ptr %bid, !148, !DIExpression(), !177)
  %stack_idx33 = load i64, ptr %stack_idx, align 8, !dbg !178
  %idx34 = call i64 @List.__index(i64 %stack_idx33, i64 %sub), !dbg !178
  %idx35 = alloca i64, align 8, !dbg !178
  store i64 %idx34, ptr %idx35, align 8, !dbg !178
    #dbg_declare(ptr %idx35, !149, !DIExpression(), !179)
  %s_off36 = load i64, ptr %s_off, align 8, !dbg !180
  %idx37 = call i64 @List.__index(i64 %s_off36, i64 %idx), !dbg !180
  %so = alloca i64, align 8, !dbg !180
  store i64 %idx37, ptr %so, align 8, !dbg !180
    #dbg_declare(ptr %so, !150, !DIExpression(), !181)
  %s_cnt38 = load i64, ptr %s_cnt, align 8, !dbg !182
  %idx39 = call i64 @List.__index(i64 %s_cnt38, i64 %idx), !dbg !182
  %sc = alloca i64, align 8, !dbg !182
  store i64 %idx39, ptr %sc, align 8, !dbg !182
    #dbg_declare(ptr %sc, !151, !DIExpression(), !183)
  %ge = icmp sge i64 %idx34, %idx39, !dbg !182
  %ge.i64 = zext i1 %ge to i64, !dbg !182
  %cond40 = trunc i64 %ge.i64 to i1, !dbg !182
  br i1 %cond40, label %then41, label %else42, !dbg !182

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !172

then41:                                           ; preds = %merge28
  %post_order44 = load i64, ptr %post_order, align 8, !dbg !182
  %call45 = call i64 @List.push(i64 %post_order44, i64 %idx), !dbg !182
  %stack_bid46 = load i64, ptr %stack_bid, align 8, !dbg !184
  %a.ptr = inttoptr i64 %stack_bid46 to ptr, !dbg !184
  %call47 = call ptr @pop_u64(ptr %a.ptr), !dbg !184
  %r.nat = ptrtoint ptr %call47 to i64, !dbg !184
  store i64 %r.nat, ptr %stack_bid, align 8, !dbg !184
  %stack_idx48 = load i64, ptr %stack_idx, align 8, !dbg !185
  %a.ptr49 = inttoptr i64 %stack_idx48 to ptr, !dbg !185
  %call50 = call ptr @pop_u64(ptr %a.ptr49), !dbg !185
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !185
  store i64 %r.nat51, ptr %stack_idx, align 8, !dbg !185
  br label %merge43, !dbg !185

else42:                                           ; preds = %merge28
  %stack_idx52 = load i64, ptr %stack_idx, align 8, !dbg !186
  %add53 = add i64 %idx34, 1, !dbg !186
  %stack_bid54 = load i64, ptr %stack_bid, align 8, !dbg !186
  %call55 = call i64 @List.len(i64 %stack_bid54), !dbg !186
  %call56 = call i64 @set_u64(i64 %stack_idx52, i64 %sub, i64 %add53, i64 %call55), !dbg !186
  store i64 %call56, ptr %stack_idx, align 8, !dbg !186
  %s_ids57 = load i64, ptr %s_ids, align 8, !dbg !187
  %add58 = add i64 %idx37, %idx34, !dbg !187
  %idx59 = call i64 @List.__index(i64 %s_ids57, i64 %add58), !dbg !187
  %child = alloca i64, align 8, !dbg !187
  store i64 %idx59, ptr %child, align 8, !dbg !187
    #dbg_declare(ptr %child, !152, !DIExpression(), !188)
  %n60 = load i64, ptr %n, align 8, !dbg !187
  %lt = icmp slt i64 %idx59, %n60, !dbg !187
  %lt.i64 = zext i1 %lt to i64, !dbg !187
  %cond61 = trunc i64 %lt.i64 to i1, !dbg !187
  br i1 %cond61, label %then62, label %else63, !dbg !187

merge43:                                          ; preds = %merge64, %then41
  %ifval80 = phi i64 [ %r.nat51, %then41 ], [ %ifval79, %merge64 ], !dbg !189
  br label %while.cond, !dbg !189

then62:                                           ; preds = %else42
  %visited65 = load i64, ptr %visited, align 8, !dbg !187
  %idx66 = call i64 @List.__index(i64 %visited65, i64 %idx59), !dbg !187
  %not.cmp = icmp eq i64 %idx66, 0, !dbg !187
  %not = zext i1 %not.cmp to i64, !dbg !187
  %cond67 = trunc i64 %not to i1, !dbg !187
  br i1 %cond67, label %then68, label %else69, !dbg !187

else63:                                           ; preds = %else42
  br label %merge64, !dbg !189

merge64:                                          ; preds = %else63, %merge70
  %ifval79 = phi i64 [ %ifval78, %merge70 ], [ 0, %else63 ], !dbg !189
  br label %merge43, !dbg !189

then68:                                           ; preds = %then62
  %visited71 = load i64, ptr %visited, align 8, !dbg !189
  %n72 = load i64, ptr %n, align 8, !dbg !189
  %call73 = call i64 @set_bool(i64 %visited71, i64 %idx59, i64 1, i64 %n72), !dbg !189
  store i64 %call73, ptr %visited, align 8, !dbg !189
  %stack_bid74 = load i64, ptr %stack_bid, align 8, !dbg !189
  %call75 = call i64 @List.push(i64 %stack_bid74, i64 %idx59), !dbg !189
  %stack_idx76 = load i64, ptr %stack_idx, align 8, !dbg !189
  %call77 = call i64 @List.push(i64 %stack_idx76, i64 0), !dbg !189
  br label %merge70, !dbg !189

else69:                                           ; preds = %then62
  br label %merge70, !dbg !189

merge70:                                          ; preds = %else69, %then68
  %ifval78 = phi i64 [ %call77, %then68 ], [ 0, %else69 ], !dbg !189
  br label %merge64, !dbg !189

for.cond84:                                       ; preds = %for.inc86, %while.end
  %i88 = load i64, ptr %i83, align 8, !dbg !171
  %cmp89 = icmp slt i64 %i88, %call82, !dbg !171
  br i1 %cmp89, label %for.body85, label %for.end87, !dbg !171

for.body85:                                       ; preds = %for.cond84
  %post_order90 = load i64, ptr %post_order, align 8, !dbg !190
  %sub91 = sub i64 %call82, 1, !dbg !190
  %i92 = load i64, ptr %i83, align 8, !dbg !190
  %sub93 = sub i64 %sub91, %i92, !dbg !190
  %idx94 = call i64 @List.__index(i64 %post_order90, i64 %sub93), !dbg !190
  %bid95 = alloca i64, align 8, !dbg !190
  store i64 %idx94, ptr %bid95, align 8, !dbg !190
    #dbg_declare(ptr %bid95, !154, !DIExpression(), !191)
  %rpo_order96 = load i64, ptr %rpo_order, align 8, !dbg !190
  %call97 = call i64 @List.push(i64 %rpo_order96, i64 %idx94), !dbg !190
  %rpo_pos98 = load i64, ptr %rpo_pos, align 8, !dbg !192
  %i99 = load i64, ptr %i83, align 8, !dbg !192
  %n100 = load i64, ptr %n, align 8, !dbg !192
  %call101 = call i64 @set_u64(i64 %rpo_pos98, i64 %idx94, i64 %i99, i64 %n100), !dbg !192
  store i64 %call101, ptr %rpo_pos, align 8, !dbg !192
  br label %for.inc86, !dbg !192

for.inc86:                                        ; preds = %for.body85
  %i.cur102 = load i64, ptr %i83, align 8, !dbg !192
  %i.next103 = add i64 %i.cur102, 1, !dbg !192
  store i64 %i.next103, ptr %i83, align 8, !dbg !192
  br label %for.cond84, !dbg !192

for.end87:                                        ; preds = %for.cond84
  ret void, !dbg !192
}

define internal ptr @compute_dominators(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5) !dbg !193 {
entry:
  %n = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %n, align 8, !dbg !192
  %p_off = alloca ptr, align 8, !dbg !192
  store ptr %1, ptr %p_off, align 8, !dbg !192
  %p_cnt = alloca ptr, align 8, !dbg !192
  store ptr %2, ptr %p_cnt, align 8, !dbg !192
  %p_ids = alloca ptr, align 8, !dbg !192
  store ptr %3, ptr %p_ids, align 8, !dbg !192
  %rpo_order = alloca ptr, align 8, !dbg !192
  store ptr %4, ptr %rpo_order, align 8, !dbg !192
  %rpo_pos = alloca ptr, align 8, !dbg !192
  store ptr %5, ptr %rpo_pos, align 8, !dbg !192
  %n1 = load i64, ptr %n, align 8, !dbg !205
  %sentinel = alloca i64, align 8, !dbg !205
  store i64 %n1, ptr %sentinel, align 8, !dbg !205
    #dbg_declare(ptr %sentinel, !195, !DIExpression(), !206)
  %idom = alloca i64, align 8, !dbg !207
  %call = call i64 @List.new(), !dbg !207
  store i64 %call, ptr %idom, align 8, !dbg !207
    #dbg_declare(ptr %idom, !196, !DIExpression(), !208)
  %n2 = load i64, ptr %n, align 8, !dbg !209
  %i = alloca i64, align 8, !dbg !209
  store i64 0, ptr %i, align 8, !dbg !209
  br label %for.cond, !dbg !209

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !209
  %cmp = icmp slt i64 %i3, %n2, !dbg !209
  br i1 %cmp, label %for.body, label %for.end, !dbg !209

for.body:                                         ; preds = %for.cond
  %idom4 = load i64, ptr %idom, align 8, !dbg !209
  %call5 = call i64 @List.push(i64 %idom4, i64 %n1), !dbg !209
  br label %for.inc, !dbg !209

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !209
  %i.next = add i64 %i.cur, 1, !dbg !209
  store i64 %i.next, ptr %i, align 8, !dbg !209
  br label %for.cond, !dbg !209

for.end:                                          ; preds = %for.cond
  %n6 = load i64, ptr %n, align 8, !dbg !209
  %eq = icmp eq i64 %n6, 0, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %for.end
  %idom7 = load i64, ptr %idom, align 8, !dbg !210
  %ret.ptr = inttoptr i64 %idom7 to ptr, !dbg !210
  ret ptr %ret.ptr, !dbg !210

else:                                             ; preds = %for.end
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %idom8 = load i64, ptr %idom, align 8, !dbg !211
  %n9 = load i64, ptr %n, align 8, !dbg !211
  %call10 = call i64 @set_u64(i64 %idom8, i64 0, i64 0, i64 %n9), !dbg !211
  store i64 %call10, ptr %idom, align 8, !dbg !211
  %changed = alloca i64, align 8, !dbg !212
  store i64 1, ptr %changed, align 8, !dbg !212
    #dbg_declare(ptr %changed, !197, !DIExpression(), !213)
  %outer_steps = alloca i64, align 8, !dbg !214
  store i64 0, ptr %outer_steps, align 8, !dbg !214
    #dbg_declare(ptr %outer_steps, !198, !DIExpression(), !215)
  br label %while.cond, !dbg !216

while.cond:                                       ; preds = %for.end24, %then85, %then64, %then32, %merge
  %changed11 = load i64, ptr %changed, align 8, !dbg !216
  %cond12 = trunc i64 %changed11 to i1, !dbg !216
  br i1 %cond12, label %while.body, label %while.end, !dbg !216

while.body:                                       ; preds = %while.cond
  %outer_steps13 = load i64, ptr %outer_steps, align 8, !dbg !216
  %gt = icmp sgt i64 %outer_steps13, 1000, !dbg !216
  %gt.i64 = zext i1 %gt to i64, !dbg !216
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !216
  br i1 %cond14, label %then15, label %else16, !dbg !216

while.end:                                        ; preds = %then53, %then15, %while.cond
  %idom123 = load i64, ptr %idom, align 8, !dbg !217
  %ret.ptr124 = inttoptr i64 %idom123 to ptr, !dbg !217
  ret ptr %ret.ptr124, !dbg !217

then15:                                           ; preds = %while.body
  br label %while.end, !dbg !218

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !218

merge17:                                          ; preds = %else16, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else16 ], !dbg !218
  %outer_steps18 = load i64, ptr %outer_steps, align 8, !dbg !219
  %add = add i64 %outer_steps18, 1, !dbg !219
  store i64 %add, ptr %outer_steps, align 8, !dbg !219
  store i64 0, ptr %changed, align 8, !dbg !220
  %rpo_order19 = load i64, ptr %rpo_order, align 8, !dbg !221
  %call20 = call i64 @List.len(i64 %rpo_order19), !dbg !221
  %ri = alloca i64, align 8, !dbg !221
  store i64 0, ptr %ri, align 8, !dbg !221
  br label %for.cond21, !dbg !221

post.break:                                       ; No predecessors!
  br label %merge17, !dbg !218

for.cond21:                                       ; preds = %for.inc23, %merge17
  %i25 = load i64, ptr %ri, align 8, !dbg !221
  %cmp26 = icmp slt i64 %i25, %call20, !dbg !221
  br i1 %cmp26, label %for.body22, label %for.end24, !dbg !221

for.body22:                                       ; preds = %for.cond21
  %rpo_order27 = load i64, ptr %rpo_order, align 8, !dbg !222
  %ri28 = load i64, ptr %ri, align 8, !dbg !222
  %idx = call i64 @List.__index(i64 %rpo_order27, i64 %ri28), !dbg !222
  %bid = alloca i64, align 8, !dbg !222
  store i64 %idx, ptr %bid, align 8, !dbg !222
    #dbg_declare(ptr %bid, !199, !DIExpression(), !223)
  %eq29 = icmp eq i64 %idx, 0, !dbg !222
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !222
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !222
  br i1 %cond31, label %then32, label %else33, !dbg !222

for.inc23:                                        ; preds = %merge115
  %i.cur121 = load i64, ptr %ri, align 8, !dbg !224
  %i.next122 = add i64 %i.cur121, 1, !dbg !224
  store i64 %i.next122, ptr %ri, align 8, !dbg !224
  br label %for.cond21, !dbg !224

for.end24:                                        ; preds = %for.cond21
  br label %while.cond, !dbg !224

then32:                                           ; preds = %for.body22
  br label %while.cond, !dbg !225

else33:                                           ; preds = %for.body22
  br label %merge34, !dbg !225

merge34:                                          ; preds = %else33, %post.cont
  %ifval35 = phi i64 [ 0, %post.cont ], [ 0, %else33 ], !dbg !225
  %new_idom = alloca i64, align 8, !dbg !226
  store i64 %n1, ptr %new_idom, align 8, !dbg !226
    #dbg_declare(ptr %new_idom, !200, !DIExpression(), !227)
  %p_off36 = load i64, ptr %p_off, align 8, !dbg !228
  %idx37 = call i64 @List.__index(i64 %p_off36, i64 %idx), !dbg !228
  %po = alloca i64, align 8, !dbg !228
  store i64 %idx37, ptr %po, align 8, !dbg !228
    #dbg_declare(ptr %po, !201, !DIExpression(), !229)
  %p_cnt38 = load i64, ptr %p_cnt, align 8, !dbg !230
  %idx39 = call i64 @List.__index(i64 %p_cnt38, i64 %idx), !dbg !230
  %pc = alloca i64, align 8, !dbg !230
  store i64 %idx39, ptr %pc, align 8, !dbg !230
    #dbg_declare(ptr %pc, !202, !DIExpression(), !231)
  %j = alloca i64, align 8, !dbg !232
  store i64 0, ptr %j, align 8, !dbg !232
  br label %for.cond40, !dbg !232

post.cont:                                        ; No predecessors!
  br label %merge34, !dbg !225

for.cond40:                                       ; preds = %for.inc42, %merge34
  %i44 = load i64, ptr %j, align 8, !dbg !232
  %cmp45 = icmp slt i64 %i44, %idx39, !dbg !232
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !232

for.body41:                                       ; preds = %for.cond40
  %p_ids46 = load i64, ptr %p_ids, align 8, !dbg !233
  %j47 = load i64, ptr %j, align 8, !dbg !233
  %add48 = add i64 %idx37, %j47, !dbg !233
  %idx49 = call i64 @List.__index(i64 %p_ids46, i64 %add48), !dbg !233
  %pred = alloca i64, align 8, !dbg !233
  store i64 %idx49, ptr %pred, align 8, !dbg !233
    #dbg_declare(ptr %pred, !203, !DIExpression(), !234)
  %idom50 = load i64, ptr %idom, align 8, !dbg !233
  %idx51 = call i64 @List.__index(i64 %idom50, i64 %idx49), !dbg !233
  %ne = icmp ne i64 %idx51, %n1, !dbg !233
  %ne.i64 = zext i1 %ne to i64, !dbg !233
  %cond52 = trunc i64 %ne.i64 to i1, !dbg !233
  br i1 %cond52, label %then53, label %else54, !dbg !233

for.inc42:                                        ; preds = %merge55
  %i.cur58 = load i64, ptr %j, align 8, !dbg !235
  %i.next59 = add i64 %i.cur58, 1, !dbg !235
  store i64 %i.next59, ptr %j, align 8, !dbg !235
  br label %for.cond40, !dbg !235

for.end43:                                        ; preds = %for.cond40
  %new_idom60 = load i64, ptr %new_idom, align 8, !dbg !235
  %eq61 = icmp eq i64 %new_idom60, %n1, !dbg !235
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !235
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !235
  br i1 %cond63, label %then64, label %else65, !dbg !235

then53:                                           ; preds = %for.body41
  store i64 %idx49, ptr %new_idom, align 8, !dbg !236
  br label %while.end, !dbg !235

else54:                                           ; preds = %for.body41
  br label %merge55, !dbg !235

merge55:                                          ; preds = %else54, %post.break56
  %ifval57 = phi i64 [ 0, %post.break56 ], [ 0, %else54 ], !dbg !235
  br label %for.inc42, !dbg !235

post.break56:                                     ; No predecessors!
  br label %merge55, !dbg !235

then64:                                           ; preds = %for.end43
  br label %while.cond, !dbg !237

else65:                                           ; preds = %for.end43
  br label %merge66, !dbg !237

merge66:                                          ; preds = %else65, %post.cont67
  %ifval68 = phi i64 [ 0, %post.cont67 ], [ 0, %else65 ], !dbg !237
  %j69 = alloca i64, align 8, !dbg !238
  store i64 0, ptr %j69, align 8, !dbg !238
  br label %for.cond70, !dbg !238

post.cont67:                                      ; No predecessors!
  br label %merge66, !dbg !237

for.cond70:                                       ; preds = %for.inc72, %merge66
  %i74 = load i64, ptr %j69, align 8, !dbg !238
  %cmp75 = icmp slt i64 %i74, %idx39, !dbg !238
  br i1 %cmp75, label %for.body71, label %for.end73, !dbg !238

for.body71:                                       ; preds = %for.cond70
  %p_ids76 = load i64, ptr %p_ids, align 8, !dbg !239
  %j77 = load i64, ptr %j69, align 8, !dbg !239
  %add78 = add i64 %idx37, %j77, !dbg !239
  %idx79 = call i64 @List.__index(i64 %p_ids76, i64 %add78), !dbg !239
  %pred80 = alloca i64, align 8, !dbg !239
  store i64 %idx79, ptr %pred80, align 8, !dbg !239
    #dbg_declare(ptr %pred80, !204, !DIExpression(), !240)
  %new_idom81 = load i64, ptr %new_idom, align 8, !dbg !239
  %eq82 = icmp eq i64 %idx79, %new_idom81, !dbg !239
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !239
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !239
  br i1 %cond84, label %then85, label %else86, !dbg !239

for.inc72:                                        ; preds = %merge97
  %i.cur105 = load i64, ptr %j69, align 8, !dbg !241
  %i.next106 = add i64 %i.cur105, 1, !dbg !241
  store i64 %i.next106, ptr %j69, align 8, !dbg !241
  br label %for.cond70, !dbg !241

for.end73:                                        ; preds = %for.cond70
  %new_idom107 = load i64, ptr %new_idom, align 8, !dbg !241
  %idom108 = load i64, ptr %idom, align 8, !dbg !241
  %idx109 = call i64 @List.__index(i64 %idom108, i64 %idx), !dbg !241
  %ne110 = icmp ne i64 %new_idom107, %idx109, !dbg !241
  %ne.i64111 = zext i1 %ne110 to i64, !dbg !241
  %cond112 = trunc i64 %ne.i64111 to i1, !dbg !241
  br i1 %cond112, label %then113, label %else114, !dbg !241

then85:                                           ; preds = %for.body71
  br label %while.cond, !dbg !242

else86:                                           ; preds = %for.body71
  br label %merge87, !dbg !242

merge87:                                          ; preds = %else86, %post.cont88
  %ifval89 = phi i64 [ 0, %post.cont88 ], [ 0, %else86 ], !dbg !242
  %idom90 = load i64, ptr %idom, align 8, !dbg !242
  %idx91 = call i64 @List.__index(i64 %idom90, i64 %idx79), !dbg !242
  %ne92 = icmp ne i64 %idx91, %n1, !dbg !242
  %ne.i6493 = zext i1 %ne92 to i64, !dbg !242
  %cond94 = trunc i64 %ne.i6493 to i1, !dbg !242
  br i1 %cond94, label %then95, label %else96, !dbg !242

post.cont88:                                      ; No predecessors!
  br label %merge87, !dbg !242

then95:                                           ; preds = %merge87
  %new_idom98 = load i64, ptr %new_idom, align 8, !dbg !241
  %idom99 = load i64, ptr %idom, align 8, !dbg !241
  %rpo_pos100 = load i64, ptr %rpo_pos, align 8, !dbg !241
  %n101 = load i64, ptr %n, align 8, !dbg !241
  %a.ptr = inttoptr i64 %idom99 to ptr, !dbg !241
  %a.ptr102 = inttoptr i64 %rpo_pos100 to ptr, !dbg !241
  %call103 = call i64 @intersect(i64 %new_idom98, i64 %idx79, ptr %a.ptr, ptr %a.ptr102, i64 %n101), !dbg !241
  store i64 %call103, ptr %new_idom, align 8, !dbg !241
  br label %merge97, !dbg !241

else96:                                           ; preds = %merge87
  br label %merge97, !dbg !241

merge97:                                          ; preds = %else96, %then95
  %ifval104 = phi i64 [ %call103, %then95 ], [ 0, %else96 ], !dbg !241
  br label %for.inc72, !dbg !241

then113:                                          ; preds = %for.end73
  %idom116 = load i64, ptr %idom, align 8, !dbg !243
  %new_idom117 = load i64, ptr %new_idom, align 8, !dbg !243
  %n118 = load i64, ptr %n, align 8, !dbg !243
  %call119 = call i64 @set_u64(i64 %idom116, i64 %idx, i64 %new_idom117, i64 %n118), !dbg !243
  store i64 %call119, ptr %idom, align 8, !dbg !243
  store i64 1, ptr %changed, align 8, !dbg !224
  br label %merge115, !dbg !224

else114:                                          ; preds = %for.end73
  br label %merge115, !dbg !224

merge115:                                         ; preds = %else114, %then113
  %ifval120 = phi i64 [ 1, %then113 ], [ 0, %else114 ], !dbg !224
  br label %for.inc23, !dbg !224
}

define internal void @detect_loops(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7, ptr %8, ptr %9, ptr %10, ptr %11) !dbg !244 {
entry:
  %n = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %n, align 8, !dbg !251
  %s_off = alloca ptr, align 8, !dbg !251
  store ptr %1, ptr %s_off, align 8, !dbg !251
  %s_cnt = alloca ptr, align 8, !dbg !251
  store ptr %2, ptr %s_cnt, align 8, !dbg !251
  %s_ids = alloca ptr, align 8, !dbg !251
  store ptr %3, ptr %s_ids, align 8, !dbg !251
  %idom = alloca ptr, align 8, !dbg !251
  store ptr %4, ptr %idom, align 8, !dbg !251
  %p_off = alloca ptr, align 8, !dbg !251
  store ptr %5, ptr %p_off, align 8, !dbg !251
  %p_cnt = alloca ptr, align 8, !dbg !251
  store ptr %6, ptr %p_cnt, align 8, !dbg !251
  %p_ids = alloca ptr, align 8, !dbg !251
  store ptr %7, ptr %p_ids, align 8, !dbg !251
  %out_headers = alloca ptr, align 8, !dbg !251
  store ptr %8, ptr %out_headers, align 8, !dbg !251
  %out_offsets = alloca ptr, align 8, !dbg !251
  store ptr %9, ptr %out_offsets, align 8, !dbg !251
  %out_sizes = alloca ptr, align 8, !dbg !251
  store ptr %10, ptr %out_sizes, align 8, !dbg !251
  %out_body = alloca ptr, align 8, !dbg !251
  store ptr %11, ptr %out_body, align 8, !dbg !251
  %n1 = load i64, ptr %n, align 8, !dbg !257
  %bid = alloca i64, align 8, !dbg !257
  store i64 0, ptr %bid, align 8, !dbg !257
  br label %for.cond, !dbg !257

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !257
  %cmp = icmp slt i64 %i, %n1, !dbg !257
  br i1 %cmp, label %for.body, label %for.end, !dbg !257

for.body:                                         ; preds = %for.cond
  %s_off2 = load i64, ptr %s_off, align 8, !dbg !258
  %bid3 = load i64, ptr %bid, align 8, !dbg !258
  %idx = call i64 @List.__index(i64 %s_off2, i64 %bid3), !dbg !258
  %so = alloca i64, align 8, !dbg !258
  store i64 %idx, ptr %so, align 8, !dbg !258
    #dbg_declare(ptr %so, !246, !DIExpression(), !259)
  %s_cnt4 = load i64, ptr %s_cnt, align 8, !dbg !260
  %bid5 = load i64, ptr %bid, align 8, !dbg !260
  %idx6 = call i64 @List.__index(i64 %s_cnt4, i64 %bid5), !dbg !260
  %sc = alloca i64, align 8, !dbg !260
  store i64 %idx6, ptr %sc, align 8, !dbg !260
    #dbg_declare(ptr %sc, !247, !DIExpression(), !261)
  %j = alloca i64, align 8, !dbg !262
  store i64 0, ptr %j, align 8, !dbg !262
  br label %for.cond7, !dbg !262

for.inc:                                          ; preds = %for.end10
  %i.cur44 = load i64, ptr %bid, align 8, !dbg !263
  %i.next45 = add i64 %i.cur44, 1, !dbg !263
  store i64 %i.next45, ptr %bid, align 8, !dbg !263
  br label %for.cond, !dbg !263

for.end:                                          ; preds = %for.cond
  ret void, !dbg !263

for.cond7:                                        ; preds = %for.inc9, %for.body
  %i11 = load i64, ptr %j, align 8, !dbg !262
  %cmp12 = icmp slt i64 %i11, %idx6, !dbg !262
  br i1 %cmp12, label %for.body8, label %for.end10, !dbg !262

for.body8:                                        ; preds = %for.cond7
  %s_ids13 = load i64, ptr %s_ids, align 8, !dbg !264
  %j14 = load i64, ptr %j, align 8, !dbg !264
  %add = add i64 %idx, %j14, !dbg !264
  %idx15 = call i64 @List.__index(i64 %s_ids13, i64 %add), !dbg !264
  %target = alloca i64, align 8, !dbg !264
  store i64 %idx15, ptr %target, align 8, !dbg !264
    #dbg_declare(ptr %target, !248, !DIExpression(), !265)
  %n16 = load i64, ptr %n, align 8, !dbg !264
  %lt = icmp slt i64 %idx15, %n16, !dbg !264
  %lt.i64 = zext i1 %lt to i64, !dbg !264
  %cond = trunc i64 %lt.i64 to i1, !dbg !264
  br i1 %cond, label %then, label %else, !dbg !264

for.inc9:                                         ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !263
  %i.next = add i64 %i.cur, 1, !dbg !263
  store i64 %i.next, ptr %j, align 8, !dbg !263
  br label %for.cond7, !dbg !263

for.end10:                                        ; preds = %for.cond7
  br label %for.inc, !dbg !263

then:                                             ; preds = %for.body8
  %idom17 = load i64, ptr %idom, align 8, !dbg !264
  %bid18 = load i64, ptr %bid, align 8, !dbg !264
  %n19 = load i64, ptr %n, align 8, !dbg !264
  %a.ptr = inttoptr i64 %idom17 to ptr, !dbg !264
  %call = call i1 @dom_query(ptr %a.ptr, i64 %idx15, i64 %bid18, i64 %n19), !dbg !264
  %p.nat = zext i1 %call to i64, !dbg !264
  %cond20 = trunc i64 %p.nat to i1, !dbg !264
  br i1 %cond20, label %then21, label %else22, !dbg !264

else:                                             ; preds = %for.body8
  br label %merge, !dbg !263

merge:                                            ; preds = %else, %merge23
  %ifval43 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !263
  br label %for.inc9, !dbg !263

then21:                                           ; preds = %then
  %out_headers24 = load i64, ptr %out_headers, align 8, !dbg !264
  %call25 = call i64 @List.push(i64 %out_headers24, i64 %idx15), !dbg !264
  %out_body26 = load i64, ptr %out_body, align 8, !dbg !266
  %call27 = call i64 @List.len(i64 %out_body26), !dbg !266
  %body_offset = alloca i64, align 8, !dbg !266
  store i64 %call27, ptr %body_offset, align 8, !dbg !266
    #dbg_declare(ptr %body_offset, !249, !DIExpression(), !267)
  %out_offsets28 = load i64, ptr %out_offsets, align 8, !dbg !266
  %call29 = call i64 @List.push(i64 %out_offsets28, i64 %call27), !dbg !266
  %bid30 = load i64, ptr %bid, align 8, !dbg !263
  %n31 = load i64, ptr %n, align 8, !dbg !263
  %p_off32 = load i64, ptr %p_off, align 8, !dbg !263
  %p_cnt33 = load i64, ptr %p_cnt, align 8, !dbg !263
  %p_ids34 = load i64, ptr %p_ids, align 8, !dbg !263
  %out_body35 = load i64, ptr %out_body, align 8, !dbg !263
  %a.ptr36 = inttoptr i64 %p_off32 to ptr, !dbg !263
  %a.ptr37 = inttoptr i64 %p_cnt33 to ptr, !dbg !263
  %a.ptr38 = inttoptr i64 %p_ids34 to ptr, !dbg !263
  %a.ptr39 = inttoptr i64 %out_body35 to ptr, !dbg !263
  %call40 = call i64 @collect_loop_body(i64 %idx15, i64 %bid30, i64 %n31, ptr %a.ptr36, ptr %a.ptr37, ptr %a.ptr38, ptr %a.ptr39), !dbg !263
  %body_size = alloca i64, align 8, !dbg !263
  store i64 %call40, ptr %body_size, align 8, !dbg !263
    #dbg_declare(ptr %body_size, !250, !DIExpression(), !268)
  %out_sizes41 = load i64, ptr %out_sizes, align 8, !dbg !263
  %call42 = call i64 @List.push(i64 %out_sizes41, i64 %call40), !dbg !263
  br label %merge23, !dbg !263

else22:                                           ; preds = %then
  br label %merge23, !dbg !263

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call42, %then21 ], [ 0, %else22 ], !dbg !263
  br label %merge, !dbg !263
}

declare noalias ptr @malloc(i32)

declare i64 @MirTerminator.__field_get_kind(i64)

declare ptr @MirTermKind.Goto(i64)

declare i64 @GotoMirTermKind.__field_get_target(i64)

declare ptr @MirTermKind.Branch(i64)

declare i64 @BranchMirTermKind.__field_get_then_block(i64)

declare i64 @BranchMirTermKind.__field_get_else_block(i64)

declare ptr @MirTermKind.Switch(i64)

declare i64 @SwitchMirTermKind.__field_get_otherwise(i64)

declare i64 @SwitchMirTermKind.__field_get_targets(i64)

declare i64 @SwitchTargetMirTermKind.__field_get_block(i64)

declare ptr @MirTermKind.Return(i64)

declare i64 @MirTermKind.Unreachable()

declare i64 @set_bool(i64, i64, i64, i64)

define internal ptr @pop_u64(ptr %0) !dbg !269 {
entry:
  %list = alloca i64, align 8, !dbg !273
  store ptr %0, ptr %list, align 8, !dbg !273
  %result = alloca i64, align 8, !dbg !275
  %call = call i64 @List.new(), !dbg !275
  store i64 %call, ptr %result, align 8, !dbg !275
    #dbg_declare(ptr %result, !271, !DIExpression(), !276)
  %list1 = load i64, ptr %list, align 8, !dbg !277
  %call2 = call i64 @List.len(i64 %list1), !dbg !277
  %len = alloca i64, align 8, !dbg !277
  store i64 %call2, ptr %len, align 8, !dbg !277
    #dbg_declare(ptr %len, !272, !DIExpression(), !278)
  %eq = icmp eq i64 %call2, 0, !dbg !277
  %eq.i64 = zext i1 %eq to i64, !dbg !277
  %cond = trunc i64 %eq.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !279
  %ret.ptr = inttoptr i64 %result3 to ptr, !dbg !279
  ret ptr %ret.ptr, !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else
  %sub = sub i64 %call2, 1, !dbg !280
  %i = alloca i64, align 8, !dbg !280
  store i64 0, ptr %i, align 8, !dbg !280
  br label %for.cond, !dbg !280

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !280
  %cmp = icmp slt i64 %i4, %sub, !dbg !280
  br i1 %cmp, label %for.body, label %for.end, !dbg !280

for.body:                                         ; preds = %for.cond
  %result5 = load i64, ptr %result, align 8, !dbg !280
  %list6 = load i64, ptr %list, align 8, !dbg !280
  %i7 = load i64, ptr %i, align 8, !dbg !280
  %idx = call i64 @List.__index(i64 %list6, i64 %i7), !dbg !280
  %call8 = call i64 @List.push(i64 %result5, i64 %idx), !dbg !280
  br label %for.inc, !dbg !280

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !280
  %i.next = add i64 %i.cur, 1, !dbg !280
  store i64 %i.next, ptr %i, align 8, !dbg !280
  br label %for.cond, !dbg !280

for.end:                                          ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !281
  %ret.ptr10 = inttoptr i64 %result9 to ptr, !dbg !281
  ret ptr %ret.ptr10, !dbg !281
}

declare i64 @set_u64(i64, i64, i64, i64)

define internal i64 @intersect(i64 %0, i64 %1, ptr %2, ptr %3, i64 %4) !dbg !252 {
entry:
  %a = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %a, align 8, !dbg !217
  %b = alloca i64, align 8, !dbg !217
  store i64 %1, ptr %b, align 8, !dbg !217
  %idom = alloca ptr, align 8, !dbg !217
  store ptr %2, ptr %idom, align 8, !dbg !217
  %rpo_pos = alloca ptr, align 8, !dbg !217
  store ptr %3, ptr %rpo_pos, align 8, !dbg !217
  %n = alloca i64, align 8, !dbg !217
  store i64 %4, ptr %n, align 8, !dbg !217
  %fa = alloca i64, align 8, !dbg !282
  %a1 = load i64, ptr %a, align 8, !dbg !282
  store i64 %a1, ptr %fa, align 8, !dbg !282
    #dbg_declare(ptr %fa, !254, !DIExpression(), !283)
  %fb = alloca i64, align 8, !dbg !284
  %b2 = load i64, ptr %b, align 8, !dbg !284
  store i64 %b2, ptr %fb, align 8, !dbg !284
    #dbg_declare(ptr %fb, !255, !DIExpression(), !285)
  %steps = alloca i64, align 8, !dbg !286
  store i64 0, ptr %steps, align 8, !dbg !286
    #dbg_declare(ptr %steps, !256, !DIExpression(), !287)
  br label %while.cond, !dbg !288

while.cond:                                       ; preds = %while.end31, %entry
  %fa3 = load i64, ptr %fa, align 8, !dbg !288
  %fb4 = load i64, ptr %fb, align 8, !dbg !288
  %ne = icmp ne i64 %fa3, %fb4, !dbg !288
  %ne.i64 = zext i1 %ne to i64, !dbg !288
  %cond = trunc i64 %ne.i64 to i1, !dbg !288
  br i1 %cond, label %while.body, label %while.end, !dbg !288

while.body:                                       ; preds = %while.cond
  %steps5 = load i64, ptr %steps, align 8, !dbg !288
  %gt = icmp sgt i64 %steps5, 100000, !dbg !288
  %gt.i64 = zext i1 %gt to i64, !dbg !288
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !288
  br i1 %cond6, label %then, label %else, !dbg !288

while.end:                                        ; preds = %then, %while.cond
  %fa53 = load i64, ptr %fa, align 8, !dbg !251
  ret i64 %fa53, !dbg !251

then:                                             ; preds = %while.body
  br label %while.end, !dbg !289

else:                                             ; preds = %while.body
  br label %merge, !dbg !289

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !289
  %steps7 = load i64, ptr %steps, align 8, !dbg !290
  %add = add i64 %steps7, 1, !dbg !290
  store i64 %add, ptr %steps, align 8, !dbg !290
  br label %while.cond8, !dbg !291

post.break:                                       ; No predecessors!
  br label %merge, !dbg !289

while.cond8:                                      ; preds = %merge27, %merge
  %rpo_pos11 = load i64, ptr %rpo_pos, align 8, !dbg !291
  %fa12 = load i64, ptr %fa, align 8, !dbg !291
  %idx = call i64 @List.__index(i64 %rpo_pos11, i64 %fa12), !dbg !291
  %rpo_pos13 = load i64, ptr %rpo_pos, align 8, !dbg !291
  %fb14 = load i64, ptr %fb, align 8, !dbg !291
  %idx15 = call i64 @List.__index(i64 %rpo_pos13, i64 %fb14), !dbg !291
  %gt16 = icmp sgt i64 %idx, %idx15, !dbg !291
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !291
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !291
  br i1 %cond18, label %while.body9, label %while.end10, !dbg !291

while.body9:                                      ; preds = %while.cond8
  %idom19 = load i64, ptr %idom, align 8, !dbg !292
  %fa20 = load i64, ptr %fa, align 8, !dbg !292
  %idx21 = call i64 @List.__index(i64 %idom19, i64 %fa20), !dbg !292
  store i64 %idx21, ptr %fa, align 8, !dbg !292
  %fa22 = load i64, ptr %fa, align 8, !dbg !292
  %n23 = load i64, ptr %n, align 8, !dbg !292
  %ge = icmp sge i64 %fa22, %n23, !dbg !292
  %ge.i64 = zext i1 %ge to i64, !dbg !292
  %cond24 = trunc i64 %ge.i64 to i1, !dbg !292
  br i1 %cond24, label %then25, label %else26, !dbg !292

while.end10:                                      ; preds = %while.cond8
  br label %while.cond29, !dbg !293

then25:                                           ; preds = %while.body9
  %fb28 = load i64, ptr %fb, align 8, !dbg !294
  ret i64 %fb28, !dbg !294

else26:                                           ; preds = %while.body9
  br label %merge27, !dbg !294

merge27:                                          ; preds = %else26
  br label %while.cond8, !dbg !294

while.cond29:                                     ; preds = %merge51, %while.end10
  %rpo_pos32 = load i64, ptr %rpo_pos, align 8, !dbg !293
  %fb33 = load i64, ptr %fb, align 8, !dbg !293
  %idx34 = call i64 @List.__index(i64 %rpo_pos32, i64 %fb33), !dbg !293
  %rpo_pos35 = load i64, ptr %rpo_pos, align 8, !dbg !293
  %fa36 = load i64, ptr %fa, align 8, !dbg !293
  %idx37 = call i64 @List.__index(i64 %rpo_pos35, i64 %fa36), !dbg !293
  %gt38 = icmp sgt i64 %idx34, %idx37, !dbg !293
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !293
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !293
  br i1 %cond40, label %while.body30, label %while.end31, !dbg !293

while.body30:                                     ; preds = %while.cond29
  %idom41 = load i64, ptr %idom, align 8, !dbg !295
  %fb42 = load i64, ptr %fb, align 8, !dbg !295
  %idx43 = call i64 @List.__index(i64 %idom41, i64 %fb42), !dbg !295
  store i64 %idx43, ptr %fb, align 8, !dbg !295
  %fb44 = load i64, ptr %fb, align 8, !dbg !295
  %n45 = load i64, ptr %n, align 8, !dbg !295
  %ge46 = icmp sge i64 %fb44, %n45, !dbg !295
  %ge.i6447 = zext i1 %ge46 to i64, !dbg !295
  %cond48 = trunc i64 %ge.i6447 to i1, !dbg !295
  br i1 %cond48, label %then49, label %else50, !dbg !295

while.end31:                                      ; preds = %while.cond29
  br label %while.cond, !dbg !296

then49:                                           ; preds = %while.body30
  %fa52 = load i64, ptr %fa, align 8, !dbg !296
  ret i64 %fa52, !dbg !296

else50:                                           ; preds = %while.body30
  br label %merge51, !dbg !296

merge51:                                          ; preds = %else50
  br label %while.cond29, !dbg !296
}

define internal i1 @dom_query(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !297 {
entry:
  %idom = alloca ptr, align 8, !dbg !301
  store ptr %0, ptr %idom, align 8, !dbg !301
  %a = alloca i64, align 8, !dbg !301
  store i64 %1, ptr %a, align 8, !dbg !301
  %b = alloca i64, align 8, !dbg !301
  store i64 %2, ptr %b, align 8, !dbg !301
  %n = alloca i64, align 8, !dbg !301
  store i64 %3, ptr %n, align 8, !dbg !301
  %a1 = load i64, ptr %a, align 8, !dbg !301
  %b2 = load i64, ptr %b, align 8, !dbg !301
  %eq = icmp eq i64 %a1, %b2, !dbg !301
  %eq.i64 = zext i1 %eq to i64, !dbg !301
  %cond = trunc i64 %eq.i64 to i1, !dbg !301
  br i1 %cond, label %then, label %else, !dbg !301

then:                                             ; preds = %entry
  ret i1 true, !dbg !313

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  %cur = alloca i64, align 8, !dbg !314
  %b3 = load i64, ptr %b, align 8, !dbg !314
  store i64 %b3, ptr %cur, align 8, !dbg !314
    #dbg_declare(ptr %cur, !299, !DIExpression(), !315)
  %steps = alloca i64, align 8, !dbg !316
  store i64 0, ptr %steps, align 8, !dbg !316
    #dbg_declare(ptr %steps, !300, !DIExpression(), !317)
  br label %while.cond, !dbg !318

while.cond:                                       ; preds = %merge30, %merge
  %cur4 = load i64, ptr %cur, align 8, !dbg !318
  %idom5 = load i64, ptr %idom, align 8, !dbg !318
  %cur6 = load i64, ptr %cur, align 8, !dbg !318
  %idx = call i64 @List.__index(i64 %idom5, i64 %cur6), !dbg !318
  %ne = icmp ne i64 %cur4, %idx, !dbg !318
  %ne.i64 = zext i1 %ne to i64, !dbg !318
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !318
  br i1 %cond7, label %while.body, label %while.end, !dbg !318

while.body:                                       ; preds = %while.cond
  %steps8 = load i64, ptr %steps, align 8, !dbg !318
  %gt = icmp sgt i64 %steps8, 100000, !dbg !318
  %gt.i64 = zext i1 %gt to i64, !dbg !318
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !318
  br i1 %cond9, label %then10, label %else11, !dbg !318

while.end:                                        ; preds = %then10, %while.cond
  ret i1 false, !dbg !319

then10:                                           ; preds = %while.body
  br label %while.end, !dbg !320

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !320

merge12:                                          ; preds = %else11, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else11 ], !dbg !320
  %steps13 = load i64, ptr %steps, align 8, !dbg !321
  %add = add i64 %steps13, 1, !dbg !321
  store i64 %add, ptr %steps, align 8, !dbg !321
  %idom14 = load i64, ptr %idom, align 8, !dbg !322
  %cur15 = load i64, ptr %cur, align 8, !dbg !322
  %idx16 = call i64 @List.__index(i64 %idom14, i64 %cur15), !dbg !322
  store i64 %idx16, ptr %cur, align 8, !dbg !322
  %cur17 = load i64, ptr %cur, align 8, !dbg !322
  %n18 = load i64, ptr %n, align 8, !dbg !322
  %ge = icmp sge i64 %cur17, %n18, !dbg !322
  %ge.i64 = zext i1 %ge to i64, !dbg !322
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !322
  br i1 %cond19, label %then20, label %else21, !dbg !322

post.break:                                       ; No predecessors!
  br label %merge12, !dbg !320

then20:                                           ; preds = %merge12
  ret i1 false, !dbg !323

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !323

merge22:                                          ; preds = %else21
  %cur23 = load i64, ptr %cur, align 8, !dbg !323
  %a24 = load i64, ptr %a, align 8, !dbg !323
  %eq25 = icmp eq i64 %cur23, %a24, !dbg !323
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !323
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !323
  br i1 %cond27, label %then28, label %else29, !dbg !323

then28:                                           ; preds = %merge22
  ret i1 true, !dbg !324

else29:                                           ; preds = %merge22
  br label %merge30, !dbg !324

merge30:                                          ; preds = %else29
  br label %while.cond, !dbg !324
}

define internal i64 @collect_loop_body(i64 %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, ptr %6) !dbg !302 {
entry:
  %header = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %header, align 8, !dbg !263
  %tail = alloca i64, align 8, !dbg !263
  store i64 %1, ptr %tail, align 8, !dbg !263
  %n = alloca i64, align 8, !dbg !263
  store i64 %2, ptr %n, align 8, !dbg !263
  %p_off = alloca ptr, align 8, !dbg !263
  store ptr %3, ptr %p_off, align 8, !dbg !263
  %p_cnt = alloca ptr, align 8, !dbg !263
  store ptr %4, ptr %p_cnt, align 8, !dbg !263
  %p_ids = alloca ptr, align 8, !dbg !263
  store ptr %5, ptr %p_ids, align 8, !dbg !263
  %out = alloca ptr, align 8, !dbg !263
  store ptr %6, ptr %out, align 8, !dbg !263
  %in_loop = alloca i64, align 8, !dbg !325
  %call = call i64 @List.new(), !dbg !325
  store i64 %call, ptr %in_loop, align 8, !dbg !325
    #dbg_declare(ptr %in_loop, !304, !DIExpression(), !326)
  %n1 = load i64, ptr %n, align 8, !dbg !327
  %i = alloca i64, align 8, !dbg !327
  store i64 0, ptr %i, align 8, !dbg !327
  br label %for.cond, !dbg !327

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !327
  %cmp = icmp slt i64 %i2, %n1, !dbg !327
  br i1 %cmp, label %for.body, label %for.end, !dbg !327

for.body:                                         ; preds = %for.cond
  %in_loop3 = load i64, ptr %in_loop, align 8, !dbg !327
  %call4 = call i64 @List.push(i64 %in_loop3, i64 0), !dbg !327
  br label %for.inc, !dbg !327

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !327
  %i.next = add i64 %i.cur, 1, !dbg !327
  store i64 %i.next, ptr %i, align 8, !dbg !327
  br label %for.cond, !dbg !327

for.end:                                          ; preds = %for.cond
  %in_loop5 = load i64, ptr %in_loop, align 8, !dbg !328
  %header6 = load i64, ptr %header, align 8, !dbg !328
  %n7 = load i64, ptr %n, align 8, !dbg !328
  %call8 = call i64 @set_bool(i64 %in_loop5, i64 %header6, i64 1, i64 %n7), !dbg !328
  store i64 %call8, ptr %in_loop, align 8, !dbg !328
  %out9 = load i64, ptr %out, align 8, !dbg !328
  %header10 = load i64, ptr %header, align 8, !dbg !328
  %call11 = call i64 @List.push(i64 %out9, i64 %header10), !dbg !328
  %count = alloca i64, align 8, !dbg !329
  store i64 1, ptr %count, align 8, !dbg !329
    #dbg_declare(ptr %count, !305, !DIExpression(), !330)
  %header12 = load i64, ptr %header, align 8, !dbg !329
  %tail13 = load i64, ptr %tail, align 8, !dbg !329
  %eq = icmp eq i64 %header12, %tail13, !dbg !329
  %eq.i64 = zext i1 %eq to i64, !dbg !329
  %cond = trunc i64 %eq.i64 to i1, !dbg !329
  br i1 %cond, label %then, label %else, !dbg !329

then:                                             ; preds = %for.end
  %count14 = load i64, ptr %count, align 8, !dbg !331
  ret i64 %count14, !dbg !331

else:                                             ; preds = %for.end
  br label %merge, !dbg !331

merge:                                            ; preds = %else
  %in_loop15 = load i64, ptr %in_loop, align 8, !dbg !332
  %tail16 = load i64, ptr %tail, align 8, !dbg !332
  %n17 = load i64, ptr %n, align 8, !dbg !332
  %call18 = call i64 @set_bool(i64 %in_loop15, i64 %tail16, i64 1, i64 %n17), !dbg !332
  store i64 %call18, ptr %in_loop, align 8, !dbg !332
  %out19 = load i64, ptr %out, align 8, !dbg !332
  %tail20 = load i64, ptr %tail, align 8, !dbg !332
  %call21 = call i64 @List.push(i64 %out19, i64 %tail20), !dbg !332
  %count22 = load i64, ptr %count, align 8, !dbg !333
  %add = add i64 %count22, 1, !dbg !333
  store i64 %add, ptr %count, align 8, !dbg !333
  %worklist = alloca i64, align 8, !dbg !334
  %call23 = call i64 @List.new(), !dbg !334
  store i64 %call23, ptr %worklist, align 8, !dbg !334
    #dbg_declare(ptr %worklist, !306, !DIExpression(), !335)
  %worklist24 = load i64, ptr %worklist, align 8, !dbg !334
  %tail25 = load i64, ptr %tail, align 8, !dbg !334
  %call26 = call i64 @List.push(i64 %worklist24, i64 %tail25), !dbg !334
  %front = alloca i64, align 8, !dbg !336
  store i64 0, ptr %front, align 8, !dbg !336
    #dbg_declare(ptr %front, !307, !DIExpression(), !337)
  %steps = alloca i64, align 8, !dbg !338
  store i64 0, ptr %steps, align 8, !dbg !338
    #dbg_declare(ptr %steps, !308, !DIExpression(), !339)
  br label %while.cond, !dbg !340

while.cond:                                       ; preds = %for.end49, %merge
  %front27 = load i64, ptr %front, align 8, !dbg !340
  %worklist28 = load i64, ptr %worklist, align 8, !dbg !340
  %call29 = call i64 @List.len(i64 %worklist28), !dbg !340
  %lt = icmp slt i64 %front27, %call29, !dbg !340
  %lt.i64 = zext i1 %lt to i64, !dbg !340
  %cond30 = trunc i64 %lt.i64 to i1, !dbg !340
  br i1 %cond30, label %while.body, label %while.end, !dbg !340

while.body:                                       ; preds = %while.cond
  %steps31 = load i64, ptr %steps, align 8, !dbg !340
  %gt = icmp sgt i64 %steps31, 100000, !dbg !340
  %gt.i64 = zext i1 %gt to i64, !dbg !340
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !340
  br i1 %cond32, label %then33, label %else34, !dbg !340

while.end:                                        ; preds = %then33, %while.cond
  %count82 = load i64, ptr %count, align 8, !dbg !301
  ret i64 %count82, !dbg !301

then33:                                           ; preds = %while.body
  br label %while.end, !dbg !341

else34:                                           ; preds = %while.body
  br label %merge35, !dbg !341

merge35:                                          ; preds = %else34, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else34 ], !dbg !341
  %steps36 = load i64, ptr %steps, align 8, !dbg !342
  %add37 = add i64 %steps36, 1, !dbg !342
  store i64 %add37, ptr %steps, align 8, !dbg !342
  %worklist38 = load i64, ptr %worklist, align 8, !dbg !343
  %front39 = load i64, ptr %front, align 8, !dbg !343
  %idx = call i64 @List.__index(i64 %worklist38, i64 %front39), !dbg !343
  %bid = alloca i64, align 8, !dbg !343
  store i64 %idx, ptr %bid, align 8, !dbg !343
    #dbg_declare(ptr %bid, !309, !DIExpression(), !344)
  %front40 = load i64, ptr %front, align 8, !dbg !345
  %add41 = add i64 %front40, 1, !dbg !345
  store i64 %add41, ptr %front, align 8, !dbg !345
  %p_off42 = load i64, ptr %p_off, align 8, !dbg !346
  %idx43 = call i64 @List.__index(i64 %p_off42, i64 %idx), !dbg !346
  %po = alloca i64, align 8, !dbg !346
  store i64 %idx43, ptr %po, align 8, !dbg !346
    #dbg_declare(ptr %po, !310, !DIExpression(), !347)
  %p_cnt44 = load i64, ptr %p_cnt, align 8, !dbg !348
  %idx45 = call i64 @List.__index(i64 %p_cnt44, i64 %idx), !dbg !348
  %pc = alloca i64, align 8, !dbg !348
  store i64 %idx45, ptr %pc, align 8, !dbg !348
    #dbg_declare(ptr %pc, !311, !DIExpression(), !349)
  %j = alloca i64, align 8, !dbg !350
  store i64 0, ptr %j, align 8, !dbg !350
  br label %for.cond46, !dbg !350

post.break:                                       ; No predecessors!
  br label %merge35, !dbg !341

for.cond46:                                       ; preds = %for.inc48, %merge35
  %i50 = load i64, ptr %j, align 8, !dbg !350
  %cmp51 = icmp slt i64 %i50, %idx45, !dbg !350
  br i1 %cmp51, label %for.body47, label %for.end49, !dbg !350

for.body47:                                       ; preds = %for.cond46
  %p_ids52 = load i64, ptr %p_ids, align 8, !dbg !351
  %j53 = load i64, ptr %j, align 8, !dbg !351
  %add54 = add i64 %idx43, %j53, !dbg !351
  %idx55 = call i64 @List.__index(i64 %p_ids52, i64 %add54), !dbg !351
  %pred = alloca i64, align 8, !dbg !351
  store i64 %idx55, ptr %pred, align 8, !dbg !351
    #dbg_declare(ptr %pred, !312, !DIExpression(), !352)
  %n56 = load i64, ptr %n, align 8, !dbg !351
  %lt57 = icmp slt i64 %idx55, %n56, !dbg !351
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !351
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !351
  br i1 %cond59, label %then60, label %else61, !dbg !351

for.inc48:                                        ; preds = %merge62
  %i.cur80 = load i64, ptr %j, align 8, !dbg !353
  %i.next81 = add i64 %i.cur80, 1, !dbg !353
  store i64 %i.next81, ptr %j, align 8, !dbg !353
  br label %for.cond46, !dbg !353

for.end49:                                        ; preds = %for.cond46
  br label %while.cond, !dbg !353

then60:                                           ; preds = %for.body47
  %in_loop63 = load i64, ptr %in_loop, align 8, !dbg !351
  %idx64 = call i64 @List.__index(i64 %in_loop63, i64 %idx55), !dbg !351
  %not.cmp = icmp eq i64 %idx64, 0, !dbg !351
  %not = zext i1 %not.cmp to i64, !dbg !351
  %cond65 = trunc i64 %not to i1, !dbg !351
  br i1 %cond65, label %then66, label %else67, !dbg !351

else61:                                           ; preds = %for.body47
  br label %merge62, !dbg !353

merge62:                                          ; preds = %else61, %merge68
  %ifval79 = phi i64 [ %ifval78, %merge68 ], [ 0, %else61 ], !dbg !353
  br label %for.inc48, !dbg !353

then66:                                           ; preds = %then60
  %in_loop69 = load i64, ptr %in_loop, align 8, !dbg !354
  %n70 = load i64, ptr %n, align 8, !dbg !354
  %call71 = call i64 @set_bool(i64 %in_loop69, i64 %idx55, i64 1, i64 %n70), !dbg !354
  store i64 %call71, ptr %in_loop, align 8, !dbg !354
  %out72 = load i64, ptr %out, align 8, !dbg !354
  %call73 = call i64 @List.push(i64 %out72, i64 %idx55), !dbg !354
  %count74 = load i64, ptr %count, align 8, !dbg !353
  %add75 = add i64 %count74, 1, !dbg !353
  store i64 %add75, ptr %count, align 8, !dbg !353
  %worklist76 = load i64, ptr %worklist, align 8, !dbg !353
  %call77 = call i64 @List.push(i64 %worklist76, i64 %idx55), !dbg !353
  br label %merge68, !dbg !353

else67:                                           ; preds = %then60
  br label %merge68, !dbg !353

merge68:                                          ; preds = %else67, %then66
  %ifval78 = phi i64 [ %call77, %then66 ], [ 0, %else67 ], !dbg !353
  br label %merge62, !dbg !353
}

define ptr @get_preds(ptr %0, i64 %1) !dbg !355 {
entry:
  %cfg = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %cfg, align 8, !dbg !319
  %block_id = alloca i64, align 8, !dbg !319
  store i64 %1, ptr %block_id, align 8, !dbg !319
  %result = alloca i64, align 8, !dbg !360
  %call = call i64 @List.new(), !dbg !360
  store i64 %call, ptr %result, align 8, !dbg !360
    #dbg_declare(ptr %result, !357, !DIExpression(), !361)
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !360
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !360
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !360
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !360
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !360
  %num_blocks = load i64, ptr %field, align 8, !dbg !360
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !360
  %ge.i64 = zext i1 %ge to i64, !dbg !360
  %cond = trunc i64 %ge.i64 to i1, !dbg !360
  br i1 %cond, label %then, label %else, !dbg !360

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !362
  %ret.ptr = inttoptr i64 %result3 to ptr, !dbg !362
  ret ptr %ret.ptr, !dbg !362

else:                                             ; preds = %entry
  br label %merge, !dbg !362

merge:                                            ; preds = %else
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !363
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !363
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !363
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !363
  %pred_offsets = load i64, ptr %field7, align 8, !dbg !363
  %block_id8 = load i64, ptr %block_id, align 8, !dbg !363
  %idx = call i64 @List.__index(i64 %pred_offsets, i64 %block_id8), !dbg !363
  %off = alloca i64, align 8, !dbg !363
  store i64 %idx, ptr %off, align 8, !dbg !363
    #dbg_declare(ptr %off, !358, !DIExpression(), !364)
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !365
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !365
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !365
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !365
  %pred_counts = load i64, ptr %field12, align 8, !dbg !365
  %block_id13 = load i64, ptr %block_id, align 8, !dbg !365
  %idx14 = call i64 @List.__index(i64 %pred_counts, i64 %block_id13), !dbg !365
  %cnt = alloca i64, align 8, !dbg !365
  store i64 %idx14, ptr %cnt, align 8, !dbg !365
    #dbg_declare(ptr %cnt, !359, !DIExpression(), !366)
  %i = alloca i64, align 8, !dbg !367
  store i64 0, ptr %i, align 8, !dbg !367
  br label %for.cond, !dbg !367

for.cond:                                         ; preds = %for.inc, %merge
  %i15 = load i64, ptr %i, align 8, !dbg !367
  %cmp = icmp slt i64 %i15, %idx14, !dbg !367
  br i1 %cmp, label %for.body, label %for.end, !dbg !367

for.body:                                         ; preds = %for.cond
  %result16 = load i64, ptr %result, align 8, !dbg !367
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !367
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !367
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !367
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !367
  %pred_ids = load i64, ptr %field20, align 8, !dbg !367
  %i21 = load i64, ptr %i, align 8, !dbg !367
  %add = add i64 %idx, %i21, !dbg !367
  %idx22 = call i64 @List.__index(i64 %pred_ids, i64 %add), !dbg !367
  %call23 = call i64 @List.push(i64 %result16, i64 %idx22), !dbg !367
  br label %for.inc, !dbg !367

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !367
  %i.next = add i64 %i.cur, 1, !dbg !367
  store i64 %i.next, ptr %i, align 8, !dbg !367
  br label %for.cond, !dbg !367

for.end:                                          ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !368
  %ret.ptr25 = inttoptr i64 %result24 to ptr, !dbg !368
  ret ptr %ret.ptr25, !dbg !368
}

define ptr @get_succs(ptr %0, i64 %1) !dbg !369 {
entry:
  %cfg = alloca ptr, align 8, !dbg !368
  store ptr %0, ptr %cfg, align 8, !dbg !368
  %block_id = alloca i64, align 8, !dbg !368
  store i64 %1, ptr %block_id, align 8, !dbg !368
  %result = alloca i64, align 8, !dbg !374
  %call = call i64 @List.new(), !dbg !374
  store i64 %call, ptr %result, align 8, !dbg !374
    #dbg_declare(ptr %result, !371, !DIExpression(), !375)
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !374
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !374
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !374
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !374
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !374
  %num_blocks = load i64, ptr %field, align 8, !dbg !374
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !374
  %ge.i64 = zext i1 %ge to i64, !dbg !374
  %cond = trunc i64 %ge.i64 to i1, !dbg !374
  br i1 %cond, label %then, label %else, !dbg !374

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !376
  %ret.ptr = inttoptr i64 %result3 to ptr, !dbg !376
  ret ptr %ret.ptr, !dbg !376

else:                                             ; preds = %entry
  br label %merge, !dbg !376

merge:                                            ; preds = %else
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !377
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !377
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !377
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !377
  %succ_offsets = load i64, ptr %field7, align 8, !dbg !377
  %block_id8 = load i64, ptr %block_id, align 8, !dbg !377
  %idx = call i64 @List.__index(i64 %succ_offsets, i64 %block_id8), !dbg !377
  %off = alloca i64, align 8, !dbg !377
  store i64 %idx, ptr %off, align 8, !dbg !377
    #dbg_declare(ptr %off, !372, !DIExpression(), !378)
  %cfg9 = load ptr, ptr %cfg, align 8, !dbg !379
  %v.i6410 = ptrtoint ptr %cfg9 to i64, !dbg !379
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !379
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !379
  %succ_counts = load i64, ptr %field12, align 8, !dbg !379
  %block_id13 = load i64, ptr %block_id, align 8, !dbg !379
  %idx14 = call i64 @List.__index(i64 %succ_counts, i64 %block_id13), !dbg !379
  %cnt = alloca i64, align 8, !dbg !379
  store i64 %idx14, ptr %cnt, align 8, !dbg !379
    #dbg_declare(ptr %cnt, !373, !DIExpression(), !380)
  %i = alloca i64, align 8, !dbg !381
  store i64 0, ptr %i, align 8, !dbg !381
  br label %for.cond, !dbg !381

for.cond:                                         ; preds = %for.inc, %merge
  %i15 = load i64, ptr %i, align 8, !dbg !381
  %cmp = icmp slt i64 %i15, %idx14, !dbg !381
  br i1 %cmp, label %for.body, label %for.end, !dbg !381

for.body:                                         ; preds = %for.cond
  %result16 = load i64, ptr %result, align 8, !dbg !381
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !381
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !381
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !381
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !381
  %succ_ids = load i64, ptr %field20, align 8, !dbg !381
  %i21 = load i64, ptr %i, align 8, !dbg !381
  %add = add i64 %idx, %i21, !dbg !381
  %idx22 = call i64 @List.__index(i64 %succ_ids, i64 %add), !dbg !381
  %call23 = call i64 @List.push(i64 %result16, i64 %idx22), !dbg !381
  br label %for.inc, !dbg !381

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !381
  %i.next = add i64 %i.cur, 1, !dbg !381
  store i64 %i.next, ptr %i, align 8, !dbg !381
  br label %for.cond, !dbg !381

for.end:                                          ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !382
  %ret.ptr25 = inttoptr i64 %result24 to ptr, !dbg !382
  ret ptr %ret.ptr25, !dbg !382
}

define i1 @dominates(ptr %0, i64 %1, i64 %2) !dbg !383 {
entry:
  %cfg = alloca ptr, align 8, !dbg !382
  store ptr %0, ptr %cfg, align 8, !dbg !382
  %a = alloca i64, align 8, !dbg !382
  store i64 %1, ptr %a, align 8, !dbg !382
  %b = alloca i64, align 8, !dbg !382
  store i64 %2, ptr %b, align 8, !dbg !382
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !384
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !384
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !384
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !384
  %idom = load i64, ptr %field, align 8, !dbg !384
  %a2 = load i64, ptr %a, align 8, !dbg !384
  %b3 = load i64, ptr %b, align 8, !dbg !384
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !384
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !384
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !384
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !384
  %num_blocks = load i64, ptr %field7, align 8, !dbg !384
  %a.ptr = inttoptr i64 %idom to ptr, !dbg !384
  %call = call i1 @dom_query(ptr %a.ptr, i64 %a2, i64 %b3, i64 %num_blocks), !dbg !384
  %p.nat = zext i1 %call to i64, !dbg !384
  %r.i1 = trunc i64 %p.nat to i1, !dbg !384
  ret i1 %r.i1, !dbg !384
}

define i1 @is_loop_header(ptr %0, i64 %1) !dbg !385 {
entry:
  %cfg = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %cfg, align 8, !dbg !384
  %block_id = alloca i64, align 8, !dbg !384
  store i64 %1, ptr %block_id, align 8, !dbg !384
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !386
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !386
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !386
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !386
  %loop_headers = load i64, ptr %field, align 8, !dbg !386
  %call = call i64 @List.len(i64 %loop_headers), !dbg !386
  %i = alloca i64, align 8, !dbg !386
  store i64 0, ptr %i, align 8, !dbg !386
  br label %for.cond, !dbg !386

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !386
  %cmp = icmp slt i64 %i2, %call, !dbg !386
  br i1 %cmp, label %for.body, label %for.end, !dbg !386

for.body:                                         ; preds = %for.cond
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !386
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !386
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !386
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 12, !dbg !386
  %loop_headers7 = load i64, ptr %field6, align 8, !dbg !386
  %i8 = load i64, ptr %i, align 8, !dbg !386
  %idx = call i64 @List.__index(i64 %loop_headers7, i64 %i8), !dbg !386
  %block_id9 = load i64, ptr %block_id, align 8, !dbg !386
  %eq = icmp eq i64 %idx, %block_id9, !dbg !386
  %eq.i64 = zext i1 %eq to i64, !dbg !386
  %cond = trunc i64 %eq.i64 to i1, !dbg !386
  br i1 %cond, label %then, label %else, !dbg !386

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !387
  %i.next = add i64 %i.cur, 1, !dbg !387
  store i64 %i.next, ptr %i, align 8, !dbg !387
  br label %for.cond, !dbg !387

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !388

then:                                             ; preds = %for.body
  ret i1 true, !dbg !387

else:                                             ; preds = %for.body
  br label %merge, !dbg !387

merge:                                            ; preds = %else
  br label %for.inc, !dbg !387
}

define ptr @get_loop_blocks(ptr %0, i64 %1) !dbg !389 {
entry:
  %cfg = alloca ptr, align 8, !dbg !388
  store ptr %0, ptr %cfg, align 8, !dbg !388
  %header = alloca i64, align 8, !dbg !388
  store i64 %1, ptr %header, align 8, !dbg !388
  %result = alloca i64, align 8, !dbg !394
  %call = call i64 @List.new(), !dbg !394
  store i64 %call, ptr %result, align 8, !dbg !394
    #dbg_declare(ptr %result, !391, !DIExpression(), !395)
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !396
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !396
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !396
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !396
  %loop_headers = load i64, ptr %field, align 8, !dbg !396
  %call2 = call i64 @List.len(i64 %loop_headers), !dbg !396
  %i = alloca i64, align 8, !dbg !396
  store i64 0, ptr %i, align 8, !dbg !396
  br label %for.cond, !dbg !396

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !396
  %cmp = icmp slt i64 %i3, %call2, !dbg !396
  br i1 %cmp, label %for.body, label %for.end, !dbg !396

for.body:                                         ; preds = %for.cond
  %cfg4 = load ptr, ptr %cfg, align 8, !dbg !396
  %v.i645 = ptrtoint ptr %cfg4 to i64, !dbg !396
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !396
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 12, !dbg !396
  %loop_headers8 = load i64, ptr %field7, align 8, !dbg !396
  %i9 = load i64, ptr %i, align 8, !dbg !396
  %idx = call i64 @List.__index(i64 %loop_headers8, i64 %i9), !dbg !396
  %header10 = load i64, ptr %header, align 8, !dbg !396
  %eq = icmp eq i64 %idx, %header10, !dbg !396
  %eq.i64 = zext i1 %eq to i64, !dbg !396
  %cond = trunc i64 %eq.i64 to i1, !dbg !396
  br i1 %cond, label %then, label %else, !dbg !396

for.inc:                                          ; preds = %merge
  %i.cur38 = load i64, ptr %i, align 8, !dbg !397
  %i.next39 = add i64 %i.cur38, 1, !dbg !397
  store i64 %i.next39, ptr %i, align 8, !dbg !397
  br label %for.cond, !dbg !397

for.end:                                          ; preds = %for.cond
  %result40 = load i64, ptr %result, align 8, !dbg !398
  %ret.ptr41 = inttoptr i64 %result40 to ptr, !dbg !398
  ret ptr %ret.ptr41, !dbg !398

then:                                             ; preds = %for.body
  %cfg11 = load ptr, ptr %cfg, align 8, !dbg !399
  %v.i6412 = ptrtoint ptr %cfg11 to i64, !dbg !399
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !399
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 13, !dbg !399
  %loop_offsets = load i64, ptr %field14, align 8, !dbg !399
  %i15 = load i64, ptr %i, align 8, !dbg !399
  %idx16 = call i64 @List.__index(i64 %loop_offsets, i64 %i15), !dbg !399
  %off = alloca i64, align 8, !dbg !399
  store i64 %idx16, ptr %off, align 8, !dbg !399
    #dbg_declare(ptr %off, !392, !DIExpression(), !400)
  %cfg17 = load ptr, ptr %cfg, align 8, !dbg !401
  %v.i6418 = ptrtoint ptr %cfg17 to i64, !dbg !401
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !401
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 14, !dbg !401
  %loop_sizes = load i64, ptr %field20, align 8, !dbg !401
  %i21 = load i64, ptr %i, align 8, !dbg !401
  %idx22 = call i64 @List.__index(i64 %loop_sizes, i64 %i21), !dbg !401
  %sz = alloca i64, align 8, !dbg !401
  store i64 %idx22, ptr %sz, align 8, !dbg !401
    #dbg_declare(ptr %sz, !393, !DIExpression(), !402)
  %j = alloca i64, align 8, !dbg !403
  store i64 0, ptr %j, align 8, !dbg !403
  br label %for.cond23, !dbg !403

else:                                             ; preds = %for.body
  br label %merge, !dbg !397

merge:                                            ; preds = %else
  br label %for.inc, !dbg !397

for.cond23:                                       ; preds = %for.inc25, %then
  %i27 = load i64, ptr %j, align 8, !dbg !403
  %cmp28 = icmp slt i64 %i27, %idx22, !dbg !403
  br i1 %cmp28, label %for.body24, label %for.end26, !dbg !403

for.body24:                                       ; preds = %for.cond23
  %result29 = load i64, ptr %result, align 8, !dbg !403
  %cfg30 = load ptr, ptr %cfg, align 8, !dbg !403
  %v.i6431 = ptrtoint ptr %cfg30 to i64, !dbg !403
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !403
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 15, !dbg !403
  %loop_body_ids = load i64, ptr %field33, align 8, !dbg !403
  %j34 = load i64, ptr %j, align 8, !dbg !403
  %add = add i64 %idx16, %j34, !dbg !403
  %idx35 = call i64 @List.__index(i64 %loop_body_ids, i64 %add), !dbg !403
  %call36 = call i64 @List.push(i64 %result29, i64 %idx35), !dbg !403
  br label %for.inc25, !dbg !403

for.inc25:                                        ; preds = %for.body24
  %i.cur = load i64, ptr %j, align 8, !dbg !403
  %i.next = add i64 %i.cur, 1, !dbg !403
  store i64 %i.next, ptr %j, align 8, !dbg !403
  br label %for.cond23, !dbg !403

for.end26:                                        ; preds = %for.cond23
  %result37 = load i64, ptr %result, align 8, !dbg !397
  %ret.ptr = inttoptr i64 %result37 to ptr, !dbg !397
  ret ptr %ret.ptr, !dbg !397
}

define i1 @is_reachable(ptr %0, i64 %1) !dbg !274 {
entry:
  %cfg = alloca ptr, align 8, !dbg !398
  store ptr %0, ptr %cfg, align 8, !dbg !398
  %block_id = alloca i64, align 8, !dbg !398
  store i64 %1, ptr %block_id, align 8, !dbg !398
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !398
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !398
  %v.i64 = ptrtoint ptr %cfg2 to i64, !dbg !398
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !398
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !398
  %num_blocks = load i64, ptr %field, align 8, !dbg !398
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !398
  %ge.i64 = zext i1 %ge to i64, !dbg !398
  %cond = trunc i64 %ge.i64 to i1, !dbg !398
  br i1 %cond, label %then, label %else, !dbg !398

then:                                             ; preds = %entry
  ret i1 false, !dbg !404

else:                                             ; preds = %entry
  br label %merge, !dbg !404

merge:                                            ; preds = %else
  %cfg3 = load ptr, ptr %cfg, align 8, !dbg !273
  %v.i644 = ptrtoint ptr %cfg3 to i64, !dbg !273
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !273
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 10, !dbg !273
  %reachable = load i64, ptr %field6, align 8, !dbg !273
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !273
  %idx = call i64 @List.__index(i64 %reachable, i64 %block_id7), !dbg !273
  %r.i1 = trunc i64 %idx to i1, !dbg !273
  ret i1 %r.i1, !dbg !273
}

define void @cfg_analyze_edges(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !405 {
entry:
  %succ_offsets = alloca ptr, align 8, !dbg !281
  store ptr %0, ptr %succ_offsets, align 8, !dbg !281
  %succ_counts = alloca ptr, align 8, !dbg !281
  store ptr %1, ptr %succ_counts, align 8, !dbg !281
  %succ_ids = alloca ptr, align 8, !dbg !281
  store ptr %2, ptr %succ_ids, align 8, !dbg !281
  %n = alloca i64, align 8, !dbg !281
  store i64 %3, ptr %n, align 8, !dbg !281
  %n1 = load i64, ptr %n, align 8, !dbg !419
  store i64 %n1, ptr @_cfg_num_blocks, align 8, !dbg !419
  store i64 0, ptr @_cfg_loop_count, align 8, !dbg !420
  store i64 0, ptr @_cfg_reachable_count, align 8, !dbg !421
  %n2 = load i64, ptr %n, align 8, !dbg !421
  %eq = icmp eq i64 %n2, 0, !dbg !421
  %eq.i64 = zext i1 %eq to i64, !dbg !421
  %cond = trunc i64 %eq.i64 to i1, !dbg !421
  br i1 %cond, label %then, label %else, !dbg !421

then:                                             ; preds = %entry
  ret void, !dbg !422

else:                                             ; preds = %entry
  br label %merge, !dbg !422

merge:                                            ; preds = %else
  %pred_offsets = alloca i64, align 8, !dbg !423
  %call = call i64 @List.new(), !dbg !423
  store i64 %call, ptr %pred_offsets, align 8, !dbg !423
    #dbg_declare(ptr %pred_offsets, !407, !DIExpression(), !424)
  %pred_counts = alloca i64, align 8, !dbg !425
  %call3 = call i64 @List.new(), !dbg !425
  store i64 %call3, ptr %pred_counts, align 8, !dbg !425
    #dbg_declare(ptr %pred_counts, !408, !DIExpression(), !426)
  %pred_ids = alloca i64, align 8, !dbg !427
  %call4 = call i64 @List.new(), !dbg !427
  store i64 %call4, ptr %pred_ids, align 8, !dbg !427
    #dbg_declare(ptr %pred_ids, !409, !DIExpression(), !428)
  %n5 = load i64, ptr %n, align 8, !dbg !427
  %succ_offsets6 = load i64, ptr %succ_offsets, align 8, !dbg !427
  %succ_counts7 = load i64, ptr %succ_counts, align 8, !dbg !427
  %succ_ids8 = load i64, ptr %succ_ids, align 8, !dbg !427
  %pred_offsets9 = load i64, ptr %pred_offsets, align 8, !dbg !427
  %pred_counts10 = load i64, ptr %pred_counts, align 8, !dbg !427
  %pred_ids11 = load i64, ptr %pred_ids, align 8, !dbg !427
  %a.ptr = inttoptr i64 %succ_offsets6 to ptr, !dbg !427
  %a.ptr12 = inttoptr i64 %succ_counts7 to ptr, !dbg !427
  %a.ptr13 = inttoptr i64 %succ_ids8 to ptr, !dbg !427
  %a.ptr14 = inttoptr i64 %pred_offsets9 to ptr, !dbg !427
  %a.ptr15 = inttoptr i64 %pred_counts10 to ptr, !dbg !427
  %a.ptr16 = inttoptr i64 %pred_ids11 to ptr, !dbg !427
  call void @build_preds(i64 %n5, ptr %a.ptr, ptr %a.ptr12, ptr %a.ptr13, ptr %a.ptr14, ptr %a.ptr15, ptr %a.ptr16), !dbg !427
  %reachable = alloca i64, align 8, !dbg !429
  %n17 = load i64, ptr %n, align 8, !dbg !429
  %succ_offsets18 = load i64, ptr %succ_offsets, align 8, !dbg !429
  %succ_counts19 = load i64, ptr %succ_counts, align 8, !dbg !429
  %succ_ids20 = load i64, ptr %succ_ids, align 8, !dbg !429
  %a.ptr21 = inttoptr i64 %succ_offsets18 to ptr, !dbg !429
  %a.ptr22 = inttoptr i64 %succ_counts19 to ptr, !dbg !429
  %a.ptr23 = inttoptr i64 %succ_ids20 to ptr, !dbg !429
  %call24 = call ptr @compute_reachable(i64 %n17, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23), !dbg !429
  %r.nat = ptrtoint ptr %call24 to i64, !dbg !429
  store i64 %r.nat, ptr %reachable, align 8, !dbg !429
    #dbg_declare(ptr %reachable, !410, !DIExpression(), !430)
  %reach_count = alloca i64, align 8, !dbg !431
  store i64 0, ptr %reach_count, align 8, !dbg !431
    #dbg_declare(ptr %reach_count, !411, !DIExpression(), !432)
  %n25 = load i64, ptr %n, align 8, !dbg !433
  %i = alloca i64, align 8, !dbg !433
  store i64 0, ptr %i, align 8, !dbg !433
  br label %for.cond, !dbg !433

for.cond:                                         ; preds = %for.inc, %merge
  %i26 = load i64, ptr %i, align 8, !dbg !433
  %cmp = icmp slt i64 %i26, %n25, !dbg !433
  br i1 %cmp, label %for.body, label %for.end, !dbg !433

for.body:                                         ; preds = %for.cond
  %reachable27 = load i64, ptr %reachable, align 8, !dbg !433
  %i28 = load i64, ptr %i, align 8, !dbg !433
  %idx = call i64 @List.__index(i64 %reachable27, i64 %i28), !dbg !433
  %cond29 = trunc i64 %idx to i1, !dbg !433
  br i1 %cond29, label %then30, label %else31, !dbg !433

for.inc:                                          ; preds = %merge32
  %i.cur = load i64, ptr %i, align 8, !dbg !434
  %i.next = add i64 %i.cur, 1, !dbg !434
  store i64 %i.next, ptr %i, align 8, !dbg !434
  br label %for.cond, !dbg !434

for.end:                                          ; preds = %for.cond
  %reach_count34 = load i64, ptr %reach_count, align 8, !dbg !435
  store i64 %reach_count34, ptr @_cfg_reachable_count, align 8, !dbg !435
  %rpo_order = alloca i64, align 8, !dbg !436
  %call35 = call i64 @List.new(), !dbg !436
  store i64 %call35, ptr %rpo_order, align 8, !dbg !436
    #dbg_declare(ptr %rpo_order, !412, !DIExpression(), !437)
  %rpo_pos = alloca i64, align 8, !dbg !438
  %call36 = call i64 @List.new(), !dbg !438
  store i64 %call36, ptr %rpo_pos, align 8, !dbg !438
    #dbg_declare(ptr %rpo_pos, !413, !DIExpression(), !439)
  %n37 = load i64, ptr %n, align 8, !dbg !438
  %succ_offsets38 = load i64, ptr %succ_offsets, align 8, !dbg !438
  %succ_counts39 = load i64, ptr %succ_counts, align 8, !dbg !438
  %succ_ids40 = load i64, ptr %succ_ids, align 8, !dbg !438
  %rpo_order41 = load i64, ptr %rpo_order, align 8, !dbg !438
  %rpo_pos42 = load i64, ptr %rpo_pos, align 8, !dbg !438
  %a.ptr43 = inttoptr i64 %succ_offsets38 to ptr, !dbg !438
  %a.ptr44 = inttoptr i64 %succ_counts39 to ptr, !dbg !438
  %a.ptr45 = inttoptr i64 %succ_ids40 to ptr, !dbg !438
  %a.ptr46 = inttoptr i64 %rpo_order41 to ptr, !dbg !438
  %a.ptr47 = inttoptr i64 %rpo_pos42 to ptr, !dbg !438
  call void @compute_rpo(i64 %n37, ptr %a.ptr43, ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46, ptr %a.ptr47), !dbg !438
  %idom = alloca i64, align 8, !dbg !440
  %n48 = load i64, ptr %n, align 8, !dbg !440
  %pred_offsets49 = load i64, ptr %pred_offsets, align 8, !dbg !440
  %pred_counts50 = load i64, ptr %pred_counts, align 8, !dbg !440
  %pred_ids51 = load i64, ptr %pred_ids, align 8, !dbg !440
  %rpo_order52 = load i64, ptr %rpo_order, align 8, !dbg !440
  %rpo_pos53 = load i64, ptr %rpo_pos, align 8, !dbg !440
  %a.ptr54 = inttoptr i64 %pred_offsets49 to ptr, !dbg !440
  %a.ptr55 = inttoptr i64 %pred_counts50 to ptr, !dbg !440
  %a.ptr56 = inttoptr i64 %pred_ids51 to ptr, !dbg !440
  %a.ptr57 = inttoptr i64 %rpo_order52 to ptr, !dbg !440
  %a.ptr58 = inttoptr i64 %rpo_pos53 to ptr, !dbg !440
  %call59 = call ptr @compute_dominators(i64 %n48, ptr %a.ptr54, ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57, ptr %a.ptr58), !dbg !440
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !440
  store i64 %r.nat60, ptr %idom, align 8, !dbg !440
    #dbg_declare(ptr %idom, !414, !DIExpression(), !441)
  %loop_headers = alloca i64, align 8, !dbg !442
  %call61 = call i64 @List.new(), !dbg !442
  store i64 %call61, ptr %loop_headers, align 8, !dbg !442
    #dbg_declare(ptr %loop_headers, !415, !DIExpression(), !443)
  %loop_offsets = alloca i64, align 8, !dbg !444
  %call62 = call i64 @List.new(), !dbg !444
  store i64 %call62, ptr %loop_offsets, align 8, !dbg !444
    #dbg_declare(ptr %loop_offsets, !416, !DIExpression(), !445)
  %loop_sizes = alloca i64, align 8, !dbg !446
  %call63 = call i64 @List.new(), !dbg !446
  store i64 %call63, ptr %loop_sizes, align 8, !dbg !446
    #dbg_declare(ptr %loop_sizes, !417, !DIExpression(), !447)
  %loop_body_ids = alloca i64, align 8, !dbg !448
  %call64 = call i64 @List.new(), !dbg !448
  store i64 %call64, ptr %loop_body_ids, align 8, !dbg !448
    #dbg_declare(ptr %loop_body_ids, !418, !DIExpression(), !449)
  %n65 = load i64, ptr %n, align 8, !dbg !448
  %succ_offsets66 = load i64, ptr %succ_offsets, align 8, !dbg !448
  %succ_counts67 = load i64, ptr %succ_counts, align 8, !dbg !448
  %succ_ids68 = load i64, ptr %succ_ids, align 8, !dbg !448
  %idom69 = load i64, ptr %idom, align 8, !dbg !448
  %pred_offsets70 = load i64, ptr %pred_offsets, align 8, !dbg !448
  %pred_counts71 = load i64, ptr %pred_counts, align 8, !dbg !448
  %pred_ids72 = load i64, ptr %pred_ids, align 8, !dbg !448
  %loop_headers73 = load i64, ptr %loop_headers, align 8, !dbg !448
  %loop_offsets74 = load i64, ptr %loop_offsets, align 8, !dbg !448
  %loop_sizes75 = load i64, ptr %loop_sizes, align 8, !dbg !448
  %loop_body_ids76 = load i64, ptr %loop_body_ids, align 8, !dbg !448
  %a.ptr77 = inttoptr i64 %succ_offsets66 to ptr, !dbg !448
  %a.ptr78 = inttoptr i64 %succ_counts67 to ptr, !dbg !448
  %a.ptr79 = inttoptr i64 %succ_ids68 to ptr, !dbg !448
  %a.ptr80 = inttoptr i64 %idom69 to ptr, !dbg !448
  %a.ptr81 = inttoptr i64 %pred_offsets70 to ptr, !dbg !448
  %a.ptr82 = inttoptr i64 %pred_counts71 to ptr, !dbg !448
  %a.ptr83 = inttoptr i64 %pred_ids72 to ptr, !dbg !448
  %a.ptr84 = inttoptr i64 %loop_headers73 to ptr, !dbg !448
  %a.ptr85 = inttoptr i64 %loop_offsets74 to ptr, !dbg !448
  call void @detect_loops(i64 %n65, ptr %a.ptr77, ptr %a.ptr78, ptr %a.ptr79, ptr %a.ptr80, ptr %a.ptr81, ptr %a.ptr82, ptr %a.ptr83, ptr %a.ptr84, ptr %a.ptr85, i64 %loop_sizes75, i64 %loop_body_ids76), !dbg !448
  %loop_headers86 = load i64, ptr %loop_headers, align 8, !dbg !450
  %call87 = call i64 @List.len(i64 %loop_headers86), !dbg !450
  store i64 %call87, ptr @_cfg_loop_count, align 8, !dbg !450
  ret void, !dbg !450

then30:                                           ; preds = %for.body
  %reach_count33 = load i64, ptr %reach_count, align 8, !dbg !434
  %add = add i64 %reach_count33, 1, !dbg !434
  store i64 %add, ptr %reach_count, align 8, !dbg !434
  br label %merge32, !dbg !434

else31:                                           ; preds = %for.body
  br label %merge32, !dbg !434

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %add, %then30 ], [ 0, %else31 ], !dbg !434
  br label %for.inc, !dbg !434
}

define i64 @cfg_result_blocks() !dbg !451 {
entry:
  %_cfg_num_blocks = load i64, ptr @_cfg_num_blocks, align 8, !dbg !452
  ret i64 %_cfg_num_blocks, !dbg !452
}

define i64 @cfg_result_loops() !dbg !453 {
entry:
  %_cfg_loop_count = load i64, ptr @_cfg_loop_count, align 8, !dbg !454
  ret i64 %_cfg_loop_count, !dbg !454
}

define i64 @cfg_result_reachable() !dbg !455 {
entry:
  %_cfg_reachable_count = load i64, ptr @_cfg_reachable_count, align 8, !dbg !456
  ret i64 %_cfg_reachable_count, !dbg !456
}

define void @cfg_analyze_full(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4, ptr %5) !dbg !457 {
entry:
  %succ_offsets = alloca ptr, align 8, !dbg !456
  store ptr %0, ptr %succ_offsets, align 8, !dbg !456
  %succ_counts = alloca ptr, align 8, !dbg !456
  store ptr %1, ptr %succ_counts, align 8, !dbg !456
  %succ_ids = alloca ptr, align 8, !dbg !456
  store ptr %2, ptr %succ_ids, align 8, !dbg !456
  %n = alloca i64, align 8, !dbg !456
  store i64 %3, ptr %n, align 8, !dbg !456
  %reachable_out = alloca ptr, align 8, !dbg !456
  store ptr %4, ptr %reachable_out, align 8, !dbg !456
  %rpo_order_out = alloca ptr, align 8, !dbg !456
  store ptr %5, ptr %rpo_order_out, align 8, !dbg !456
  %n1 = load i64, ptr %n, align 8, !dbg !471
  store i64 %n1, ptr @_cfg_num_blocks, align 8, !dbg !471
  store i64 0, ptr @_cfg_loop_count, align 8, !dbg !472
  store i64 0, ptr @_cfg_reachable_count, align 8, !dbg !473
  %n2 = load i64, ptr %n, align 8, !dbg !473
  %eq = icmp eq i64 %n2, 0, !dbg !473
  %eq.i64 = zext i1 %eq to i64, !dbg !473
  %cond = trunc i64 %eq.i64 to i1, !dbg !473
  br i1 %cond, label %then, label %else, !dbg !473

then:                                             ; preds = %entry
  ret void, !dbg !474

else:                                             ; preds = %entry
  br label %merge, !dbg !474

merge:                                            ; preds = %else
  %pred_offsets = alloca i64, align 8, !dbg !475
  %call = call i64 @List.new(), !dbg !475
  store i64 %call, ptr %pred_offsets, align 8, !dbg !475
    #dbg_declare(ptr %pred_offsets, !459, !DIExpression(), !476)
  %pred_counts = alloca i64, align 8, !dbg !477
  %call3 = call i64 @List.new(), !dbg !477
  store i64 %call3, ptr %pred_counts, align 8, !dbg !477
    #dbg_declare(ptr %pred_counts, !460, !DIExpression(), !478)
  %pred_ids = alloca i64, align 8, !dbg !479
  %call4 = call i64 @List.new(), !dbg !479
  store i64 %call4, ptr %pred_ids, align 8, !dbg !479
    #dbg_declare(ptr %pred_ids, !461, !DIExpression(), !480)
  %n5 = load i64, ptr %n, align 8, !dbg !479
  %succ_offsets6 = load i64, ptr %succ_offsets, align 8, !dbg !479
  %succ_counts7 = load i64, ptr %succ_counts, align 8, !dbg !479
  %succ_ids8 = load i64, ptr %succ_ids, align 8, !dbg !479
  %pred_offsets9 = load i64, ptr %pred_offsets, align 8, !dbg !479
  %pred_counts10 = load i64, ptr %pred_counts, align 8, !dbg !479
  %pred_ids11 = load i64, ptr %pred_ids, align 8, !dbg !479
  %a.ptr = inttoptr i64 %succ_offsets6 to ptr, !dbg !479
  %a.ptr12 = inttoptr i64 %succ_counts7 to ptr, !dbg !479
  %a.ptr13 = inttoptr i64 %succ_ids8 to ptr, !dbg !479
  %a.ptr14 = inttoptr i64 %pred_offsets9 to ptr, !dbg !479
  %a.ptr15 = inttoptr i64 %pred_counts10 to ptr, !dbg !479
  %a.ptr16 = inttoptr i64 %pred_ids11 to ptr, !dbg !479
  call void @build_preds(i64 %n5, ptr %a.ptr, ptr %a.ptr12, ptr %a.ptr13, ptr %a.ptr14, ptr %a.ptr15, ptr %a.ptr16), !dbg !479
  %reachable = alloca i64, align 8, !dbg !481
  %n17 = load i64, ptr %n, align 8, !dbg !481
  %succ_offsets18 = load i64, ptr %succ_offsets, align 8, !dbg !481
  %succ_counts19 = load i64, ptr %succ_counts, align 8, !dbg !481
  %succ_ids20 = load i64, ptr %succ_ids, align 8, !dbg !481
  %a.ptr21 = inttoptr i64 %succ_offsets18 to ptr, !dbg !481
  %a.ptr22 = inttoptr i64 %succ_counts19 to ptr, !dbg !481
  %a.ptr23 = inttoptr i64 %succ_ids20 to ptr, !dbg !481
  %call24 = call ptr @compute_reachable(i64 %n17, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23), !dbg !481
  %r.nat = ptrtoint ptr %call24 to i64, !dbg !481
  store i64 %r.nat, ptr %reachable, align 8, !dbg !481
    #dbg_declare(ptr %reachable, !462, !DIExpression(), !482)
  %reach_count = alloca i64, align 8, !dbg !483
  store i64 0, ptr %reach_count, align 8, !dbg !483
    #dbg_declare(ptr %reach_count, !463, !DIExpression(), !484)
  %n25 = load i64, ptr %n, align 8, !dbg !485
  %i = alloca i64, align 8, !dbg !485
  store i64 0, ptr %i, align 8, !dbg !485
  br label %for.cond, !dbg !485

for.cond:                                         ; preds = %for.inc, %merge
  %i26 = load i64, ptr %i, align 8, !dbg !485
  %cmp = icmp slt i64 %i26, %n25, !dbg !485
  br i1 %cmp, label %for.body, label %for.end, !dbg !485

for.body:                                         ; preds = %for.cond
  %reachable27 = load i64, ptr %reachable, align 8, !dbg !485
  %i28 = load i64, ptr %i, align 8, !dbg !485
  %idx = call i64 @List.__index(i64 %reachable27, i64 %i28), !dbg !485
  %cond29 = trunc i64 %idx to i1, !dbg !485
  br i1 %cond29, label %then30, label %else31, !dbg !485

for.inc:                                          ; preds = %merge32
  %i.cur = load i64, ptr %i, align 8, !dbg !486
  %i.next = add i64 %i.cur, 1, !dbg !486
  store i64 %i.next, ptr %i, align 8, !dbg !486
  br label %for.cond, !dbg !486

for.end:                                          ; preds = %for.cond
  %reach_count39 = load i64, ptr %reach_count, align 8, !dbg !487
  store i64 %reach_count39, ptr @_cfg_reachable_count, align 8, !dbg !487
  %rpo_order = alloca i64, align 8, !dbg !488
  %call40 = call i64 @List.new(), !dbg !488
  store i64 %call40, ptr %rpo_order, align 8, !dbg !488
    #dbg_declare(ptr %rpo_order, !464, !DIExpression(), !489)
  %rpo_pos = alloca i64, align 8, !dbg !490
  %call41 = call i64 @List.new(), !dbg !490
  store i64 %call41, ptr %rpo_pos, align 8, !dbg !490
    #dbg_declare(ptr %rpo_pos, !465, !DIExpression(), !491)
  %n42 = load i64, ptr %n, align 8, !dbg !490
  %succ_offsets43 = load i64, ptr %succ_offsets, align 8, !dbg !490
  %succ_counts44 = load i64, ptr %succ_counts, align 8, !dbg !490
  %succ_ids45 = load i64, ptr %succ_ids, align 8, !dbg !490
  %rpo_order46 = load i64, ptr %rpo_order, align 8, !dbg !490
  %rpo_pos47 = load i64, ptr %rpo_pos, align 8, !dbg !490
  %a.ptr48 = inttoptr i64 %succ_offsets43 to ptr, !dbg !490
  %a.ptr49 = inttoptr i64 %succ_counts44 to ptr, !dbg !490
  %a.ptr50 = inttoptr i64 %succ_ids45 to ptr, !dbg !490
  %a.ptr51 = inttoptr i64 %rpo_order46 to ptr, !dbg !490
  %a.ptr52 = inttoptr i64 %rpo_pos47 to ptr, !dbg !490
  call void @compute_rpo(i64 %n42, ptr %a.ptr48, ptr %a.ptr49, ptr %a.ptr50, ptr %a.ptr51, ptr %a.ptr52), !dbg !490
  %rpo_order53 = load i64, ptr %rpo_order, align 8, !dbg !492
  %call54 = call i64 @List.len(i64 %rpo_order53), !dbg !492
  %i55 = alloca i64, align 8, !dbg !492
  store i64 0, ptr %i55, align 8, !dbg !492
  br label %for.cond56, !dbg !492

then30:                                           ; preds = %for.body
  %reach_count33 = load i64, ptr %reach_count, align 8, !dbg !486
  %add = add i64 %reach_count33, 1, !dbg !486
  store i64 %add, ptr %reach_count, align 8, !dbg !486
  br label %merge32, !dbg !486

else31:                                           ; preds = %for.body
  br label %merge32, !dbg !486

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %add, %then30 ], [ 0, %else31 ], !dbg !486
  %reachable_out34 = load i64, ptr %reachable_out, align 8, !dbg !486
  %reachable35 = load i64, ptr %reachable, align 8, !dbg !486
  %i36 = load i64, ptr %i, align 8, !dbg !486
  %idx37 = call i64 @List.__index(i64 %reachable35, i64 %i36), !dbg !486
  %call38 = call i64 @List.push(i64 %reachable_out34, i64 %idx37), !dbg !486
  br label %for.inc, !dbg !486

for.cond56:                                       ; preds = %for.inc58, %for.end
  %i60 = load i64, ptr %i55, align 8, !dbg !492
  %cmp61 = icmp slt i64 %i60, %call54, !dbg !492
  br i1 %cmp61, label %for.body57, label %for.end59, !dbg !492

for.body57:                                       ; preds = %for.cond56
  %rpo_order_out62 = load i64, ptr %rpo_order_out, align 8, !dbg !492
  %rpo_order63 = load i64, ptr %rpo_order, align 8, !dbg !492
  %i64 = load i64, ptr %i55, align 8, !dbg !492
  %idx65 = call i64 @List.__index(i64 %rpo_order63, i64 %i64), !dbg !492
  %call66 = call i64 @List.push(i64 %rpo_order_out62, i64 %idx65), !dbg !492
  br label %for.inc58, !dbg !492

for.inc58:                                        ; preds = %for.body57
  %i.cur67 = load i64, ptr %i55, align 8, !dbg !492
  %i.next68 = add i64 %i.cur67, 1, !dbg !492
  store i64 %i.next68, ptr %i55, align 8, !dbg !492
  br label %for.cond56, !dbg !492

for.end59:                                        ; preds = %for.cond56
  %idom = alloca i64, align 8, !dbg !493
  %n69 = load i64, ptr %n, align 8, !dbg !493
  %pred_offsets70 = load i64, ptr %pred_offsets, align 8, !dbg !493
  %pred_counts71 = load i64, ptr %pred_counts, align 8, !dbg !493
  %pred_ids72 = load i64, ptr %pred_ids, align 8, !dbg !493
  %rpo_order73 = load i64, ptr %rpo_order, align 8, !dbg !493
  %rpo_pos74 = load i64, ptr %rpo_pos, align 8, !dbg !493
  %a.ptr75 = inttoptr i64 %pred_offsets70 to ptr, !dbg !493
  %a.ptr76 = inttoptr i64 %pred_counts71 to ptr, !dbg !493
  %a.ptr77 = inttoptr i64 %pred_ids72 to ptr, !dbg !493
  %a.ptr78 = inttoptr i64 %rpo_order73 to ptr, !dbg !493
  %a.ptr79 = inttoptr i64 %rpo_pos74 to ptr, !dbg !493
  %call80 = call ptr @compute_dominators(i64 %n69, ptr %a.ptr75, ptr %a.ptr76, ptr %a.ptr77, ptr %a.ptr78, ptr %a.ptr79), !dbg !493
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !493
  store i64 %r.nat81, ptr %idom, align 8, !dbg !493
    #dbg_declare(ptr %idom, !466, !DIExpression(), !494)
  %loop_headers = alloca i64, align 8, !dbg !495
  %call82 = call i64 @List.new(), !dbg !495
  store i64 %call82, ptr %loop_headers, align 8, !dbg !495
    #dbg_declare(ptr %loop_headers, !467, !DIExpression(), !496)
  %loop_offsets = alloca i64, align 8, !dbg !497
  %call83 = call i64 @List.new(), !dbg !497
  store i64 %call83, ptr %loop_offsets, align 8, !dbg !497
    #dbg_declare(ptr %loop_offsets, !468, !DIExpression(), !498)
  %loop_sizes = alloca i64, align 8, !dbg !499
  %call84 = call i64 @List.new(), !dbg !499
  store i64 %call84, ptr %loop_sizes, align 8, !dbg !499
    #dbg_declare(ptr %loop_sizes, !469, !DIExpression(), !500)
  %loop_body_ids = alloca i64, align 8, !dbg !501
  %call85 = call i64 @List.new(), !dbg !501
  store i64 %call85, ptr %loop_body_ids, align 8, !dbg !501
    #dbg_declare(ptr %loop_body_ids, !470, !DIExpression(), !502)
  %n86 = load i64, ptr %n, align 8, !dbg !501
  %succ_offsets87 = load i64, ptr %succ_offsets, align 8, !dbg !501
  %succ_counts88 = load i64, ptr %succ_counts, align 8, !dbg !501
  %succ_ids89 = load i64, ptr %succ_ids, align 8, !dbg !501
  %idom90 = load i64, ptr %idom, align 8, !dbg !501
  %pred_offsets91 = load i64, ptr %pred_offsets, align 8, !dbg !501
  %pred_counts92 = load i64, ptr %pred_counts, align 8, !dbg !501
  %pred_ids93 = load i64, ptr %pred_ids, align 8, !dbg !501
  %loop_headers94 = load i64, ptr %loop_headers, align 8, !dbg !501
  %loop_offsets95 = load i64, ptr %loop_offsets, align 8, !dbg !501
  %loop_sizes96 = load i64, ptr %loop_sizes, align 8, !dbg !501
  %loop_body_ids97 = load i64, ptr %loop_body_ids, align 8, !dbg !501
  %a.ptr98 = inttoptr i64 %succ_offsets87 to ptr, !dbg !501
  %a.ptr99 = inttoptr i64 %succ_counts88 to ptr, !dbg !501
  %a.ptr100 = inttoptr i64 %succ_ids89 to ptr, !dbg !501
  %a.ptr101 = inttoptr i64 %idom90 to ptr, !dbg !501
  %a.ptr102 = inttoptr i64 %pred_offsets91 to ptr, !dbg !501
  %a.ptr103 = inttoptr i64 %pred_counts92 to ptr, !dbg !501
  %a.ptr104 = inttoptr i64 %pred_ids93 to ptr, !dbg !501
  %a.ptr105 = inttoptr i64 %loop_headers94 to ptr, !dbg !501
  %a.ptr106 = inttoptr i64 %loop_offsets95 to ptr, !dbg !501
  call void @detect_loops(i64 %n86, ptr %a.ptr98, ptr %a.ptr99, ptr %a.ptr100, ptr %a.ptr101, ptr %a.ptr102, ptr %a.ptr103, ptr %a.ptr104, ptr %a.ptr105, ptr %a.ptr106, i64 %loop_sizes96, i64 %loop_body_ids97), !dbg !501
  %loop_headers107 = load i64, ptr %loop_headers, align 8, !dbg !503
  %call108 = call i64 @List.len(i64 %loop_headers107), !dbg !503
  store i64 %call108, ptr @_cfg_loop_count, align 8, !dbg !503
  ret void, !dbg !503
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
!70 = !{!71, !72}
!71 = !DILocalVariable(name: "count", scope: !69, file: !1, line: 149, type: !7)
!72 = !DILocalVariable(name: "tgt", scope: !69, file: !1, line: 154, type: !7)
!73 = !DILocation(line: 164, column: 13, scope: !69)
!74 = !DILocation(line: 141, column: 13, scope: !69)
!75 = !DILocation(line: 146, column: 13, scope: !69)
!76 = !DILocation(line: 149, column: 13, scope: !69)
!77 = !DILocation(line: 149, scope: !69)
!78 = !DILocation(line: 151, column: 19, scope: !69)
!79 = !DILocation(line: 152, column: 13, scope: !69)
!80 = !DILocation(line: 158, column: 13, scope: !69)
!81 = !DILocation(line: 154, column: 17, scope: !69)
!82 = !DILocation(line: 154, scope: !69)
!83 = !DILocation(line: 156, column: 23, scope: !69)
!84 = !DILocation(line: 161, column: 13, scope: !69)
!85 = distinct !DISubprogram(name: "build_preds", linkageName: "build_preds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90}
!87 = !DILocalVariable(name: "offset", scope: !85, file: !1, line: 177, type: !7)
!88 = !DILocalVariable(name: "count", scope: !85, file: !1, line: 179, type: !7)
!89 = !DILocalVariable(name: "so", scope: !85, file: !1, line: 182, type: !7)
!90 = !DILocalVariable(name: "sc", scope: !85, file: !1, line: 183, type: !7)
!91 = !DILocation(line: 176, column: 5, scope: !85)
!92 = !DILocation(line: 177, column: 9, scope: !85)
!93 = !DILocation(line: 177, scope: !85)
!94 = !DILocation(line: 179, column: 9, scope: !85)
!95 = !DILocation(line: 179, scope: !85)
!96 = !DILocation(line: 181, column: 9, scope: !85)
!97 = !DILocation(line: 188, column: 21, scope: !85)
!98 = !DILocation(line: 182, column: 13, scope: !85)
!99 = !DILocation(line: 182, scope: !85)
!100 = !DILocation(line: 183, column: 13, scope: !85)
!101 = !DILocation(line: 183, scope: !85)
!102 = !DILocation(line: 184, column: 13, scope: !85)
!103 = !DILocation(line: 187, column: 27, scope: !85)
!104 = distinct !DISubprogram(name: "compute_reachable", linkageName: "compute_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110, !111, !112, !113}
!106 = !DILocalVariable(name: "reached", scope: !104, file: !1, line: 202, type: !7)
!107 = !DILocalVariable(name: "queue", scope: !104, file: !1, line: 211, type: !7)
!108 = !DILocalVariable(name: "front", scope: !104, file: !1, line: 213, type: !7)
!109 = !DILocalVariable(name: "steps", scope: !104, file: !1, line: 214, type: !7)
!110 = !DILocalVariable(name: "bid", scope: !104, file: !1, line: 220, type: !7)
!111 = !DILocalVariable(name: "so", scope: !104, file: !1, line: 222, type: !7)
!112 = !DILocalVariable(name: "sc", scope: !104, file: !1, line: 223, type: !7)
!113 = !DILocalVariable(name: "succ", scope: !104, file: !1, line: 225, type: !7)
!114 = !DILocation(line: 202, column: 5, scope: !104)
!115 = !DILocation(line: 202, scope: !104)
!116 = !DILocation(line: 203, column: 5, scope: !104)
!117 = !DILocation(line: 207, column: 9, scope: !104)
!118 = !DILocation(line: 209, column: 13, scope: !104)
!119 = !DILocation(line: 211, column: 5, scope: !104)
!120 = !DILocation(line: 211, scope: !104)
!121 = !DILocation(line: 213, column: 5, scope: !104)
!122 = !DILocation(line: 213, scope: !104)
!123 = !DILocation(line: 214, column: 5, scope: !104)
!124 = !DILocation(line: 214, scope: !104)
!125 = !DILocation(line: 215, column: 5, scope: !104)
!126 = !DILocation(line: 234, column: 5, scope: !104)
!127 = !DILocation(line: 217, column: 13, scope: !104)
!128 = !DILocation(line: 219, column: 15, scope: !104)
!129 = !DILocation(line: 220, column: 9, scope: !104)
!130 = !DILocation(line: 220, scope: !104)
!131 = !DILocation(line: 221, column: 15, scope: !104)
!132 = !DILocation(line: 222, column: 9, scope: !104)
!133 = !DILocation(line: 222, scope: !104)
!134 = !DILocation(line: 223, column: 9, scope: !104)
!135 = !DILocation(line: 223, scope: !104)
!136 = !DILocation(line: 224, column: 9, scope: !104)
!137 = !DILocation(line: 225, column: 13, scope: !104)
!138 = !DILocation(line: 225, scope: !104)
!139 = !DILocation(line: 228, column: 29, scope: !104)
!140 = distinct !DISubprogram(name: "compute_rpo", linkageName: "compute_rpo", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154}
!142 = !DILocalVariable(name: "visited", scope: !140, file: !1, line: 245, type: !7)
!143 = !DILocalVariable(name: "post_order", scope: !140, file: !1, line: 246, type: !7)
!144 = !DILocalVariable(name: "stack_bid", scope: !140, file: !1, line: 253, type: !7)
!145 = !DILocalVariable(name: "stack_idx", scope: !140, file: !1, line: 254, type: !7)
!146 = !DILocalVariable(name: "steps", scope: !140, file: !1, line: 261, type: !7)
!147 = !DILocalVariable(name: "top", scope: !140, file: !1, line: 267, type: !7)
!148 = !DILocalVariable(name: "bid", scope: !140, file: !1, line: 268, type: !7)
!149 = !DILocalVariable(name: "idx", scope: !140, file: !1, line: 269, type: !7)
!150 = !DILocalVariable(name: "so", scope: !140, file: !1, line: 270, type: !7)
!151 = !DILocalVariable(name: "sc", scope: !140, file: !1, line: 271, type: !7)
!152 = !DILocalVariable(name: "child", scope: !140, file: !1, line: 280, type: !7)
!153 = !DILocalVariable(name: "po_len", scope: !140, file: !1, line: 291, type: !7)
!154 = !DILocalVariable(name: "bid", scope: !140, file: !1, line: 293, type: !7)
!155 = !DILocation(line: 245, column: 5, scope: !140)
!156 = !DILocation(line: 245, scope: !140)
!157 = !DILocation(line: 246, column: 5, scope: !140)
!158 = !DILocation(line: 246, scope: !140)
!159 = !DILocation(line: 247, column: 5, scope: !140)
!160 = !DILocation(line: 253, column: 5, scope: !140)
!161 = !DILocation(line: 253, scope: !140)
!162 = !DILocation(line: 254, column: 5, scope: !140)
!163 = !DILocation(line: 254, scope: !140)
!164 = !DILocation(line: 256, column: 9, scope: !140)
!165 = !DILocation(line: 258, column: 13, scope: !140)
!166 = !DILocation(line: 261, column: 5, scope: !140)
!167 = !DILocation(line: 261, scope: !140)
!168 = !DILocation(line: 262, column: 5, scope: !140)
!169 = !DILocation(line: 291, column: 5, scope: !140)
!170 = !DILocation(line: 291, scope: !140)
!171 = !DILocation(line: 292, column: 5, scope: !140)
!172 = !DILocation(line: 264, column: 13, scope: !140)
!173 = !DILocation(line: 266, column: 15, scope: !140)
!174 = !DILocation(line: 267, column: 9, scope: !140)
!175 = !DILocation(line: 267, scope: !140)
!176 = !DILocation(line: 268, column: 9, scope: !140)
!177 = !DILocation(line: 268, scope: !140)
!178 = !DILocation(line: 269, column: 9, scope: !140)
!179 = !DILocation(line: 269, scope: !140)
!180 = !DILocation(line: 270, column: 9, scope: !140)
!181 = !DILocation(line: 270, scope: !140)
!182 = !DILocation(line: 271, column: 9, scope: !140)
!183 = !DILocation(line: 271, scope: !140)
!184 = !DILocation(line: 275, column: 23, scope: !140)
!185 = !DILocation(line: 276, column: 23, scope: !140)
!186 = !DILocation(line: 279, column: 23, scope: !140)
!187 = !DILocation(line: 280, column: 13, scope: !140)
!188 = !DILocation(line: 280, scope: !140)
!189 = !DILocation(line: 283, column: 29, scope: !140)
!190 = !DILocation(line: 293, column: 9, scope: !140)
!191 = !DILocation(line: 293, scope: !140)
!192 = !DILocation(line: 295, column: 17, scope: !140)
!193 = distinct !DISubprogram(name: "compute_dominators", linkageName: "compute_dominators", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198, !199, !200, !201, !202, !203, !204}
!195 = !DILocalVariable(name: "sentinel", scope: !193, file: !1, line: 306, type: !7)
!196 = !DILocalVariable(name: "idom", scope: !193, file: !1, line: 307, type: !7)
!197 = !DILocalVariable(name: "changed", scope: !193, file: !1, line: 316, type: !7)
!198 = !DILocalVariable(name: "outer_steps", scope: !193, file: !1, line: 317, type: !7)
!199 = !DILocalVariable(name: "bid", scope: !193, file: !1, line: 326, type: !7)
!200 = !DILocalVariable(name: "new_idom", scope: !193, file: !1, line: 331, type: !7)
!201 = !DILocalVariable(name: "po", scope: !193, file: !1, line: 332, type: !7)
!202 = !DILocalVariable(name: "pc", scope: !193, file: !1, line: 333, type: !7)
!203 = !DILocalVariable(name: "pred", scope: !193, file: !1, line: 335, type: !7)
!204 = !DILocalVariable(name: "pred", scope: !193, file: !1, line: 346, type: !7)
!205 = !DILocation(line: 306, column: 5, scope: !193)
!206 = !DILocation(line: 306, scope: !193)
!207 = !DILocation(line: 307, column: 5, scope: !193)
!208 = !DILocation(line: 307, scope: !193)
!209 = !DILocation(line: 308, column: 5, scope: !193)
!210 = !DILocation(line: 312, column: 9, scope: !193)
!211 = !DILocation(line: 315, column: 10, scope: !193)
!212 = !DILocation(line: 316, column: 5, scope: !193)
!213 = !DILocation(line: 316, scope: !193)
!214 = !DILocation(line: 317, column: 5, scope: !193)
!215 = !DILocation(line: 317, scope: !193)
!216 = !DILocation(line: 318, column: 5, scope: !193)
!217 = !DILocation(line: 360, column: 5, scope: !193)
!218 = !DILocation(line: 320, column: 13, scope: !193)
!219 = !DILocation(line: 322, column: 21, scope: !193)
!220 = !DILocation(line: 323, column: 17, scope: !193)
!221 = !DILocation(line: 325, column: 9, scope: !193)
!222 = !DILocation(line: 326, column: 13, scope: !193)
!223 = !DILocation(line: 326, scope: !193)
!224 = !DILocation(line: 356, column: 25, scope: !193)
!225 = !DILocation(line: 328, column: 17, scope: !193)
!226 = !DILocation(line: 331, column: 13, scope: !193)
!227 = !DILocation(line: 331, scope: !193)
!228 = !DILocation(line: 332, column: 13, scope: !193)
!229 = !DILocation(line: 332, scope: !193)
!230 = !DILocation(line: 333, column: 13, scope: !193)
!231 = !DILocation(line: 333, scope: !193)
!232 = !DILocation(line: 334, column: 13, scope: !193)
!233 = !DILocation(line: 335, column: 17, scope: !193)
!234 = !DILocation(line: 335, scope: !193)
!235 = !DILocation(line: 338, column: 21, scope: !193)
!236 = !DILocation(line: 337, column: 30, scope: !193)
!237 = !DILocation(line: 342, column: 17, scope: !193)
!238 = !DILocation(line: 345, column: 13, scope: !193)
!239 = !DILocation(line: 346, column: 17, scope: !193)
!240 = !DILocation(line: 346, scope: !193)
!241 = !DILocation(line: 351, column: 30, scope: !193)
!242 = !DILocation(line: 348, column: 21, scope: !193)
!243 = !DILocation(line: 355, column: 22, scope: !193)
!244 = distinct !DISubprogram(name: "detect_loops", linkageName: "detect_loops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246, !247, !248, !249, !250}
!246 = !DILocalVariable(name: "so", scope: !244, file: !1, line: 400, type: !7)
!247 = !DILocalVariable(name: "sc", scope: !244, file: !1, line: 401, type: !7)
!248 = !DILocalVariable(name: "target", scope: !244, file: !1, line: 403, type: !7)
!249 = !DILocalVariable(name: "body_offset", scope: !244, file: !1, line: 408, type: !7)
!250 = !DILocalVariable(name: "body_size", scope: !244, file: !1, line: 410, type: !7)
!251 = !DILocation(line: 385, column: 5, scope: !252)
!252 = distinct !DISubprogram(name: "intersect", linkageName: "intersect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254, !255, !256}
!254 = !DILocalVariable(name: "fa", scope: !252, file: !1, line: 364, type: !7)
!255 = !DILocalVariable(name: "fb", scope: !252, file: !1, line: 365, type: !7)
!256 = !DILocalVariable(name: "steps", scope: !252, file: !1, line: 366, type: !7)
!257 = !DILocation(line: 399, column: 5, scope: !244)
!258 = !DILocation(line: 400, column: 9, scope: !244)
!259 = !DILocation(line: 400, scope: !244)
!260 = !DILocation(line: 401, column: 9, scope: !244)
!261 = !DILocation(line: 401, scope: !244)
!262 = !DILocation(line: 402, column: 9, scope: !244)
!263 = !DILocation(line: 410, column: 21, scope: !244)
!264 = !DILocation(line: 403, column: 13, scope: !244)
!265 = !DILocation(line: 403, scope: !244)
!266 = !DILocation(line: 408, column: 21, scope: !244)
!267 = !DILocation(line: 408, scope: !244)
!268 = !DILocation(line: 410, scope: !244)
!269 = distinct !DISubprogram(name: "pop_u64", linkageName: "pop_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272}
!271 = !DILocalVariable(name: "result", scope: !269, file: !1, line: 562, type: !7)
!272 = !DILocalVariable(name: "len", scope: !269, file: !1, line: 563, type: !7)
!273 = !DILocation(line: 554, column: 5, scope: !274)
!274 = distinct !DISubprogram(name: "is_reachable", linkageName: "is_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 562, column: 5, scope: !269)
!276 = !DILocation(line: 562, scope: !269)
!277 = !DILocation(line: 563, column: 5, scope: !269)
!278 = !DILocation(line: 563, scope: !269)
!279 = !DILocation(line: 565, column: 9, scope: !269)
!280 = !DILocation(line: 567, column: 5, scope: !269)
!281 = !DILocation(line: 570, column: 5, scope: !269)
!282 = !DILocation(line: 364, column: 5, scope: !252)
!283 = !DILocation(line: 364, scope: !252)
!284 = !DILocation(line: 365, column: 5, scope: !252)
!285 = !DILocation(line: 365, scope: !252)
!286 = !DILocation(line: 366, column: 5, scope: !252)
!287 = !DILocation(line: 366, scope: !252)
!288 = !DILocation(line: 367, column: 5, scope: !252)
!289 = !DILocation(line: 369, column: 13, scope: !252)
!290 = !DILocation(line: 371, column: 15, scope: !252)
!291 = !DILocation(line: 372, column: 9, scope: !252)
!292 = !DILocation(line: 373, column: 16, scope: !252)
!293 = !DILocation(line: 378, column: 9, scope: !252)
!294 = !DILocation(line: 375, column: 17, scope: !252)
!295 = !DILocation(line: 379, column: 16, scope: !252)
!296 = !DILocation(line: 381, column: 17, scope: !252)
!297 = distinct !DISubprogram(name: "dom_query", linkageName: "dom_query", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !298)
!298 = !{!299, !300}
!299 = !DILocalVariable(name: "cur", scope: !297, file: !1, line: 474, type: !7)
!300 = !DILocalVariable(name: "steps", scope: !297, file: !1, line: 475, type: !7)
!301 = !DILocation(line: 466, column: 5, scope: !302)
!302 = distinct !DISubprogram(name: "collect_loop_body", linkageName: "collect_loop_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !303)
!303 = !{!304, !305, !306, !307, !308, !309, !310, !311, !312}
!304 = !DILocalVariable(name: "in_loop", scope: !302, file: !1, line: 427, type: !7)
!305 = !DILocalVariable(name: "count", scope: !302, file: !1, line: 433, type: !7)
!306 = !DILocalVariable(name: "worklist", scope: !302, file: !1, line: 441, type: !7)
!307 = !DILocalVariable(name: "front", scope: !302, file: !1, line: 443, type: !7)
!308 = !DILocalVariable(name: "steps", scope: !302, file: !1, line: 444, type: !7)
!309 = !DILocalVariable(name: "bid", scope: !302, file: !1, line: 450, type: !7)
!310 = !DILocalVariable(name: "po", scope: !302, file: !1, line: 452, type: !7)
!311 = !DILocalVariable(name: "pc", scope: !302, file: !1, line: 453, type: !7)
!312 = !DILocalVariable(name: "pred", scope: !302, file: !1, line: 455, type: !7)
!313 = !DILocation(line: 472, column: 9, scope: !297)
!314 = !DILocation(line: 474, column: 5, scope: !297)
!315 = !DILocation(line: 474, scope: !297)
!316 = !DILocation(line: 475, column: 5, scope: !297)
!317 = !DILocation(line: 475, scope: !297)
!318 = !DILocation(line: 476, column: 5, scope: !297)
!319 = !DILocation(line: 489, column: 5, scope: !297)
!320 = !DILocation(line: 478, column: 13, scope: !297)
!321 = !DILocation(line: 480, column: 15, scope: !297)
!322 = !DILocation(line: 481, column: 13, scope: !297)
!323 = !DILocation(line: 483, column: 13, scope: !297)
!324 = !DILocation(line: 486, column: 13, scope: !297)
!325 = !DILocation(line: 427, column: 5, scope: !302)
!326 = !DILocation(line: 427, scope: !302)
!327 = !DILocation(line: 428, column: 5, scope: !302)
!328 = !DILocation(line: 431, column: 13, scope: !302)
!329 = !DILocation(line: 433, column: 5, scope: !302)
!330 = !DILocation(line: 433, scope: !302)
!331 = !DILocation(line: 435, column: 9, scope: !302)
!332 = !DILocation(line: 437, column: 13, scope: !302)
!333 = !DILocation(line: 439, column: 11, scope: !302)
!334 = !DILocation(line: 441, column: 5, scope: !302)
!335 = !DILocation(line: 441, scope: !302)
!336 = !DILocation(line: 443, column: 5, scope: !302)
!337 = !DILocation(line: 443, scope: !302)
!338 = !DILocation(line: 444, column: 5, scope: !302)
!339 = !DILocation(line: 444, scope: !302)
!340 = !DILocation(line: 445, column: 5, scope: !302)
!341 = !DILocation(line: 447, column: 13, scope: !302)
!342 = !DILocation(line: 449, column: 15, scope: !302)
!343 = !DILocation(line: 450, column: 9, scope: !302)
!344 = !DILocation(line: 450, scope: !302)
!345 = !DILocation(line: 451, column: 15, scope: !302)
!346 = !DILocation(line: 452, column: 9, scope: !302)
!347 = !DILocation(line: 452, scope: !302)
!348 = !DILocation(line: 453, column: 9, scope: !302)
!349 = !DILocation(line: 453, scope: !302)
!350 = !DILocation(line: 454, column: 9, scope: !302)
!351 = !DILocation(line: 455, column: 13, scope: !302)
!352 = !DILocation(line: 455, scope: !302)
!353 = !DILocation(line: 460, column: 27, scope: !302)
!354 = !DILocation(line: 458, column: 29, scope: !302)
!355 = distinct !DISubprogram(name: "get_preds", linkageName: "get_preds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !356)
!356 = !{!357, !358, !359}
!357 = !DILocalVariable(name: "result", scope: !355, file: !1, line: 497, type: !7)
!358 = !DILocalVariable(name: "off", scope: !355, file: !1, line: 501, type: !7)
!359 = !DILocalVariable(name: "cnt", scope: !355, file: !1, line: 502, type: !7)
!360 = !DILocation(line: 497, column: 5, scope: !355)
!361 = !DILocation(line: 497, scope: !355)
!362 = !DILocation(line: 499, column: 9, scope: !355)
!363 = !DILocation(line: 501, column: 5, scope: !355)
!364 = !DILocation(line: 501, scope: !355)
!365 = !DILocation(line: 502, column: 5, scope: !355)
!366 = !DILocation(line: 502, scope: !355)
!367 = !DILocation(line: 503, column: 5, scope: !355)
!368 = !DILocation(line: 506, column: 5, scope: !355)
!369 = distinct !DISubprogram(name: "get_succs", linkageName: "get_succs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !370)
!370 = !{!371, !372, !373}
!371 = !DILocalVariable(name: "result", scope: !369, file: !1, line: 510, type: !7)
!372 = !DILocalVariable(name: "off", scope: !369, file: !1, line: 514, type: !7)
!373 = !DILocalVariable(name: "cnt", scope: !369, file: !1, line: 515, type: !7)
!374 = !DILocation(line: 510, column: 5, scope: !369)
!375 = !DILocation(line: 510, scope: !369)
!376 = !DILocation(line: 512, column: 9, scope: !369)
!377 = !DILocation(line: 514, column: 5, scope: !369)
!378 = !DILocation(line: 514, scope: !369)
!379 = !DILocation(line: 515, column: 5, scope: !369)
!380 = !DILocation(line: 515, scope: !369)
!381 = !DILocation(line: 516, column: 5, scope: !369)
!382 = !DILocation(line: 519, column: 5, scope: !369)
!383 = distinct !DISubprogram(name: "dominates", linkageName: "dominates", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!384 = !DILocation(line: 523, column: 5, scope: !383)
!385 = distinct !DISubprogram(name: "is_loop_header", linkageName: "is_loop_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!386 = !DILocation(line: 527, column: 5, scope: !385)
!387 = !DILocation(line: 529, column: 13, scope: !385)
!388 = !DILocation(line: 532, column: 5, scope: !385)
!389 = distinct !DISubprogram(name: "get_loop_blocks", linkageName: "get_loop_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !390)
!390 = !{!391, !392, !393}
!391 = !DILocalVariable(name: "result", scope: !389, file: !1, line: 536, type: !7)
!392 = !DILocalVariable(name: "off", scope: !389, file: !1, line: 539, type: !7)
!393 = !DILocalVariable(name: "sz", scope: !389, file: !1, line: 540, type: !7)
!394 = !DILocation(line: 536, column: 5, scope: !389)
!395 = !DILocation(line: 536, scope: !389)
!396 = !DILocation(line: 537, column: 5, scope: !389)
!397 = !DILocation(line: 544, column: 13, scope: !389)
!398 = !DILocation(line: 547, column: 5, scope: !389)
!399 = !DILocation(line: 539, column: 13, scope: !389)
!400 = !DILocation(line: 539, scope: !389)
!401 = !DILocation(line: 540, column: 13, scope: !389)
!402 = !DILocation(line: 540, scope: !389)
!403 = !DILocation(line: 541, column: 13, scope: !389)
!404 = !DILocation(line: 552, column: 9, scope: !274)
!405 = distinct !DISubprogram(name: "cfg_analyze_edges", linkageName: "cfg_analyze_edges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !406)
!406 = !{!407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418}
!407 = !DILocalVariable(name: "pred_offsets", scope: !405, file: !1, line: 592, type: !7)
!408 = !DILocalVariable(name: "pred_counts", scope: !405, file: !1, line: 593, type: !7)
!409 = !DILocalVariable(name: "pred_ids", scope: !405, file: !1, line: 594, type: !7)
!410 = !DILocalVariable(name: "reachable", scope: !405, file: !1, line: 599, type: !7)
!411 = !DILocalVariable(name: "reach_count", scope: !405, file: !1, line: 600, type: !7)
!412 = !DILocalVariable(name: "rpo_order", scope: !405, file: !1, line: 609, type: !7)
!413 = !DILocalVariable(name: "rpo_pos", scope: !405, file: !1, line: 610, type: !7)
!414 = !DILocalVariable(name: "idom", scope: !405, file: !1, line: 613, type: !7)
!415 = !DILocalVariable(name: "loop_headers", scope: !405, file: !1, line: 615, type: !7)
!416 = !DILocalVariable(name: "loop_offsets", scope: !405, file: !1, line: 616, type: !7)
!417 = !DILocalVariable(name: "loop_sizes", scope: !405, file: !1, line: 617, type: !7)
!418 = !DILocalVariable(name: "loop_body_ids", scope: !405, file: !1, line: 618, type: !7)
!419 = !DILocation(line: 584, column: 21, scope: !405)
!420 = !DILocation(line: 585, column: 21, scope: !405)
!421 = !DILocation(line: 586, column: 26, scope: !405)
!422 = !DILocation(line: 588, column: 9, scope: !405)
!423 = !DILocation(line: 592, column: 5, scope: !405)
!424 = !DILocation(line: 592, scope: !405)
!425 = !DILocation(line: 593, column: 5, scope: !405)
!426 = !DILocation(line: 593, scope: !405)
!427 = !DILocation(line: 594, column: 5, scope: !405)
!428 = !DILocation(line: 594, scope: !405)
!429 = !DILocation(line: 599, column: 5, scope: !405)
!430 = !DILocation(line: 599, scope: !405)
!431 = !DILocation(line: 600, column: 5, scope: !405)
!432 = !DILocation(line: 600, scope: !405)
!433 = !DILocation(line: 601, column: 5, scope: !405)
!434 = !DILocation(line: 603, column: 25, scope: !405)
!435 = !DILocation(line: 606, column: 26, scope: !405)
!436 = !DILocation(line: 609, column: 5, scope: !405)
!437 = !DILocation(line: 609, scope: !405)
!438 = !DILocation(line: 610, column: 5, scope: !405)
!439 = !DILocation(line: 610, scope: !405)
!440 = !DILocation(line: 613, column: 5, scope: !405)
!441 = !DILocation(line: 613, scope: !405)
!442 = !DILocation(line: 615, column: 5, scope: !405)
!443 = !DILocation(line: 615, scope: !405)
!444 = !DILocation(line: 616, column: 5, scope: !405)
!445 = !DILocation(line: 616, scope: !405)
!446 = !DILocation(line: 617, column: 5, scope: !405)
!447 = !DILocation(line: 617, scope: !405)
!448 = !DILocation(line: 618, column: 5, scope: !405)
!449 = !DILocation(line: 618, scope: !405)
!450 = !DILocation(line: 623, column: 21, scope: !405)
!451 = distinct !DISubprogram(name: "cfg_result_blocks", linkageName: "cfg_result_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!452 = !DILocation(line: 626, column: 34, scope: !451)
!453 = distinct !DISubprogram(name: "cfg_result_loops", linkageName: "cfg_result_loops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!454 = !DILocation(line: 627, column: 33, scope: !453)
!455 = distinct !DISubprogram(name: "cfg_result_reachable", linkageName: "cfg_result_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!456 = !DILocation(line: 628, column: 37, scope: !455)
!457 = distinct !DISubprogram(name: "cfg_analyze_full", linkageName: "cfg_analyze_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !458)
!458 = !{!459, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469, !470}
!459 = !DILocalVariable(name: "pred_offsets", scope: !457, file: !1, line: 643, type: !7)
!460 = !DILocalVariable(name: "pred_counts", scope: !457, file: !1, line: 644, type: !7)
!461 = !DILocalVariable(name: "pred_ids", scope: !457, file: !1, line: 645, type: !7)
!462 = !DILocalVariable(name: "reachable", scope: !457, file: !1, line: 649, type: !7)
!463 = !DILocalVariable(name: "reach_count", scope: !457, file: !1, line: 650, type: !7)
!464 = !DILocalVariable(name: "rpo_order", scope: !457, file: !1, line: 659, type: !7)
!465 = !DILocalVariable(name: "rpo_pos", scope: !457, file: !1, line: 660, type: !7)
!466 = !DILocalVariable(name: "idom", scope: !457, file: !1, line: 666, type: !7)
!467 = !DILocalVariable(name: "loop_headers", scope: !457, file: !1, line: 668, type: !7)
!468 = !DILocalVariable(name: "loop_offsets", scope: !457, file: !1, line: 669, type: !7)
!469 = !DILocalVariable(name: "loop_sizes", scope: !457, file: !1, line: 670, type: !7)
!470 = !DILocalVariable(name: "loop_body_ids", scope: !457, file: !1, line: 671, type: !7)
!471 = !DILocation(line: 636, column: 21, scope: !457)
!472 = !DILocation(line: 637, column: 21, scope: !457)
!473 = !DILocation(line: 638, column: 26, scope: !457)
!474 = !DILocation(line: 640, column: 9, scope: !457)
!475 = !DILocation(line: 643, column: 5, scope: !457)
!476 = !DILocation(line: 643, scope: !457)
!477 = !DILocation(line: 644, column: 5, scope: !457)
!478 = !DILocation(line: 644, scope: !457)
!479 = !DILocation(line: 645, column: 5, scope: !457)
!480 = !DILocation(line: 645, scope: !457)
!481 = !DILocation(line: 649, column: 5, scope: !457)
!482 = !DILocation(line: 649, scope: !457)
!483 = !DILocation(line: 650, column: 5, scope: !457)
!484 = !DILocation(line: 650, scope: !457)
!485 = !DILocation(line: 651, column: 5, scope: !457)
!486 = !DILocation(line: 653, column: 25, scope: !457)
!487 = !DILocation(line: 657, column: 26, scope: !457)
!488 = !DILocation(line: 659, column: 5, scope: !457)
!489 = !DILocation(line: 659, scope: !457)
!490 = !DILocation(line: 660, column: 5, scope: !457)
!491 = !DILocation(line: 660, scope: !457)
!492 = !DILocation(line: 663, column: 5, scope: !457)
!493 = !DILocation(line: 666, column: 5, scope: !457)
!494 = !DILocation(line: 666, scope: !457)
!495 = !DILocation(line: 668, column: 5, scope: !457)
!496 = !DILocation(line: 668, scope: !457)
!497 = !DILocation(line: 669, column: 5, scope: !457)
!498 = !DILocation(line: 669, scope: !457)
!499 = !DILocation(line: 670, column: 5, scope: !457)
!500 = !DILocation(line: 670, scope: !457)
!501 = !DILocation(line: 671, column: 5, scope: !457)
!502 = !DILocation(line: 671, scope: !457)
!503 = !DILocation(line: 676, column: 21, scope: !457)

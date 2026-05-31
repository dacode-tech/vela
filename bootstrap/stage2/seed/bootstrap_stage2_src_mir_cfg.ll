; ModuleID = 'bootstrap/stage2/src/mir/cfg.vl'
source_filename = "bootstrap/stage2/src/mir/cfg.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@_cfg_num_blocks = global i64 0
@_cfg_loop_count = global i64 0
@_cfg_reachable_count = global i64 0

define i64 @CfgInfo.__field_get_num_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %num_blocks = load i64, ptr %f.ptr, align 8
  ret i64 %num_blocks
}

define i64 @CfgInfo.__field_set_num_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_succ_offsets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %succ_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %succ_offsets
}

define i64 @CfgInfo.__field_set_succ_offsets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_succ_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %succ_counts = load i64, ptr %f.ptr, align 8
  ret i64 %succ_counts
}

define i64 @CfgInfo.__field_set_succ_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_succ_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %succ_ids = load i64, ptr %f.ptr, align 8
  ret i64 %succ_ids
}

define i64 @CfgInfo.__field_set_succ_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_pred_offsets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %pred_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %pred_offsets
}

define i64 @CfgInfo.__field_set_pred_offsets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_pred_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %pred_counts = load i64, ptr %f.ptr, align 8
  ret i64 %pred_counts
}

define i64 @CfgInfo.__field_set_pred_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_pred_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %pred_ids = load i64, ptr %f.ptr, align 8
  ret i64 %pred_ids
}

define i64 @CfgInfo.__field_set_pred_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_idom(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %idom = load i64, ptr %f.ptr, align 8
  ret i64 %idom
}

define i64 @CfgInfo.__field_set_idom(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_rpo_order(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %rpo_order = load i64, ptr %f.ptr, align 8
  ret i64 %rpo_order
}

define i64 @CfgInfo.__field_set_rpo_order(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_rpo_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %rpo_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rpo_pos
}

define i64 @CfgInfo.__field_set_rpo_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_reachable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %reachable = load i64, ptr %f.ptr, align 8
  ret i64 %reachable
}

define i64 @CfgInfo.__field_set_reachable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %loop_count = load i64, ptr %f.ptr, align 8
  ret i64 %loop_count
}

define i64 @CfgInfo.__field_set_loop_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_headers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %loop_headers = load i64, ptr %f.ptr, align 8
  ret i64 %loop_headers
}

define i64 @CfgInfo.__field_set_loop_headers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_offsets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %loop_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %loop_offsets
}

define i64 @CfgInfo.__field_set_loop_offsets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_sizes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %loop_sizes = load i64, ptr %f.ptr, align 8
  ret i64 %loop_sizes
}

define i64 @CfgInfo.__field_set_loop_sizes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CfgInfo.__field_get_loop_body_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  %loop_body_ids = load i64, ptr %f.ptr, align 8
  ret i64 %loop_body_ids
}

define i64 @CfgInfo.__field_set_loop_body_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @analyze_cfg(i64 %0) !dbg !2 {
entry:
  %body = alloca i64, align 8
  store i64 %0, ptr %body, align 8
  %body1 = load i64, ptr %body, align 8, !dbg !26, !tbaa !27
  %s.ptr = inttoptr i64 %body1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !26
  %blocks = load i64, ptr %field, align 8, !dbg !26
  %call = call i64 @List.len(i64 %blocks), !dbg !26
  %n = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %n, align 8, !dbg !26
    #dbg_declare(ptr %n, !6, !DIExpression(), !31)
  %eq = icmp eq i64 %call, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %call2 = call i64 @empty_cfg(), !dbg !32
  ret i64 %call2, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %succ_offsets = alloca i64, align 8, !dbg !33
  %call3 = call i64 @List.new(), !dbg !33
  store i64 %call3, ptr %succ_offsets, align 8, !dbg !33, !tbaa !27
    #dbg_declare(ptr %succ_offsets, !8, !DIExpression(), !34)
  %succ_counts = alloca i64, align 8, !dbg !35
  %call4 = call i64 @List.new(), !dbg !35
  store i64 %call4, ptr %succ_counts, align 8, !dbg !35, !tbaa !27
    #dbg_declare(ptr %succ_counts, !9, !DIExpression(), !36)
  %succ_ids = alloca i64, align 8, !dbg !37
  %call5 = call i64 @List.new(), !dbg !37
  store i64 %call5, ptr %succ_ids, align 8, !dbg !37, !tbaa !27
    #dbg_declare(ptr %succ_ids, !10, !DIExpression(), !38)
  %bid = alloca i64, align 8, !dbg !39
  store i64 0, ptr %bid, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !39
  %cmp = icmp slt i64 %i, %call, !dbg !39
  br i1 %cmp, label %for.body, label %for.end, !dbg !39

for.body:                                         ; preds = %for.cond
  %body6 = load i64, ptr %body, align 8, !dbg !40, !tbaa !27
  %s.ptr7 = inttoptr i64 %body6 to ptr, !dbg !40
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !40
  %blocks9 = load i64, ptr %field8, align 8, !dbg !40
  %bid10 = load i64, ptr %bid, align 8, !dbg !40, !tbaa !27
  %idx = call i64 @List.__index(i64 %blocks9, i64 %bid10), !dbg !40
  %blk = alloca i64, align 8, !dbg !40
  store i64 %idx, ptr %blk, align 8, !dbg !40
    #dbg_declare(ptr %blk, !11, !DIExpression(), !41)
  %succ_ids11 = load i64, ptr %succ_ids, align 8, !dbg !42, !tbaa !27
  %call12 = call i64 @List.len(i64 %succ_ids11), !dbg !42
  %offset = alloca i64, align 8, !dbg !42
  store i64 %call12, ptr %offset, align 8, !dbg !42
    #dbg_declare(ptr %offset, !12, !DIExpression(), !43)
  %succ_offsets13 = load i64, ptr %succ_offsets, align 8, !dbg !42, !tbaa !27
  %call14 = call i64 @List.push(i64 %succ_offsets13, i64 %call12), !dbg !42
  %call15 = call i64 @MirBlock.__field_get_terminator(i64 %idx), !dbg !44
  %blk_term = alloca i64, align 8, !dbg !44
  store i64 %call15, ptr %blk_term, align 8, !dbg !44
    #dbg_declare(ptr %blk_term, !13, !DIExpression(), !45)
  %succ_ids16 = load i64, ptr %succ_ids, align 8, !dbg !46, !tbaa !27
  %ref = load ptr, ptr %succ_ids, align 8, !dbg !46, !tbaa !47
  %call17 = call i64 @extract_succs(i64 %call15, ptr %ref), !dbg !46
  %count = alloca i64, align 8, !dbg !46
  store i64 %call17, ptr %count, align 8, !dbg !46
    #dbg_declare(ptr %count, !14, !DIExpression(), !49)
  %succ_counts18 = load i64, ptr %succ_counts, align 8, !dbg !46, !tbaa !27
  %call19 = call i64 @List.push(i64 %succ_counts18, i64 %call17), !dbg !46
  br label %for.inc, !dbg !46

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !46
  %i.next = add i64 %i.cur, 1, !dbg !46
  store i64 %i.next, ptr %bid, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.end:                                          ; preds = %for.cond
  %pred_offsets = alloca i64, align 8, !dbg !50
  %call20 = call i64 @List.new(), !dbg !50
  store i64 %call20, ptr %pred_offsets, align 8, !dbg !50, !tbaa !27
    #dbg_declare(ptr %pred_offsets, !15, !DIExpression(), !51)
  %pred_counts = alloca i64, align 8, !dbg !52
  %call21 = call i64 @List.new(), !dbg !52
  store i64 %call21, ptr %pred_counts, align 8, !dbg !52, !tbaa !27
    #dbg_declare(ptr %pred_counts, !16, !DIExpression(), !53)
  %pred_ids = alloca i64, align 8, !dbg !54
  %call22 = call i64 @List.new(), !dbg !54
  store i64 %call22, ptr %pred_ids, align 8, !dbg !54, !tbaa !27
    #dbg_declare(ptr %pred_ids, !17, !DIExpression(), !55)
  %succ_offsets23 = load i64, ptr %succ_offsets, align 8, !dbg !54, !tbaa !27
  %ref24 = load ptr, ptr %succ_offsets, align 8, !dbg !54, !tbaa !47
  %succ_counts25 = load i64, ptr %succ_counts, align 8, !dbg !54, !tbaa !27
  %ref26 = load ptr, ptr %succ_counts, align 8, !dbg !54, !tbaa !47
  %succ_ids27 = load i64, ptr %succ_ids, align 8, !dbg !54, !tbaa !27
  %ref28 = load ptr, ptr %succ_ids, align 8, !dbg !54, !tbaa !47
  %pred_offsets29 = load i64, ptr %pred_offsets, align 8, !dbg !54, !tbaa !27
  %ref30 = load ptr, ptr %pred_offsets, align 8, !dbg !54, !tbaa !47
  %pred_counts31 = load i64, ptr %pred_counts, align 8, !dbg !54, !tbaa !27
  %ref32 = load ptr, ptr %pred_counts, align 8, !dbg !54, !tbaa !47
  %pred_ids33 = load i64, ptr %pred_ids, align 8, !dbg !54, !tbaa !27
  %ref34 = load ptr, ptr %pred_ids, align 8, !dbg !54, !tbaa !47
  %call35 = call i64 @build_preds(i64 %call, ptr %ref24, ptr %ref26, ptr %ref28, ptr %ref30, ptr %ref32, ptr %ref34), !dbg !54
  %reachable = alloca i64, align 8, !dbg !56
  %succ_offsets36 = load i64, ptr %succ_offsets, align 8, !dbg !56, !tbaa !27
  %ref37 = load ptr, ptr %succ_offsets, align 8, !dbg !56, !tbaa !47
  %succ_counts38 = load i64, ptr %succ_counts, align 8, !dbg !56, !tbaa !27
  %ref39 = load ptr, ptr %succ_counts, align 8, !dbg !56, !tbaa !47
  %succ_ids40 = load i64, ptr %succ_ids, align 8, !dbg !56, !tbaa !27
  %ref41 = load ptr, ptr %succ_ids, align 8, !dbg !56, !tbaa !47
  %call42 = call i64 @compute_reachable(i64 %call, ptr %ref37, ptr %ref39, ptr %ref41), !dbg !56
  store i64 %call42, ptr %reachable, align 8, !dbg !56, !tbaa !27
    #dbg_declare(ptr %reachable, !18, !DIExpression(), !57)
  %rpo_order = alloca i64, align 8, !dbg !58
  %call43 = call i64 @List.new(), !dbg !58
  store i64 %call43, ptr %rpo_order, align 8, !dbg !58, !tbaa !27
    #dbg_declare(ptr %rpo_order, !19, !DIExpression(), !59)
  %rpo_pos = alloca i64, align 8, !dbg !60
  %call44 = call i64 @List.new(), !dbg !60
  store i64 %call44, ptr %rpo_pos, align 8, !dbg !60, !tbaa !27
    #dbg_declare(ptr %rpo_pos, !20, !DIExpression(), !61)
  %succ_offsets45 = load i64, ptr %succ_offsets, align 8, !dbg !60, !tbaa !27
  %ref46 = load ptr, ptr %succ_offsets, align 8, !dbg !60, !tbaa !47
  %succ_counts47 = load i64, ptr %succ_counts, align 8, !dbg !60, !tbaa !27
  %ref48 = load ptr, ptr %succ_counts, align 8, !dbg !60, !tbaa !47
  %succ_ids49 = load i64, ptr %succ_ids, align 8, !dbg !60, !tbaa !27
  %ref50 = load ptr, ptr %succ_ids, align 8, !dbg !60, !tbaa !47
  %rpo_order51 = load i64, ptr %rpo_order, align 8, !dbg !60, !tbaa !27
  %ref52 = load ptr, ptr %rpo_order, align 8, !dbg !60, !tbaa !47
  %rpo_pos53 = load i64, ptr %rpo_pos, align 8, !dbg !60, !tbaa !27
  %ref54 = load ptr, ptr %rpo_pos, align 8, !dbg !60, !tbaa !47
  %call55 = call i64 @compute_rpo(i64 %call, ptr %ref46, ptr %ref48, ptr %ref50, ptr %ref52, ptr %ref54), !dbg !60
  %idom = alloca i64, align 8, !dbg !62
  %pred_offsets56 = load i64, ptr %pred_offsets, align 8, !dbg !62, !tbaa !27
  %ref57 = load ptr, ptr %pred_offsets, align 8, !dbg !62, !tbaa !47
  %pred_counts58 = load i64, ptr %pred_counts, align 8, !dbg !62, !tbaa !27
  %ref59 = load ptr, ptr %pred_counts, align 8, !dbg !62, !tbaa !47
  %pred_ids60 = load i64, ptr %pred_ids, align 8, !dbg !62, !tbaa !27
  %ref61 = load ptr, ptr %pred_ids, align 8, !dbg !62, !tbaa !47
  %rpo_order62 = load i64, ptr %rpo_order, align 8, !dbg !62, !tbaa !27
  %ref63 = load ptr, ptr %rpo_order, align 8, !dbg !62, !tbaa !47
  %rpo_pos64 = load i64, ptr %rpo_pos, align 8, !dbg !62, !tbaa !27
  %ref65 = load ptr, ptr %rpo_pos, align 8, !dbg !62, !tbaa !47
  %call66 = call i64 @compute_dominators(i64 %call, ptr %ref57, ptr %ref59, ptr %ref61, ptr %ref63, ptr %ref65), !dbg !62
  store i64 %call66, ptr %idom, align 8, !dbg !62, !tbaa !27
    #dbg_declare(ptr %idom, !21, !DIExpression(), !63)
  %loop_headers = alloca i64, align 8, !dbg !64
  %call67 = call i64 @List.new(), !dbg !64
  store i64 %call67, ptr %loop_headers, align 8, !dbg !64, !tbaa !27
    #dbg_declare(ptr %loop_headers, !22, !DIExpression(), !65)
  %loop_offsets = alloca i64, align 8, !dbg !66
  %call68 = call i64 @List.new(), !dbg !66
  store i64 %call68, ptr %loop_offsets, align 8, !dbg !66, !tbaa !27
    #dbg_declare(ptr %loop_offsets, !23, !DIExpression(), !67)
  %loop_sizes = alloca i64, align 8, !dbg !68
  %call69 = call i64 @List.new(), !dbg !68
  store i64 %call69, ptr %loop_sizes, align 8, !dbg !68, !tbaa !27
    #dbg_declare(ptr %loop_sizes, !24, !DIExpression(), !69)
  %loop_body_ids = alloca i64, align 8, !dbg !70
  %call70 = call i64 @List.new(), !dbg !70
  store i64 %call70, ptr %loop_body_ids, align 8, !dbg !70, !tbaa !27
    #dbg_declare(ptr %loop_body_ids, !25, !DIExpression(), !71)
  %succ_offsets71 = load i64, ptr %succ_offsets, align 8, !dbg !70, !tbaa !27
  %ref72 = load ptr, ptr %succ_offsets, align 8, !dbg !70, !tbaa !47
  %succ_counts73 = load i64, ptr %succ_counts, align 8, !dbg !70, !tbaa !27
  %ref74 = load ptr, ptr %succ_counts, align 8, !dbg !70, !tbaa !47
  %succ_ids75 = load i64, ptr %succ_ids, align 8, !dbg !70, !tbaa !27
  %ref76 = load ptr, ptr %succ_ids, align 8, !dbg !70, !tbaa !47
  %idom77 = load i64, ptr %idom, align 8, !dbg !70, !tbaa !27
  %ref78 = load ptr, ptr %idom, align 8, !dbg !70, !tbaa !47
  %pred_offsets79 = load i64, ptr %pred_offsets, align 8, !dbg !70, !tbaa !27
  %ref80 = load ptr, ptr %pred_offsets, align 8, !dbg !70, !tbaa !47
  %pred_counts81 = load i64, ptr %pred_counts, align 8, !dbg !70, !tbaa !27
  %ref82 = load ptr, ptr %pred_counts, align 8, !dbg !70, !tbaa !47
  %pred_ids83 = load i64, ptr %pred_ids, align 8, !dbg !70, !tbaa !27
  %ref84 = load ptr, ptr %pred_ids, align 8, !dbg !70, !tbaa !47
  %loop_headers85 = load i64, ptr %loop_headers, align 8, !dbg !70, !tbaa !27
  %ref86 = load ptr, ptr %loop_headers, align 8, !dbg !70, !tbaa !47
  %loop_offsets87 = load i64, ptr %loop_offsets, align 8, !dbg !70, !tbaa !27
  %ref88 = load ptr, ptr %loop_offsets, align 8, !dbg !70, !tbaa !47
  %loop_sizes89 = load i64, ptr %loop_sizes, align 8, !dbg !70, !tbaa !27
  %ref90 = load ptr, ptr %loop_sizes, align 8, !dbg !70, !tbaa !47
  %loop_body_ids91 = load i64, ptr %loop_body_ids, align 8, !dbg !70, !tbaa !27
  %ref92 = load ptr, ptr %loop_body_ids, align 8, !dbg !70, !tbaa !47
  %call93 = call i64 @detect_loops(i64 %call, ptr %ref72, ptr %ref74, ptr %ref76, ptr %ref78, ptr %ref80, ptr %ref82, ptr %ref84, ptr %ref86, ptr %ref88, ptr %ref90, ptr %ref92), !dbg !70
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !72
  store i64 %call, ptr %field94, align 8, !dbg !72
  %succ_offsets95 = load i64, ptr %succ_offsets, align 8, !dbg !72, !tbaa !27
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !72
  store i64 %succ_offsets95, ptr %field96, align 8, !dbg !72
  %succ_counts97 = load i64, ptr %succ_counts, align 8, !dbg !72, !tbaa !27
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !72
  store i64 %succ_counts97, ptr %field98, align 8, !dbg !72
  %succ_ids99 = load i64, ptr %succ_ids, align 8, !dbg !72, !tbaa !27
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !72
  store i64 %succ_ids99, ptr %field100, align 8, !dbg !72
  %pred_offsets101 = load i64, ptr %pred_offsets, align 8, !dbg !72, !tbaa !27
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !72
  store i64 %pred_offsets101, ptr %field102, align 8, !dbg !72
  %pred_counts103 = load i64, ptr %pred_counts, align 8, !dbg !72, !tbaa !27
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !72
  store i64 %pred_counts103, ptr %field104, align 8, !dbg !72
  %pred_ids105 = load i64, ptr %pred_ids, align 8, !dbg !72, !tbaa !27
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !72
  store i64 %pred_ids105, ptr %field106, align 8, !dbg !72
  %idom107 = load i64, ptr %idom, align 8, !dbg !72, !tbaa !27
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !72
  store i64 %idom107, ptr %field108, align 8, !dbg !72
  %rpo_order109 = load i64, ptr %rpo_order, align 8, !dbg !72, !tbaa !27
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !72
  store i64 %rpo_order109, ptr %field110, align 8, !dbg !72
  %rpo_pos111 = load i64, ptr %rpo_pos, align 8, !dbg !72, !tbaa !27
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !72
  store i64 %rpo_pos111, ptr %field112, align 8, !dbg !72
  %reachable113 = load i64, ptr %reachable, align 8, !dbg !72, !tbaa !27
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !72
  store i64 %reachable113, ptr %field114, align 8, !dbg !72
  %loop_headers115 = load i64, ptr %loop_headers, align 8, !dbg !72, !tbaa !27
  %call116 = call i64 @List.len(i64 %loop_headers115), !dbg !72
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !72
  store i64 %call116, ptr %field117, align 8, !dbg !72
  %loop_headers118 = load i64, ptr %loop_headers, align 8, !dbg !72, !tbaa !27
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !72
  store i64 %loop_headers118, ptr %field119, align 8, !dbg !72
  %loop_offsets120 = load i64, ptr %loop_offsets, align 8, !dbg !72, !tbaa !27
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !72
  store i64 %loop_offsets120, ptr %field121, align 8, !dbg !72
  %loop_sizes122 = load i64, ptr %loop_sizes, align 8, !dbg !72, !tbaa !27
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !72
  store i64 %loop_sizes122, ptr %field123, align 8, !dbg !72
  %loop_body_ids124 = load i64, ptr %loop_body_ids, align 8, !dbg !72, !tbaa !27
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !72
  store i64 %loop_body_ids124, ptr %field125, align 8, !dbg !72
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !72
  ret i64 %struct.i64, !dbg !72
}

declare i64 @List.len(i64)

define internal i64 @empty_cfg() !dbg !73 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 0, ptr %field, align 8, !dbg !74
  %call = call i64 @List.new(), !dbg !74
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %call, ptr %field1, align 8, !dbg !74
  %call2 = call i64 @List.new(), !dbg !74
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !74
  store i64 %call2, ptr %field3, align 8, !dbg !74
  %call4 = call i64 @List.new(), !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !74
  store i64 %call4, ptr %field5, align 8, !dbg !74
  %call6 = call i64 @List.new(), !dbg !74
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !74
  store i64 %call6, ptr %field7, align 8, !dbg !74
  %call8 = call i64 @List.new(), !dbg !74
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !74
  store i64 %call8, ptr %field9, align 8, !dbg !74
  %call10 = call i64 @List.new(), !dbg !74
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !74
  store i64 %call10, ptr %field11, align 8, !dbg !74
  %call12 = call i64 @List.new(), !dbg !74
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !74
  store i64 %call12, ptr %field13, align 8, !dbg !74
  %call14 = call i64 @List.new(), !dbg !74
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !74
  store i64 %call14, ptr %field15, align 8, !dbg !74
  %call16 = call i64 @List.new(), !dbg !74
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !74
  store i64 %call16, ptr %field17, align 8, !dbg !74
  %call18 = call i64 @List.new(), !dbg !74
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !74
  store i64 %call18, ptr %field19, align 8, !dbg !74
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !74
  store i64 0, ptr %field20, align 8, !dbg !74
  %call21 = call i64 @List.new(), !dbg !74
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !74
  store i64 %call21, ptr %field22, align 8, !dbg !74
  %call23 = call i64 @List.new(), !dbg !74
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !74
  store i64 %call23, ptr %field24, align 8, !dbg !74
  %call25 = call i64 @List.new(), !dbg !74
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !74
  store i64 %call25, ptr %field26, align 8, !dbg !74
  %call27 = call i64 @List.new(), !dbg !74
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !74
  store i64 %call27, ptr %field28, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  ret i64 %struct.i64, !dbg !74
}

declare i64 @List.new()

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @extract_succs(i64 %0, i64 %1) !dbg !75 {
entry:
  %term = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %term, align 8, !dbg !74
  %out = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %out, align 8, !dbg !74
  %term1 = load i64, ptr %term, align 8, !dbg !74, !tbaa !27
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !74
  %kind = load i64, ptr %field, align 8, !dbg !74
  %match.res = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res, align 8, !dbg !74
  %tag = and i64 %kind, 255, !dbg !74
  %match.cmp = icmp eq i64 %tag, 1, !dbg !74
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !74

match.end:                                        ; preds = %match.next37
  %match.val = load i64, ptr %match.res, align 8, !dbg !79
  ret i64 %match.val, !dbg !79

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !74
  %out2 = load i64, ptr %out, align 8, !dbg !74, !tbaa !27
  %s.ptr3 = inttoptr i64 %payload to ptr, !dbg !74
  %field4 = getelementptr inbounds nuw { i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !74
  %target = load i64, ptr %field4, align 8, !dbg !74
  %2 = call i64 @__typed_list_push_8(i64 %out2, i64 %target), !dbg !74
  ret i64 1, !dbg !80

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !80
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !80

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %kind, 8, !dbg !80
  %out9 = load i64, ptr %out, align 8, !dbg !80, !tbaa !27
  %s.ptr10 = inttoptr i64 %payload8 to ptr, !dbg !80
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !80
  %then_block = load i64, ptr %field11, align 8, !dbg !80
  %3 = call i64 @__typed_list_push_8(i64 %out9, i64 %then_block), !dbg !80
  %out12 = load i64, ptr %out, align 8, !dbg !80, !tbaa !27
  %s.ptr13 = inttoptr i64 %payload8 to ptr, !dbg !80
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !80
  %else_block = load i64, ptr %field14, align 8, !dbg !80
  %4 = call i64 @__typed_list_push_8(i64 %out12, i64 %else_block), !dbg !80
  ret i64 2, !dbg !81

match.next7:                                      ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 4, !dbg !81
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !81

match.arm15:                                      ; preds = %match.next7
  %payload18 = ashr i64 %kind, 8, !dbg !81
  %count = alloca i64, align 8, !dbg !82
  store i64 0, ptr %count, align 8, !dbg !82, !tbaa !27
    #dbg_declare(ptr %count, !77, !DIExpression(), !83)
  %out19 = load i64, ptr %out, align 8, !dbg !82, !tbaa !27
  %s.ptr20 = inttoptr i64 %payload18 to ptr, !dbg !82
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !82
  %otherwise = load i64, ptr %field21, align 8, !dbg !82
  %5 = call i64 @__typed_list_push_8(i64 %out19, i64 %otherwise), !dbg !82
  %count22 = load i64, ptr %count, align 8, !dbg !84, !tbaa !27
  %add = add i64 %count22, 1, !dbg !84
  store i64 %add, ptr %count, align 8, !dbg !84, !tbaa !27
  %s.ptr23 = inttoptr i64 %payload18 to ptr, !dbg !85
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !85
  %targets = load i64, ptr %field24, align 8, !dbg !85
  %call = call i64 @List.len(i64 %targets), !dbg !85
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

match.next17:                                     ; preds = %match.next7
  %match.cmp36 = icmp eq i64 %tag, 3, !dbg !86
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !86

for.cond:                                         ; preds = %for.inc, %match.arm15
  %i25 = load i64, ptr %i, align 8, !dbg !85
  %cmp = icmp slt i64 %i25, %call, !dbg !85
  br i1 %cmp, label %for.body, label %for.end, !dbg !85

for.body:                                         ; preds = %for.cond
  %s.ptr26 = inttoptr i64 %payload18 to ptr, !dbg !87
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !87
  %targets28 = load i64, ptr %field27, align 8, !dbg !87
  %i29 = load i64, ptr %i, align 8, !dbg !87, !tbaa !27
  %idx = call i64 @List.__index(i64 %targets28, i64 %i29), !dbg !87
  %tgt = alloca i64, align 8, !dbg !87
  store i64 %idx, ptr %tgt, align 8, !dbg !87
    #dbg_declare(ptr %tgt, !78, !DIExpression(), !88)
  %out30 = load i64, ptr %out, align 8, !dbg !87, !tbaa !27
  %call31 = call i64 @SwitchTargetMirTermKind.__field_get_block(i64 %idx), !dbg !87
  %6 = call i64 @__typed_list_push_8(i64 %out30, i64 %call31), !dbg !87
  %count32 = load i64, ptr %count, align 8, !dbg !89, !tbaa !27
  %add33 = add i64 %count32, 1, !dbg !89
  store i64 %add33, ptr %count, align 8, !dbg !89, !tbaa !27
  br label %for.inc, !dbg !89

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !89
  %i.next = add i64 %i.cur, 1, !dbg !89
  store i64 %i.next, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.end:                                          ; preds = %for.cond
  %count34 = load i64, ptr %count, align 8, !dbg !86, !tbaa !27
  ret i64 %count34, !dbg !86

match.arm35:                                      ; preds = %match.next17
  %payload38 = ashr i64 %kind, 8, !dbg !86
  ret i64 0, !dbg !90

match.next37:                                     ; preds = %match.next17
  %match.cmp40 = icmp eq i64 %tag, 0, !dbg !90
  br i1 %match.cmp40, label %match.arm39, label %match.end, !dbg !90

match.arm39:                                      ; preds = %match.next37
  ret i64 0, !dbg !79
}

define internal i64 @build_preds(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !91 {
entry:
  %n = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %n, align 8, !dbg !79
  %s_off = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %s_off, align 8, !dbg !79
  %s_cnt = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %s_cnt, align 8, !dbg !79
  %s_ids = alloca i64, align 8, !dbg !79
  store i64 %3, ptr %s_ids, align 8, !dbg !79
  %p_off = alloca i64, align 8, !dbg !79
  store i64 %4, ptr %p_off, align 8, !dbg !79
  %p_cnt = alloca i64, align 8, !dbg !79
  store i64 %5, ptr %p_cnt, align 8, !dbg !79
  %p_ids = alloca i64, align 8, !dbg !79
  store i64 %6, ptr %p_ids, align 8, !dbg !79
  %n1 = load i64, ptr %n, align 8, !dbg !97, !tbaa !27
  %bid = alloca i64, align 8, !dbg !97
  store i64 0, ptr %bid, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !97
  %cmp = icmp slt i64 %i, %n1, !dbg !97
  br i1 %cmp, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  %p_ids2 = load i64, ptr %p_ids, align 8, !dbg !98, !tbaa !27
  %tlen = call i64 @__typed_list_len(i64 %p_ids2), !dbg !98
  %offset = alloca i64, align 8, !dbg !98
  store i64 %tlen, ptr %offset, align 8, !dbg !98
    #dbg_declare(ptr %offset, !93, !DIExpression(), !99)
  %p_off3 = load i64, ptr %p_off, align 8, !dbg !98, !tbaa !27
  %7 = call i64 @__typed_list_push_8(i64 %p_off3, i64 %tlen), !dbg !98
  %count = alloca i64, align 8, !dbg !100
  store i64 0, ptr %count, align 8, !dbg !100, !tbaa !27
    #dbg_declare(ptr %count, !94, !DIExpression(), !101)
  %n4 = load i64, ptr %n, align 8, !dbg !102, !tbaa !27
  %src = alloca i64, align 8, !dbg !102
  store i64 0, ptr %src, align 8, !dbg !102
  br label %for.cond5, !dbg !102

for.inc:                                          ; preds = %for.end8
  %i.cur34 = load i64, ptr %bid, align 8, !dbg !103
  %i.next35 = add i64 %i.cur34, 1, !dbg !103
  store i64 %i.next35, ptr %bid, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !103

for.cond5:                                        ; preds = %for.inc7, %for.body
  %i9 = load i64, ptr %src, align 8, !dbg !102
  %cmp10 = icmp slt i64 %i9, %n4, !dbg !102
  br i1 %cmp10, label %for.body6, label %for.end8, !dbg !102

for.body6:                                        ; preds = %for.cond5
  %s_off11 = load i64, ptr %s_off, align 8, !dbg !104, !tbaa !27
  %src12 = load i64, ptr %src, align 8, !dbg !104, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %s_off11, i64 %src12), !dbg !104
  %so = alloca i64, align 8, !dbg !104
  store i64 %tget, ptr %so, align 8, !dbg !104
    #dbg_declare(ptr %so, !95, !DIExpression(), !105)
  %s_cnt13 = load i64, ptr %s_cnt, align 8, !dbg !106, !tbaa !27
  %src14 = load i64, ptr %src, align 8, !dbg !106, !tbaa !27
  %tget15 = call i64 @__typed_list_get_8(i64 %s_cnt13, i64 %src14), !dbg !106
  %sc = alloca i64, align 8, !dbg !106
  store i64 %tget15, ptr %sc, align 8, !dbg !106
    #dbg_declare(ptr %sc, !96, !DIExpression(), !107)
  %j = alloca i64, align 8, !dbg !108
  store i64 0, ptr %j, align 8, !dbg !108
  br label %for.cond16, !dbg !108

for.inc7:                                         ; preds = %for.end19
  %i.cur30 = load i64, ptr %src, align 8, !dbg !103
  %i.next31 = add i64 %i.cur30, 1, !dbg !103
  store i64 %i.next31, ptr %src, align 8, !dbg !103
  br label %for.cond5, !dbg !103

for.end8:                                         ; preds = %for.cond5
  %p_cnt32 = load i64, ptr %p_cnt, align 8, !dbg !103, !tbaa !27
  %count33 = load i64, ptr %count, align 8, !dbg !103, !tbaa !27
  %8 = call i64 @__typed_list_push_8(i64 %p_cnt32, i64 %count33), !dbg !103
  br label %for.inc, !dbg !103

for.cond16:                                       ; preds = %for.inc18, %for.body6
  %i20 = load i64, ptr %j, align 8, !dbg !108
  %cmp21 = icmp slt i64 %i20, %tget15, !dbg !108
  br i1 %cmp21, label %for.body17, label %for.end19, !dbg !108

for.body17:                                       ; preds = %for.cond16
  %s_ids22 = load i64, ptr %s_ids, align 8, !dbg !108, !tbaa !27
  %j23 = load i64, ptr %j, align 8, !dbg !108, !tbaa !27
  %add = add i64 %tget, %j23, !dbg !108
  %tget24 = call i64 @__typed_list_get_8(i64 %s_ids22, i64 %add), !dbg !108
  %bid25 = load i64, ptr %bid, align 8, !dbg !108, !tbaa !27
  %eq = icmp eq i64 %tget24, %bid25, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

for.inc18:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %j, align 8, !dbg !103
  br label %for.cond16, !dbg !103

for.end19:                                        ; preds = %for.cond16
  br label %for.inc7, !dbg !103

then:                                             ; preds = %for.body17
  %p_ids26 = load i64, ptr %p_ids, align 8, !dbg !108, !tbaa !27
  %src27 = load i64, ptr %src, align 8, !dbg !108, !tbaa !27
  %9 = call i64 @__typed_list_push_8(i64 %p_ids26, i64 %src27), !dbg !108
  %count28 = load i64, ptr %count, align 8, !dbg !109, !tbaa !27
  %add29 = add i64 %count28, 1, !dbg !109
  store i64 %add29, ptr %count, align 8, !dbg !109, !tbaa !27
  br label %merge, !dbg !103

else:                                             ; preds = %for.body17
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !103
  br label %for.inc18, !dbg !103
}

define internal i64 @compute_reachable(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !110 {
entry:
  %n = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %n, align 8, !dbg !103
  %s_off = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %s_off, align 8, !dbg !103
  %s_cnt = alloca i64, align 8, !dbg !103
  store i64 %2, ptr %s_cnt, align 8, !dbg !103
  %s_ids = alloca i64, align 8, !dbg !103
  store i64 %3, ptr %s_ids, align 8, !dbg !103
  %reached = alloca i64, align 8, !dbg !120
  %call = call i64 @List.new(), !dbg !120
  store i64 %call, ptr %reached, align 8, !dbg !120, !tbaa !27
    #dbg_declare(ptr %reached, !112, !DIExpression(), !121)
  %n1 = load i64, ptr %n, align 8, !dbg !122, !tbaa !27
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !122
  %cmp = icmp slt i64 %i2, %n1, !dbg !122
  br i1 %cmp, label %for.body, label %for.end, !dbg !122

for.body:                                         ; preds = %for.cond
  %reached3 = load i64, ptr %reached, align 8, !dbg !122, !tbaa !27
  %call4 = call i64 @List.push(i64 %reached3, i64 0), !dbg !122
  br label %for.inc, !dbg !122

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !122
  %i.next = add i64 %i.cur, 1, !dbg !122
  store i64 %i.next, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.end:                                          ; preds = %for.cond
  %n5 = load i64, ptr %n, align 8, !dbg !122, !tbaa !27
  %eq = icmp eq i64 %n5, 0, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %for.end
  %reached6 = load i64, ptr %reached, align 8, !dbg !123, !tbaa !27
  ret i64 %reached6, !dbg !123

else:                                             ; preds = %for.end
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %reached7 = load i64, ptr %reached, align 8, !dbg !124, !tbaa !27
  %n8 = load i64, ptr %n, align 8, !dbg !124, !tbaa !27
  %call9 = call i64 @set_u64(i64 %reached7, i64 0, i64 1, i64 %n8), !dbg !124
  store i64 %call9, ptr %reached, align 8, !dbg !124, !tbaa !27
  %queue = alloca i64, align 8, !dbg !125
  %call10 = call i64 @List.new(), !dbg !125
  store i64 %call10, ptr %queue, align 8, !dbg !125, !tbaa !27
    #dbg_declare(ptr %queue, !113, !DIExpression(), !126)
  %queue11 = load i64, ptr %queue, align 8, !dbg !125, !tbaa !27
  %call12 = call i64 @List.push(i64 %queue11, i64 0), !dbg !125
  %front = alloca i64, align 8, !dbg !127
  store i64 0, ptr %front, align 8, !dbg !127, !tbaa !27
    #dbg_declare(ptr %front, !114, !DIExpression(), !128)
  %steps = alloca i64, align 8, !dbg !129
  store i64 0, ptr %steps, align 8, !dbg !129, !tbaa !27
    #dbg_declare(ptr %steps, !115, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %for.end33, %merge
  %front13 = load i64, ptr %front, align 8, !dbg !131, !tbaa !27
  %queue14 = load i64, ptr %queue, align 8, !dbg !131, !tbaa !27
  %call15 = call i64 @List.len(i64 %queue14), !dbg !131
  %lt = icmp slt i64 %front13, %call15, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond16, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %steps17 = load i64, ptr %steps, align 8, !dbg !131, !tbaa !27
  %gt = icmp sgt i64 %steps17, 100000, !dbg !131
  %gt.i64 = zext i1 %gt to i64, !dbg !131
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !131
  br i1 %cond18, label %then19, label %else20, !dbg !131

while.end:                                        ; preds = %then19, %while.cond
  %reached64 = load i64, ptr %reached, align 8, !dbg !132, !tbaa !27
  ret i64 %reached64, !dbg !132

then19:                                           ; preds = %while.body
  br label %while.end, !dbg !133

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !133

merge21:                                          ; preds = %else20, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else20 ], !dbg !133
  %steps22 = load i64, ptr %steps, align 8, !dbg !134, !tbaa !27
  %add = add i64 %steps22, 1, !dbg !134
  store i64 %add, ptr %steps, align 8, !dbg !134, !tbaa !27
  %queue23 = load i64, ptr %queue, align 8, !dbg !135, !tbaa !27
  %front24 = load i64, ptr %front, align 8, !dbg !135, !tbaa !27
  %idx = call i64 @List.__index(i64 %queue23, i64 %front24), !dbg !135
  %bid = alloca i64, align 8, !dbg !135
  store i64 %idx, ptr %bid, align 8, !dbg !135
    #dbg_declare(ptr %bid, !116, !DIExpression(), !136)
  %front25 = load i64, ptr %front, align 8, !dbg !137, !tbaa !27
  %add26 = add i64 %front25, 1, !dbg !137
  store i64 %add26, ptr %front, align 8, !dbg !137, !tbaa !27
  %s_off27 = load i64, ptr %s_off, align 8, !dbg !138, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %s_off27, i64 %idx), !dbg !138
  %so = alloca i64, align 8, !dbg !138
  store i64 %tget, ptr %so, align 8, !dbg !138
    #dbg_declare(ptr %so, !117, !DIExpression(), !139)
  %s_cnt28 = load i64, ptr %s_cnt, align 8, !dbg !140, !tbaa !27
  %tget29 = call i64 @__typed_list_get_8(i64 %s_cnt28, i64 %idx), !dbg !140
  %sc = alloca i64, align 8, !dbg !140
  store i64 %tget29, ptr %sc, align 8, !dbg !140
    #dbg_declare(ptr %sc, !118, !DIExpression(), !141)
  %j = alloca i64, align 8, !dbg !142
  store i64 0, ptr %j, align 8, !dbg !142
  br label %for.cond30, !dbg !142

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !133

for.cond30:                                       ; preds = %for.inc32, %merge21
  %i34 = load i64, ptr %j, align 8, !dbg !142
  %cmp35 = icmp slt i64 %i34, %tget29, !dbg !142
  br i1 %cmp35, label %for.body31, label %for.end33, !dbg !142

for.body31:                                       ; preds = %for.cond30
  %s_ids36 = load i64, ptr %s_ids, align 8, !dbg !143, !tbaa !27
  %j37 = load i64, ptr %j, align 8, !dbg !143, !tbaa !27
  %add38 = add i64 %tget, %j37, !dbg !143
  %tget39 = call i64 @__typed_list_get_8(i64 %s_ids36, i64 %add38), !dbg !143
  %succ = alloca i64, align 8, !dbg !143
  store i64 %tget39, ptr %succ, align 8, !dbg !143
    #dbg_declare(ptr %succ, !119, !DIExpression(), !144)
  %n40 = load i64, ptr %n, align 8, !dbg !143, !tbaa !27
  %lt41 = icmp slt i64 %tget39, %n40, !dbg !143
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !143
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !143
  br i1 %cond43, label %then44, label %else45, !dbg !143

for.inc32:                                        ; preds = %merge46
  %i.cur62 = load i64, ptr %j, align 8, !dbg !145
  %i.next63 = add i64 %i.cur62, 1, !dbg !145
  store i64 %i.next63, ptr %j, align 8, !dbg !145
  br label %for.cond30, !dbg !145

for.end33:                                        ; preds = %for.cond30
  br label %while.cond, !dbg !145

then44:                                           ; preds = %for.body31
  %reached47 = load i64, ptr %reached, align 8, !dbg !143, !tbaa !27
  %idx48 = call i64 @List.__index(i64 %reached47, i64 %tget39), !dbg !143
  %eq49 = icmp eq i64 %idx48, 0, !dbg !143
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !143
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !143
  br i1 %cond51, label %then52, label %else53, !dbg !143

else45:                                           ; preds = %for.body31
  br label %merge46, !dbg !145

merge46:                                          ; preds = %else45, %merge54
  %ifval61 = phi i64 [ %ifval60, %merge54 ], [ 0, %else45 ], !dbg !145
  br label %for.inc32, !dbg !145

then52:                                           ; preds = %then44
  %reached55 = load i64, ptr %reached, align 8, !dbg !145, !tbaa !27
  %n56 = load i64, ptr %n, align 8, !dbg !145, !tbaa !27
  %call57 = call i64 @set_u64(i64 %reached55, i64 %tget39, i64 1, i64 %n56), !dbg !145
  store i64 %call57, ptr %reached, align 8, !dbg !145, !tbaa !27
  %queue58 = load i64, ptr %queue, align 8, !dbg !145, !tbaa !27
  %call59 = call i64 @List.push(i64 %queue58, i64 %tget39), !dbg !145
  br label %merge54, !dbg !145

else53:                                           ; preds = %then44
  br label %merge54, !dbg !145

merge54:                                          ; preds = %else53, %then52
  %ifval60 = phi i64 [ %call59, %then52 ], [ 0, %else53 ], !dbg !145
  br label %merge46, !dbg !145
}

define internal i64 @compute_rpo(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !146 {
entry:
  %n = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %n, align 8, !dbg !132
  %s_off = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %s_off, align 8, !dbg !132
  %s_cnt = alloca i64, align 8, !dbg !132
  store i64 %2, ptr %s_cnt, align 8, !dbg !132
  %s_ids = alloca i64, align 8, !dbg !132
  store i64 %3, ptr %s_ids, align 8, !dbg !132
  %rpo_order = alloca i64, align 8, !dbg !132
  store i64 %4, ptr %rpo_order, align 8, !dbg !132
  %rpo_pos = alloca i64, align 8, !dbg !132
  store i64 %5, ptr %rpo_pos, align 8, !dbg !132
  %visited = alloca i64, align 8, !dbg !161
  %call = call i64 @List.new(), !dbg !161
  store i64 %call, ptr %visited, align 8, !dbg !161, !tbaa !27
    #dbg_declare(ptr %visited, !148, !DIExpression(), !162)
  %post_order = alloca i64, align 8, !dbg !163
  %call1 = call i64 @List.new(), !dbg !163
  store i64 %call1, ptr %post_order, align 8, !dbg !163, !tbaa !27
    #dbg_declare(ptr %post_order, !149, !DIExpression(), !164)
  %n2 = load i64, ptr %n, align 8, !dbg !165, !tbaa !27
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !165
  %cmp = icmp slt i64 %i3, %n2, !dbg !165
  br i1 %cmp, label %for.body, label %for.end, !dbg !165

for.body:                                         ; preds = %for.cond
  %visited4 = load i64, ptr %visited, align 8, !dbg !165, !tbaa !27
  %call5 = call i64 @List.push(i64 %visited4, i64 0), !dbg !165
  %rpo_pos6 = load i64, ptr %rpo_pos, align 8, !dbg !165, !tbaa !27
  %n7 = load i64, ptr %n, align 8, !dbg !165, !tbaa !27
  %6 = call i64 @__typed_list_push_8(i64 %rpo_pos6, i64 %n7), !dbg !165
  br label %for.inc, !dbg !165

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !165
  %i.next = add i64 %i.cur, 1, !dbg !165
  store i64 %i.next, ptr %i, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.end:                                          ; preds = %for.cond
  %stack_bid = alloca i64, align 8, !dbg !166
  %call8 = call i64 @List.new(), !dbg !166
  store i64 %call8, ptr %stack_bid, align 8, !dbg !166, !tbaa !27
    #dbg_declare(ptr %stack_bid, !150, !DIExpression(), !167)
  %stack_idx = alloca i64, align 8, !dbg !168
  %call9 = call i64 @List.new(), !dbg !168
  store i64 %call9, ptr %stack_idx, align 8, !dbg !168, !tbaa !27
    #dbg_declare(ptr %stack_idx, !151, !DIExpression(), !169)
  %n10 = load i64, ptr %n, align 8, !dbg !168, !tbaa !27
  %eq = icmp eq i64 %n10, 0, !dbg !168
  %eq.i64 = zext i1 %eq to i64, !dbg !168
  %cond = trunc i64 %eq.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %for.end
  ret i64 0, !dbg !170

else:                                             ; preds = %for.end
  br label %merge, !dbg !170

merge:                                            ; preds = %else
  %visited11 = load i64, ptr %visited, align 8, !dbg !171, !tbaa !27
  %n12 = load i64, ptr %n, align 8, !dbg !171, !tbaa !27
  %call13 = call i64 @set_u64(i64 %visited11, i64 0, i64 1, i64 %n12), !dbg !171
  store i64 %call13, ptr %visited, align 8, !dbg !171, !tbaa !27
  %stack_bid14 = load i64, ptr %stack_bid, align 8, !dbg !171, !tbaa !27
  %call15 = call i64 @List.push(i64 %stack_bid14, i64 0), !dbg !171
  %stack_idx16 = load i64, ptr %stack_idx, align 8, !dbg !171, !tbaa !27
  %call17 = call i64 @List.push(i64 %stack_idx16, i64 0), !dbg !171
  %steps = alloca i64, align 8, !dbg !172
  store i64 0, ptr %steps, align 8, !dbg !172, !tbaa !27
    #dbg_declare(ptr %steps, !152, !DIExpression(), !173)
  br label %while.cond, !dbg !174

while.cond:                                       ; preds = %merge41, %merge
  %stack_bid18 = load i64, ptr %stack_bid, align 8, !dbg !174, !tbaa !27
  %call19 = call i64 @List.len(i64 %stack_bid18), !dbg !174
  %gt = icmp sgt i64 %call19, 0, !dbg !174
  %gt.i64 = zext i1 %gt to i64, !dbg !174
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !174
  br i1 %cond20, label %while.body, label %while.end, !dbg !174

while.body:                                       ; preds = %while.cond
  %steps21 = load i64, ptr %steps, align 8, !dbg !174, !tbaa !27
  %gt22 = icmp sgt i64 %steps21, 100000, !dbg !174
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !174
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !174
  br i1 %cond24, label %then25, label %else26, !dbg !174

while.end:                                        ; preds = %then25, %while.cond
  %post_order79 = load i64, ptr %post_order, align 8, !dbg !175, !tbaa !27
  %call80 = call i64 @List.len(i64 %post_order79), !dbg !175
  %po_len = alloca i64, align 8, !dbg !175
  store i64 %call80, ptr %po_len, align 8, !dbg !175
    #dbg_declare(ptr %po_len, !159, !DIExpression(), !176)
  %i81 = alloca i64, align 8, !dbg !177
  store i64 0, ptr %i81, align 8, !dbg !177
  br label %for.cond82, !dbg !177

then25:                                           ; preds = %while.body
  br label %while.end, !dbg !178

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !178

merge27:                                          ; preds = %else26, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else26 ], !dbg !178
  %steps28 = load i64, ptr %steps, align 8, !dbg !179, !tbaa !27
  %add = add i64 %steps28, 1, !dbg !179
  store i64 %add, ptr %steps, align 8, !dbg !179, !tbaa !27
  %stack_bid29 = load i64, ptr %stack_bid, align 8, !dbg !180, !tbaa !27
  %call30 = call i64 @List.len(i64 %stack_bid29), !dbg !180
  %sub = sub i64 %call30, 1, !dbg !180
  %top = alloca i64, align 8, !dbg !180
  store i64 %sub, ptr %top, align 8, !dbg !180
    #dbg_declare(ptr %top, !153, !DIExpression(), !181)
  %stack_bid31 = load i64, ptr %stack_bid, align 8, !dbg !182, !tbaa !27
  %idx = call i64 @List.__index(i64 %stack_bid31, i64 %sub), !dbg !182
  %bid = alloca i64, align 8, !dbg !182
  store i64 %idx, ptr %bid, align 8, !dbg !182
    #dbg_declare(ptr %bid, !154, !DIExpression(), !183)
  %stack_idx32 = load i64, ptr %stack_idx, align 8, !dbg !184, !tbaa !27
  %idx33 = call i64 @List.__index(i64 %stack_idx32, i64 %sub), !dbg !184
  %idx34 = alloca i64, align 8, !dbg !184
  store i64 %idx33, ptr %idx34, align 8, !dbg !184
    #dbg_declare(ptr %idx34, !155, !DIExpression(), !185)
  %s_off35 = load i64, ptr %s_off, align 8, !dbg !186, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %s_off35, i64 %idx), !dbg !186
  %so = alloca i64, align 8, !dbg !186
  store i64 %tget, ptr %so, align 8, !dbg !186
    #dbg_declare(ptr %so, !156, !DIExpression(), !187)
  %s_cnt36 = load i64, ptr %s_cnt, align 8, !dbg !188, !tbaa !27
  %tget37 = call i64 @__typed_list_get_8(i64 %s_cnt36, i64 %idx), !dbg !188
  %sc = alloca i64, align 8, !dbg !188
  store i64 %tget37, ptr %sc, align 8, !dbg !188
    #dbg_declare(ptr %sc, !157, !DIExpression(), !189)
  %ge = icmp sge i64 %idx33, %tget37, !dbg !188
  %ge.i64 = zext i1 %ge to i64, !dbg !188
  %cond38 = trunc i64 %ge.i64 to i1, !dbg !188
  br i1 %cond38, label %then39, label %else40, !dbg !188

post.break:                                       ; No predecessors!
  br label %merge27, !dbg !178

then39:                                           ; preds = %merge27
  %post_order42 = load i64, ptr %post_order, align 8, !dbg !188, !tbaa !27
  %call43 = call i64 @List.push(i64 %post_order42, i64 %idx), !dbg !188
  %stack_bid44 = load i64, ptr %stack_bid, align 8, !dbg !190, !tbaa !27
  %call45 = call i64 @pop_u64(i64 %stack_bid44), !dbg !190
  store i64 %call45, ptr %stack_bid, align 8, !dbg !190, !tbaa !27
  %stack_idx46 = load i64, ptr %stack_idx, align 8, !dbg !191, !tbaa !27
  %call47 = call i64 @pop_u64(i64 %stack_idx46), !dbg !191
  store i64 %call47, ptr %stack_idx, align 8, !dbg !191, !tbaa !27
  br label %merge41, !dbg !191

else40:                                           ; preds = %merge27
  %stack_idx48 = load i64, ptr %stack_idx, align 8, !dbg !192, !tbaa !27
  %add49 = add i64 %idx33, 1, !dbg !192
  %stack_bid50 = load i64, ptr %stack_bid, align 8, !dbg !192, !tbaa !27
  %call51 = call i64 @List.len(i64 %stack_bid50), !dbg !192
  %call52 = call i64 @set_u64(i64 %stack_idx48, i64 %sub, i64 %add49, i64 %call51), !dbg !192
  store i64 %call52, ptr %stack_idx, align 8, !dbg !192, !tbaa !27
  %s_ids53 = load i64, ptr %s_ids, align 8, !dbg !193, !tbaa !27
  %add54 = add i64 %tget, %idx33, !dbg !193
  %tget55 = call i64 @__typed_list_get_8(i64 %s_ids53, i64 %add54), !dbg !193
  %child = alloca i64, align 8, !dbg !193
  store i64 %tget55, ptr %child, align 8, !dbg !193
    #dbg_declare(ptr %child, !158, !DIExpression(), !194)
  %n56 = load i64, ptr %n, align 8, !dbg !193, !tbaa !27
  %lt = icmp slt i64 %tget55, %n56, !dbg !193
  %lt.i64 = zext i1 %lt to i64, !dbg !193
  %cond57 = trunc i64 %lt.i64 to i1, !dbg !193
  br i1 %cond57, label %then58, label %else59, !dbg !193

merge41:                                          ; preds = %merge60, %then39
  %ifval78 = phi i64 [ %call47, %then39 ], [ %ifval77, %merge60 ], !dbg !195
  br label %while.cond, !dbg !195

then58:                                           ; preds = %else40
  %visited61 = load i64, ptr %visited, align 8, !dbg !193, !tbaa !27
  %idx62 = call i64 @List.__index(i64 %visited61, i64 %tget55), !dbg !193
  %eq63 = icmp eq i64 %idx62, 0, !dbg !193
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !193
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !193
  br i1 %cond65, label %then66, label %else67, !dbg !193

else59:                                           ; preds = %else40
  br label %merge60, !dbg !195

merge60:                                          ; preds = %else59, %merge68
  %ifval77 = phi i64 [ %ifval76, %merge68 ], [ 0, %else59 ], !dbg !195
  br label %merge41, !dbg !195

then66:                                           ; preds = %then58
  %visited69 = load i64, ptr %visited, align 8, !dbg !195, !tbaa !27
  %n70 = load i64, ptr %n, align 8, !dbg !195, !tbaa !27
  %call71 = call i64 @set_u64(i64 %visited69, i64 %tget55, i64 1, i64 %n70), !dbg !195
  store i64 %call71, ptr %visited, align 8, !dbg !195, !tbaa !27
  %stack_bid72 = load i64, ptr %stack_bid, align 8, !dbg !195, !tbaa !27
  %call73 = call i64 @List.push(i64 %stack_bid72, i64 %tget55), !dbg !195
  %stack_idx74 = load i64, ptr %stack_idx, align 8, !dbg !195, !tbaa !27
  %call75 = call i64 @List.push(i64 %stack_idx74, i64 0), !dbg !195
  br label %merge68, !dbg !195

else67:                                           ; preds = %then58
  br label %merge68, !dbg !195

merge68:                                          ; preds = %else67, %then66
  %ifval76 = phi i64 [ %call75, %then66 ], [ 0, %else67 ], !dbg !195
  br label %merge60, !dbg !195

for.cond82:                                       ; preds = %for.inc84, %while.end
  %i86 = load i64, ptr %i81, align 8, !dbg !177
  %cmp87 = icmp slt i64 %i86, %call80, !dbg !177
  br i1 %cmp87, label %for.body83, label %for.end85, !dbg !177

for.body83:                                       ; preds = %for.cond82
  %post_order88 = load i64, ptr %post_order, align 8, !dbg !196, !tbaa !27
  %sub89 = sub i64 %call80, 1, !dbg !196
  %i90 = load i64, ptr %i81, align 8, !dbg !196, !tbaa !27
  %sub91 = sub i64 %sub89, %i90, !dbg !196
  %idx92 = call i64 @List.__index(i64 %post_order88, i64 %sub91), !dbg !196
  %bid93 = alloca i64, align 8, !dbg !196
  store i64 %idx92, ptr %bid93, align 8, !dbg !196
    #dbg_declare(ptr %bid93, !160, !DIExpression(), !197)
  %rpo_order94 = load i64, ptr %rpo_order, align 8, !dbg !196, !tbaa !27
  %7 = call i64 @__typed_list_push_8(i64 %rpo_order94, i64 %idx92), !dbg !196
  %rpo_pos95 = load i64, ptr %rpo_pos, align 8, !dbg !198, !tbaa !27
  %i96 = load i64, ptr %i81, align 8, !dbg !198, !tbaa !27
  %n97 = load i64, ptr %n, align 8, !dbg !198, !tbaa !27
  %call98 = call i64 @set_u64(i64 %rpo_pos95, i64 %idx92, i64 %i96, i64 %n97), !dbg !198
  store i64 %call98, ptr %rpo_pos, align 8, !dbg !198, !tbaa !27
  br label %for.inc84, !dbg !198

for.inc84:                                        ; preds = %for.body83
  %i.cur99 = load i64, ptr %i81, align 8, !dbg !198
  %i.next100 = add i64 %i.cur99, 1, !dbg !198
  store i64 %i.next100, ptr %i81, align 8, !dbg !198
  br label %for.cond82, !dbg !198

for.end85:                                        ; preds = %for.cond82
  ret i64 0, !dbg !198
}

define internal i64 @compute_dominators(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !199 {
entry:
  %n = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %n, align 8, !dbg !198
  %p_off = alloca i64, align 8, !dbg !198
  store i64 %1, ptr %p_off, align 8, !dbg !198
  %p_cnt = alloca i64, align 8, !dbg !198
  store i64 %2, ptr %p_cnt, align 8, !dbg !198
  %p_ids = alloca i64, align 8, !dbg !198
  store i64 %3, ptr %p_ids, align 8, !dbg !198
  %rpo_order = alloca i64, align 8, !dbg !198
  store i64 %4, ptr %rpo_order, align 8, !dbg !198
  %rpo_pos = alloca i64, align 8, !dbg !198
  store i64 %5, ptr %rpo_pos, align 8, !dbg !198
  %n1 = load i64, ptr %n, align 8, !dbg !211, !tbaa !27
  %sentinel = alloca i64, align 8, !dbg !211
  store i64 %n1, ptr %sentinel, align 8, !dbg !211
    #dbg_declare(ptr %sentinel, !201, !DIExpression(), !212)
  %idom = alloca i64, align 8, !dbg !213
  %call = call i64 @List.new(), !dbg !213
  store i64 %call, ptr %idom, align 8, !dbg !213, !tbaa !27
    #dbg_declare(ptr %idom, !202, !DIExpression(), !214)
  %n2 = load i64, ptr %n, align 8, !dbg !215, !tbaa !27
  %i = alloca i64, align 8, !dbg !215
  store i64 0, ptr %i, align 8, !dbg !215
  br label %for.cond, !dbg !215

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !215
  %cmp = icmp slt i64 %i3, %n2, !dbg !215
  br i1 %cmp, label %for.body, label %for.end, !dbg !215

for.body:                                         ; preds = %for.cond
  %idom4 = load i64, ptr %idom, align 8, !dbg !215, !tbaa !27
  %call5 = call i64 @List.push(i64 %idom4, i64 %n1), !dbg !215
  br label %for.inc, !dbg !215

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !215
  %i.next = add i64 %i.cur, 1, !dbg !215
  store i64 %i.next, ptr %i, align 8, !dbg !215
  br label %for.cond, !dbg !215

for.end:                                          ; preds = %for.cond
  %n6 = load i64, ptr %n, align 8, !dbg !215, !tbaa !27
  %eq = icmp eq i64 %n6, 0, !dbg !215
  %eq.i64 = zext i1 %eq to i64, !dbg !215
  %cond = trunc i64 %eq.i64 to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %for.end
  %idom7 = load i64, ptr %idom, align 8, !dbg !216, !tbaa !27
  ret i64 %idom7, !dbg !216

else:                                             ; preds = %for.end
  br label %merge, !dbg !216

merge:                                            ; preds = %else
  %idom8 = load i64, ptr %idom, align 8, !dbg !217, !tbaa !27
  %n9 = load i64, ptr %n, align 8, !dbg !217, !tbaa !27
  %call10 = call i64 @set_u64(i64 %idom8, i64 0, i64 0, i64 %n9), !dbg !217
  store i64 %call10, ptr %idom, align 8, !dbg !217, !tbaa !27
  %changed = alloca i64, align 8, !dbg !218
  store i64 1, ptr %changed, align 8, !dbg !218, !tbaa !27
    #dbg_declare(ptr %changed, !203, !DIExpression(), !219)
  %outer_steps = alloca i64, align 8, !dbg !220
  store i64 0, ptr %outer_steps, align 8, !dbg !220, !tbaa !27
    #dbg_declare(ptr %outer_steps, !204, !DIExpression(), !221)
  br label %while.cond, !dbg !222

while.cond:                                       ; preds = %for.end23, %then83, %then62, %then31, %merge
  %changed11 = load i64, ptr %changed, align 8, !dbg !222, !tbaa !27
  %cond12 = trunc i64 %changed11 to i1, !dbg !222
  br i1 %cond12, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %outer_steps13 = load i64, ptr %outer_steps, align 8, !dbg !222, !tbaa !27
  %gt = icmp sgt i64 %outer_steps13, 1000, !dbg !222
  %gt.i64 = zext i1 %gt to i64, !dbg !222
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !222
  br i1 %cond14, label %then15, label %else16, !dbg !222

while.end:                                        ; preds = %then51, %then15, %while.cond
  %idom120 = load i64, ptr %idom, align 8, !dbg !223, !tbaa !27
  ret i64 %idom120, !dbg !223

then15:                                           ; preds = %while.body
  br label %while.end, !dbg !224

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !224

merge17:                                          ; preds = %else16, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else16 ], !dbg !224
  %outer_steps18 = load i64, ptr %outer_steps, align 8, !dbg !225, !tbaa !27
  %add = add i64 %outer_steps18, 1, !dbg !225
  store i64 %add, ptr %outer_steps, align 8, !dbg !225, !tbaa !27
  store i64 0, ptr %changed, align 8, !dbg !226, !tbaa !27
  %rpo_order19 = load i64, ptr %rpo_order, align 8, !dbg !227, !tbaa !27
  %tlen = call i64 @__typed_list_len(i64 %rpo_order19), !dbg !227
  %ri = alloca i64, align 8, !dbg !227
  store i64 0, ptr %ri, align 8, !dbg !227
  br label %for.cond20, !dbg !227

post.break:                                       ; No predecessors!
  br label %merge17, !dbg !224

for.cond20:                                       ; preds = %for.inc22, %merge17
  %i24 = load i64, ptr %ri, align 8, !dbg !227
  %cmp25 = icmp slt i64 %i24, %tlen, !dbg !227
  br i1 %cmp25, label %for.body21, label %for.end23, !dbg !227

for.body21:                                       ; preds = %for.cond20
  %rpo_order26 = load i64, ptr %rpo_order, align 8, !dbg !228, !tbaa !27
  %ri27 = load i64, ptr %ri, align 8, !dbg !228, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %rpo_order26, i64 %ri27), !dbg !228
  %bid = alloca i64, align 8, !dbg !228
  store i64 %tget, ptr %bid, align 8, !dbg !228
    #dbg_declare(ptr %bid, !205, !DIExpression(), !229)
  %eq28 = icmp eq i64 %tget, 0, !dbg !228
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !228
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !228
  br i1 %cond30, label %then31, label %else32, !dbg !228

for.inc22:                                        ; preds = %merge112
  %i.cur118 = load i64, ptr %ri, align 8, !dbg !230
  %i.next119 = add i64 %i.cur118, 1, !dbg !230
  store i64 %i.next119, ptr %ri, align 8, !dbg !230
  br label %for.cond20, !dbg !230

for.end23:                                        ; preds = %for.cond20
  br label %while.cond, !dbg !230

then31:                                           ; preds = %for.body21
  br label %while.cond, !dbg !231

else32:                                           ; preds = %for.body21
  br label %merge33, !dbg !231

merge33:                                          ; preds = %else32, %post.cont
  %ifval34 = phi i64 [ 0, %post.cont ], [ 0, %else32 ], !dbg !231
  %new_idom = alloca i64, align 8, !dbg !232
  store i64 %n1, ptr %new_idom, align 8, !dbg !232, !tbaa !27
    #dbg_declare(ptr %new_idom, !206, !DIExpression(), !233)
  %p_off35 = load i64, ptr %p_off, align 8, !dbg !234, !tbaa !27
  %tget36 = call i64 @__typed_list_get_8(i64 %p_off35, i64 %tget), !dbg !234
  %po = alloca i64, align 8, !dbg !234
  store i64 %tget36, ptr %po, align 8, !dbg !234
    #dbg_declare(ptr %po, !207, !DIExpression(), !235)
  %p_cnt37 = load i64, ptr %p_cnt, align 8, !dbg !236, !tbaa !27
  %tget38 = call i64 @__typed_list_get_8(i64 %p_cnt37, i64 %tget), !dbg !236
  %pc = alloca i64, align 8, !dbg !236
  store i64 %tget38, ptr %pc, align 8, !dbg !236
    #dbg_declare(ptr %pc, !208, !DIExpression(), !237)
  %j = alloca i64, align 8, !dbg !238
  store i64 0, ptr %j, align 8, !dbg !238
  br label %for.cond39, !dbg !238

post.cont:                                        ; No predecessors!
  br label %merge33, !dbg !231

for.cond39:                                       ; preds = %for.inc41, %merge33
  %i43 = load i64, ptr %j, align 8, !dbg !238
  %cmp44 = icmp slt i64 %i43, %tget38, !dbg !238
  br i1 %cmp44, label %for.body40, label %for.end42, !dbg !238

for.body40:                                       ; preds = %for.cond39
  %p_ids45 = load i64, ptr %p_ids, align 8, !dbg !239, !tbaa !27
  %j46 = load i64, ptr %j, align 8, !dbg !239, !tbaa !27
  %add47 = add i64 %tget36, %j46, !dbg !239
  %tget48 = call i64 @__typed_list_get_8(i64 %p_ids45, i64 %add47), !dbg !239
  %pred = alloca i64, align 8, !dbg !239
  store i64 %tget48, ptr %pred, align 8, !dbg !239
    #dbg_declare(ptr %pred, !209, !DIExpression(), !240)
  %idom49 = load i64, ptr %idom, align 8, !dbg !239, !tbaa !27
  %idx = call i64 @List.__index(i64 %idom49, i64 %tget48), !dbg !239
  %ne = icmp ne i64 %idx, %n1, !dbg !239
  %ne.i64 = zext i1 %ne to i64, !dbg !239
  %cond50 = trunc i64 %ne.i64 to i1, !dbg !239
  br i1 %cond50, label %then51, label %else52, !dbg !239

for.inc41:                                        ; preds = %merge53
  %i.cur56 = load i64, ptr %j, align 8, !dbg !241
  %i.next57 = add i64 %i.cur56, 1, !dbg !241
  store i64 %i.next57, ptr %j, align 8, !dbg !241
  br label %for.cond39, !dbg !241

for.end42:                                        ; preds = %for.cond39
  %new_idom58 = load i64, ptr %new_idom, align 8, !dbg !241, !tbaa !27
  %eq59 = icmp eq i64 %new_idom58, %n1, !dbg !241
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !241
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !241
  br i1 %cond61, label %then62, label %else63, !dbg !241

then51:                                           ; preds = %for.body40
  store i64 %tget48, ptr %new_idom, align 8, !dbg !242, !tbaa !27
  br label %while.end, !dbg !241

else52:                                           ; preds = %for.body40
  br label %merge53, !dbg !241

merge53:                                          ; preds = %else52, %post.break54
  %ifval55 = phi i64 [ 0, %post.break54 ], [ 0, %else52 ], !dbg !241
  br label %for.inc41, !dbg !241

post.break54:                                     ; No predecessors!
  br label %merge53, !dbg !241

then62:                                           ; preds = %for.end42
  br label %while.cond, !dbg !243

else63:                                           ; preds = %for.end42
  br label %merge64, !dbg !243

merge64:                                          ; preds = %else63, %post.cont65
  %ifval66 = phi i64 [ 0, %post.cont65 ], [ 0, %else63 ], !dbg !243
  %j67 = alloca i64, align 8, !dbg !244
  store i64 0, ptr %j67, align 8, !dbg !244
  br label %for.cond68, !dbg !244

post.cont65:                                      ; No predecessors!
  br label %merge64, !dbg !243

for.cond68:                                       ; preds = %for.inc70, %merge64
  %i72 = load i64, ptr %j67, align 8, !dbg !244
  %cmp73 = icmp slt i64 %i72, %tget38, !dbg !244
  br i1 %cmp73, label %for.body69, label %for.end71, !dbg !244

for.body69:                                       ; preds = %for.cond68
  %p_ids74 = load i64, ptr %p_ids, align 8, !dbg !245, !tbaa !27
  %j75 = load i64, ptr %j67, align 8, !dbg !245, !tbaa !27
  %add76 = add i64 %tget36, %j75, !dbg !245
  %tget77 = call i64 @__typed_list_get_8(i64 %p_ids74, i64 %add76), !dbg !245
  %pred78 = alloca i64, align 8, !dbg !245
  store i64 %tget77, ptr %pred78, align 8, !dbg !245
    #dbg_declare(ptr %pred78, !210, !DIExpression(), !246)
  %new_idom79 = load i64, ptr %new_idom, align 8, !dbg !245, !tbaa !27
  %eq80 = icmp eq i64 %tget77, %new_idom79, !dbg !245
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !245
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !245
  br i1 %cond82, label %then83, label %else84, !dbg !245

for.inc70:                                        ; preds = %merge95
  %i.cur102 = load i64, ptr %j67, align 8, !dbg !247
  %i.next103 = add i64 %i.cur102, 1, !dbg !247
  store i64 %i.next103, ptr %j67, align 8, !dbg !247
  br label %for.cond68, !dbg !247

for.end71:                                        ; preds = %for.cond68
  %new_idom104 = load i64, ptr %new_idom, align 8, !dbg !247, !tbaa !27
  %idom105 = load i64, ptr %idom, align 8, !dbg !247, !tbaa !27
  %idx106 = call i64 @List.__index(i64 %idom105, i64 %tget), !dbg !247
  %ne107 = icmp ne i64 %new_idom104, %idx106, !dbg !247
  %ne.i64108 = zext i1 %ne107 to i64, !dbg !247
  %cond109 = trunc i64 %ne.i64108 to i1, !dbg !247
  br i1 %cond109, label %then110, label %else111, !dbg !247

then83:                                           ; preds = %for.body69
  br label %while.cond, !dbg !248

else84:                                           ; preds = %for.body69
  br label %merge85, !dbg !248

merge85:                                          ; preds = %else84, %post.cont86
  %ifval87 = phi i64 [ 0, %post.cont86 ], [ 0, %else84 ], !dbg !248
  %idom88 = load i64, ptr %idom, align 8, !dbg !248, !tbaa !27
  %idx89 = call i64 @List.__index(i64 %idom88, i64 %tget77), !dbg !248
  %ne90 = icmp ne i64 %idx89, %n1, !dbg !248
  %ne.i6491 = zext i1 %ne90 to i64, !dbg !248
  %cond92 = trunc i64 %ne.i6491 to i1, !dbg !248
  br i1 %cond92, label %then93, label %else94, !dbg !248

post.cont86:                                      ; No predecessors!
  br label %merge85, !dbg !248

then93:                                           ; preds = %merge85
  %new_idom96 = load i64, ptr %new_idom, align 8, !dbg !247, !tbaa !27
  %idom97 = load i64, ptr %idom, align 8, !dbg !247, !tbaa !27
  %ref = load ptr, ptr %idom, align 8, !dbg !247, !tbaa !47
  %rpo_pos98 = load i64, ptr %rpo_pos, align 8, !dbg !247, !tbaa !27
  %n99 = load i64, ptr %n, align 8, !dbg !247, !tbaa !27
  %call100 = call i64 @intersect(i64 %new_idom96, i64 %tget77, ptr %ref, i64 %rpo_pos98, i64 %n99), !dbg !247
  store i64 %call100, ptr %new_idom, align 8, !dbg !247, !tbaa !27
  br label %merge95, !dbg !247

else94:                                           ; preds = %merge85
  br label %merge95, !dbg !247

merge95:                                          ; preds = %else94, %then93
  %ifval101 = phi i64 [ %call100, %then93 ], [ 0, %else94 ], !dbg !247
  br label %for.inc70, !dbg !247

then110:                                          ; preds = %for.end71
  %idom113 = load i64, ptr %idom, align 8, !dbg !249, !tbaa !27
  %new_idom114 = load i64, ptr %new_idom, align 8, !dbg !249, !tbaa !27
  %n115 = load i64, ptr %n, align 8, !dbg !249, !tbaa !27
  %call116 = call i64 @set_u64(i64 %idom113, i64 %tget, i64 %new_idom114, i64 %n115), !dbg !249
  store i64 %call116, ptr %idom, align 8, !dbg !249, !tbaa !27
  store i64 1, ptr %changed, align 8, !dbg !230, !tbaa !27
  br label %merge112, !dbg !230

else111:                                          ; preds = %for.end71
  br label %merge112, !dbg !230

merge112:                                         ; preds = %else111, %then110
  %ifval117 = phi i64 [ 1, %then110 ], [ 0, %else111 ], !dbg !230
  br label %for.inc22, !dbg !230
}

define internal i64 @detect_loops(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10, i64 %11) !dbg !250 {
entry:
  %n = alloca i64, align 8, !dbg !257
  store i64 %0, ptr %n, align 8, !dbg !257
  %s_off = alloca i64, align 8, !dbg !257
  store i64 %1, ptr %s_off, align 8, !dbg !257
  %s_cnt = alloca i64, align 8, !dbg !257
  store i64 %2, ptr %s_cnt, align 8, !dbg !257
  %s_ids = alloca i64, align 8, !dbg !257
  store i64 %3, ptr %s_ids, align 8, !dbg !257
  %idom = alloca i64, align 8, !dbg !257
  store i64 %4, ptr %idom, align 8, !dbg !257
  %p_off = alloca i64, align 8, !dbg !257
  store i64 %5, ptr %p_off, align 8, !dbg !257
  %p_cnt = alloca i64, align 8, !dbg !257
  store i64 %6, ptr %p_cnt, align 8, !dbg !257
  %p_ids = alloca i64, align 8, !dbg !257
  store i64 %7, ptr %p_ids, align 8, !dbg !257
  %out_headers = alloca i64, align 8, !dbg !257
  store i64 %8, ptr %out_headers, align 8, !dbg !257
  %out_offsets = alloca i64, align 8, !dbg !257
  store i64 %9, ptr %out_offsets, align 8, !dbg !257
  %out_sizes = alloca i64, align 8, !dbg !257
  store i64 %10, ptr %out_sizes, align 8, !dbg !257
  %out_body = alloca i64, align 8, !dbg !257
  store i64 %11, ptr %out_body, align 8, !dbg !257
  %n1 = load i64, ptr %n, align 8, !dbg !263, !tbaa !27
  %bid = alloca i64, align 8, !dbg !263
  store i64 0, ptr %bid, align 8, !dbg !263
  br label %for.cond, !dbg !263

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !263
  %cmp = icmp slt i64 %i, %n1, !dbg !263
  br i1 %cmp, label %for.body, label %for.end, !dbg !263

for.body:                                         ; preds = %for.cond
  %s_off2 = load i64, ptr %s_off, align 8, !dbg !264, !tbaa !27
  %bid3 = load i64, ptr %bid, align 8, !dbg !264, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %s_off2, i64 %bid3), !dbg !264
  %so = alloca i64, align 8, !dbg !264
  store i64 %tget, ptr %so, align 8, !dbg !264
    #dbg_declare(ptr %so, !252, !DIExpression(), !265)
  %s_cnt4 = load i64, ptr %s_cnt, align 8, !dbg !266, !tbaa !27
  %bid5 = load i64, ptr %bid, align 8, !dbg !266, !tbaa !27
  %tget6 = call i64 @__typed_list_get_8(i64 %s_cnt4, i64 %bid5), !dbg !266
  %sc = alloca i64, align 8, !dbg !266
  store i64 %tget6, ptr %sc, align 8, !dbg !266
    #dbg_declare(ptr %sc, !253, !DIExpression(), !267)
  %j = alloca i64, align 8, !dbg !268
  store i64 0, ptr %j, align 8, !dbg !268
  br label %for.cond7, !dbg !268

for.inc:                                          ; preds = %for.end10
  %i.cur36 = load i64, ptr %bid, align 8, !dbg !269
  %i.next37 = add i64 %i.cur36, 1, !dbg !269
  store i64 %i.next37, ptr %bid, align 8, !dbg !269
  br label %for.cond, !dbg !269

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !269

for.cond7:                                        ; preds = %for.inc9, %for.body
  %i11 = load i64, ptr %j, align 8, !dbg !268
  %cmp12 = icmp slt i64 %i11, %tget6, !dbg !268
  br i1 %cmp12, label %for.body8, label %for.end10, !dbg !268

for.body8:                                        ; preds = %for.cond7
  %s_ids13 = load i64, ptr %s_ids, align 8, !dbg !270, !tbaa !27
  %j14 = load i64, ptr %j, align 8, !dbg !270, !tbaa !27
  %add = add i64 %tget, %j14, !dbg !270
  %tget15 = call i64 @__typed_list_get_8(i64 %s_ids13, i64 %add), !dbg !270
  %target = alloca i64, align 8, !dbg !270
  store i64 %tget15, ptr %target, align 8, !dbg !270
    #dbg_declare(ptr %target, !254, !DIExpression(), !271)
  %n16 = load i64, ptr %n, align 8, !dbg !270, !tbaa !27
  %lt = icmp slt i64 %tget15, %n16, !dbg !270
  %lt.i64 = zext i1 %lt to i64, !dbg !270
  %cond = trunc i64 %lt.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

for.inc9:                                         ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !269
  %i.next = add i64 %i.cur, 1, !dbg !269
  store i64 %i.next, ptr %j, align 8, !dbg !269
  br label %for.cond7, !dbg !269

for.end10:                                        ; preds = %for.cond7
  br label %for.inc, !dbg !269

then:                                             ; preds = %for.body8
  %idom17 = load i64, ptr %idom, align 8, !dbg !270, !tbaa !27
  %bid18 = load i64, ptr %bid, align 8, !dbg !270, !tbaa !27
  %n19 = load i64, ptr %n, align 8, !dbg !270, !tbaa !27
  %call = call i64 @dom_query(i64 %idom17, i64 %tget15, i64 %bid18, i64 %n19), !dbg !270
  %cond20 = trunc i64 %call to i1, !dbg !270
  br i1 %cond20, label %then21, label %else22, !dbg !270

else:                                             ; preds = %for.body8
  br label %merge, !dbg !269

merge:                                            ; preds = %else, %merge23
  %ifval35 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !269
  br label %for.inc9, !dbg !269

then21:                                           ; preds = %then
  %out_headers24 = load i64, ptr %out_headers, align 8, !dbg !270, !tbaa !27
  %12 = call i64 @__typed_list_push_8(i64 %out_headers24, i64 %tget15), !dbg !270
  %out_body25 = load i64, ptr %out_body, align 8, !dbg !272, !tbaa !27
  %tlen = call i64 @__typed_list_len(i64 %out_body25), !dbg !272
  %body_offset = alloca i64, align 8, !dbg !272
  store i64 %tlen, ptr %body_offset, align 8, !dbg !272
    #dbg_declare(ptr %body_offset, !255, !DIExpression(), !273)
  %out_offsets26 = load i64, ptr %out_offsets, align 8, !dbg !272, !tbaa !27
  %13 = call i64 @__typed_list_push_8(i64 %out_offsets26, i64 %tlen), !dbg !272
  %bid27 = load i64, ptr %bid, align 8, !dbg !269, !tbaa !27
  %n28 = load i64, ptr %n, align 8, !dbg !269, !tbaa !27
  %p_off29 = load i64, ptr %p_off, align 8, !dbg !269, !tbaa !27
  %p_cnt30 = load i64, ptr %p_cnt, align 8, !dbg !269, !tbaa !27
  %p_ids31 = load i64, ptr %p_ids, align 8, !dbg !269, !tbaa !27
  %out_body32 = load i64, ptr %out_body, align 8, !dbg !269, !tbaa !27
  %call33 = call i64 @collect_loop_body(i64 %tget15, i64 %bid27, i64 %n28, i64 %p_off29, i64 %p_cnt30, i64 %p_ids31, i64 %out_body32), !dbg !269
  %body_size = alloca i64, align 8, !dbg !269
  store i64 %call33, ptr %body_size, align 8, !dbg !269
    #dbg_declare(ptr %body_size, !256, !DIExpression(), !274)
  %out_sizes34 = load i64, ptr %out_sizes, align 8, !dbg !269, !tbaa !27
  %14 = call i64 @__typed_list_push_8(i64 %out_sizes34, i64 %call33), !dbg !269
  br label %merge23, !dbg !269

else22:                                           ; preds = %then
  br label %merge23, !dbg !269

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %14, %then21 ], [ 0, %else22 ], !dbg !269
  br label %merge, !dbg !269
}

declare noalias ptr @malloc(i32)

declare i64 @__typed_list_push_8(i64, i64)

declare i64 @SwitchTargetMirTermKind.__field_get_block(i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @set_u64(i64, i64, i64, i64)

define internal i64 @pop_u64(i64 %0) !dbg !275 {
entry:
  %list = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %list, align 8, !dbg !279
  %result = alloca i64, align 8, !dbg !281
  %call = call i64 @List.new(), !dbg !281
  store i64 %call, ptr %result, align 8, !dbg !281, !tbaa !27
    #dbg_declare(ptr %result, !277, !DIExpression(), !282)
  %list1 = load i64, ptr %list, align 8, !dbg !283, !tbaa !27
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !283
  %len = alloca i64, align 8, !dbg !283
  store i64 %tlen, ptr %len, align 8, !dbg !283
    #dbg_declare(ptr %len, !278, !DIExpression(), !284)
  %eq = icmp eq i64 %tlen, 0, !dbg !283
  %eq.i64 = zext i1 %eq to i64, !dbg !283
  %cond = trunc i64 %eq.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  %result2 = load i64, ptr %result, align 8, !dbg !285, !tbaa !27
  ret i64 %result2, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %sub = sub i64 %tlen, 1, !dbg !286
  %i = alloca i64, align 8, !dbg !286
  store i64 0, ptr %i, align 8, !dbg !286
  br label %for.cond, !dbg !286

for.cond:                                         ; preds = %for.inc, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !286
  %cmp = icmp slt i64 %i3, %sub, !dbg !286
  br i1 %cmp, label %for.body, label %for.end, !dbg !286

for.body:                                         ; preds = %for.cond
  %result4 = load i64, ptr %result, align 8, !dbg !286, !tbaa !27
  %list5 = load i64, ptr %list, align 8, !dbg !286, !tbaa !27
  %i6 = load i64, ptr %i, align 8, !dbg !286, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %list5, i64 %i6), !dbg !286
  %call7 = call i64 @List.push(i64 %result4, i64 %tget), !dbg !286
  br label %for.inc, !dbg !286

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !286
  %i.next = add i64 %i.cur, 1, !dbg !286
  store i64 %i.next, ptr %i, align 8, !dbg !286
  br label %for.cond, !dbg !286

for.end:                                          ; preds = %for.cond
  %result8 = load i64, ptr %result, align 8, !dbg !287, !tbaa !27
  ret i64 %result8, !dbg !287
}

define internal i64 @intersect(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !258 {
entry:
  %a = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %a, align 8, !dbg !223
  %b = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %b, align 8, !dbg !223
  %idom = alloca i64, align 8, !dbg !223
  store i64 %2, ptr %idom, align 8, !dbg !223
  %rpo_pos = alloca i64, align 8, !dbg !223
  store i64 %3, ptr %rpo_pos, align 8, !dbg !223
  %n = alloca i64, align 8, !dbg !223
  store i64 %4, ptr %n, align 8, !dbg !223
  %fa = alloca i64, align 8, !dbg !288
  %a1 = load i64, ptr %a, align 8, !dbg !288, !tbaa !27
  store i64 %a1, ptr %fa, align 8, !dbg !288, !tbaa !27
    #dbg_declare(ptr %fa, !260, !DIExpression(), !289)
  %fb = alloca i64, align 8, !dbg !290
  %b2 = load i64, ptr %b, align 8, !dbg !290, !tbaa !27
  store i64 %b2, ptr %fb, align 8, !dbg !290, !tbaa !27
    #dbg_declare(ptr %fb, !261, !DIExpression(), !291)
  %steps = alloca i64, align 8, !dbg !292
  store i64 0, ptr %steps, align 8, !dbg !292, !tbaa !27
    #dbg_declare(ptr %steps, !262, !DIExpression(), !293)
  br label %while.cond, !dbg !294

while.cond:                                       ; preds = %while.end31, %entry
  %fa3 = load i64, ptr %fa, align 8, !dbg !294, !tbaa !27
  %fb4 = load i64, ptr %fb, align 8, !dbg !294, !tbaa !27
  %ne = icmp ne i64 %fa3, %fb4, !dbg !294
  %ne.i64 = zext i1 %ne to i64, !dbg !294
  %cond = trunc i64 %ne.i64 to i1, !dbg !294
  br i1 %cond, label %while.body, label %while.end, !dbg !294

while.body:                                       ; preds = %while.cond
  %steps5 = load i64, ptr %steps, align 8, !dbg !294, !tbaa !27
  %gt = icmp sgt i64 %steps5, 100000, !dbg !294
  %gt.i64 = zext i1 %gt to i64, !dbg !294
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !294
  br i1 %cond6, label %then, label %else, !dbg !294

while.end:                                        ; preds = %then, %while.cond
  %fa53 = load i64, ptr %fa, align 8, !dbg !257, !tbaa !27
  ret i64 %fa53, !dbg !257

then:                                             ; preds = %while.body
  br label %while.end, !dbg !295

else:                                             ; preds = %while.body
  br label %merge, !dbg !295

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !295
  %steps7 = load i64, ptr %steps, align 8, !dbg !296, !tbaa !27
  %add = add i64 %steps7, 1, !dbg !296
  store i64 %add, ptr %steps, align 8, !dbg !296, !tbaa !27
  br label %while.cond8, !dbg !297

post.break:                                       ; No predecessors!
  br label %merge, !dbg !295

while.cond8:                                      ; preds = %merge27, %merge
  %rpo_pos11 = load i64, ptr %rpo_pos, align 8, !dbg !297, !tbaa !27
  %fa12 = load i64, ptr %fa, align 8, !dbg !297, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %rpo_pos11, i64 %fa12), !dbg !297
  %rpo_pos13 = load i64, ptr %rpo_pos, align 8, !dbg !297, !tbaa !27
  %fb14 = load i64, ptr %fb, align 8, !dbg !297, !tbaa !27
  %tget15 = call i64 @__typed_list_get_8(i64 %rpo_pos13, i64 %fb14), !dbg !297
  %gt16 = icmp sgt i64 %tget, %tget15, !dbg !297
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !297
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !297
  br i1 %cond18, label %while.body9, label %while.end10, !dbg !297

while.body9:                                      ; preds = %while.cond8
  %idom19 = load i64, ptr %idom, align 8, !dbg !298, !tbaa !27
  %fa20 = load i64, ptr %fa, align 8, !dbg !298, !tbaa !27
  %tget21 = call i64 @__typed_list_get_8(i64 %idom19, i64 %fa20), !dbg !298
  store i64 %tget21, ptr %fa, align 8, !dbg !298, !tbaa !27
  %fa22 = load i64, ptr %fa, align 8, !dbg !298, !tbaa !27
  %n23 = load i64, ptr %n, align 8, !dbg !298, !tbaa !27
  %ge = icmp sge i64 %fa22, %n23, !dbg !298
  %ge.i64 = zext i1 %ge to i64, !dbg !298
  %cond24 = trunc i64 %ge.i64 to i1, !dbg !298
  br i1 %cond24, label %then25, label %else26, !dbg !298

while.end10:                                      ; preds = %while.cond8
  br label %while.cond29, !dbg !299

then25:                                           ; preds = %while.body9
  %fb28 = load i64, ptr %fb, align 8, !dbg !300, !tbaa !27
  ret i64 %fb28, !dbg !300

else26:                                           ; preds = %while.body9
  br label %merge27, !dbg !300

merge27:                                          ; preds = %else26
  br label %while.cond8, !dbg !300

while.cond29:                                     ; preds = %merge51, %while.end10
  %rpo_pos32 = load i64, ptr %rpo_pos, align 8, !dbg !299, !tbaa !27
  %fb33 = load i64, ptr %fb, align 8, !dbg !299, !tbaa !27
  %tget34 = call i64 @__typed_list_get_8(i64 %rpo_pos32, i64 %fb33), !dbg !299
  %rpo_pos35 = load i64, ptr %rpo_pos, align 8, !dbg !299, !tbaa !27
  %fa36 = load i64, ptr %fa, align 8, !dbg !299, !tbaa !27
  %tget37 = call i64 @__typed_list_get_8(i64 %rpo_pos35, i64 %fa36), !dbg !299
  %gt38 = icmp sgt i64 %tget34, %tget37, !dbg !299
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !299
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !299
  br i1 %cond40, label %while.body30, label %while.end31, !dbg !299

while.body30:                                     ; preds = %while.cond29
  %idom41 = load i64, ptr %idom, align 8, !dbg !301, !tbaa !27
  %fb42 = load i64, ptr %fb, align 8, !dbg !301, !tbaa !27
  %tget43 = call i64 @__typed_list_get_8(i64 %idom41, i64 %fb42), !dbg !301
  store i64 %tget43, ptr %fb, align 8, !dbg !301, !tbaa !27
  %fb44 = load i64, ptr %fb, align 8, !dbg !301, !tbaa !27
  %n45 = load i64, ptr %n, align 8, !dbg !301, !tbaa !27
  %ge46 = icmp sge i64 %fb44, %n45, !dbg !301
  %ge.i6447 = zext i1 %ge46 to i64, !dbg !301
  %cond48 = trunc i64 %ge.i6447 to i1, !dbg !301
  br i1 %cond48, label %then49, label %else50, !dbg !301

while.end31:                                      ; preds = %while.cond29
  br label %while.cond, !dbg !302

then49:                                           ; preds = %while.body30
  %fa52 = load i64, ptr %fa, align 8, !dbg !302, !tbaa !27
  ret i64 %fa52, !dbg !302

else50:                                           ; preds = %while.body30
  br label %merge51, !dbg !302

merge51:                                          ; preds = %else50
  br label %while.cond29, !dbg !302
}

define internal i64 @dom_query(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !303 {
entry:
  %idom = alloca i64, align 8, !dbg !307
  store i64 %0, ptr %idom, align 8, !dbg !307
  %a = alloca i64, align 8, !dbg !307
  store i64 %1, ptr %a, align 8, !dbg !307
  %b = alloca i64, align 8, !dbg !307
  store i64 %2, ptr %b, align 8, !dbg !307
  %n = alloca i64, align 8, !dbg !307
  store i64 %3, ptr %n, align 8, !dbg !307
  %a1 = load i64, ptr %a, align 8, !dbg !307, !tbaa !27
  %b2 = load i64, ptr %b, align 8, !dbg !307, !tbaa !27
  %eq = icmp eq i64 %a1, %b2, !dbg !307
  %eq.i64 = zext i1 %eq to i64, !dbg !307
  %cond = trunc i64 %eq.i64 to i1, !dbg !307
  br i1 %cond, label %then, label %else, !dbg !307

then:                                             ; preds = %entry
  ret i64 1, !dbg !319

else:                                             ; preds = %entry
  br label %merge, !dbg !319

merge:                                            ; preds = %else
  %cur = alloca i64, align 8, !dbg !320
  %b3 = load i64, ptr %b, align 8, !dbg !320, !tbaa !27
  store i64 %b3, ptr %cur, align 8, !dbg !320, !tbaa !27
    #dbg_declare(ptr %cur, !305, !DIExpression(), !321)
  %steps = alloca i64, align 8, !dbg !322
  store i64 0, ptr %steps, align 8, !dbg !322, !tbaa !27
    #dbg_declare(ptr %steps, !306, !DIExpression(), !323)
  br label %while.cond, !dbg !324

while.cond:                                       ; preds = %merge30, %merge
  %cur4 = load i64, ptr %cur, align 8, !dbg !324, !tbaa !27
  %idom5 = load i64, ptr %idom, align 8, !dbg !324, !tbaa !27
  %cur6 = load i64, ptr %cur, align 8, !dbg !324, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %idom5, i64 %cur6), !dbg !324
  %ne = icmp ne i64 %cur4, %tget, !dbg !324
  %ne.i64 = zext i1 %ne to i64, !dbg !324
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !324
  br i1 %cond7, label %while.body, label %while.end, !dbg !324

while.body:                                       ; preds = %while.cond
  %steps8 = load i64, ptr %steps, align 8, !dbg !324, !tbaa !27
  %gt = icmp sgt i64 %steps8, 100000, !dbg !324
  %gt.i64 = zext i1 %gt to i64, !dbg !324
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !324
  br i1 %cond9, label %then10, label %else11, !dbg !324

while.end:                                        ; preds = %then10, %while.cond
  ret i64 0, !dbg !325

then10:                                           ; preds = %while.body
  br label %while.end, !dbg !326

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !326

merge12:                                          ; preds = %else11, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else11 ], !dbg !326
  %steps13 = load i64, ptr %steps, align 8, !dbg !327, !tbaa !27
  %add = add i64 %steps13, 1, !dbg !327
  store i64 %add, ptr %steps, align 8, !dbg !327, !tbaa !27
  %idom14 = load i64, ptr %idom, align 8, !dbg !328, !tbaa !27
  %cur15 = load i64, ptr %cur, align 8, !dbg !328, !tbaa !27
  %tget16 = call i64 @__typed_list_get_8(i64 %idom14, i64 %cur15), !dbg !328
  store i64 %tget16, ptr %cur, align 8, !dbg !328, !tbaa !27
  %cur17 = load i64, ptr %cur, align 8, !dbg !328, !tbaa !27
  %n18 = load i64, ptr %n, align 8, !dbg !328, !tbaa !27
  %ge = icmp sge i64 %cur17, %n18, !dbg !328
  %ge.i64 = zext i1 %ge to i64, !dbg !328
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !328
  br i1 %cond19, label %then20, label %else21, !dbg !328

post.break:                                       ; No predecessors!
  br label %merge12, !dbg !326

then20:                                           ; preds = %merge12
  ret i64 0, !dbg !329

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !329

merge22:                                          ; preds = %else21
  %cur23 = load i64, ptr %cur, align 8, !dbg !329, !tbaa !27
  %a24 = load i64, ptr %a, align 8, !dbg !329, !tbaa !27
  %eq25 = icmp eq i64 %cur23, %a24, !dbg !329
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !329
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !329
  br i1 %cond27, label %then28, label %else29, !dbg !329

then28:                                           ; preds = %merge22
  ret i64 1, !dbg !330

else29:                                           ; preds = %merge22
  br label %merge30, !dbg !330

merge30:                                          ; preds = %else29
  br label %while.cond, !dbg !330
}

define internal i64 @collect_loop_body(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !308 {
entry:
  %header = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %header, align 8, !dbg !269
  %tail = alloca i64, align 8, !dbg !269
  store i64 %1, ptr %tail, align 8, !dbg !269
  %n = alloca i64, align 8, !dbg !269
  store i64 %2, ptr %n, align 8, !dbg !269
  %p_off = alloca i64, align 8, !dbg !269
  store i64 %3, ptr %p_off, align 8, !dbg !269
  %p_cnt = alloca i64, align 8, !dbg !269
  store i64 %4, ptr %p_cnt, align 8, !dbg !269
  %p_ids = alloca i64, align 8, !dbg !269
  store i64 %5, ptr %p_ids, align 8, !dbg !269
  %out = alloca i64, align 8, !dbg !269
  store i64 %6, ptr %out, align 8, !dbg !269
  %in_loop = alloca i64, align 8, !dbg !331
  %call = call i64 @List.new(), !dbg !331
  store i64 %call, ptr %in_loop, align 8, !dbg !331, !tbaa !27
    #dbg_declare(ptr %in_loop, !310, !DIExpression(), !332)
  %n1 = load i64, ptr %n, align 8, !dbg !333, !tbaa !27
  %i = alloca i64, align 8, !dbg !333
  store i64 0, ptr %i, align 8, !dbg !333
  br label %for.cond, !dbg !333

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !333
  %cmp = icmp slt i64 %i2, %n1, !dbg !333
  br i1 %cmp, label %for.body, label %for.end, !dbg !333

for.body:                                         ; preds = %for.cond
  %in_loop3 = load i64, ptr %in_loop, align 8, !dbg !333, !tbaa !27
  %call4 = call i64 @List.push(i64 %in_loop3, i64 0), !dbg !333
  br label %for.inc, !dbg !333

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !333
  %i.next = add i64 %i.cur, 1, !dbg !333
  store i64 %i.next, ptr %i, align 8, !dbg !333
  br label %for.cond, !dbg !333

for.end:                                          ; preds = %for.cond
  %in_loop5 = load i64, ptr %in_loop, align 8, !dbg !334, !tbaa !27
  %header6 = load i64, ptr %header, align 8, !dbg !334, !tbaa !27
  %n7 = load i64, ptr %n, align 8, !dbg !334, !tbaa !27
  %call8 = call i64 @set_u64(i64 %in_loop5, i64 %header6, i64 1, i64 %n7), !dbg !334
  store i64 %call8, ptr %in_loop, align 8, !dbg !334, !tbaa !27
  %out9 = load i64, ptr %out, align 8, !dbg !334, !tbaa !27
  %header10 = load i64, ptr %header, align 8, !dbg !334, !tbaa !27
  %7 = call i64 @__typed_list_push_8(i64 %out9, i64 %header10), !dbg !334
  %count = alloca i64, align 8, !dbg !335
  store i64 1, ptr %count, align 8, !dbg !335, !tbaa !27
    #dbg_declare(ptr %count, !311, !DIExpression(), !336)
  %header11 = load i64, ptr %header, align 8, !dbg !335, !tbaa !27
  %tail12 = load i64, ptr %tail, align 8, !dbg !335, !tbaa !27
  %eq = icmp eq i64 %header11, %tail12, !dbg !335
  %eq.i64 = zext i1 %eq to i64, !dbg !335
  %cond = trunc i64 %eq.i64 to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %for.end
  %count13 = load i64, ptr %count, align 8, !dbg !337, !tbaa !27
  ret i64 %count13, !dbg !337

else:                                             ; preds = %for.end
  br label %merge, !dbg !337

merge:                                            ; preds = %else
  %in_loop14 = load i64, ptr %in_loop, align 8, !dbg !338, !tbaa !27
  %tail15 = load i64, ptr %tail, align 8, !dbg !338, !tbaa !27
  %n16 = load i64, ptr %n, align 8, !dbg !338, !tbaa !27
  %call17 = call i64 @set_u64(i64 %in_loop14, i64 %tail15, i64 1, i64 %n16), !dbg !338
  store i64 %call17, ptr %in_loop, align 8, !dbg !338, !tbaa !27
  %out18 = load i64, ptr %out, align 8, !dbg !338, !tbaa !27
  %tail19 = load i64, ptr %tail, align 8, !dbg !338, !tbaa !27
  %8 = call i64 @__typed_list_push_8(i64 %out18, i64 %tail19), !dbg !338
  %count20 = load i64, ptr %count, align 8, !dbg !339, !tbaa !27
  %add = add i64 %count20, 1, !dbg !339
  store i64 %add, ptr %count, align 8, !dbg !339, !tbaa !27
  %worklist = alloca i64, align 8, !dbg !340
  %call21 = call i64 @List.new(), !dbg !340
  store i64 %call21, ptr %worklist, align 8, !dbg !340, !tbaa !27
    #dbg_declare(ptr %worklist, !312, !DIExpression(), !341)
  %worklist22 = load i64, ptr %worklist, align 8, !dbg !340, !tbaa !27
  %tail23 = load i64, ptr %tail, align 8, !dbg !340, !tbaa !27
  %call24 = call i64 @List.push(i64 %worklist22, i64 %tail23), !dbg !340
  %front = alloca i64, align 8, !dbg !342
  store i64 0, ptr %front, align 8, !dbg !342, !tbaa !27
    #dbg_declare(ptr %front, !313, !DIExpression(), !343)
  %steps = alloca i64, align 8, !dbg !344
  store i64 0, ptr %steps, align 8, !dbg !344, !tbaa !27
    #dbg_declare(ptr %steps, !314, !DIExpression(), !345)
  br label %while.cond, !dbg !346

while.cond:                                       ; preds = %for.end46, %merge
  %front25 = load i64, ptr %front, align 8, !dbg !346, !tbaa !27
  %worklist26 = load i64, ptr %worklist, align 8, !dbg !346, !tbaa !27
  %call27 = call i64 @List.len(i64 %worklist26), !dbg !346
  %lt = icmp slt i64 %front25, %call27, !dbg !346
  %lt.i64 = zext i1 %lt to i64, !dbg !346
  %cond28 = trunc i64 %lt.i64 to i1, !dbg !346
  br i1 %cond28, label %while.body, label %while.end, !dbg !346

while.body:                                       ; preds = %while.cond
  %steps29 = load i64, ptr %steps, align 8, !dbg !346, !tbaa !27
  %gt = icmp sgt i64 %steps29, 100000, !dbg !346
  %gt.i64 = zext i1 %gt to i64, !dbg !346
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !346
  br i1 %cond30, label %then31, label %else32, !dbg !346

while.end:                                        ; preds = %then31, %while.cond
  %count80 = load i64, ptr %count, align 8, !dbg !307, !tbaa !27
  ret i64 %count80, !dbg !307

then31:                                           ; preds = %while.body
  br label %while.end, !dbg !347

else32:                                           ; preds = %while.body
  br label %merge33, !dbg !347

merge33:                                          ; preds = %else32, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else32 ], !dbg !347
  %steps34 = load i64, ptr %steps, align 8, !dbg !348, !tbaa !27
  %add35 = add i64 %steps34, 1, !dbg !348
  store i64 %add35, ptr %steps, align 8, !dbg !348, !tbaa !27
  %worklist36 = load i64, ptr %worklist, align 8, !dbg !349, !tbaa !27
  %front37 = load i64, ptr %front, align 8, !dbg !349, !tbaa !27
  %idx = call i64 @List.__index(i64 %worklist36, i64 %front37), !dbg !349
  %bid = alloca i64, align 8, !dbg !349
  store i64 %idx, ptr %bid, align 8, !dbg !349
    #dbg_declare(ptr %bid, !315, !DIExpression(), !350)
  %front38 = load i64, ptr %front, align 8, !dbg !351, !tbaa !27
  %add39 = add i64 %front38, 1, !dbg !351
  store i64 %add39, ptr %front, align 8, !dbg !351, !tbaa !27
  %p_off40 = load i64, ptr %p_off, align 8, !dbg !352, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %p_off40, i64 %idx), !dbg !352
  %po = alloca i64, align 8, !dbg !352
  store i64 %tget, ptr %po, align 8, !dbg !352
    #dbg_declare(ptr %po, !316, !DIExpression(), !353)
  %p_cnt41 = load i64, ptr %p_cnt, align 8, !dbg !354, !tbaa !27
  %tget42 = call i64 @__typed_list_get_8(i64 %p_cnt41, i64 %idx), !dbg !354
  %pc = alloca i64, align 8, !dbg !354
  store i64 %tget42, ptr %pc, align 8, !dbg !354
    #dbg_declare(ptr %pc, !317, !DIExpression(), !355)
  %j = alloca i64, align 8, !dbg !356
  store i64 0, ptr %j, align 8, !dbg !356
  br label %for.cond43, !dbg !356

post.break:                                       ; No predecessors!
  br label %merge33, !dbg !347

for.cond43:                                       ; preds = %for.inc45, %merge33
  %i47 = load i64, ptr %j, align 8, !dbg !356
  %cmp48 = icmp slt i64 %i47, %tget42, !dbg !356
  br i1 %cmp48, label %for.body44, label %for.end46, !dbg !356

for.body44:                                       ; preds = %for.cond43
  %p_ids49 = load i64, ptr %p_ids, align 8, !dbg !357, !tbaa !27
  %j50 = load i64, ptr %j, align 8, !dbg !357, !tbaa !27
  %add51 = add i64 %tget, %j50, !dbg !357
  %tget52 = call i64 @__typed_list_get_8(i64 %p_ids49, i64 %add51), !dbg !357
  %pred = alloca i64, align 8, !dbg !357
  store i64 %tget52, ptr %pred, align 8, !dbg !357
    #dbg_declare(ptr %pred, !318, !DIExpression(), !358)
  %n53 = load i64, ptr %n, align 8, !dbg !357, !tbaa !27
  %lt54 = icmp slt i64 %tget52, %n53, !dbg !357
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !357
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !357
  br i1 %cond56, label %then57, label %else58, !dbg !357

for.inc45:                                        ; preds = %merge59
  %i.cur78 = load i64, ptr %j, align 8, !dbg !359
  %i.next79 = add i64 %i.cur78, 1, !dbg !359
  store i64 %i.next79, ptr %j, align 8, !dbg !359
  br label %for.cond43, !dbg !359

for.end46:                                        ; preds = %for.cond43
  br label %while.cond, !dbg !359

then57:                                           ; preds = %for.body44
  %in_loop60 = load i64, ptr %in_loop, align 8, !dbg !357, !tbaa !27
  %idx61 = call i64 @List.__index(i64 %in_loop60, i64 %tget52), !dbg !357
  %eq62 = icmp eq i64 %idx61, 0, !dbg !357
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !357
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !357
  br i1 %cond64, label %then65, label %else66, !dbg !357

else58:                                           ; preds = %for.body44
  br label %merge59, !dbg !359

merge59:                                          ; preds = %else58, %merge67
  %ifval77 = phi i64 [ %ifval76, %merge67 ], [ 0, %else58 ], !dbg !359
  br label %for.inc45, !dbg !359

then65:                                           ; preds = %then57
  %in_loop68 = load i64, ptr %in_loop, align 8, !dbg !360, !tbaa !27
  %n69 = load i64, ptr %n, align 8, !dbg !360, !tbaa !27
  %call70 = call i64 @set_u64(i64 %in_loop68, i64 %tget52, i64 1, i64 %n69), !dbg !360
  store i64 %call70, ptr %in_loop, align 8, !dbg !360, !tbaa !27
  %out71 = load i64, ptr %out, align 8, !dbg !360, !tbaa !27
  %9 = call i64 @__typed_list_push_8(i64 %out71, i64 %tget52), !dbg !360
  %count72 = load i64, ptr %count, align 8, !dbg !359, !tbaa !27
  %add73 = add i64 %count72, 1, !dbg !359
  store i64 %add73, ptr %count, align 8, !dbg !359, !tbaa !27
  %worklist74 = load i64, ptr %worklist, align 8, !dbg !359, !tbaa !27
  %call75 = call i64 @List.push(i64 %worklist74, i64 %tget52), !dbg !359
  br label %merge67, !dbg !359

else66:                                           ; preds = %then57
  br label %merge67, !dbg !359

merge67:                                          ; preds = %else66, %then65
  %ifval76 = phi i64 [ %call75, %then65 ], [ 0, %else66 ], !dbg !359
  br label %merge59, !dbg !359
}

define i64 @get_preds(i64 %0, i64 %1) !dbg !361 {
entry:
  %cfg = alloca i64, align 8, !dbg !325
  store i64 %0, ptr %cfg, align 8, !dbg !325
  %block_id = alloca i64, align 8, !dbg !325
  store i64 %1, ptr %block_id, align 8, !dbg !325
  %result = alloca i64, align 8, !dbg !366
  %call = call i64 @List.new(), !dbg !366
  store i64 %call, ptr %result, align 8, !dbg !366, !tbaa !27
    #dbg_declare(ptr %result, !363, !DIExpression(), !367)
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !366, !tbaa !27
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !366, !tbaa !27
  %s.ptr = inttoptr i64 %cfg2 to ptr, !dbg !366
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !366
  %num_blocks = load i64, ptr %field, align 8, !dbg !366
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !366
  %ge.i64 = zext i1 %ge to i64, !dbg !366
  %cond = trunc i64 %ge.i64 to i1, !dbg !366
  br i1 %cond, label %then, label %else, !dbg !366

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !368, !tbaa !27
  ret i64 %result3, !dbg !368

else:                                             ; preds = %entry
  br label %merge, !dbg !368

merge:                                            ; preds = %else
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !369, !tbaa !27
  %s.ptr5 = inttoptr i64 %cfg4 to ptr, !dbg !369
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !369
  %pred_offsets = load i64, ptr %field6, align 8, !dbg !369
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !369, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %pred_offsets, i64 %block_id7), !dbg !369
  %off = alloca i64, align 8, !dbg !369
  store i64 %tget, ptr %off, align 8, !dbg !369
    #dbg_declare(ptr %off, !364, !DIExpression(), !370)
  %cfg8 = load i64, ptr %cfg, align 8, !dbg !371, !tbaa !27
  %s.ptr9 = inttoptr i64 %cfg8 to ptr, !dbg !371
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !371
  %pred_counts = load i64, ptr %field10, align 8, !dbg !371
  %block_id11 = load i64, ptr %block_id, align 8, !dbg !371, !tbaa !27
  %tget12 = call i64 @__typed_list_get_8(i64 %pred_counts, i64 %block_id11), !dbg !371
  %cnt = alloca i64, align 8, !dbg !371
  store i64 %tget12, ptr %cnt, align 8, !dbg !371
    #dbg_declare(ptr %cnt, !365, !DIExpression(), !372)
  %i = alloca i64, align 8, !dbg !373
  store i64 0, ptr %i, align 8, !dbg !373
  br label %for.cond, !dbg !373

for.cond:                                         ; preds = %for.inc, %merge
  %i13 = load i64, ptr %i, align 8, !dbg !373
  %cmp = icmp slt i64 %i13, %tget12, !dbg !373
  br i1 %cmp, label %for.body, label %for.end, !dbg !373

for.body:                                         ; preds = %for.cond
  %result14 = load i64, ptr %result, align 8, !dbg !373, !tbaa !27
  %cfg15 = load i64, ptr %cfg, align 8, !dbg !373, !tbaa !27
  %s.ptr16 = inttoptr i64 %cfg15 to ptr, !dbg !373
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 6, !dbg !373
  %pred_ids = load i64, ptr %field17, align 8, !dbg !373
  %i18 = load i64, ptr %i, align 8, !dbg !373, !tbaa !27
  %add = add i64 %tget, %i18, !dbg !373
  %tget19 = call i64 @__typed_list_get_8(i64 %pred_ids, i64 %add), !dbg !373
  %call20 = call i64 @List.push(i64 %result14, i64 %tget19), !dbg !373
  br label %for.inc, !dbg !373

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !373
  %i.next = add i64 %i.cur, 1, !dbg !373
  store i64 %i.next, ptr %i, align 8, !dbg !373
  br label %for.cond, !dbg !373

for.end:                                          ; preds = %for.cond
  %result21 = load i64, ptr %result, align 8, !dbg !374, !tbaa !27
  ret i64 %result21, !dbg !374
}

define i64 @get_succs(i64 %0, i64 %1) !dbg !375 {
entry:
  %cfg = alloca i64, align 8, !dbg !374
  store i64 %0, ptr %cfg, align 8, !dbg !374
  %block_id = alloca i64, align 8, !dbg !374
  store i64 %1, ptr %block_id, align 8, !dbg !374
  %result = alloca i64, align 8, !dbg !380
  %call = call i64 @List.new(), !dbg !380
  store i64 %call, ptr %result, align 8, !dbg !380, !tbaa !27
    #dbg_declare(ptr %result, !377, !DIExpression(), !381)
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !380, !tbaa !27
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !380, !tbaa !27
  %s.ptr = inttoptr i64 %cfg2 to ptr, !dbg !380
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !380
  %num_blocks = load i64, ptr %field, align 8, !dbg !380
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !380
  %ge.i64 = zext i1 %ge to i64, !dbg !380
  %cond = trunc i64 %ge.i64 to i1, !dbg !380
  br i1 %cond, label %then, label %else, !dbg !380

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !382, !tbaa !27
  ret i64 %result3, !dbg !382

else:                                             ; preds = %entry
  br label %merge, !dbg !382

merge:                                            ; preds = %else
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !383, !tbaa !27
  %s.ptr5 = inttoptr i64 %cfg4 to ptr, !dbg !383
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !383
  %succ_offsets = load i64, ptr %field6, align 8, !dbg !383
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !383, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %succ_offsets, i64 %block_id7), !dbg !383
  %off = alloca i64, align 8, !dbg !383
  store i64 %tget, ptr %off, align 8, !dbg !383
    #dbg_declare(ptr %off, !378, !DIExpression(), !384)
  %cfg8 = load i64, ptr %cfg, align 8, !dbg !385, !tbaa !27
  %s.ptr9 = inttoptr i64 %cfg8 to ptr, !dbg !385
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !385
  %succ_counts = load i64, ptr %field10, align 8, !dbg !385
  %block_id11 = load i64, ptr %block_id, align 8, !dbg !385, !tbaa !27
  %tget12 = call i64 @__typed_list_get_8(i64 %succ_counts, i64 %block_id11), !dbg !385
  %cnt = alloca i64, align 8, !dbg !385
  store i64 %tget12, ptr %cnt, align 8, !dbg !385
    #dbg_declare(ptr %cnt, !379, !DIExpression(), !386)
  %i = alloca i64, align 8, !dbg !387
  store i64 0, ptr %i, align 8, !dbg !387
  br label %for.cond, !dbg !387

for.cond:                                         ; preds = %for.inc, %merge
  %i13 = load i64, ptr %i, align 8, !dbg !387
  %cmp = icmp slt i64 %i13, %tget12, !dbg !387
  br i1 %cmp, label %for.body, label %for.end, !dbg !387

for.body:                                         ; preds = %for.cond
  %result14 = load i64, ptr %result, align 8, !dbg !387, !tbaa !27
  %cfg15 = load i64, ptr %cfg, align 8, !dbg !387, !tbaa !27
  %s.ptr16 = inttoptr i64 %cfg15 to ptr, !dbg !387
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !387
  %succ_ids = load i64, ptr %field17, align 8, !dbg !387
  %i18 = load i64, ptr %i, align 8, !dbg !387, !tbaa !27
  %add = add i64 %tget, %i18, !dbg !387
  %tget19 = call i64 @__typed_list_get_8(i64 %succ_ids, i64 %add), !dbg !387
  %call20 = call i64 @List.push(i64 %result14, i64 %tget19), !dbg !387
  br label %for.inc, !dbg !387

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !387
  %i.next = add i64 %i.cur, 1, !dbg !387
  store i64 %i.next, ptr %i, align 8, !dbg !387
  br label %for.cond, !dbg !387

for.end:                                          ; preds = %for.cond
  %result21 = load i64, ptr %result, align 8, !dbg !388, !tbaa !27
  ret i64 %result21, !dbg !388
}

define i64 @dominates(i64 %0, i64 %1, i64 %2) !dbg !389 {
entry:
  %cfg = alloca i64, align 8, !dbg !388
  store i64 %0, ptr %cfg, align 8, !dbg !388
  %a = alloca i64, align 8, !dbg !388
  store i64 %1, ptr %a, align 8, !dbg !388
  %b = alloca i64, align 8, !dbg !388
  store i64 %2, ptr %b, align 8, !dbg !388
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !390, !tbaa !27
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !390
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !390
  %idom = load i64, ptr %field, align 8, !dbg !390
  %a2 = load i64, ptr %a, align 8, !dbg !390, !tbaa !27
  %b3 = load i64, ptr %b, align 8, !dbg !390, !tbaa !27
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !390, !tbaa !27
  %s.ptr5 = inttoptr i64 %cfg4 to ptr, !dbg !390
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !390
  %num_blocks = load i64, ptr %field6, align 8, !dbg !390
  %call = call i64 @dom_query(i64 %idom, i64 %a2, i64 %b3, i64 %num_blocks), !dbg !390
  ret i64 %call, !dbg !390
}

define i64 @is_loop_header(i64 %0, i64 %1) !dbg !391 {
entry:
  %cfg = alloca i64, align 8, !dbg !390
  store i64 %0, ptr %cfg, align 8, !dbg !390
  %block_id = alloca i64, align 8, !dbg !390
  store i64 %1, ptr %block_id, align 8, !dbg !390
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !392, !tbaa !27
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !392
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !392
  %loop_headers = load i64, ptr %field, align 8, !dbg !392
  %call = call i64 @List.len(i64 %loop_headers), !dbg !392
  %i = alloca i64, align 8, !dbg !392
  store i64 0, ptr %i, align 8, !dbg !392
  br label %for.cond, !dbg !392

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !392
  %cmp = icmp slt i64 %i2, %call, !dbg !392
  br i1 %cmp, label %for.body, label %for.end, !dbg !392

for.body:                                         ; preds = %for.cond
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !392, !tbaa !27
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !392
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 12, !dbg !392
  %loop_headers6 = load i64, ptr %field5, align 8, !dbg !392
  %i7 = load i64, ptr %i, align 8, !dbg !392, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %loop_headers6, i64 %i7), !dbg !392
  %block_id8 = load i64, ptr %block_id, align 8, !dbg !392, !tbaa !27
  %eq = icmp eq i64 %tget, %block_id8, !dbg !392
  %eq.i64 = zext i1 %eq to i64, !dbg !392
  %cond = trunc i64 %eq.i64 to i1, !dbg !392
  br i1 %cond, label %then, label %else, !dbg !392

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !393
  %i.next = add i64 %i.cur, 1, !dbg !393
  store i64 %i.next, ptr %i, align 8, !dbg !393
  br label %for.cond, !dbg !393

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !394

then:                                             ; preds = %for.body
  ret i64 1, !dbg !393

else:                                             ; preds = %for.body
  br label %merge, !dbg !393

merge:                                            ; preds = %else
  br label %for.inc, !dbg !393
}

define i64 @get_loop_blocks(i64 %0, i64 %1) !dbg !395 {
entry:
  %cfg = alloca i64, align 8, !dbg !394
  store i64 %0, ptr %cfg, align 8, !dbg !394
  %header = alloca i64, align 8, !dbg !394
  store i64 %1, ptr %header, align 8, !dbg !394
  %result = alloca i64, align 8, !dbg !400
  %call = call i64 @List.new(), !dbg !400
  store i64 %call, ptr %result, align 8, !dbg !400, !tbaa !27
    #dbg_declare(ptr %result, !397, !DIExpression(), !401)
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !402, !tbaa !27
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !402
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !402
  %loop_headers = load i64, ptr %field, align 8, !dbg !402
  %call2 = call i64 @List.len(i64 %loop_headers), !dbg !402
  %i = alloca i64, align 8, !dbg !402
  store i64 0, ptr %i, align 8, !dbg !402
  br label %for.cond, !dbg !402

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !402
  %cmp = icmp slt i64 %i3, %call2, !dbg !402
  br i1 %cmp, label %for.body, label %for.end, !dbg !402

for.body:                                         ; preds = %for.cond
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !402, !tbaa !27
  %s.ptr5 = inttoptr i64 %cfg4 to ptr, !dbg !402
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 12, !dbg !402
  %loop_headers7 = load i64, ptr %field6, align 8, !dbg !402
  %i8 = load i64, ptr %i, align 8, !dbg !402, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %loop_headers7, i64 %i8), !dbg !402
  %header9 = load i64, ptr %header, align 8, !dbg !402, !tbaa !27
  %eq = icmp eq i64 %tget, %header9, !dbg !402
  %eq.i64 = zext i1 %eq to i64, !dbg !402
  %cond = trunc i64 %eq.i64 to i1, !dbg !402
  br i1 %cond, label %then, label %else, !dbg !402

for.inc:                                          ; preds = %merge
  %i.cur34 = load i64, ptr %i, align 8, !dbg !403
  %i.next35 = add i64 %i.cur34, 1, !dbg !403
  store i64 %i.next35, ptr %i, align 8, !dbg !403
  br label %for.cond, !dbg !403

for.end:                                          ; preds = %for.cond
  %result36 = load i64, ptr %result, align 8, !dbg !404, !tbaa !27
  ret i64 %result36, !dbg !404

then:                                             ; preds = %for.body
  %cfg10 = load i64, ptr %cfg, align 8, !dbg !405, !tbaa !27
  %s.ptr11 = inttoptr i64 %cfg10 to ptr, !dbg !405
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 13, !dbg !405
  %loop_offsets = load i64, ptr %field12, align 8, !dbg !405
  %i13 = load i64, ptr %i, align 8, !dbg !405, !tbaa !27
  %tget14 = call i64 @__typed_list_get_8(i64 %loop_offsets, i64 %i13), !dbg !405
  %off = alloca i64, align 8, !dbg !405
  store i64 %tget14, ptr %off, align 8, !dbg !405
    #dbg_declare(ptr %off, !398, !DIExpression(), !406)
  %cfg15 = load i64, ptr %cfg, align 8, !dbg !407, !tbaa !27
  %s.ptr16 = inttoptr i64 %cfg15 to ptr, !dbg !407
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 14, !dbg !407
  %loop_sizes = load i64, ptr %field17, align 8, !dbg !407
  %i18 = load i64, ptr %i, align 8, !dbg !407, !tbaa !27
  %tget19 = call i64 @__typed_list_get_8(i64 %loop_sizes, i64 %i18), !dbg !407
  %sz = alloca i64, align 8, !dbg !407
  store i64 %tget19, ptr %sz, align 8, !dbg !407
    #dbg_declare(ptr %sz, !399, !DIExpression(), !408)
  %j = alloca i64, align 8, !dbg !409
  store i64 0, ptr %j, align 8, !dbg !409
  br label %for.cond20, !dbg !409

else:                                             ; preds = %for.body
  br label %merge, !dbg !403

merge:                                            ; preds = %else
  br label %for.inc, !dbg !403

for.cond20:                                       ; preds = %for.inc22, %then
  %i24 = load i64, ptr %j, align 8, !dbg !409
  %cmp25 = icmp slt i64 %i24, %tget19, !dbg !409
  br i1 %cmp25, label %for.body21, label %for.end23, !dbg !409

for.body21:                                       ; preds = %for.cond20
  %result26 = load i64, ptr %result, align 8, !dbg !409, !tbaa !27
  %cfg27 = load i64, ptr %cfg, align 8, !dbg !409, !tbaa !27
  %s.ptr28 = inttoptr i64 %cfg27 to ptr, !dbg !409
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 15, !dbg !409
  %loop_body_ids = load i64, ptr %field29, align 8, !dbg !409
  %j30 = load i64, ptr %j, align 8, !dbg !409, !tbaa !27
  %add = add i64 %tget14, %j30, !dbg !409
  %tget31 = call i64 @__typed_list_get_8(i64 %loop_body_ids, i64 %add), !dbg !409
  %call32 = call i64 @List.push(i64 %result26, i64 %tget31), !dbg !409
  br label %for.inc22, !dbg !409

for.inc22:                                        ; preds = %for.body21
  %i.cur = load i64, ptr %j, align 8, !dbg !409
  %i.next = add i64 %i.cur, 1, !dbg !409
  store i64 %i.next, ptr %j, align 8, !dbg !409
  br label %for.cond20, !dbg !409

for.end23:                                        ; preds = %for.cond20
  %result33 = load i64, ptr %result, align 8, !dbg !403, !tbaa !27
  ret i64 %result33, !dbg !403
}

define i64 @is_reachable(i64 %0, i64 %1) !dbg !280 {
entry:
  %cfg = alloca i64, align 8, !dbg !404
  store i64 %0, ptr %cfg, align 8, !dbg !404
  %block_id = alloca i64, align 8, !dbg !404
  store i64 %1, ptr %block_id, align 8, !dbg !404
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !404, !tbaa !27
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !404, !tbaa !27
  %s.ptr = inttoptr i64 %cfg2 to ptr, !dbg !404
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !404
  %num_blocks = load i64, ptr %field, align 8, !dbg !404
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !404
  %ge.i64 = zext i1 %ge to i64, !dbg !404
  %cond = trunc i64 %ge.i64 to i1, !dbg !404
  br i1 %cond, label %then, label %else, !dbg !404

then:                                             ; preds = %entry
  ret i64 0, !dbg !410

else:                                             ; preds = %entry
  br label %merge, !dbg !410

merge:                                            ; preds = %else
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !279, !tbaa !27
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !279
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 10, !dbg !279
  %reachable = load i64, ptr %field5, align 8, !dbg !279
  %block_id6 = load i64, ptr %block_id, align 8, !dbg !279, !tbaa !27
  %tget = call i64 @__typed_list_get_8(i64 %reachable, i64 %block_id6), !dbg !279
  ret i64 %tget, !dbg !279
}

define i64 @cfg_analyze_edges(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !411 {
entry:
  %succ_offsets = alloca i64, align 8, !dbg !287
  store i64 %0, ptr %succ_offsets, align 8, !dbg !287
  %succ_counts = alloca i64, align 8, !dbg !287
  store i64 %1, ptr %succ_counts, align 8, !dbg !287
  %succ_ids = alloca i64, align 8, !dbg !287
  store i64 %2, ptr %succ_ids, align 8, !dbg !287
  %n = alloca i64, align 8, !dbg !287
  store i64 %3, ptr %n, align 8, !dbg !287
  %n1 = load i64, ptr %n, align 8, !dbg !425, !tbaa !27
  store i64 %n1, ptr @_cfg_num_blocks, align 8, !dbg !425, !tbaa !27
  store i64 0, ptr @_cfg_loop_count, align 8, !dbg !426, !tbaa !27
  store i64 0, ptr @_cfg_reachable_count, align 8, !dbg !427, !tbaa !27
  %n2 = load i64, ptr %n, align 8, !dbg !427, !tbaa !27
  %eq = icmp eq i64 %n2, 0, !dbg !427
  %eq.i64 = zext i1 %eq to i64, !dbg !427
  %cond = trunc i64 %eq.i64 to i1, !dbg !427
  br i1 %cond, label %then, label %else, !dbg !427

then:                                             ; preds = %entry
  ret i64 0, !dbg !428

else:                                             ; preds = %entry
  br label %merge, !dbg !428

merge:                                            ; preds = %else
  %pred_offsets = alloca i64, align 8, !dbg !429
  %call = call i64 @List.new(), !dbg !429
  store i64 %call, ptr %pred_offsets, align 8, !dbg !429, !tbaa !27
    #dbg_declare(ptr %pred_offsets, !413, !DIExpression(), !430)
  %pred_counts = alloca i64, align 8, !dbg !431
  %call3 = call i64 @List.new(), !dbg !431
  store i64 %call3, ptr %pred_counts, align 8, !dbg !431, !tbaa !27
    #dbg_declare(ptr %pred_counts, !414, !DIExpression(), !432)
  %pred_ids = alloca i64, align 8, !dbg !433
  %call4 = call i64 @List.new(), !dbg !433
  store i64 %call4, ptr %pred_ids, align 8, !dbg !433, !tbaa !27
    #dbg_declare(ptr %pred_ids, !415, !DIExpression(), !434)
  %n5 = load i64, ptr %n, align 8, !dbg !433, !tbaa !27
  %succ_offsets6 = load i64, ptr %succ_offsets, align 8, !dbg !433, !tbaa !27
  %succ_counts7 = load i64, ptr %succ_counts, align 8, !dbg !433, !tbaa !27
  %succ_ids8 = load i64, ptr %succ_ids, align 8, !dbg !433, !tbaa !27
  %pred_offsets9 = load i64, ptr %pred_offsets, align 8, !dbg !433, !tbaa !27
  %ref = load ptr, ptr %pred_offsets, align 8, !dbg !433, !tbaa !47
  %pred_counts10 = load i64, ptr %pred_counts, align 8, !dbg !433, !tbaa !27
  %ref11 = load ptr, ptr %pred_counts, align 8, !dbg !433, !tbaa !47
  %pred_ids12 = load i64, ptr %pred_ids, align 8, !dbg !433, !tbaa !27
  %ref13 = load ptr, ptr %pred_ids, align 8, !dbg !433, !tbaa !47
  %call14 = call i64 @build_preds(i64 %n5, i64 %succ_offsets6, i64 %succ_counts7, i64 %succ_ids8, ptr %ref, ptr %ref11, ptr %ref13), !dbg !433
  %reachable = alloca i64, align 8, !dbg !435
  %n15 = load i64, ptr %n, align 8, !dbg !435, !tbaa !27
  %succ_offsets16 = load i64, ptr %succ_offsets, align 8, !dbg !435, !tbaa !27
  %succ_counts17 = load i64, ptr %succ_counts, align 8, !dbg !435, !tbaa !27
  %succ_ids18 = load i64, ptr %succ_ids, align 8, !dbg !435, !tbaa !27
  %call19 = call i64 @compute_reachable(i64 %n15, i64 %succ_offsets16, i64 %succ_counts17, i64 %succ_ids18), !dbg !435
  store i64 %call19, ptr %reachable, align 8, !dbg !435, !tbaa !27
    #dbg_declare(ptr %reachable, !416, !DIExpression(), !436)
  %reach_count = alloca i64, align 8, !dbg !437
  store i64 0, ptr %reach_count, align 8, !dbg !437, !tbaa !27
    #dbg_declare(ptr %reach_count, !417, !DIExpression(), !438)
  %n20 = load i64, ptr %n, align 8, !dbg !439, !tbaa !27
  %i = alloca i64, align 8, !dbg !439
  store i64 0, ptr %i, align 8, !dbg !439
  br label %for.cond, !dbg !439

for.cond:                                         ; preds = %for.inc, %merge
  %i21 = load i64, ptr %i, align 8, !dbg !439
  %cmp = icmp slt i64 %i21, %n20, !dbg !439
  br i1 %cmp, label %for.body, label %for.end, !dbg !439

for.body:                                         ; preds = %for.cond
  %reachable22 = load i64, ptr %reachable, align 8, !dbg !439, !tbaa !27
  %i23 = load i64, ptr %i, align 8, !dbg !439, !tbaa !27
  %idx = call i64 @List.__index(i64 %reachable22, i64 %i23), !dbg !439
  %cond24 = trunc i64 %idx to i1, !dbg !439
  br i1 %cond24, label %then25, label %else26, !dbg !439

for.inc:                                          ; preds = %merge27
  %i.cur = load i64, ptr %i, align 8, !dbg !440
  %i.next = add i64 %i.cur, 1, !dbg !440
  store i64 %i.next, ptr %i, align 8, !dbg !440
  br label %for.cond, !dbg !440

for.end:                                          ; preds = %for.cond
  %reach_count29 = load i64, ptr %reach_count, align 8, !dbg !441, !tbaa !27
  store i64 %reach_count29, ptr @_cfg_reachable_count, align 8, !dbg !441, !tbaa !27
  %rpo_order = alloca i64, align 8, !dbg !442
  %call30 = call i64 @List.new(), !dbg !442
  store i64 %call30, ptr %rpo_order, align 8, !dbg !442, !tbaa !27
    #dbg_declare(ptr %rpo_order, !418, !DIExpression(), !443)
  %rpo_pos = alloca i64, align 8, !dbg !444
  %call31 = call i64 @List.new(), !dbg !444
  store i64 %call31, ptr %rpo_pos, align 8, !dbg !444, !tbaa !27
    #dbg_declare(ptr %rpo_pos, !419, !DIExpression(), !445)
  %n32 = load i64, ptr %n, align 8, !dbg !444, !tbaa !27
  %succ_offsets33 = load i64, ptr %succ_offsets, align 8, !dbg !444, !tbaa !27
  %succ_counts34 = load i64, ptr %succ_counts, align 8, !dbg !444, !tbaa !27
  %succ_ids35 = load i64, ptr %succ_ids, align 8, !dbg !444, !tbaa !27
  %rpo_order36 = load i64, ptr %rpo_order, align 8, !dbg !444, !tbaa !27
  %ref37 = load ptr, ptr %rpo_order, align 8, !dbg !444, !tbaa !47
  %rpo_pos38 = load i64, ptr %rpo_pos, align 8, !dbg !444, !tbaa !27
  %ref39 = load ptr, ptr %rpo_pos, align 8, !dbg !444, !tbaa !47
  %call40 = call i64 @compute_rpo(i64 %n32, i64 %succ_offsets33, i64 %succ_counts34, i64 %succ_ids35, ptr %ref37, ptr %ref39), !dbg !444
  %idom = alloca i64, align 8, !dbg !446
  %n41 = load i64, ptr %n, align 8, !dbg !446, !tbaa !27
  %pred_offsets42 = load i64, ptr %pred_offsets, align 8, !dbg !446, !tbaa !27
  %ref43 = load ptr, ptr %pred_offsets, align 8, !dbg !446, !tbaa !47
  %pred_counts44 = load i64, ptr %pred_counts, align 8, !dbg !446, !tbaa !27
  %ref45 = load ptr, ptr %pred_counts, align 8, !dbg !446, !tbaa !47
  %pred_ids46 = load i64, ptr %pred_ids, align 8, !dbg !446, !tbaa !27
  %ref47 = load ptr, ptr %pred_ids, align 8, !dbg !446, !tbaa !47
  %rpo_order48 = load i64, ptr %rpo_order, align 8, !dbg !446, !tbaa !27
  %ref49 = load ptr, ptr %rpo_order, align 8, !dbg !446, !tbaa !47
  %rpo_pos50 = load i64, ptr %rpo_pos, align 8, !dbg !446, !tbaa !27
  %ref51 = load ptr, ptr %rpo_pos, align 8, !dbg !446, !tbaa !47
  %call52 = call i64 @compute_dominators(i64 %n41, ptr %ref43, ptr %ref45, ptr %ref47, ptr %ref49, ptr %ref51), !dbg !446
  store i64 %call52, ptr %idom, align 8, !dbg !446, !tbaa !27
    #dbg_declare(ptr %idom, !420, !DIExpression(), !447)
  %loop_headers = alloca i64, align 8, !dbg !448
  %call53 = call i64 @List.new(), !dbg !448
  store i64 %call53, ptr %loop_headers, align 8, !dbg !448, !tbaa !27
    #dbg_declare(ptr %loop_headers, !421, !DIExpression(), !449)
  %loop_offsets = alloca i64, align 8, !dbg !450
  %call54 = call i64 @List.new(), !dbg !450
  store i64 %call54, ptr %loop_offsets, align 8, !dbg !450, !tbaa !27
    #dbg_declare(ptr %loop_offsets, !422, !DIExpression(), !451)
  %loop_sizes = alloca i64, align 8, !dbg !452
  %call55 = call i64 @List.new(), !dbg !452
  store i64 %call55, ptr %loop_sizes, align 8, !dbg !452, !tbaa !27
    #dbg_declare(ptr %loop_sizes, !423, !DIExpression(), !453)
  %loop_body_ids = alloca i64, align 8, !dbg !454
  %call56 = call i64 @List.new(), !dbg !454
  store i64 %call56, ptr %loop_body_ids, align 8, !dbg !454, !tbaa !27
    #dbg_declare(ptr %loop_body_ids, !424, !DIExpression(), !455)
  %n57 = load i64, ptr %n, align 8, !dbg !454, !tbaa !27
  %succ_offsets58 = load i64, ptr %succ_offsets, align 8, !dbg !454, !tbaa !27
  %succ_counts59 = load i64, ptr %succ_counts, align 8, !dbg !454, !tbaa !27
  %succ_ids60 = load i64, ptr %succ_ids, align 8, !dbg !454, !tbaa !27
  %idom61 = load i64, ptr %idom, align 8, !dbg !454, !tbaa !27
  %ref62 = load ptr, ptr %idom, align 8, !dbg !454, !tbaa !47
  %pred_offsets63 = load i64, ptr %pred_offsets, align 8, !dbg !454, !tbaa !27
  %ref64 = load ptr, ptr %pred_offsets, align 8, !dbg !454, !tbaa !47
  %pred_counts65 = load i64, ptr %pred_counts, align 8, !dbg !454, !tbaa !27
  %ref66 = load ptr, ptr %pred_counts, align 8, !dbg !454, !tbaa !47
  %pred_ids67 = load i64, ptr %pred_ids, align 8, !dbg !454, !tbaa !27
  %ref68 = load ptr, ptr %pred_ids, align 8, !dbg !454, !tbaa !47
  %loop_headers69 = load i64, ptr %loop_headers, align 8, !dbg !454, !tbaa !27
  %ref70 = load ptr, ptr %loop_headers, align 8, !dbg !454, !tbaa !47
  %loop_offsets71 = load i64, ptr %loop_offsets, align 8, !dbg !454, !tbaa !27
  %ref72 = load ptr, ptr %loop_offsets, align 8, !dbg !454, !tbaa !47
  %loop_sizes73 = load i64, ptr %loop_sizes, align 8, !dbg !454, !tbaa !27
  %ref74 = load ptr, ptr %loop_sizes, align 8, !dbg !454, !tbaa !47
  %loop_body_ids75 = load i64, ptr %loop_body_ids, align 8, !dbg !454, !tbaa !27
  %ref76 = load ptr, ptr %loop_body_ids, align 8, !dbg !454, !tbaa !47
  %call77 = call i64 @detect_loops(i64 %n57, i64 %succ_offsets58, i64 %succ_counts59, i64 %succ_ids60, ptr %ref62, ptr %ref64, ptr %ref66, ptr %ref68, ptr %ref70, ptr %ref72, ptr %ref74, ptr %ref76), !dbg !454
  %loop_headers78 = load i64, ptr %loop_headers, align 8, !dbg !456, !tbaa !27
  %call79 = call i64 @List.len(i64 %loop_headers78), !dbg !456
  store i64 %call79, ptr @_cfg_loop_count, align 8, !dbg !456, !tbaa !27
  ret i64 %call79, !dbg !456

then25:                                           ; preds = %for.body
  %reach_count28 = load i64, ptr %reach_count, align 8, !dbg !440, !tbaa !27
  %add = add i64 %reach_count28, 1, !dbg !440
  store i64 %add, ptr %reach_count, align 8, !dbg !440, !tbaa !27
  br label %merge27, !dbg !440

else26:                                           ; preds = %for.body
  br label %merge27, !dbg !440

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %add, %then25 ], [ 0, %else26 ], !dbg !440
  br label %for.inc, !dbg !440
}

define i64 @cfg_result_blocks() !dbg !457 {
entry:
  %_cfg_num_blocks = load i64, ptr @_cfg_num_blocks, align 8, !dbg !458, !tbaa !27
  ret i64 %_cfg_num_blocks, !dbg !458
}

define i64 @cfg_result_loops() !dbg !459 {
entry:
  %_cfg_loop_count = load i64, ptr @_cfg_loop_count, align 8, !dbg !460, !tbaa !27
  ret i64 %_cfg_loop_count, !dbg !460
}

define i64 @cfg_result_reachable() !dbg !461 {
entry:
  %_cfg_reachable_count = load i64, ptr @_cfg_reachable_count, align 8, !dbg !462, !tbaa !27
  ret i64 %_cfg_reachable_count, !dbg !462
}

define i64 @cfg_analyze_full(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !463 {
entry:
  %succ_offsets = alloca i64, align 8, !dbg !462
  store i64 %0, ptr %succ_offsets, align 8, !dbg !462
  %succ_counts = alloca i64, align 8, !dbg !462
  store i64 %1, ptr %succ_counts, align 8, !dbg !462
  %succ_ids = alloca i64, align 8, !dbg !462
  store i64 %2, ptr %succ_ids, align 8, !dbg !462
  %n = alloca i64, align 8, !dbg !462
  store i64 %3, ptr %n, align 8, !dbg !462
  %reachable_out = alloca i64, align 8, !dbg !462
  store i64 %4, ptr %reachable_out, align 8, !dbg !462
  %rpo_order_out = alloca i64, align 8, !dbg !462
  store i64 %5, ptr %rpo_order_out, align 8, !dbg !462
  %n1 = load i64, ptr %n, align 8, !dbg !477, !tbaa !27
  store i64 %n1, ptr @_cfg_num_blocks, align 8, !dbg !477, !tbaa !27
  store i64 0, ptr @_cfg_loop_count, align 8, !dbg !478, !tbaa !27
  store i64 0, ptr @_cfg_reachable_count, align 8, !dbg !479, !tbaa !27
  %n2 = load i64, ptr %n, align 8, !dbg !479, !tbaa !27
  %eq = icmp eq i64 %n2, 0, !dbg !479
  %eq.i64 = zext i1 %eq to i64, !dbg !479
  %cond = trunc i64 %eq.i64 to i1, !dbg !479
  br i1 %cond, label %then, label %else, !dbg !479

then:                                             ; preds = %entry
  ret i64 0, !dbg !480

else:                                             ; preds = %entry
  br label %merge, !dbg !480

merge:                                            ; preds = %else
  %pred_offsets = alloca i64, align 8, !dbg !481
  %call = call i64 @List.new(), !dbg !481
  store i64 %call, ptr %pred_offsets, align 8, !dbg !481, !tbaa !27
    #dbg_declare(ptr %pred_offsets, !465, !DIExpression(), !482)
  %pred_counts = alloca i64, align 8, !dbg !483
  %call3 = call i64 @List.new(), !dbg !483
  store i64 %call3, ptr %pred_counts, align 8, !dbg !483, !tbaa !27
    #dbg_declare(ptr %pred_counts, !466, !DIExpression(), !484)
  %pred_ids = alloca i64, align 8, !dbg !485
  %call4 = call i64 @List.new(), !dbg !485
  store i64 %call4, ptr %pred_ids, align 8, !dbg !485, !tbaa !27
    #dbg_declare(ptr %pred_ids, !467, !DIExpression(), !486)
  %n5 = load i64, ptr %n, align 8, !dbg !485, !tbaa !27
  %succ_offsets6 = load i64, ptr %succ_offsets, align 8, !dbg !485, !tbaa !27
  %succ_counts7 = load i64, ptr %succ_counts, align 8, !dbg !485, !tbaa !27
  %succ_ids8 = load i64, ptr %succ_ids, align 8, !dbg !485, !tbaa !27
  %pred_offsets9 = load i64, ptr %pred_offsets, align 8, !dbg !485, !tbaa !27
  %ref = load ptr, ptr %pred_offsets, align 8, !dbg !485, !tbaa !47
  %pred_counts10 = load i64, ptr %pred_counts, align 8, !dbg !485, !tbaa !27
  %ref11 = load ptr, ptr %pred_counts, align 8, !dbg !485, !tbaa !47
  %pred_ids12 = load i64, ptr %pred_ids, align 8, !dbg !485, !tbaa !27
  %ref13 = load ptr, ptr %pred_ids, align 8, !dbg !485, !tbaa !47
  %call14 = call i64 @build_preds(i64 %n5, i64 %succ_offsets6, i64 %succ_counts7, i64 %succ_ids8, ptr %ref, ptr %ref11, ptr %ref13), !dbg !485
  %reachable = alloca i64, align 8, !dbg !487
  %n15 = load i64, ptr %n, align 8, !dbg !487, !tbaa !27
  %succ_offsets16 = load i64, ptr %succ_offsets, align 8, !dbg !487, !tbaa !27
  %succ_counts17 = load i64, ptr %succ_counts, align 8, !dbg !487, !tbaa !27
  %succ_ids18 = load i64, ptr %succ_ids, align 8, !dbg !487, !tbaa !27
  %call19 = call i64 @compute_reachable(i64 %n15, i64 %succ_offsets16, i64 %succ_counts17, i64 %succ_ids18), !dbg !487
  store i64 %call19, ptr %reachable, align 8, !dbg !487, !tbaa !27
    #dbg_declare(ptr %reachable, !468, !DIExpression(), !488)
  %reach_count = alloca i64, align 8, !dbg !489
  store i64 0, ptr %reach_count, align 8, !dbg !489, !tbaa !27
    #dbg_declare(ptr %reach_count, !469, !DIExpression(), !490)
  %n20 = load i64, ptr %n, align 8, !dbg !491, !tbaa !27
  %i = alloca i64, align 8, !dbg !491
  store i64 0, ptr %i, align 8, !dbg !491
  br label %for.cond, !dbg !491

for.cond:                                         ; preds = %for.inc, %merge
  %i21 = load i64, ptr %i, align 8, !dbg !491
  %cmp = icmp slt i64 %i21, %n20, !dbg !491
  br i1 %cmp, label %for.body, label %for.end, !dbg !491

for.body:                                         ; preds = %for.cond
  %reachable22 = load i64, ptr %reachable, align 8, !dbg !491, !tbaa !27
  %i23 = load i64, ptr %i, align 8, !dbg !491, !tbaa !27
  %idx = call i64 @List.__index(i64 %reachable22, i64 %i23), !dbg !491
  %ne = icmp ne i64 %idx, 0, !dbg !491
  %ne.i64 = zext i1 %ne to i64, !dbg !491
  %cond24 = trunc i64 %ne.i64 to i1, !dbg !491
  br i1 %cond24, label %then25, label %else26, !dbg !491

for.inc:                                          ; preds = %merge27
  %i.cur = load i64, ptr %i, align 8, !dbg !492
  %i.next = add i64 %i.cur, 1, !dbg !492
  store i64 %i.next, ptr %i, align 8, !dbg !492
  br label %for.cond, !dbg !492

for.end:                                          ; preds = %for.cond
  %reach_count33 = load i64, ptr %reach_count, align 8, !dbg !493, !tbaa !27
  store i64 %reach_count33, ptr @_cfg_reachable_count, align 8, !dbg !493, !tbaa !27
  %rpo_order = alloca i64, align 8, !dbg !494
  %call34 = call i64 @List.new(), !dbg !494
  store i64 %call34, ptr %rpo_order, align 8, !dbg !494, !tbaa !27
    #dbg_declare(ptr %rpo_order, !470, !DIExpression(), !495)
  %rpo_pos = alloca i64, align 8, !dbg !496
  %call35 = call i64 @List.new(), !dbg !496
  store i64 %call35, ptr %rpo_pos, align 8, !dbg !496, !tbaa !27
    #dbg_declare(ptr %rpo_pos, !471, !DIExpression(), !497)
  %n36 = load i64, ptr %n, align 8, !dbg !496, !tbaa !27
  %succ_offsets37 = load i64, ptr %succ_offsets, align 8, !dbg !496, !tbaa !27
  %succ_counts38 = load i64, ptr %succ_counts, align 8, !dbg !496, !tbaa !27
  %succ_ids39 = load i64, ptr %succ_ids, align 8, !dbg !496, !tbaa !27
  %rpo_order40 = load i64, ptr %rpo_order, align 8, !dbg !496, !tbaa !27
  %ref41 = load ptr, ptr %rpo_order, align 8, !dbg !496, !tbaa !47
  %rpo_pos42 = load i64, ptr %rpo_pos, align 8, !dbg !496, !tbaa !27
  %ref43 = load ptr, ptr %rpo_pos, align 8, !dbg !496, !tbaa !47
  %call44 = call i64 @compute_rpo(i64 %n36, i64 %succ_offsets37, i64 %succ_counts38, i64 %succ_ids39, ptr %ref41, ptr %ref43), !dbg !496
  %rpo_order45 = load i64, ptr %rpo_order, align 8, !dbg !498, !tbaa !27
  %call46 = call i64 @List.len(i64 %rpo_order45), !dbg !498
  %i47 = alloca i64, align 8, !dbg !498
  store i64 0, ptr %i47, align 8, !dbg !498
  br label %for.cond48, !dbg !498

then25:                                           ; preds = %for.body
  %reach_count28 = load i64, ptr %reach_count, align 8, !dbg !492, !tbaa !27
  %add = add i64 %reach_count28, 1, !dbg !492
  store i64 %add, ptr %reach_count, align 8, !dbg !492, !tbaa !27
  br label %merge27, !dbg !492

else26:                                           ; preds = %for.body
  br label %merge27, !dbg !492

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %add, %then25 ], [ 0, %else26 ], !dbg !492
  %reachable_out29 = load i64, ptr %reachable_out, align 8, !dbg !492, !tbaa !27
  %reachable30 = load i64, ptr %reachable, align 8, !dbg !492, !tbaa !27
  %i31 = load i64, ptr %i, align 8, !dbg !492, !tbaa !27
  %idx32 = call i64 @List.__index(i64 %reachable30, i64 %i31), !dbg !492
  %6 = call i64 @__typed_list_push_8(i64 %reachable_out29, i64 %idx32), !dbg !492
  br label %for.inc, !dbg !492

for.cond48:                                       ; preds = %for.inc50, %for.end
  %i52 = load i64, ptr %i47, align 8, !dbg !498
  %cmp53 = icmp slt i64 %i52, %call46, !dbg !498
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !498

for.body49:                                       ; preds = %for.cond48
  %rpo_order_out54 = load i64, ptr %rpo_order_out, align 8, !dbg !498, !tbaa !27
  %rpo_order55 = load i64, ptr %rpo_order, align 8, !dbg !498, !tbaa !27
  %i56 = load i64, ptr %i47, align 8, !dbg !498, !tbaa !27
  %idx57 = call i64 @List.__index(i64 %rpo_order55, i64 %i56), !dbg !498
  %7 = call i64 @__typed_list_push_8(i64 %rpo_order_out54, i64 %idx57), !dbg !498
  br label %for.inc50, !dbg !498

for.inc50:                                        ; preds = %for.body49
  %i.cur58 = load i64, ptr %i47, align 8, !dbg !498
  %i.next59 = add i64 %i.cur58, 1, !dbg !498
  store i64 %i.next59, ptr %i47, align 8, !dbg !498
  br label %for.cond48, !dbg !498

for.end51:                                        ; preds = %for.cond48
  %idom = alloca i64, align 8, !dbg !499
  %n60 = load i64, ptr %n, align 8, !dbg !499, !tbaa !27
  %pred_offsets61 = load i64, ptr %pred_offsets, align 8, !dbg !499, !tbaa !27
  %ref62 = load ptr, ptr %pred_offsets, align 8, !dbg !499, !tbaa !47
  %pred_counts63 = load i64, ptr %pred_counts, align 8, !dbg !499, !tbaa !27
  %ref64 = load ptr, ptr %pred_counts, align 8, !dbg !499, !tbaa !47
  %pred_ids65 = load i64, ptr %pred_ids, align 8, !dbg !499, !tbaa !27
  %ref66 = load ptr, ptr %pred_ids, align 8, !dbg !499, !tbaa !47
  %rpo_order67 = load i64, ptr %rpo_order, align 8, !dbg !499, !tbaa !27
  %ref68 = load ptr, ptr %rpo_order, align 8, !dbg !499, !tbaa !47
  %rpo_pos69 = load i64, ptr %rpo_pos, align 8, !dbg !499, !tbaa !27
  %ref70 = load ptr, ptr %rpo_pos, align 8, !dbg !499, !tbaa !47
  %call71 = call i64 @compute_dominators(i64 %n60, ptr %ref62, ptr %ref64, ptr %ref66, ptr %ref68, ptr %ref70), !dbg !499
  store i64 %call71, ptr %idom, align 8, !dbg !499, !tbaa !27
    #dbg_declare(ptr %idom, !472, !DIExpression(), !500)
  %loop_headers = alloca i64, align 8, !dbg !501
  %call72 = call i64 @List.new(), !dbg !501
  store i64 %call72, ptr %loop_headers, align 8, !dbg !501, !tbaa !27
    #dbg_declare(ptr %loop_headers, !473, !DIExpression(), !502)
  %loop_offsets = alloca i64, align 8, !dbg !503
  %call73 = call i64 @List.new(), !dbg !503
  store i64 %call73, ptr %loop_offsets, align 8, !dbg !503, !tbaa !27
    #dbg_declare(ptr %loop_offsets, !474, !DIExpression(), !504)
  %loop_sizes = alloca i64, align 8, !dbg !505
  %call74 = call i64 @List.new(), !dbg !505
  store i64 %call74, ptr %loop_sizes, align 8, !dbg !505, !tbaa !27
    #dbg_declare(ptr %loop_sizes, !475, !DIExpression(), !506)
  %loop_body_ids = alloca i64, align 8, !dbg !507
  %call75 = call i64 @List.new(), !dbg !507
  store i64 %call75, ptr %loop_body_ids, align 8, !dbg !507, !tbaa !27
    #dbg_declare(ptr %loop_body_ids, !476, !DIExpression(), !508)
  %n76 = load i64, ptr %n, align 8, !dbg !507, !tbaa !27
  %succ_offsets77 = load i64, ptr %succ_offsets, align 8, !dbg !507, !tbaa !27
  %succ_counts78 = load i64, ptr %succ_counts, align 8, !dbg !507, !tbaa !27
  %succ_ids79 = load i64, ptr %succ_ids, align 8, !dbg !507, !tbaa !27
  %idom80 = load i64, ptr %idom, align 8, !dbg !507, !tbaa !27
  %ref81 = load ptr, ptr %idom, align 8, !dbg !507, !tbaa !47
  %pred_offsets82 = load i64, ptr %pred_offsets, align 8, !dbg !507, !tbaa !27
  %ref83 = load ptr, ptr %pred_offsets, align 8, !dbg !507, !tbaa !47
  %pred_counts84 = load i64, ptr %pred_counts, align 8, !dbg !507, !tbaa !27
  %ref85 = load ptr, ptr %pred_counts, align 8, !dbg !507, !tbaa !47
  %pred_ids86 = load i64, ptr %pred_ids, align 8, !dbg !507, !tbaa !27
  %ref87 = load ptr, ptr %pred_ids, align 8, !dbg !507, !tbaa !47
  %loop_headers88 = load i64, ptr %loop_headers, align 8, !dbg !507, !tbaa !27
  %ref89 = load ptr, ptr %loop_headers, align 8, !dbg !507, !tbaa !47
  %loop_offsets90 = load i64, ptr %loop_offsets, align 8, !dbg !507, !tbaa !27
  %ref91 = load ptr, ptr %loop_offsets, align 8, !dbg !507, !tbaa !47
  %loop_sizes92 = load i64, ptr %loop_sizes, align 8, !dbg !507, !tbaa !27
  %ref93 = load ptr, ptr %loop_sizes, align 8, !dbg !507, !tbaa !47
  %loop_body_ids94 = load i64, ptr %loop_body_ids, align 8, !dbg !507, !tbaa !27
  %ref95 = load ptr, ptr %loop_body_ids, align 8, !dbg !507, !tbaa !47
  %call96 = call i64 @detect_loops(i64 %n76, i64 %succ_offsets77, i64 %succ_counts78, i64 %succ_ids79, ptr %ref81, ptr %ref83, ptr %ref85, ptr %ref87, ptr %ref89, ptr %ref91, ptr %ref93, ptr %ref95), !dbg !507
  %loop_headers97 = load i64, ptr %loop_headers, align 8, !dbg !509, !tbaa !27
  %call98 = call i64 @List.len(i64 %loop_headers97), !dbg !509
  store i64 %call98, ptr @_cfg_loop_count, align 8, !dbg !509, !tbaa !27
  ret i64 %call98, !dbg !509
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
!27 = !{!28, !28, i64 0}
!28 = !{!"vela_i64", !29, i64 0}
!29 = !{!"omnipotent_char", !30, i64 0}
!30 = !{!"Vela TBAA"}
!31 = !DILocation(line: 49, scope: !2)
!32 = !DILocation(line: 51, column: 9, scope: !2)
!33 = !DILocation(line: 54, column: 5, scope: !2)
!34 = !DILocation(line: 54, scope: !2)
!35 = !DILocation(line: 55, column: 5, scope: !2)
!36 = !DILocation(line: 55, scope: !2)
!37 = !DILocation(line: 56, column: 5, scope: !2)
!38 = !DILocation(line: 56, scope: !2)
!39 = !DILocation(line: 57, column: 5, scope: !2)
!40 = !DILocation(line: 58, column: 9, scope: !2)
!41 = !DILocation(line: 58, scope: !2)
!42 = !DILocation(line: 59, column: 9, scope: !2)
!43 = !DILocation(line: 59, scope: !2)
!44 = !DILocation(line: 62, column: 9, scope: !2)
!45 = !DILocation(line: 62, scope: !2)
!46 = !DILocation(line: 63, column: 9, scope: !2)
!47 = !{!48, !48, i64 0}
!48 = !{!"vela_ptr", !29, i64 0}
!49 = !DILocation(line: 63, scope: !2)
!50 = !DILocation(line: 67, column: 5, scope: !2)
!51 = !DILocation(line: 67, scope: !2)
!52 = !DILocation(line: 68, column: 5, scope: !2)
!53 = !DILocation(line: 68, scope: !2)
!54 = !DILocation(line: 69, column: 5, scope: !2)
!55 = !DILocation(line: 69, scope: !2)
!56 = !DILocation(line: 73, column: 5, scope: !2)
!57 = !DILocation(line: 73, scope: !2)
!58 = !DILocation(line: 75, column: 5, scope: !2)
!59 = !DILocation(line: 75, scope: !2)
!60 = !DILocation(line: 76, column: 5, scope: !2)
!61 = !DILocation(line: 76, scope: !2)
!62 = !DILocation(line: 80, column: 5, scope: !2)
!63 = !DILocation(line: 80, scope: !2)
!64 = !DILocation(line: 83, column: 5, scope: !2)
!65 = !DILocation(line: 83, scope: !2)
!66 = !DILocation(line: 84, column: 5, scope: !2)
!67 = !DILocation(line: 84, scope: !2)
!68 = !DILocation(line: 85, column: 5, scope: !2)
!69 = !DILocation(line: 85, scope: !2)
!70 = !DILocation(line: 86, column: 5, scope: !2)
!71 = !DILocation(line: 86, scope: !2)
!72 = !DILocation(line: 92, column: 5, scope: !2)
!73 = distinct !DISubprogram(name: "empty_cfg", linkageName: "empty_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 113, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "extract_succs", linkageName: "extract_succs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "count", scope: !75, file: !1, line: 149, type: !7)
!78 = !DILocalVariable(name: "tgt", scope: !75, file: !1, line: 154, type: !7)
!79 = !DILocation(line: 164, column: 13, scope: !75)
!80 = !DILocation(line: 141, column: 13, scope: !75)
!81 = !DILocation(line: 146, column: 13, scope: !75)
!82 = !DILocation(line: 149, column: 13, scope: !75)
!83 = !DILocation(line: 149, scope: !75)
!84 = !DILocation(line: 151, column: 19, scope: !75)
!85 = !DILocation(line: 152, column: 13, scope: !75)
!86 = !DILocation(line: 158, column: 13, scope: !75)
!87 = !DILocation(line: 154, column: 17, scope: !75)
!88 = !DILocation(line: 154, scope: !75)
!89 = !DILocation(line: 156, column: 23, scope: !75)
!90 = !DILocation(line: 161, column: 13, scope: !75)
!91 = distinct !DISubprogram(name: "build_preds", linkageName: "build_preds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96}
!93 = !DILocalVariable(name: "offset", scope: !91, file: !1, line: 177, type: !7)
!94 = !DILocalVariable(name: "count", scope: !91, file: !1, line: 179, type: !7)
!95 = !DILocalVariable(name: "so", scope: !91, file: !1, line: 182, type: !7)
!96 = !DILocalVariable(name: "sc", scope: !91, file: !1, line: 183, type: !7)
!97 = !DILocation(line: 176, column: 5, scope: !91)
!98 = !DILocation(line: 177, column: 9, scope: !91)
!99 = !DILocation(line: 177, scope: !91)
!100 = !DILocation(line: 179, column: 9, scope: !91)
!101 = !DILocation(line: 179, scope: !91)
!102 = !DILocation(line: 181, column: 9, scope: !91)
!103 = !DILocation(line: 188, column: 21, scope: !91)
!104 = !DILocation(line: 182, column: 13, scope: !91)
!105 = !DILocation(line: 182, scope: !91)
!106 = !DILocation(line: 183, column: 13, scope: !91)
!107 = !DILocation(line: 183, scope: !91)
!108 = !DILocation(line: 184, column: 13, scope: !91)
!109 = !DILocation(line: 187, column: 27, scope: !91)
!110 = distinct !DISubprogram(name: "compute_reachable", linkageName: "compute_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113, !114, !115, !116, !117, !118, !119}
!112 = !DILocalVariable(name: "reached", scope: !110, file: !1, line: 202, type: !7)
!113 = !DILocalVariable(name: "queue", scope: !110, file: !1, line: 211, type: !7)
!114 = !DILocalVariable(name: "front", scope: !110, file: !1, line: 213, type: !7)
!115 = !DILocalVariable(name: "steps", scope: !110, file: !1, line: 214, type: !7)
!116 = !DILocalVariable(name: "bid", scope: !110, file: !1, line: 220, type: !7)
!117 = !DILocalVariable(name: "so", scope: !110, file: !1, line: 222, type: !7)
!118 = !DILocalVariable(name: "sc", scope: !110, file: !1, line: 223, type: !7)
!119 = !DILocalVariable(name: "succ", scope: !110, file: !1, line: 225, type: !7)
!120 = !DILocation(line: 202, column: 5, scope: !110)
!121 = !DILocation(line: 202, scope: !110)
!122 = !DILocation(line: 203, column: 5, scope: !110)
!123 = !DILocation(line: 207, column: 9, scope: !110)
!124 = !DILocation(line: 209, column: 13, scope: !110)
!125 = !DILocation(line: 211, column: 5, scope: !110)
!126 = !DILocation(line: 211, scope: !110)
!127 = !DILocation(line: 213, column: 5, scope: !110)
!128 = !DILocation(line: 213, scope: !110)
!129 = !DILocation(line: 214, column: 5, scope: !110)
!130 = !DILocation(line: 214, scope: !110)
!131 = !DILocation(line: 215, column: 5, scope: !110)
!132 = !DILocation(line: 234, column: 5, scope: !110)
!133 = !DILocation(line: 217, column: 13, scope: !110)
!134 = !DILocation(line: 219, column: 15, scope: !110)
!135 = !DILocation(line: 220, column: 9, scope: !110)
!136 = !DILocation(line: 220, scope: !110)
!137 = !DILocation(line: 221, column: 15, scope: !110)
!138 = !DILocation(line: 222, column: 9, scope: !110)
!139 = !DILocation(line: 222, scope: !110)
!140 = !DILocation(line: 223, column: 9, scope: !110)
!141 = !DILocation(line: 223, scope: !110)
!142 = !DILocation(line: 224, column: 9, scope: !110)
!143 = !DILocation(line: 225, column: 13, scope: !110)
!144 = !DILocation(line: 225, scope: !110)
!145 = !DILocation(line: 228, column: 29, scope: !110)
!146 = distinct !DISubprogram(name: "compute_rpo", linkageName: "compute_rpo", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160}
!148 = !DILocalVariable(name: "visited", scope: !146, file: !1, line: 247, type: !7)
!149 = !DILocalVariable(name: "post_order", scope: !146, file: !1, line: 248, type: !7)
!150 = !DILocalVariable(name: "stack_bid", scope: !146, file: !1, line: 255, type: !7)
!151 = !DILocalVariable(name: "stack_idx", scope: !146, file: !1, line: 256, type: !7)
!152 = !DILocalVariable(name: "steps", scope: !146, file: !1, line: 263, type: !7)
!153 = !DILocalVariable(name: "top", scope: !146, file: !1, line: 269, type: !7)
!154 = !DILocalVariable(name: "bid", scope: !146, file: !1, line: 270, type: !7)
!155 = !DILocalVariable(name: "idx", scope: !146, file: !1, line: 271, type: !7)
!156 = !DILocalVariable(name: "so", scope: !146, file: !1, line: 272, type: !7)
!157 = !DILocalVariable(name: "sc", scope: !146, file: !1, line: 273, type: !7)
!158 = !DILocalVariable(name: "child", scope: !146, file: !1, line: 282, type: !7)
!159 = !DILocalVariable(name: "po_len", scope: !146, file: !1, line: 293, type: !7)
!160 = !DILocalVariable(name: "bid", scope: !146, file: !1, line: 295, type: !7)
!161 = !DILocation(line: 247, column: 5, scope: !146)
!162 = !DILocation(line: 247, scope: !146)
!163 = !DILocation(line: 248, column: 5, scope: !146)
!164 = !DILocation(line: 248, scope: !146)
!165 = !DILocation(line: 249, column: 5, scope: !146)
!166 = !DILocation(line: 255, column: 5, scope: !146)
!167 = !DILocation(line: 255, scope: !146)
!168 = !DILocation(line: 256, column: 5, scope: !146)
!169 = !DILocation(line: 256, scope: !146)
!170 = !DILocation(line: 258, column: 9, scope: !146)
!171 = !DILocation(line: 260, column: 13, scope: !146)
!172 = !DILocation(line: 263, column: 5, scope: !146)
!173 = !DILocation(line: 263, scope: !146)
!174 = !DILocation(line: 264, column: 5, scope: !146)
!175 = !DILocation(line: 293, column: 5, scope: !146)
!176 = !DILocation(line: 293, scope: !146)
!177 = !DILocation(line: 294, column: 5, scope: !146)
!178 = !DILocation(line: 266, column: 13, scope: !146)
!179 = !DILocation(line: 268, column: 15, scope: !146)
!180 = !DILocation(line: 269, column: 9, scope: !146)
!181 = !DILocation(line: 269, scope: !146)
!182 = !DILocation(line: 270, column: 9, scope: !146)
!183 = !DILocation(line: 270, scope: !146)
!184 = !DILocation(line: 271, column: 9, scope: !146)
!185 = !DILocation(line: 271, scope: !146)
!186 = !DILocation(line: 272, column: 9, scope: !146)
!187 = !DILocation(line: 272, scope: !146)
!188 = !DILocation(line: 273, column: 9, scope: !146)
!189 = !DILocation(line: 273, scope: !146)
!190 = !DILocation(line: 277, column: 23, scope: !146)
!191 = !DILocation(line: 278, column: 23, scope: !146)
!192 = !DILocation(line: 281, column: 23, scope: !146)
!193 = !DILocation(line: 282, column: 13, scope: !146)
!194 = !DILocation(line: 282, scope: !146)
!195 = !DILocation(line: 285, column: 29, scope: !146)
!196 = !DILocation(line: 295, column: 9, scope: !146)
!197 = !DILocation(line: 295, scope: !146)
!198 = !DILocation(line: 297, column: 17, scope: !146)
!199 = distinct !DISubprogram(name: "compute_dominators", linkageName: "compute_dominators", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202, !203, !204, !205, !206, !207, !208, !209, !210}
!201 = !DILocalVariable(name: "sentinel", scope: !199, file: !1, line: 308, type: !7)
!202 = !DILocalVariable(name: "idom", scope: !199, file: !1, line: 309, type: !7)
!203 = !DILocalVariable(name: "changed", scope: !199, file: !1, line: 318, type: !7)
!204 = !DILocalVariable(name: "outer_steps", scope: !199, file: !1, line: 319, type: !7)
!205 = !DILocalVariable(name: "bid", scope: !199, file: !1, line: 328, type: !7)
!206 = !DILocalVariable(name: "new_idom", scope: !199, file: !1, line: 333, type: !7)
!207 = !DILocalVariable(name: "po", scope: !199, file: !1, line: 334, type: !7)
!208 = !DILocalVariable(name: "pc", scope: !199, file: !1, line: 335, type: !7)
!209 = !DILocalVariable(name: "pred", scope: !199, file: !1, line: 337, type: !7)
!210 = !DILocalVariable(name: "pred", scope: !199, file: !1, line: 348, type: !7)
!211 = !DILocation(line: 308, column: 5, scope: !199)
!212 = !DILocation(line: 308, scope: !199)
!213 = !DILocation(line: 309, column: 5, scope: !199)
!214 = !DILocation(line: 309, scope: !199)
!215 = !DILocation(line: 310, column: 5, scope: !199)
!216 = !DILocation(line: 314, column: 9, scope: !199)
!217 = !DILocation(line: 317, column: 10, scope: !199)
!218 = !DILocation(line: 318, column: 5, scope: !199)
!219 = !DILocation(line: 318, scope: !199)
!220 = !DILocation(line: 319, column: 5, scope: !199)
!221 = !DILocation(line: 319, scope: !199)
!222 = !DILocation(line: 320, column: 5, scope: !199)
!223 = !DILocation(line: 362, column: 5, scope: !199)
!224 = !DILocation(line: 322, column: 13, scope: !199)
!225 = !DILocation(line: 324, column: 21, scope: !199)
!226 = !DILocation(line: 325, column: 17, scope: !199)
!227 = !DILocation(line: 327, column: 9, scope: !199)
!228 = !DILocation(line: 328, column: 13, scope: !199)
!229 = !DILocation(line: 328, scope: !199)
!230 = !DILocation(line: 358, column: 25, scope: !199)
!231 = !DILocation(line: 330, column: 17, scope: !199)
!232 = !DILocation(line: 333, column: 13, scope: !199)
!233 = !DILocation(line: 333, scope: !199)
!234 = !DILocation(line: 334, column: 13, scope: !199)
!235 = !DILocation(line: 334, scope: !199)
!236 = !DILocation(line: 335, column: 13, scope: !199)
!237 = !DILocation(line: 335, scope: !199)
!238 = !DILocation(line: 336, column: 13, scope: !199)
!239 = !DILocation(line: 337, column: 17, scope: !199)
!240 = !DILocation(line: 337, scope: !199)
!241 = !DILocation(line: 340, column: 21, scope: !199)
!242 = !DILocation(line: 339, column: 30, scope: !199)
!243 = !DILocation(line: 344, column: 17, scope: !199)
!244 = !DILocation(line: 347, column: 13, scope: !199)
!245 = !DILocation(line: 348, column: 17, scope: !199)
!246 = !DILocation(line: 348, scope: !199)
!247 = !DILocation(line: 353, column: 30, scope: !199)
!248 = !DILocation(line: 350, column: 21, scope: !199)
!249 = !DILocation(line: 357, column: 22, scope: !199)
!250 = distinct !DISubprogram(name: "detect_loops", linkageName: "detect_loops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256}
!252 = !DILocalVariable(name: "so", scope: !250, file: !1, line: 402, type: !7)
!253 = !DILocalVariable(name: "sc", scope: !250, file: !1, line: 403, type: !7)
!254 = !DILocalVariable(name: "target", scope: !250, file: !1, line: 405, type: !7)
!255 = !DILocalVariable(name: "body_offset", scope: !250, file: !1, line: 410, type: !7)
!256 = !DILocalVariable(name: "body_size", scope: !250, file: !1, line: 412, type: !7)
!257 = !DILocation(line: 387, column: 5, scope: !258)
!258 = distinct !DISubprogram(name: "intersect", linkageName: "intersect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !259)
!259 = !{!260, !261, !262}
!260 = !DILocalVariable(name: "fa", scope: !258, file: !1, line: 366, type: !7)
!261 = !DILocalVariable(name: "fb", scope: !258, file: !1, line: 367, type: !7)
!262 = !DILocalVariable(name: "steps", scope: !258, file: !1, line: 368, type: !7)
!263 = !DILocation(line: 401, column: 5, scope: !250)
!264 = !DILocation(line: 402, column: 9, scope: !250)
!265 = !DILocation(line: 402, scope: !250)
!266 = !DILocation(line: 403, column: 9, scope: !250)
!267 = !DILocation(line: 403, scope: !250)
!268 = !DILocation(line: 404, column: 9, scope: !250)
!269 = !DILocation(line: 412, column: 21, scope: !250)
!270 = !DILocation(line: 405, column: 13, scope: !250)
!271 = !DILocation(line: 405, scope: !250)
!272 = !DILocation(line: 410, column: 21, scope: !250)
!273 = !DILocation(line: 410, scope: !250)
!274 = !DILocation(line: 412, scope: !250)
!275 = distinct !DISubprogram(name: "pop_u64", linkageName: "pop_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !276)
!276 = !{!277, !278}
!277 = !DILocalVariable(name: "result", scope: !275, file: !1, line: 564, type: !7)
!278 = !DILocalVariable(name: "len", scope: !275, file: !1, line: 565, type: !7)
!279 = !DILocation(line: 556, column: 5, scope: !280)
!280 = distinct !DISubprogram(name: "is_reachable", linkageName: "is_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!281 = !DILocation(line: 564, column: 5, scope: !275)
!282 = !DILocation(line: 564, scope: !275)
!283 = !DILocation(line: 565, column: 5, scope: !275)
!284 = !DILocation(line: 565, scope: !275)
!285 = !DILocation(line: 567, column: 9, scope: !275)
!286 = !DILocation(line: 569, column: 5, scope: !275)
!287 = !DILocation(line: 572, column: 5, scope: !275)
!288 = !DILocation(line: 366, column: 5, scope: !258)
!289 = !DILocation(line: 366, scope: !258)
!290 = !DILocation(line: 367, column: 5, scope: !258)
!291 = !DILocation(line: 367, scope: !258)
!292 = !DILocation(line: 368, column: 5, scope: !258)
!293 = !DILocation(line: 368, scope: !258)
!294 = !DILocation(line: 369, column: 5, scope: !258)
!295 = !DILocation(line: 371, column: 13, scope: !258)
!296 = !DILocation(line: 373, column: 15, scope: !258)
!297 = !DILocation(line: 374, column: 9, scope: !258)
!298 = !DILocation(line: 375, column: 16, scope: !258)
!299 = !DILocation(line: 380, column: 9, scope: !258)
!300 = !DILocation(line: 377, column: 17, scope: !258)
!301 = !DILocation(line: 381, column: 16, scope: !258)
!302 = !DILocation(line: 383, column: 17, scope: !258)
!303 = distinct !DISubprogram(name: "dom_query", linkageName: "dom_query", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !304)
!304 = !{!305, !306}
!305 = !DILocalVariable(name: "cur", scope: !303, file: !1, line: 476, type: !7)
!306 = !DILocalVariable(name: "steps", scope: !303, file: !1, line: 477, type: !7)
!307 = !DILocation(line: 468, column: 5, scope: !308)
!308 = distinct !DISubprogram(name: "collect_loop_body", linkageName: "collect_loop_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310, !311, !312, !313, !314, !315, !316, !317, !318}
!310 = !DILocalVariable(name: "in_loop", scope: !308, file: !1, line: 429, type: !7)
!311 = !DILocalVariable(name: "count", scope: !308, file: !1, line: 435, type: !7)
!312 = !DILocalVariable(name: "worklist", scope: !308, file: !1, line: 443, type: !7)
!313 = !DILocalVariable(name: "front", scope: !308, file: !1, line: 445, type: !7)
!314 = !DILocalVariable(name: "steps", scope: !308, file: !1, line: 446, type: !7)
!315 = !DILocalVariable(name: "bid", scope: !308, file: !1, line: 452, type: !7)
!316 = !DILocalVariable(name: "po", scope: !308, file: !1, line: 454, type: !7)
!317 = !DILocalVariable(name: "pc", scope: !308, file: !1, line: 455, type: !7)
!318 = !DILocalVariable(name: "pred", scope: !308, file: !1, line: 457, type: !7)
!319 = !DILocation(line: 474, column: 9, scope: !303)
!320 = !DILocation(line: 476, column: 5, scope: !303)
!321 = !DILocation(line: 476, scope: !303)
!322 = !DILocation(line: 477, column: 5, scope: !303)
!323 = !DILocation(line: 477, scope: !303)
!324 = !DILocation(line: 478, column: 5, scope: !303)
!325 = !DILocation(line: 491, column: 5, scope: !303)
!326 = !DILocation(line: 480, column: 13, scope: !303)
!327 = !DILocation(line: 482, column: 15, scope: !303)
!328 = !DILocation(line: 483, column: 13, scope: !303)
!329 = !DILocation(line: 485, column: 13, scope: !303)
!330 = !DILocation(line: 488, column: 13, scope: !303)
!331 = !DILocation(line: 429, column: 5, scope: !308)
!332 = !DILocation(line: 429, scope: !308)
!333 = !DILocation(line: 430, column: 5, scope: !308)
!334 = !DILocation(line: 433, column: 13, scope: !308)
!335 = !DILocation(line: 435, column: 5, scope: !308)
!336 = !DILocation(line: 435, scope: !308)
!337 = !DILocation(line: 437, column: 9, scope: !308)
!338 = !DILocation(line: 439, column: 13, scope: !308)
!339 = !DILocation(line: 441, column: 11, scope: !308)
!340 = !DILocation(line: 443, column: 5, scope: !308)
!341 = !DILocation(line: 443, scope: !308)
!342 = !DILocation(line: 445, column: 5, scope: !308)
!343 = !DILocation(line: 445, scope: !308)
!344 = !DILocation(line: 446, column: 5, scope: !308)
!345 = !DILocation(line: 446, scope: !308)
!346 = !DILocation(line: 447, column: 5, scope: !308)
!347 = !DILocation(line: 449, column: 13, scope: !308)
!348 = !DILocation(line: 451, column: 15, scope: !308)
!349 = !DILocation(line: 452, column: 9, scope: !308)
!350 = !DILocation(line: 452, scope: !308)
!351 = !DILocation(line: 453, column: 15, scope: !308)
!352 = !DILocation(line: 454, column: 9, scope: !308)
!353 = !DILocation(line: 454, scope: !308)
!354 = !DILocation(line: 455, column: 9, scope: !308)
!355 = !DILocation(line: 455, scope: !308)
!356 = !DILocation(line: 456, column: 9, scope: !308)
!357 = !DILocation(line: 457, column: 13, scope: !308)
!358 = !DILocation(line: 457, scope: !308)
!359 = !DILocation(line: 462, column: 27, scope: !308)
!360 = !DILocation(line: 460, column: 29, scope: !308)
!361 = distinct !DISubprogram(name: "get_preds", linkageName: "get_preds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !362)
!362 = !{!363, !364, !365}
!363 = !DILocalVariable(name: "result", scope: !361, file: !1, line: 499, type: !7)
!364 = !DILocalVariable(name: "off", scope: !361, file: !1, line: 503, type: !7)
!365 = !DILocalVariable(name: "cnt", scope: !361, file: !1, line: 504, type: !7)
!366 = !DILocation(line: 499, column: 5, scope: !361)
!367 = !DILocation(line: 499, scope: !361)
!368 = !DILocation(line: 501, column: 9, scope: !361)
!369 = !DILocation(line: 503, column: 5, scope: !361)
!370 = !DILocation(line: 503, scope: !361)
!371 = !DILocation(line: 504, column: 5, scope: !361)
!372 = !DILocation(line: 504, scope: !361)
!373 = !DILocation(line: 505, column: 5, scope: !361)
!374 = !DILocation(line: 508, column: 5, scope: !361)
!375 = distinct !DISubprogram(name: "get_succs", linkageName: "get_succs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !376)
!376 = !{!377, !378, !379}
!377 = !DILocalVariable(name: "result", scope: !375, file: !1, line: 512, type: !7)
!378 = !DILocalVariable(name: "off", scope: !375, file: !1, line: 516, type: !7)
!379 = !DILocalVariable(name: "cnt", scope: !375, file: !1, line: 517, type: !7)
!380 = !DILocation(line: 512, column: 5, scope: !375)
!381 = !DILocation(line: 512, scope: !375)
!382 = !DILocation(line: 514, column: 9, scope: !375)
!383 = !DILocation(line: 516, column: 5, scope: !375)
!384 = !DILocation(line: 516, scope: !375)
!385 = !DILocation(line: 517, column: 5, scope: !375)
!386 = !DILocation(line: 517, scope: !375)
!387 = !DILocation(line: 518, column: 5, scope: !375)
!388 = !DILocation(line: 521, column: 5, scope: !375)
!389 = distinct !DISubprogram(name: "dominates", linkageName: "dominates", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!390 = !DILocation(line: 525, column: 5, scope: !389)
!391 = distinct !DISubprogram(name: "is_loop_header", linkageName: "is_loop_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!392 = !DILocation(line: 529, column: 5, scope: !391)
!393 = !DILocation(line: 531, column: 13, scope: !391)
!394 = !DILocation(line: 534, column: 5, scope: !391)
!395 = distinct !DISubprogram(name: "get_loop_blocks", linkageName: "get_loop_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !396)
!396 = !{!397, !398, !399}
!397 = !DILocalVariable(name: "result", scope: !395, file: !1, line: 538, type: !7)
!398 = !DILocalVariable(name: "off", scope: !395, file: !1, line: 541, type: !7)
!399 = !DILocalVariable(name: "sz", scope: !395, file: !1, line: 542, type: !7)
!400 = !DILocation(line: 538, column: 5, scope: !395)
!401 = !DILocation(line: 538, scope: !395)
!402 = !DILocation(line: 539, column: 5, scope: !395)
!403 = !DILocation(line: 546, column: 13, scope: !395)
!404 = !DILocation(line: 549, column: 5, scope: !395)
!405 = !DILocation(line: 541, column: 13, scope: !395)
!406 = !DILocation(line: 541, scope: !395)
!407 = !DILocation(line: 542, column: 13, scope: !395)
!408 = !DILocation(line: 542, scope: !395)
!409 = !DILocation(line: 543, column: 13, scope: !395)
!410 = !DILocation(line: 554, column: 9, scope: !280)
!411 = distinct !DISubprogram(name: "cfg_analyze_edges", linkageName: "cfg_analyze_edges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !412)
!412 = !{!413, !414, !415, !416, !417, !418, !419, !420, !421, !422, !423, !424}
!413 = !DILocalVariable(name: "pred_offsets", scope: !411, file: !1, line: 594, type: !7)
!414 = !DILocalVariable(name: "pred_counts", scope: !411, file: !1, line: 595, type: !7)
!415 = !DILocalVariable(name: "pred_ids", scope: !411, file: !1, line: 596, type: !7)
!416 = !DILocalVariable(name: "reachable", scope: !411, file: !1, line: 601, type: !7)
!417 = !DILocalVariable(name: "reach_count", scope: !411, file: !1, line: 602, type: !7)
!418 = !DILocalVariable(name: "rpo_order", scope: !411, file: !1, line: 611, type: !7)
!419 = !DILocalVariable(name: "rpo_pos", scope: !411, file: !1, line: 612, type: !7)
!420 = !DILocalVariable(name: "idom", scope: !411, file: !1, line: 615, type: !7)
!421 = !DILocalVariable(name: "loop_headers", scope: !411, file: !1, line: 617, type: !7)
!422 = !DILocalVariable(name: "loop_offsets", scope: !411, file: !1, line: 618, type: !7)
!423 = !DILocalVariable(name: "loop_sizes", scope: !411, file: !1, line: 619, type: !7)
!424 = !DILocalVariable(name: "loop_body_ids", scope: !411, file: !1, line: 620, type: !7)
!425 = !DILocation(line: 586, column: 21, scope: !411)
!426 = !DILocation(line: 587, column: 21, scope: !411)
!427 = !DILocation(line: 588, column: 26, scope: !411)
!428 = !DILocation(line: 590, column: 9, scope: !411)
!429 = !DILocation(line: 594, column: 5, scope: !411)
!430 = !DILocation(line: 594, scope: !411)
!431 = !DILocation(line: 595, column: 5, scope: !411)
!432 = !DILocation(line: 595, scope: !411)
!433 = !DILocation(line: 596, column: 5, scope: !411)
!434 = !DILocation(line: 596, scope: !411)
!435 = !DILocation(line: 601, column: 5, scope: !411)
!436 = !DILocation(line: 601, scope: !411)
!437 = !DILocation(line: 602, column: 5, scope: !411)
!438 = !DILocation(line: 602, scope: !411)
!439 = !DILocation(line: 603, column: 5, scope: !411)
!440 = !DILocation(line: 605, column: 25, scope: !411)
!441 = !DILocation(line: 608, column: 26, scope: !411)
!442 = !DILocation(line: 611, column: 5, scope: !411)
!443 = !DILocation(line: 611, scope: !411)
!444 = !DILocation(line: 612, column: 5, scope: !411)
!445 = !DILocation(line: 612, scope: !411)
!446 = !DILocation(line: 615, column: 5, scope: !411)
!447 = !DILocation(line: 615, scope: !411)
!448 = !DILocation(line: 617, column: 5, scope: !411)
!449 = !DILocation(line: 617, scope: !411)
!450 = !DILocation(line: 618, column: 5, scope: !411)
!451 = !DILocation(line: 618, scope: !411)
!452 = !DILocation(line: 619, column: 5, scope: !411)
!453 = !DILocation(line: 619, scope: !411)
!454 = !DILocation(line: 620, column: 5, scope: !411)
!455 = !DILocation(line: 620, scope: !411)
!456 = !DILocation(line: 625, column: 21, scope: !411)
!457 = distinct !DISubprogram(name: "cfg_result_blocks", linkageName: "cfg_result_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!458 = !DILocation(line: 628, column: 34, scope: !457)
!459 = distinct !DISubprogram(name: "cfg_result_loops", linkageName: "cfg_result_loops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!460 = !DILocation(line: 629, column: 33, scope: !459)
!461 = distinct !DISubprogram(name: "cfg_result_reachable", linkageName: "cfg_result_reachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!462 = !DILocation(line: 630, column: 37, scope: !461)
!463 = distinct !DISubprogram(name: "cfg_analyze_full", linkageName: "cfg_analyze_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !464)
!464 = !{!465, !466, !467, !468, !469, !470, !471, !472, !473, !474, !475, !476}
!465 = !DILocalVariable(name: "pred_offsets", scope: !463, file: !1, line: 645, type: !7)
!466 = !DILocalVariable(name: "pred_counts", scope: !463, file: !1, line: 646, type: !7)
!467 = !DILocalVariable(name: "pred_ids", scope: !463, file: !1, line: 647, type: !7)
!468 = !DILocalVariable(name: "reachable", scope: !463, file: !1, line: 651, type: !7)
!469 = !DILocalVariable(name: "reach_count", scope: !463, file: !1, line: 652, type: !7)
!470 = !DILocalVariable(name: "rpo_order", scope: !463, file: !1, line: 661, type: !7)
!471 = !DILocalVariable(name: "rpo_pos", scope: !463, file: !1, line: 662, type: !7)
!472 = !DILocalVariable(name: "idom", scope: !463, file: !1, line: 668, type: !7)
!473 = !DILocalVariable(name: "loop_headers", scope: !463, file: !1, line: 670, type: !7)
!474 = !DILocalVariable(name: "loop_offsets", scope: !463, file: !1, line: 671, type: !7)
!475 = !DILocalVariable(name: "loop_sizes", scope: !463, file: !1, line: 672, type: !7)
!476 = !DILocalVariable(name: "loop_body_ids", scope: !463, file: !1, line: 673, type: !7)
!477 = !DILocation(line: 638, column: 21, scope: !463)
!478 = !DILocation(line: 639, column: 21, scope: !463)
!479 = !DILocation(line: 640, column: 26, scope: !463)
!480 = !DILocation(line: 642, column: 9, scope: !463)
!481 = !DILocation(line: 645, column: 5, scope: !463)
!482 = !DILocation(line: 645, scope: !463)
!483 = !DILocation(line: 646, column: 5, scope: !463)
!484 = !DILocation(line: 646, scope: !463)
!485 = !DILocation(line: 647, column: 5, scope: !463)
!486 = !DILocation(line: 647, scope: !463)
!487 = !DILocation(line: 651, column: 5, scope: !463)
!488 = !DILocation(line: 651, scope: !463)
!489 = !DILocation(line: 652, column: 5, scope: !463)
!490 = !DILocation(line: 652, scope: !463)
!491 = !DILocation(line: 653, column: 5, scope: !463)
!492 = !DILocation(line: 655, column: 25, scope: !463)
!493 = !DILocation(line: 659, column: 26, scope: !463)
!494 = !DILocation(line: 661, column: 5, scope: !463)
!495 = !DILocation(line: 661, scope: !463)
!496 = !DILocation(line: 662, column: 5, scope: !463)
!497 = !DILocation(line: 662, scope: !463)
!498 = !DILocation(line: 665, column: 5, scope: !463)
!499 = !DILocation(line: 668, column: 5, scope: !463)
!500 = !DILocation(line: 668, scope: !463)
!501 = !DILocation(line: 670, column: 5, scope: !463)
!502 = !DILocation(line: 670, scope: !463)
!503 = !DILocation(line: 671, column: 5, scope: !463)
!504 = !DILocation(line: 671, scope: !463)
!505 = !DILocation(line: 672, column: 5, scope: !463)
!506 = !DILocation(line: 672, scope: !463)
!507 = !DILocation(line: 673, column: 5, scope: !463)
!508 = !DILocation(line: 673, scope: !463)
!509 = !DILocation(line: 678, column: 21, scope: !463)

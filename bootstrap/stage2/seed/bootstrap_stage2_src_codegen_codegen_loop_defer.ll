; ModuleID = 'bootstrap/stage2/src/codegen/codegen_loop_defer.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen_loop_defer.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @list_remove_at_u64(i64, i64)

define i64 @push_loop(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %break_bb = alloca i64, align 8
  store i64 %1, ptr %break_bb, align 8
  %cont_bb = alloca i64, align 8
  store i64 %2, ptr %cont_bb, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46
  %loop_break_bbs = load i64, ptr %field, align 8
  %break_bb2 = load i64, ptr %break_bb, align 8, !tbaa !5
  %call = call i64 @List.push(i64 %loop_break_bbs, i64 %break_bb2)
  %ctx3 = load i64, ptr %ctx, align 8, !tbaa !5
  %s.ptr4 = inttoptr i64 %ctx3 to ptr
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 47
  %loop_cont_bbs = load i64, ptr %field5, align 8
  %cont_bb6 = load i64, ptr %cont_bb, align 8, !tbaa !5
  %call7 = call i64 @List.push(i64 %loop_cont_bbs, i64 %cont_bb6)
  ret i64 %call7
}

declare i64 @List.push(i64, i64)

define i64 @pop_loop(i64 %0) !dbg !9 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !13
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !13
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !13
  %n = alloca i64, align 8, !dbg !13
  store i64 %call, ptr %n, align 8, !dbg !13
    #dbg_declare(ptr %n, !11, !DIExpression(), !14)
  %gt = icmp sgt i64 %call, 0, !dbg !13
  %gt.i64 = zext i1 %gt to i64, !dbg !13
  %cond = trunc i64 %gt.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !5
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 46, !dbg !15
  %loop_break_bbs5 = load i64, ptr %field4, align 8, !dbg !15
  %sub = sub i64 %call, 1, !dbg !15
  %call6 = call i64 @list_remove_at_u64(i64 %loop_break_bbs5, i64 %sub), !dbg !15
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !5
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !15
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 46, !dbg !15
  store i64 %call6, ptr %field9, align 8, !dbg !15
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !5
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !16
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 47, !dbg !16
  %loop_cont_bbs = load i64, ptr %field12, align 8, !dbg !16
  %sub13 = sub i64 %call, 1, !dbg !16
  %call14 = call i64 @list_remove_at_u64(i64 %loop_cont_bbs, i64 %sub13), !dbg !16
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !5
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !16
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 47, !dbg !16
  store i64 %call14, ptr %field17, align 8, !dbg !16
  br label %merge, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !16
  ret i64 %ifval, !dbg !16
}

declare i64 @List.len(i64)

define i64 @loop_break_bb(i64 %0) !dbg !17 {
entry:
  %ctx = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %ctx, align 8, !dbg !16
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !20, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !20
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !20
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !20
  %n = alloca i64, align 8, !dbg !20
  store i64 %call, ptr %n, align 8, !dbg !20
    #dbg_declare(ptr %n, !19, !DIExpression(), !21)
  %eq = icmp eq i64 %call, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 0, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !23, !tbaa !5
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 46, !dbg !23
  %loop_break_bbs5 = load i64, ptr %field4, align 8, !dbg !23
  %sub = sub i64 %call, 1, !dbg !23
  %idx = call i64 @List.__index(i64 %loop_break_bbs5, i64 %sub), !dbg !23
  ret i64 %idx, !dbg !23
}

declare i64 @List.__index(i64, i64)

define i64 @loop_cont_bb(i64 %0) !dbg !24 {
entry:
  %ctx = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %ctx, align 8, !dbg !23
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 47, !dbg !27
  %loop_cont_bbs = load i64, ptr %field, align 8, !dbg !27
  %call = call i64 @List.len(i64 %loop_cont_bbs), !dbg !27
  %n = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %n, align 8, !dbg !27
    #dbg_declare(ptr %n, !26, !DIExpression(), !28)
  %eq = icmp eq i64 %call, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 0, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !5
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 47, !dbg !30
  %loop_cont_bbs5 = load i64, ptr %field4, align 8, !dbg !30
  %sub = sub i64 %call, 1, !dbg !30
  %idx = call i64 @List.__index(i64 %loop_cont_bbs5, i64 %sub), !dbg !30
  ret i64 %idx, !dbg !30
}

define i64 @push_defer(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !31 {
entry:
  %ctx = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %ctx, align 8, !dbg !30
  %fn_val = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %fn_val, align 8, !dbg !30
  %arg_alloca = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %arg_alloca, align 8, !dbg !30
  %arg_count = alloca i64, align 8, !dbg !30
  store i64 %3, ptr %arg_count, align 8, !dbg !30
  %is_errdefer = alloca i64, align 8, !dbg !30
  store i64 %4, ptr %is_errdefer, align 8, !dbg !30
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 56, !dbg !30
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !30
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !30, !tbaa !5
  %call = call i64 @List.push(i64 %defer_fn_values, i64 %fn_val2), !dbg !30
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !5
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 57, !dbg !30
  %defer_arg_allocas = load i64, ptr %field5, align 8, !dbg !30
  %arg_alloca6 = load i64, ptr %arg_alloca, align 8, !dbg !30, !tbaa !5
  %call7 = call i64 @List.push(i64 %defer_arg_allocas, i64 %arg_alloca6), !dbg !30
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !5
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 58, !dbg !30
  %defer_arg_counts = load i64, ptr %field10, align 8, !dbg !30
  %arg_count11 = load i64, ptr %arg_count, align 8, !dbg !30, !tbaa !5
  %call12 = call i64 @List.push(i64 %defer_arg_counts, i64 %arg_count11), !dbg !30
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !5
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !30
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 59, !dbg !30
  %defer_is_errdefer = load i64, ptr %field15, align 8, !dbg !30
  %is_errdefer16 = load i64, ptr %is_errdefer, align 8, !dbg !30, !tbaa !5
  %call17 = call i64 @List.push(i64 %defer_is_errdefer, i64 %is_errdefer16), !dbg !30
  ret i64 %call17, !dbg !30
}

define i64 @clear_defers(i64 %0) !dbg !32 {
entry:
  %ctx = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %ctx, align 8, !dbg !30
  %call = call i64 @List.new(), !dbg !33
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !33, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 56, !dbg !33
  store i64 %call, ptr %field, align 8, !dbg !33
  %call2 = call i64 @List.new(), !dbg !34
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !5
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 57, !dbg !34
  store i64 %call2, ptr %field5, align 8, !dbg !34
  %call6 = call i64 @List.new(), !dbg !35
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !35, !tbaa !5
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !35
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 58, !dbg !35
  store i64 %call6, ptr %field9, align 8, !dbg !35
  %call10 = call i64 @List.new(), !dbg !36
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !36
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 59, !dbg !36
  store i64 %call10, ptr %field13, align 8, !dbg !36
  ret i64 %call10, !dbg !36
}

declare i64 @List.new()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen_loop_defer.vl", directory: ".")
!2 = distinct !DISubprogram(name: "push_loop", linkageName: "push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = distinct !DISubprogram(name: "pop_loop", linkageName: "pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !10)
!10 = !{!11}
!11 = !DILocalVariable(name: "n", scope: !9, file: !1, line: 26, type: !12)
!12 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!13 = !DILocation(line: 26, column: 5, scope: !9)
!14 = !DILocation(line: 26, scope: !9)
!15 = !DILocation(line: 28, column: 28, scope: !9)
!16 = !DILocation(line: 29, column: 27, scope: !9)
!17 = distinct !DISubprogram(name: "loop_break_bb", linkageName: "loop_break_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "n", scope: !17, file: !1, line: 35, type: !12)
!20 = !DILocation(line: 35, column: 5, scope: !17)
!21 = !DILocation(line: 35, scope: !17)
!22 = !DILocation(line: 36, column: 17, scope: !17)
!23 = !DILocation(line: 37, column: 5, scope: !17)
!24 = distinct !DISubprogram(name: "loop_cont_bb", linkageName: "loop_cont_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "n", scope: !24, file: !1, line: 42, type: !12)
!27 = !DILocation(line: 42, column: 5, scope: !24)
!28 = !DILocation(line: 42, scope: !24)
!29 = !DILocation(line: 43, column: 17, scope: !24)
!30 = !DILocation(line: 44, column: 5, scope: !24)
!31 = distinct !DISubprogram(name: "push_defer", linkageName: "push_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = distinct !DISubprogram(name: "clear_defers", linkageName: "clear_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 57, column: 25, scope: !32)
!34 = !DILocation(line: 58, column: 27, scope: !32)
!35 = !DILocation(line: 59, column: 26, scope: !32)
!36 = !DILocation(line: 60, column: 27, scope: !32)

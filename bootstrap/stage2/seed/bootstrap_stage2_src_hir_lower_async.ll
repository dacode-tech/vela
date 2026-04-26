; ModuleID = 'bootstrap/stage2/src/hir/lower_async.vl'
source_filename = "bootstrap/stage2/src/hir/lower_async.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Stmt = type { i8, i64 }
%Expr = type { i8, i64 }

@TYPE_I64 = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Frame\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"new_\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"_frame\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"poll_\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"await\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_pollable\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arg_\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"StateMachine\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.10 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"new_state_machine\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"StateMachine\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"StateMachine\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"PollResult\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"frame\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"waker\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"poll_result_pending\00" }>
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"async fn '\00" }>
@.vstr.21 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' name-mangling conflict: synthesised symbol '\00" }>
@.vstr.22 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' collides with existing declaration\00" }>
@.vstr.23 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"async fn '\00" }>
@.vstr.24 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' name-mangling conflict: synthesised symbol '\00" }>
@.vstr.25 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' collides with existing declaration\00" }>
@.vstr.26 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"async fn '\00" }>
@.vstr.27 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' name-mangling conflict: synthesised symbol '\00" }>
@.vstr.28 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' collides with existing declaration\00" }>

define i64 @AsyncLowerCtx.__field_get_next_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %next_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_id
}

define i64 @AsyncLowerCtx.__field_set_next_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncLowerCtx.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @AsyncLowerCtx.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @AsyncLowerCtx.new(i64 %0) !dbg !2 {
entry:
  %start_id = alloca i64, align 8
  store i64 %0, ptr %start_id, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %start_id1 = load i64, ptr %start_id, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %start_id1, ptr %field, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @AsyncLowerCtx.gen_id(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !10
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !10
  %next_id = load i64, ptr %field, align 8, !dbg !10
  %id = alloca i64, align 8, !dbg !10
  store i64 %next_id, ptr %id, align 8, !dbg !10
    #dbg_declare(ptr %id, !8, !DIExpression(), !11)
  %self2 = load ptr, ptr %self, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !12
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !12
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !12
  %next_id6 = load i64, ptr %field5, align 8, !dbg !12
  %add = add i64 %next_id6, 1, !dbg !12
  %self7 = load ptr, ptr %self, align 8, !dbg !12
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !12
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !12
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !12
  store i64 %add, ptr %field10, align 8, !dbg !12
  ret i64 %next_id, !dbg !13
}

define i64 @AsyncLowerCtx.get_next_id(ptr %0) !dbg !14 {
entry:
  %self = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %self, align 8, !dbg !13
  %self1 = load ptr, ptr %self, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %next_id = load i64, ptr %field, align 8, !dbg !15
  ret i64 %next_id, !dbg !15
}

define i64 @count_awaits_in_block(ptr %0) !dbg !16 {
entry:
  %b = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %b, align 8, !dbg !15
  %total = alloca i64, align 8, !dbg !20
  store i64 0, ptr %total, align 8, !dbg !20
    #dbg_declare(ptr %total, !18, !DIExpression(), !21)
  %b1 = load i64, ptr %b, align 8, !dbg !22
  %call = call i64 @Block.__field_get_stmts(i64 %b1), !dbg !22
  %stmts = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %stmts, align 8, !dbg !22
    #dbg_declare(ptr %stmts, !19, !DIExpression(), !23)
  %len = call i64 @List.len(i64 %call), !dbg !24
  %__iter_i = alloca i64, align 8, !dbg !24
  %s = alloca i64, align 8, !dbg !24
  store i64 0, ptr %__iter_i, align 8, !dbg !24
  br label %iter.cond, !dbg !24

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !24
  %cmp = icmp slt i64 %i, %len, !dbg !24
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !24

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !24
  %elem = call i64 @List.__index(i64 %call, i64 %i.cur), !dbg !24
  store i64 %elem, ptr %s, align 8, !dbg !24
  %total2 = load i64, ptr %total, align 8, !dbg !25
  %s3 = load i64, ptr %s, align 8, !dbg !25
  %a.ptr = inttoptr i64 %s3 to ptr, !dbg !25
  %call4 = call i64 @count_awaits_in_stmt(ptr %a.ptr), !dbg !25
  %add = add i64 %total2, %call4, !dbg !25
  store i64 %add, ptr %total, align 8, !dbg !25
  br label %iter.inc, !dbg !25

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !25
  %i.next = add i64 %i.inc, 1, !dbg !25
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !25
  br label %iter.cond, !dbg !25

iter.end:                                         ; preds = %iter.cond
  %total5 = load i64, ptr %total, align 8, !dbg !26
  ret i64 %total5, !dbg !26
}

declare i64 @Block.__field_get_stmts(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @count_awaits_in_stmt(ptr %0) !dbg !27 {
entry:
  %s = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %s, align 8, !dbg !26
  %s1 = load ptr, ptr %s, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %is.null = icmp eq i64 %v.i64, 0, !dbg !26
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !26

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !26
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !26
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !26
  br label %tag.done, !dbg !26

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !26
  br label %tag.done, !dbg !26

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !26
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !26
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !26
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !26
  %ctag = zext i8 %ctag.i8 to i64, !dbg !26
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; preds = %match.next182, %match.end56, %match.end16
  %match.val203 = load i64, ptr %match.res, align 8, !dbg !45
  ret i64 %match.val203, !dbg !45

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !26
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !26
  %call = call i64 @ExprStmt.__field_get_expr(i64 %payload), !dbg !46
  %e = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %e, align 8, !dbg !46
    #dbg_declare(ptr %e, !29, !DIExpression(), !47)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !48
  %call2 = call i64 @count_awaits_in_expr(ptr %a.ptr), !dbg !48
  ret i64 %call2, !dbg !48

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @Stmt.Return(), !dbg !48
  %ctag.ptr5 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr4, i32 0, i32 0, !dbg !48
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !48
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !48
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !48
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !48

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !48
  %pay.ptr11 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr210, i32 0, i32 1, !dbg !48
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !48
  %call13 = call i64 @ReturnStmt.__field_get_value(i64 %payload12), !dbg !49
  %v_opt = alloca i64, align 8, !dbg !49
  store i64 %call13, ptr %v_opt, align 8, !dbg !49
    #dbg_declare(ptr %v_opt, !30, !DIExpression(), !50)
  %match.res14 = alloca i64, align 8, !dbg !49
  store i64 0, ptr %match.res14, align 8, !dbg !49
  %tag15 = and i64 %call13, 255, !dbg !49
  %tag.val = call i64 @Option.Some(), !dbg !49
  %match.cmp18 = icmp eq i64 %tag15, %tag.val, !dbg !49
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !49

match.next9:                                      ; preds = %match.next
  %ctor.ptr27 = call ptr @Stmt.Assign(), !dbg !51
  %ctag.ptr28 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr27, i32 0, i32 0, !dbg !51
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !51
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !51
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !51
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !51

match.end16:                                      ; preds = %match.next19
  %match.val = load i64, ptr %match.res14, align 8, !dbg !51
  store i64 %match.val, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.arm17:                                      ; preds = %match.arm3
  %payload20 = ashr i64 %call13, 8, !dbg !49
  %a.ptr21 = inttoptr i64 %payload20 to ptr, !dbg !52
  %call22 = call i64 @count_awaits_in_expr(ptr %a.ptr21), !dbg !52
  ret i64 %call22, !dbg !52

match.next19:                                     ; preds = %match.arm3
  %tag.val24 = call i64 @Option.None(), !dbg !52
  %match.cmp25 = icmp eq i64 %tag15, %tag.val24, !dbg !52
  br i1 %match.cmp25, label %match.arm23, label %match.end16, !dbg !52

match.arm23:                                      ; preds = %match.next19
  ret i64 0, !dbg !51

match.arm26:                                      ; preds = %match.next9
  %subj.ptr233 = inttoptr i64 %v.i64 to ptr, !dbg !51
  %pay.ptr34 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr233, i32 0, i32 1, !dbg !51
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !51
  %call36 = call i64 @AssignStmt.__field_get_target(i64 %payload35), !dbg !53
  %tgt = alloca i64, align 8, !dbg !53
  store i64 %call36, ptr %tgt, align 8, !dbg !53
    #dbg_declare(ptr %tgt, !31, !DIExpression(), !54)
  %call37 = call i64 @AssignStmt.__field_get_value(i64 %payload35), !dbg !55
  %val = alloca i64, align 8, !dbg !55
  store i64 %call37, ptr %val, align 8, !dbg !55
    #dbg_declare(ptr %val, !32, !DIExpression(), !56)
  %a.ptr38 = inttoptr i64 %call36 to ptr, !dbg !57
  %call39 = call i64 @count_awaits_in_expr(ptr %a.ptr38), !dbg !57
  %a.ptr40 = inttoptr i64 %call37 to ptr, !dbg !57
  %call41 = call i64 @count_awaits_in_expr(ptr %a.ptr40), !dbg !57
  %add = add i64 %call39, %call41, !dbg !57
  ret i64 %add, !dbg !57

match.next32:                                     ; preds = %match.next9
  %ctor.ptr43 = call ptr @Stmt.VarDecl(), !dbg !57
  %ctag.ptr44 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr43, i32 0, i32 0, !dbg !57
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !57
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !57
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !57
  br i1 %match.cmp47, label %match.arm42, label %match.next48, !dbg !57

match.arm42:                                      ; preds = %match.next32
  %subj.ptr249 = inttoptr i64 %v.i64 to ptr, !dbg !57
  %pay.ptr50 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr249, i32 0, i32 1, !dbg !57
  %payload51 = load i64, ptr %pay.ptr50, align 8, !dbg !57
  %call52 = call i64 @VarDeclStmt.__field_get_value(i64 %payload51), !dbg !58
  %v_opt53 = alloca i64, align 8, !dbg !58
  store i64 %call52, ptr %v_opt53, align 8, !dbg !58
    #dbg_declare(ptr %v_opt53, !33, !DIExpression(), !59)
  %match.res54 = alloca i64, align 8, !dbg !58
  store i64 0, ptr %match.res54, align 8, !dbg !58
  %tag55 = and i64 %call52, 255, !dbg !58
  %tag.val58 = call i64 @Option.Some(), !dbg !58
  %match.cmp59 = icmp eq i64 %tag55, %tag.val58, !dbg !58
  br i1 %match.cmp59, label %match.arm57, label %match.next60, !dbg !58

match.next48:                                     ; preds = %match.next32
  %ctor.ptr69 = call ptr @Stmt.ConstDecl(), !dbg !60
  %ctag.ptr70 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr69, i32 0, i32 0, !dbg !60
  %ctag.i871 = load i8, ptr %ctag.ptr70, align 1, !dbg !60
  %ctag72 = zext i8 %ctag.i871 to i64, !dbg !60
  %match.cmp73 = icmp eq i64 %tag, %ctag72, !dbg !60
  br i1 %match.cmp73, label %match.arm68, label %match.next74, !dbg !60

match.end56:                                      ; preds = %match.next60
  %match.val67 = load i64, ptr %match.res54, align 8, !dbg !60
  store i64 %match.val67, ptr %match.res, align 8, !dbg !60
  br label %match.end, !dbg !60

match.arm57:                                      ; preds = %match.arm42
  %payload61 = ashr i64 %call52, 8, !dbg !58
  %a.ptr62 = inttoptr i64 %payload61 to ptr, !dbg !61
  %call63 = call i64 @count_awaits_in_expr(ptr %a.ptr62), !dbg !61
  ret i64 %call63, !dbg !61

match.next60:                                     ; preds = %match.arm42
  %tag.val65 = call i64 @Option.None(), !dbg !61
  %match.cmp66 = icmp eq i64 %tag55, %tag.val65, !dbg !61
  br i1 %match.cmp66, label %match.arm64, label %match.end56, !dbg !61

match.arm64:                                      ; preds = %match.next60
  ret i64 0, !dbg !60

match.arm68:                                      ; preds = %match.next48
  %subj.ptr275 = inttoptr i64 %v.i64 to ptr, !dbg !60
  %pay.ptr76 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr275, i32 0, i32 1, !dbg !60
  %payload77 = load i64, ptr %pay.ptr76, align 8, !dbg !60
  %call78 = call i64 @ConstDeclStmt.__field_get_value(i64 %payload77), !dbg !62
  %val79 = alloca i64, align 8, !dbg !62
  store i64 %call78, ptr %val79, align 8, !dbg !62
    #dbg_declare(ptr %val79, !34, !DIExpression(), !63)
  %a.ptr80 = inttoptr i64 %call78 to ptr, !dbg !64
  %call81 = call i64 @count_awaits_in_expr(ptr %a.ptr80), !dbg !64
  ret i64 %call81, !dbg !64

match.next74:                                     ; preds = %match.next48
  %ctor.ptr83 = call ptr @Stmt.For(), !dbg !64
  %ctag.ptr84 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr83, i32 0, i32 0, !dbg !64
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !64
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !64
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !64
  br i1 %match.cmp87, label %match.arm82, label %match.next88, !dbg !64

match.arm82:                                      ; preds = %match.next74
  %subj.ptr289 = inttoptr i64 %v.i64 to ptr, !dbg !64
  %pay.ptr90 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr289, i32 0, i32 1, !dbg !64
  %payload91 = load i64, ptr %pay.ptr90, align 8, !dbg !64
  %t = alloca i64, align 8, !dbg !65
  store i64 0, ptr %t, align 8, !dbg !65
    #dbg_declare(ptr %t, !35, !DIExpression(), !66)
  %call92 = call i64 @ForStmt.__field_get_iter(i64 %payload91), !dbg !67
  %it_opt = alloca i64, align 8, !dbg !67
  store i64 %call92, ptr %it_opt, align 8, !dbg !67
    #dbg_declare(ptr %it_opt, !36, !DIExpression(), !68)
  %match.res93 = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res93, align 8, !dbg !67
  %tag94 = and i64 %call92, 255, !dbg !67
  %tag.val97 = call i64 @Option.Some(), !dbg !67
  %match.cmp98 = icmp eq i64 %tag94, %tag.val97, !dbg !67
  br i1 %match.cmp98, label %match.arm96, label %match.next99, !dbg !67

match.next88:                                     ; preds = %match.next74
  %ctor.ptr157 = call ptr @Stmt.Break(), !dbg !69
  %ctag.ptr158 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr157, i32 0, i32 0, !dbg !69
  %ctag.i8159 = load i8, ptr %ctag.ptr158, align 1, !dbg !69
  %ctag160 = zext i8 %ctag.i8159 to i64, !dbg !69
  %match.cmp161 = icmp eq i64 %tag, %ctag160, !dbg !69
  br i1 %match.cmp161, label %match.arm156, label %match.next162, !dbg !69

match.end95:                                      ; preds = %match.arm106, %match.next99, %match.arm96
  %match.val109 = load i64, ptr %match.res93, align 8, !dbg !70
  %call110 = call i64 @ForStmt.__field_get_range(i64 %payload91), !dbg !71
  %r_opt = alloca i64, align 8, !dbg !71
  store i64 %call110, ptr %r_opt, align 8, !dbg !71
    #dbg_declare(ptr %r_opt, !38, !DIExpression(), !72)
  %match.res111 = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res111, align 8, !dbg !71
  %tag112 = and i64 %call110, 255, !dbg !71
  %tag.val115 = call i64 @Option.Some(), !dbg !71
  %match.cmp116 = icmp eq i64 %tag112, %tag.val115, !dbg !71
  br i1 %match.cmp116, label %match.arm114, label %match.next117, !dbg !71

match.arm96:                                      ; preds = %match.arm82
  %payload100 = ashr i64 %call92, 8, !dbg !67
  %call101 = call i64 @ForIter.__field_get_expr(i64 %payload100), !dbg !73
  %ie = alloca i64, align 8, !dbg !73
  store i64 %call101, ptr %ie, align 8, !dbg !73
    #dbg_declare(ptr %ie, !37, !DIExpression(), !74)
  %t102 = load i64, ptr %t, align 8, !dbg !70
  %a.ptr103 = inttoptr i64 %call101 to ptr, !dbg !70
  %call104 = call i64 @count_awaits_in_expr(ptr %a.ptr103), !dbg !70
  %add105 = add i64 %t102, %call104, !dbg !70
  store i64 %add105, ptr %t, align 8, !dbg !70
  store i64 %add105, ptr %match.res93, align 8, !dbg !70
  br label %match.end95, !dbg !70

match.next99:                                     ; preds = %match.arm82
  %tag.val107 = call i64 @Option.None(), !dbg !70
  %match.cmp108 = icmp eq i64 %tag94, %tag.val107, !dbg !70
  br i1 %match.cmp108, label %match.arm106, label %match.end95, !dbg !70

match.arm106:                                     ; preds = %match.next99
  br label %match.end95, !dbg !70

match.end113:                                     ; preds = %match.arm129, %match.next117, %match.arm114
  %match.val132 = load i64, ptr %match.res111, align 8, !dbg !75
  %call133 = call i64 @ForStmt.__field_get_cond(i64 %payload91), !dbg !76
  %c_opt = alloca i64, align 8, !dbg !76
  store i64 %call133, ptr %c_opt, align 8, !dbg !76
    #dbg_declare(ptr %c_opt, !41, !DIExpression(), !77)
  %match.res134 = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res134, align 8, !dbg !76
  %tag135 = and i64 %call133, 255, !dbg !76
  %tag.val138 = call i64 @Option.Some(), !dbg !76
  %match.cmp139 = icmp eq i64 %tag135, %tag.val138, !dbg !76
  br i1 %match.cmp139, label %match.arm137, label %match.next140, !dbg !76

match.arm114:                                     ; preds = %match.end95
  %payload118 = ashr i64 %call110, 8, !dbg !71
  %call119 = call i64 @ForRange.__field_get_start(i64 %payload118), !dbg !78
  %rs_ = alloca i64, align 8, !dbg !78
  store i64 %call119, ptr %rs_, align 8, !dbg !78
    #dbg_declare(ptr %rs_, !39, !DIExpression(), !79)
  %call120 = call i64 @ForRange.__field_get_end(i64 %payload118), !dbg !80
  %re = alloca i64, align 8, !dbg !80
  store i64 %call120, ptr %re, align 8, !dbg !80
    #dbg_declare(ptr %re, !40, !DIExpression(), !81)
  %t121 = load i64, ptr %t, align 8, !dbg !82
  %a.ptr122 = inttoptr i64 %call119 to ptr, !dbg !82
  %call123 = call i64 @count_awaits_in_expr(ptr %a.ptr122), !dbg !82
  %add124 = add i64 %t121, %call123, !dbg !82
  store i64 %add124, ptr %t, align 8, !dbg !82
  %t125 = load i64, ptr %t, align 8, !dbg !75
  %a.ptr126 = inttoptr i64 %call120 to ptr, !dbg !75
  %call127 = call i64 @count_awaits_in_expr(ptr %a.ptr126), !dbg !75
  %add128 = add i64 %t125, %call127, !dbg !75
  store i64 %add128, ptr %t, align 8, !dbg !75
  store i64 %add128, ptr %match.res111, align 8, !dbg !75
  br label %match.end113, !dbg !75

match.next117:                                    ; preds = %match.end95
  %tag.val130 = call i64 @Option.None(), !dbg !75
  %match.cmp131 = icmp eq i64 %tag112, %tag.val130, !dbg !75
  br i1 %match.cmp131, label %match.arm129, label %match.end113, !dbg !75

match.arm129:                                     ; preds = %match.next117
  br label %match.end113, !dbg !75

match.end136:                                     ; preds = %match.arm146, %match.next140, %match.arm137
  %match.val149 = load i64, ptr %match.res134, align 8, !dbg !83
  %call150 = call i64 @ForStmt.__field_get_body(i64 %payload91), !dbg !84
  %fb = alloca i64, align 8, !dbg !84
  store i64 %call150, ptr %fb, align 8, !dbg !84
    #dbg_declare(ptr %fb, !42, !DIExpression(), !85)
  %t151 = load i64, ptr %t, align 8, !dbg !86
  %a.ptr152 = inttoptr i64 %call150 to ptr, !dbg !86
  %call153 = call i64 @count_awaits_in_block(ptr %a.ptr152), !dbg !86
  %add154 = add i64 %t151, %call153, !dbg !86
  store i64 %add154, ptr %t, align 8, !dbg !86
  %t155 = load i64, ptr %t, align 8, !dbg !69
  ret i64 %t155, !dbg !69

match.arm137:                                     ; preds = %match.end113
  %payload141 = ashr i64 %call133, 8, !dbg !76
  %t142 = load i64, ptr %t, align 8, !dbg !83
  %a.ptr143 = inttoptr i64 %payload141 to ptr, !dbg !83
  %call144 = call i64 @count_awaits_in_expr(ptr %a.ptr143), !dbg !83
  %add145 = add i64 %t142, %call144, !dbg !83
  store i64 %add145, ptr %t, align 8, !dbg !83
  store i64 %add145, ptr %match.res134, align 8, !dbg !83
  br label %match.end136, !dbg !83

match.next140:                                    ; preds = %match.end113
  %tag.val147 = call i64 @Option.None(), !dbg !83
  %match.cmp148 = icmp eq i64 %tag135, %tag.val147, !dbg !83
  br i1 %match.cmp148, label %match.arm146, label %match.end136, !dbg !83

match.arm146:                                     ; preds = %match.next140
  br label %match.end136, !dbg !83

match.arm156:                                     ; preds = %match.next88
  %subj.ptr2163 = inttoptr i64 %v.i64 to ptr, !dbg !69
  %pay.ptr164 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2163, i32 0, i32 1, !dbg !69
  %payload165 = load i64, ptr %pay.ptr164, align 8, !dbg !69
  ret i64 0, !dbg !87

match.next162:                                    ; preds = %match.next88
  %ctor.ptr167 = call ptr @Stmt.Continue(), !dbg !87
  %ctag.ptr168 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr167, i32 0, i32 0, !dbg !87
  %ctag.i8169 = load i8, ptr %ctag.ptr168, align 1, !dbg !87
  %ctag170 = zext i8 %ctag.i8169 to i64, !dbg !87
  %match.cmp171 = icmp eq i64 %tag, %ctag170, !dbg !87
  br i1 %match.cmp171, label %match.arm166, label %match.next172, !dbg !87

match.arm166:                                     ; preds = %match.next162
  %subj.ptr2173 = inttoptr i64 %v.i64 to ptr, !dbg !87
  %pay.ptr174 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2173, i32 0, i32 1, !dbg !87
  %payload175 = load i64, ptr %pay.ptr174, align 8, !dbg !87
  ret i64 0, !dbg !88

match.next172:                                    ; preds = %match.next162
  %ctor.ptr177 = call ptr @Stmt.Defer(), !dbg !88
  %ctag.ptr178 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr177, i32 0, i32 0, !dbg !88
  %ctag.i8179 = load i8, ptr %ctag.ptr178, align 1, !dbg !88
  %ctag180 = zext i8 %ctag.i8179 to i64, !dbg !88
  %match.cmp181 = icmp eq i64 %tag, %ctag180, !dbg !88
  br i1 %match.cmp181, label %match.arm176, label %match.next182, !dbg !88

match.arm176:                                     ; preds = %match.next172
  %subj.ptr2183 = inttoptr i64 %v.i64 to ptr, !dbg !88
  %pay.ptr184 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2183, i32 0, i32 1, !dbg !88
  %payload185 = load i64, ptr %pay.ptr184, align 8, !dbg !88
  %call186 = call i64 @DeferStmt.__field_get_call(i64 %payload185), !dbg !89
  %call187 = alloca i64, align 8, !dbg !89
  store i64 %call186, ptr %call187, align 8, !dbg !89
    #dbg_declare(ptr %call187, !43, !DIExpression(), !90)
  %a.ptr188 = inttoptr i64 %call186 to ptr, !dbg !91
  %call189 = call i64 @count_awaits_in_expr(ptr %a.ptr188), !dbg !91
  ret i64 %call189, !dbg !91

match.next182:                                    ; preds = %match.next172
  %ctor.ptr191 = call ptr @Stmt.Errdefer(), !dbg !91
  %ctag.ptr192 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr191, i32 0, i32 0, !dbg !91
  %ctag.i8193 = load i8, ptr %ctag.ptr192, align 1, !dbg !91
  %ctag194 = zext i8 %ctag.i8193 to i64, !dbg !91
  %match.cmp195 = icmp eq i64 %tag, %ctag194, !dbg !91
  br i1 %match.cmp195, label %match.arm190, label %match.end, !dbg !91

match.arm190:                                     ; preds = %match.next182
  %subj.ptr2196 = inttoptr i64 %v.i64 to ptr, !dbg !91
  %pay.ptr197 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2196, i32 0, i32 1, !dbg !91
  %payload198 = load i64, ptr %pay.ptr197, align 8, !dbg !91
  %call199 = call i64 @ErrdeferStmt.__field_get_call(i64 %payload198), !dbg !92
  %call200 = alloca i64, align 8, !dbg !92
  store i64 %call199, ptr %call200, align 8, !dbg !92
    #dbg_declare(ptr %call200, !44, !DIExpression(), !93)
  %a.ptr201 = inttoptr i64 %call199 to ptr, !dbg !45
  %call202 = call i64 @count_awaits_in_expr(ptr %a.ptr201), !dbg !45
  ret i64 %call202, !dbg !45
}

declare ptr @Stmt.Expr(i64)

declare i64 @ExprStmt.__field_get_expr(i64)

define internal i64 @count_awaits_in_expr(ptr %0) !dbg !94 {
entry:
  %e = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %e, align 8, !dbg !45
  %e1 = load ptr, ptr %e, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !45
  %match.res = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res, align 8, !dbg !45
  %is.null = icmp eq i64 %v.i64, 0, !dbg !45
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !45

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !45
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !45
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !45
  br label %tag.done, !dbg !45

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !45
  br label %tag.done, !dbg !45

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !45
  %ctor.ptr = call ptr @Expr.Await(), !dbg !45
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !45
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !45
  %ctag = zext i8 %ctag.i8 to i64, !dbg !45
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !45
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !45

match.end:                                        ; preds = %match.next439
  %match.val452 = load i64, ptr %match.res, align 8, !dbg !134
  ret i64 %match.val452, !dbg !134

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !45
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !45
  ret i64 1, !dbg !135

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.Binary(), !dbg !135
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !135
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !135
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !135
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !135
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !135

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !135
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !135
  %call = call i64 @BinaryExpr.__field_get_left(i64 %payload11), !dbg !136
  %l = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %l, align 8, !dbg !136
    #dbg_declare(ptr %l, !96, !DIExpression(), !137)
  %call12 = call i64 @BinaryExpr.__field_get_right(i64 %payload11), !dbg !138
  %r = alloca i64, align 8, !dbg !138
  store i64 %call12, ptr %r, align 8, !dbg !138
    #dbg_declare(ptr %r, !97, !DIExpression(), !139)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !140
  %call13 = call i64 @count_awaits_in_expr(ptr %a.ptr), !dbg !140
  %a.ptr14 = inttoptr i64 %call12 to ptr, !dbg !140
  %call15 = call i64 @count_awaits_in_expr(ptr %a.ptr14), !dbg !140
  %add = add i64 %call13, %call15, !dbg !140
  ret i64 %add, !dbg !140

match.next8:                                      ; preds = %match.next
  %ctor.ptr17 = call ptr @Expr.Unary(), !dbg !140
  %ctag.ptr18 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !140
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !140
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !140
  %match.cmp21 = icmp eq i64 %tag, %ctag20, !dbg !140
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !140

match.arm16:                                      ; preds = %match.next8
  %subj.ptr223 = inttoptr i64 %v.i64 to ptr, !dbg !140
  %pay.ptr24 = getelementptr inbounds nuw %Expr, ptr %subj.ptr223, i32 0, i32 1, !dbg !140
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !140
  %call26 = call i64 @UnaryExpr.__field_get_x(i64 %payload25), !dbg !141
  %x = alloca i64, align 8, !dbg !141
  store i64 %call26, ptr %x, align 8, !dbg !141
    #dbg_declare(ptr %x, !98, !DIExpression(), !142)
  %a.ptr27 = inttoptr i64 %call26 to ptr, !dbg !143
  %call28 = call i64 @count_awaits_in_expr(ptr %a.ptr27), !dbg !143
  ret i64 %call28, !dbg !143

match.next22:                                     ; preds = %match.next8
  %ctor.ptr30 = call ptr @Expr.Call(), !dbg !143
  %ctag.ptr31 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr30, i32 0, i32 0, !dbg !143
  %ctag.i832 = load i8, ptr %ctag.ptr31, align 1, !dbg !143
  %ctag33 = zext i8 %ctag.i832 to i64, !dbg !143
  %match.cmp34 = icmp eq i64 %tag, %ctag33, !dbg !143
  br i1 %match.cmp34, label %match.arm29, label %match.next35, !dbg !143

match.arm29:                                      ; preds = %match.next22
  %subj.ptr236 = inttoptr i64 %v.i64 to ptr, !dbg !143
  %pay.ptr37 = getelementptr inbounds nuw %Expr, ptr %subj.ptr236, i32 0, i32 1, !dbg !143
  %payload38 = load i64, ptr %pay.ptr37, align 8, !dbg !143
  %call39 = call i64 @CallExpr.__field_get_func(i64 %payload38), !dbg !144
  %callee = alloca i64, align 8, !dbg !144
  store i64 %call39, ptr %callee, align 8, !dbg !144
    #dbg_declare(ptr %callee, !99, !DIExpression(), !145)
  %t = alloca i64, align 8, !dbg !146
  %a.ptr40 = inttoptr i64 %call39 to ptr, !dbg !146
  %call41 = call i64 @count_awaits_in_expr(ptr %a.ptr40), !dbg !146
  store i64 %call41, ptr %t, align 8, !dbg !146
    #dbg_declare(ptr %t, !100, !DIExpression(), !147)
  %call42 = call i64 @CallExpr.__field_get_args(i64 %payload38), !dbg !148
  %args = alloca i64, align 8, !dbg !148
  store i64 %call42, ptr %args, align 8, !dbg !148
    #dbg_declare(ptr %args, !101, !DIExpression(), !149)
  %len = call i64 @List.len(i64 %call42), !dbg !150
  %__iter_i = alloca i64, align 8, !dbg !150
  %a = alloca i64, align 8, !dbg !150
  store i64 0, ptr %__iter_i, align 8, !dbg !150
  br label %iter.cond, !dbg !150

match.next35:                                     ; preds = %match.next22
  %ctor.ptr50 = call ptr @Expr.Field(), !dbg !151
  %ctag.ptr51 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !151
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !151
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !151
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !151
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !151

iter.cond:                                        ; preds = %iter.inc, %match.arm29
  %i = load i64, ptr %__iter_i, align 8, !dbg !150
  %cmp = icmp slt i64 %i, %len, !dbg !150
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !150

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !150
  %elem = call i64 @List.__index(i64 %call42, i64 %i.cur), !dbg !150
  store i64 %elem, ptr %a, align 8, !dbg !150
  %t43 = load i64, ptr %t, align 8, !dbg !152
  %a44 = load i64, ptr %a, align 8, !dbg !152
  %a.ptr45 = inttoptr i64 %a44 to ptr, !dbg !152
  %call46 = call i64 @count_awaits_in_expr(ptr %a.ptr45), !dbg !152
  %add47 = add i64 %t43, %call46, !dbg !152
  store i64 %add47, ptr %t, align 8, !dbg !152
  br label %iter.inc, !dbg !152

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !152
  %i.next = add i64 %i.inc, 1, !dbg !152
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !152
  br label %iter.cond, !dbg !152

iter.end:                                         ; preds = %iter.cond
  %t48 = load i64, ptr %t, align 8, !dbg !151
  ret i64 %t48, !dbg !151

match.arm49:                                      ; preds = %match.next35
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !151
  %pay.ptr57 = getelementptr inbounds nuw %Expr, ptr %subj.ptr256, i32 0, i32 1, !dbg !151
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !151
  %call59 = call i64 @FieldExpr.__field_get_x(i64 %payload58), !dbg !153
  %x60 = alloca i64, align 8, !dbg !153
  store i64 %call59, ptr %x60, align 8, !dbg !153
    #dbg_declare(ptr %x60, !102, !DIExpression(), !154)
  %a.ptr61 = inttoptr i64 %call59 to ptr, !dbg !155
  %call62 = call i64 @count_awaits_in_expr(ptr %a.ptr61), !dbg !155
  ret i64 %call62, !dbg !155

match.next55:                                     ; preds = %match.next35
  %ctor.ptr64 = call ptr @Expr.Index(), !dbg !155
  %ctag.ptr65 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr64, i32 0, i32 0, !dbg !155
  %ctag.i866 = load i8, ptr %ctag.ptr65, align 1, !dbg !155
  %ctag67 = zext i8 %ctag.i866 to i64, !dbg !155
  %match.cmp68 = icmp eq i64 %tag, %ctag67, !dbg !155
  br i1 %match.cmp68, label %match.arm63, label %match.next69, !dbg !155

match.arm63:                                      ; preds = %match.next55
  %subj.ptr270 = inttoptr i64 %v.i64 to ptr, !dbg !155
  %pay.ptr71 = getelementptr inbounds nuw %Expr, ptr %subj.ptr270, i32 0, i32 1, !dbg !155
  %payload72 = load i64, ptr %pay.ptr71, align 8, !dbg !155
  %call73 = call i64 @IndexExpr.__field_get_x(i64 %payload72), !dbg !156
  %x74 = alloca i64, align 8, !dbg !156
  store i64 %call73, ptr %x74, align 8, !dbg !156
    #dbg_declare(ptr %x74, !103, !DIExpression(), !157)
  %call75 = call i64 @IndexExpr.__field_get_index(i64 %payload72), !dbg !158
  %idx = alloca i64, align 8, !dbg !158
  store i64 %call75, ptr %idx, align 8, !dbg !158
    #dbg_declare(ptr %idx, !104, !DIExpression(), !159)
  %a.ptr76 = inttoptr i64 %call73 to ptr, !dbg !160
  %call77 = call i64 @count_awaits_in_expr(ptr %a.ptr76), !dbg !160
  %a.ptr78 = inttoptr i64 %call75 to ptr, !dbg !160
  %call79 = call i64 @count_awaits_in_expr(ptr %a.ptr78), !dbg !160
  %add80 = add i64 %call77, %call79, !dbg !160
  ret i64 %add80, !dbg !160

match.next69:                                     ; preds = %match.next55
  %ctor.ptr82 = call ptr @Expr.Slice(), !dbg !160
  %ctag.ptr83 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr82, i32 0, i32 0, !dbg !160
  %ctag.i884 = load i8, ptr %ctag.ptr83, align 1, !dbg !160
  %ctag85 = zext i8 %ctag.i884 to i64, !dbg !160
  %match.cmp86 = icmp eq i64 %tag, %ctag85, !dbg !160
  br i1 %match.cmp86, label %match.arm81, label %match.next87, !dbg !160

match.arm81:                                      ; preds = %match.next69
  %subj.ptr288 = inttoptr i64 %v.i64 to ptr, !dbg !160
  %pay.ptr89 = getelementptr inbounds nuw %Expr, ptr %subj.ptr288, i32 0, i32 1, !dbg !160
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !160
  %call91 = call i64 @SliceExpr.__field_get_x(i64 %payload90), !dbg !161
  %x92 = alloca i64, align 8, !dbg !161
  store i64 %call91, ptr %x92, align 8, !dbg !161
    #dbg_declare(ptr %x92, !105, !DIExpression(), !162)
  %t93 = alloca i64, align 8, !dbg !163
  %a.ptr94 = inttoptr i64 %call91 to ptr, !dbg !163
  %call95 = call i64 @count_awaits_in_expr(ptr %a.ptr94), !dbg !163
  store i64 %call95, ptr %t93, align 8, !dbg !163
    #dbg_declare(ptr %t93, !106, !DIExpression(), !164)
  %call96 = call i64 @SliceExpr.__field_get_low(i64 %payload90), !dbg !165
  %lo_opt = alloca i64, align 8, !dbg !165
  store i64 %call96, ptr %lo_opt, align 8, !dbg !165
    #dbg_declare(ptr %lo_opt, !107, !DIExpression(), !166)
  %match.res97 = alloca i64, align 8, !dbg !165
  store i64 0, ptr %match.res97, align 8, !dbg !165
  %tag98 = and i64 %call96, 255, !dbg !165
  %tag.val = call i64 @Option.Some(), !dbg !165
  %match.cmp101 = icmp eq i64 %tag98, %tag.val, !dbg !165
  br i1 %match.cmp101, label %match.arm100, label %match.next102, !dbg !165

match.next87:                                     ; preds = %match.next69
  %ctor.ptr130 = call ptr @Expr.BitSlice(), !dbg !167
  %ctag.ptr131 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr130, i32 0, i32 0, !dbg !167
  %ctag.i8132 = load i8, ptr %ctag.ptr131, align 1, !dbg !167
  %ctag133 = zext i8 %ctag.i8132 to i64, !dbg !167
  %match.cmp134 = icmp eq i64 %tag, %ctag133, !dbg !167
  br i1 %match.cmp134, label %match.arm129, label %match.next135, !dbg !167

match.end99:                                      ; preds = %match.arm108, %match.next102, %match.arm100
  %match.val = load i64, ptr %match.res97, align 8, !dbg !168
  %call111 = call i64 @SliceExpr.__field_get_high(i64 %payload90), !dbg !169
  %hi_opt = alloca i64, align 8, !dbg !169
  store i64 %call111, ptr %hi_opt, align 8, !dbg !169
    #dbg_declare(ptr %hi_opt, !108, !DIExpression(), !170)
  %match.res112 = alloca i64, align 8, !dbg !169
  store i64 0, ptr %match.res112, align 8, !dbg !169
  %tag113 = and i64 %call111, 255, !dbg !169
  %tag.val116 = call i64 @Option.Some(), !dbg !169
  %match.cmp117 = icmp eq i64 %tag113, %tag.val116, !dbg !169
  br i1 %match.cmp117, label %match.arm115, label %match.next118, !dbg !169

match.arm100:                                     ; preds = %match.arm81
  %payload103 = ashr i64 %call96, 8, !dbg !165
  %t104 = load i64, ptr %t93, align 8, !dbg !168
  %a.ptr105 = inttoptr i64 %payload103 to ptr, !dbg !168
  %call106 = call i64 @count_awaits_in_expr(ptr %a.ptr105), !dbg !168
  %add107 = add i64 %t104, %call106, !dbg !168
  store i64 %add107, ptr %t93, align 8, !dbg !168
  store i64 %add107, ptr %match.res97, align 8, !dbg !168
  br label %match.end99, !dbg !168

match.next102:                                    ; preds = %match.arm81
  %tag.val109 = call i64 @Option.None(), !dbg !168
  %match.cmp110 = icmp eq i64 %tag98, %tag.val109, !dbg !168
  br i1 %match.cmp110, label %match.arm108, label %match.end99, !dbg !168

match.arm108:                                     ; preds = %match.next102
  br label %match.end99, !dbg !168

match.end114:                                     ; preds = %match.arm124, %match.next118, %match.arm115
  %match.val127 = load i64, ptr %match.res112, align 8, !dbg !171
  %t128 = load i64, ptr %t93, align 8, !dbg !167
  ret i64 %t128, !dbg !167

match.arm115:                                     ; preds = %match.end99
  %payload119 = ashr i64 %call111, 8, !dbg !169
  %t120 = load i64, ptr %t93, align 8, !dbg !171
  %a.ptr121 = inttoptr i64 %payload119 to ptr, !dbg !171
  %call122 = call i64 @count_awaits_in_expr(ptr %a.ptr121), !dbg !171
  %add123 = add i64 %t120, %call122, !dbg !171
  store i64 %add123, ptr %t93, align 8, !dbg !171
  store i64 %add123, ptr %match.res112, align 8, !dbg !171
  br label %match.end114, !dbg !171

match.next118:                                    ; preds = %match.end99
  %tag.val125 = call i64 @Option.None(), !dbg !171
  %match.cmp126 = icmp eq i64 %tag113, %tag.val125, !dbg !171
  br i1 %match.cmp126, label %match.arm124, label %match.end114, !dbg !171

match.arm124:                                     ; preds = %match.next118
  br label %match.end114, !dbg !171

match.arm129:                                     ; preds = %match.next87
  %subj.ptr2136 = inttoptr i64 %v.i64 to ptr, !dbg !167
  %pay.ptr137 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2136, i32 0, i32 1, !dbg !167
  %payload138 = load i64, ptr %pay.ptr137, align 8, !dbg !167
  %call139 = call i64 @BitSliceExpr.__field_get_x(i64 %payload138), !dbg !172
  %x140 = alloca i64, align 8, !dbg !172
  store i64 %call139, ptr %x140, align 8, !dbg !172
    #dbg_declare(ptr %x140, !109, !DIExpression(), !173)
  %call141 = call i64 @BitSliceExpr.__field_get_hi(i64 %payload138), !dbg !174
  %hi = alloca i64, align 8, !dbg !174
  store i64 %call141, ptr %hi, align 8, !dbg !174
    #dbg_declare(ptr %hi, !110, !DIExpression(), !175)
  %call142 = call i64 @BitSliceExpr.__field_get_lo(i64 %payload138), !dbg !176
  %lo = alloca i64, align 8, !dbg !176
  store i64 %call142, ptr %lo, align 8, !dbg !176
    #dbg_declare(ptr %lo, !111, !DIExpression(), !177)
  %t143 = alloca i64, align 8, !dbg !178
  %a.ptr144 = inttoptr i64 %call139 to ptr, !dbg !178
  %call145 = call i64 @count_awaits_in_expr(ptr %a.ptr144), !dbg !178
  store i64 %call145, ptr %t143, align 8, !dbg !178
    #dbg_declare(ptr %t143, !112, !DIExpression(), !179)
  %t146 = load i64, ptr %t143, align 8, !dbg !180
  %a.ptr147 = inttoptr i64 %call141 to ptr, !dbg !180
  %call148 = call i64 @count_awaits_in_expr(ptr %a.ptr147), !dbg !180
  %add149 = add i64 %t146, %call148, !dbg !180
  store i64 %add149, ptr %t143, align 8, !dbg !180
  %t150 = load i64, ptr %t143, align 8, !dbg !181
  %a.ptr151 = inttoptr i64 %call142 to ptr, !dbg !181
  %call152 = call i64 @count_awaits_in_expr(ptr %a.ptr151), !dbg !181
  %add153 = add i64 %t150, %call152, !dbg !181
  store i64 %add153, ptr %t143, align 8, !dbg !181
  %t154 = load i64, ptr %t143, align 8, !dbg !182
  ret i64 %t154, !dbg !182

match.next135:                                    ; preds = %match.next87
  %ctor.ptr156 = call ptr @Expr.Propagate(), !dbg !182
  %ctag.ptr157 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr156, i32 0, i32 0, !dbg !182
  %ctag.i8158 = load i8, ptr %ctag.ptr157, align 1, !dbg !182
  %ctag159 = zext i8 %ctag.i8158 to i64, !dbg !182
  %match.cmp160 = icmp eq i64 %tag, %ctag159, !dbg !182
  br i1 %match.cmp160, label %match.arm155, label %match.next161, !dbg !182

match.arm155:                                     ; preds = %match.next135
  %subj.ptr2162 = inttoptr i64 %v.i64 to ptr, !dbg !182
  %pay.ptr163 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2162, i32 0, i32 1, !dbg !182
  %payload164 = load i64, ptr %pay.ptr163, align 8, !dbg !182
  %call165 = call i64 @PropagateExpr.__field_get_x(i64 %payload164), !dbg !183
  %x166 = alloca i64, align 8, !dbg !183
  store i64 %call165, ptr %x166, align 8, !dbg !183
    #dbg_declare(ptr %x166, !113, !DIExpression(), !184)
  %a.ptr167 = inttoptr i64 %call165 to ptr, !dbg !185
  %call168 = call i64 @count_awaits_in_expr(ptr %a.ptr167), !dbg !185
  ret i64 %call168, !dbg !185

match.next161:                                    ; preds = %match.next135
  %ctor.ptr170 = call ptr @Expr.Fallback(), !dbg !185
  %ctag.ptr171 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !185
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !185
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !185
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !185
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !185

match.arm169:                                     ; preds = %match.next161
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !185
  %pay.ptr177 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !185
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !185
  %call179 = call i64 @FallbackExpr.__field_get_x(i64 %payload178), !dbg !186
  %x180 = alloca i64, align 8, !dbg !186
  store i64 %call179, ptr %x180, align 8, !dbg !186
    #dbg_declare(ptr %x180, !114, !DIExpression(), !187)
  %call181 = call i64 @FallbackExpr.__field_get_default(i64 %payload178), !dbg !188
  %d = alloca i64, align 8, !dbg !188
  store i64 %call181, ptr %d, align 8, !dbg !188
    #dbg_declare(ptr %d, !115, !DIExpression(), !189)
  %a.ptr182 = inttoptr i64 %call179 to ptr, !dbg !190
  %call183 = call i64 @count_awaits_in_expr(ptr %a.ptr182), !dbg !190
  %a.ptr184 = inttoptr i64 %call181 to ptr, !dbg !190
  %call185 = call i64 @count_awaits_in_expr(ptr %a.ptr184), !dbg !190
  %add186 = add i64 %call183, %call185, !dbg !190
  ret i64 %add186, !dbg !190

match.next175:                                    ; preds = %match.next161
  %ctor.ptr188 = call ptr @Expr.StructLiteral(), !dbg !190
  %ctag.ptr189 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr188, i32 0, i32 0, !dbg !190
  %ctag.i8190 = load i8, ptr %ctag.ptr189, align 1, !dbg !190
  %ctag191 = zext i8 %ctag.i8190 to i64, !dbg !190
  %match.cmp192 = icmp eq i64 %tag, %ctag191, !dbg !190
  br i1 %match.cmp192, label %match.arm187, label %match.next193, !dbg !190

match.arm187:                                     ; preds = %match.next175
  %subj.ptr2194 = inttoptr i64 %v.i64 to ptr, !dbg !190
  %pay.ptr195 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2194, i32 0, i32 1, !dbg !190
  %payload196 = load i64, ptr %pay.ptr195, align 8, !dbg !190
  %t197 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %t197, align 8, !dbg !191
    #dbg_declare(ptr %t197, !116, !DIExpression(), !192)
  %call198 = call i64 @StructLitExpr.__field_get_fields(i64 %payload196), !dbg !193
  %flds = alloca i64, align 8, !dbg !193
  store i64 %call198, ptr %flds, align 8, !dbg !193
    #dbg_declare(ptr %flds, !117, !DIExpression(), !194)
  %len199 = call i64 @List.len(i64 %call198), !dbg !195
  %__iter_i200 = alloca i64, align 8, !dbg !195
  %fi = alloca i64, align 8, !dbg !195
  store i64 0, ptr %__iter_i200, align 8, !dbg !195
  br label %iter.cond201, !dbg !195

match.next193:                                    ; preds = %match.next175
  %ctor.ptr236 = call ptr @Expr.ArrayLiteral(), !dbg !196
  %ctag.ptr237 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr236, i32 0, i32 0, !dbg !196
  %ctag.i8238 = load i8, ptr %ctag.ptr237, align 1, !dbg !196
  %ctag239 = zext i8 %ctag.i8238 to i64, !dbg !196
  %match.cmp240 = icmp eq i64 %tag, %ctag239, !dbg !196
  br i1 %match.cmp240, label %match.arm235, label %match.next241, !dbg !196

iter.cond201:                                     ; preds = %iter.inc203, %match.arm187
  %i205 = load i64, ptr %__iter_i200, align 8, !dbg !195
  %cmp206 = icmp slt i64 %i205, %len199, !dbg !195
  br i1 %cmp206, label %iter.body202, label %iter.end204, !dbg !195

iter.body202:                                     ; preds = %iter.cond201
  %i.cur207 = load i64, ptr %__iter_i200, align 8, !dbg !195
  %elem208 = call i64 @List.__index(i64 %call198, i64 %i.cur207), !dbg !195
  store i64 %elem208, ptr %fi, align 8, !dbg !195
  %fi209 = load i64, ptr %fi, align 8, !dbg !197
  %call210 = call i64 @FieldInit.__field_get_value(i64 %fi209), !dbg !197
  %fv = alloca i64, align 8, !dbg !197
  store i64 %call210, ptr %fv, align 8, !dbg !197
    #dbg_declare(ptr %fv, !118, !DIExpression(), !198)
  %t211 = load i64, ptr %t197, align 8, !dbg !199
  %a.ptr212 = inttoptr i64 %call210 to ptr, !dbg !199
  %call213 = call i64 @count_awaits_in_expr(ptr %a.ptr212), !dbg !199
  %add214 = add i64 %t211, %call213, !dbg !199
  store i64 %add214, ptr %t197, align 8, !dbg !199
  br label %iter.inc203, !dbg !199

iter.inc203:                                      ; preds = %iter.body202
  %i.inc215 = load i64, ptr %__iter_i200, align 8, !dbg !199
  %i.next216 = add i64 %i.inc215, 1, !dbg !199
  store i64 %i.next216, ptr %__iter_i200, align 8, !dbg !199
  br label %iter.cond201, !dbg !199

iter.end204:                                      ; preds = %iter.cond201
  %call217 = call i64 @StructLitExpr.__field_get_spread(i64 %payload196), !dbg !200
  %sp_opt = alloca i64, align 8, !dbg !200
  store i64 %call217, ptr %sp_opt, align 8, !dbg !200
    #dbg_declare(ptr %sp_opt, !119, !DIExpression(), !201)
  %match.res218 = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res218, align 8, !dbg !200
  %tag219 = and i64 %call217, 255, !dbg !200
  %tag.val222 = call i64 @Option.Some(), !dbg !200
  %match.cmp223 = icmp eq i64 %tag219, %tag.val222, !dbg !200
  br i1 %match.cmp223, label %match.arm221, label %match.next224, !dbg !200

match.end220:                                     ; preds = %match.arm230, %match.next224, %match.arm221
  %match.val233 = load i64, ptr %match.res218, align 8, !dbg !202
  %t234 = load i64, ptr %t197, align 8, !dbg !196
  ret i64 %t234, !dbg !196

match.arm221:                                     ; preds = %iter.end204
  %payload225 = ashr i64 %call217, 8, !dbg !200
  %t226 = load i64, ptr %t197, align 8, !dbg !202
  %a.ptr227 = inttoptr i64 %payload225 to ptr, !dbg !202
  %call228 = call i64 @count_awaits_in_expr(ptr %a.ptr227), !dbg !202
  %add229 = add i64 %t226, %call228, !dbg !202
  store i64 %add229, ptr %t197, align 8, !dbg !202
  store i64 %add229, ptr %match.res218, align 8, !dbg !202
  br label %match.end220, !dbg !202

match.next224:                                    ; preds = %iter.end204
  %tag.val231 = call i64 @Option.None(), !dbg !202
  %match.cmp232 = icmp eq i64 %tag219, %tag.val231, !dbg !202
  br i1 %match.cmp232, label %match.arm230, label %match.end220, !dbg !202

match.arm230:                                     ; preds = %match.next224
  br label %match.end220, !dbg !202

match.arm235:                                     ; preds = %match.next193
  %subj.ptr2242 = inttoptr i64 %v.i64 to ptr, !dbg !196
  %pay.ptr243 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2242, i32 0, i32 1, !dbg !196
  %payload244 = load i64, ptr %pay.ptr243, align 8, !dbg !196
  %t245 = alloca i64, align 8, !dbg !203
  store i64 0, ptr %t245, align 8, !dbg !203
    #dbg_declare(ptr %t245, !120, !DIExpression(), !204)
  %call246 = call i64 @ArrayLitExpr.__field_get_elems(i64 %payload244), !dbg !205
  %els = alloca i64, align 8, !dbg !205
  store i64 %call246, ptr %els, align 8, !dbg !205
    #dbg_declare(ptr %els, !121, !DIExpression(), !206)
  %len247 = call i64 @List.len(i64 %call246), !dbg !207
  %__iter_i248 = alloca i64, align 8, !dbg !207
  %el = alloca i64, align 8, !dbg !207
  store i64 0, ptr %__iter_i248, align 8, !dbg !207
  br label %iter.cond249, !dbg !207

match.next241:                                    ; preds = %match.next193
  %ctor.ptr266 = call ptr @Expr.If(), !dbg !208
  %ctag.ptr267 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr266, i32 0, i32 0, !dbg !208
  %ctag.i8268 = load i8, ptr %ctag.ptr267, align 1, !dbg !208
  %ctag269 = zext i8 %ctag.i8268 to i64, !dbg !208
  %match.cmp270 = icmp eq i64 %tag, %ctag269, !dbg !208
  br i1 %match.cmp270, label %match.arm265, label %match.next271, !dbg !208

iter.cond249:                                     ; preds = %iter.inc251, %match.arm235
  %i253 = load i64, ptr %__iter_i248, align 8, !dbg !207
  %cmp254 = icmp slt i64 %i253, %len247, !dbg !207
  br i1 %cmp254, label %iter.body250, label %iter.end252, !dbg !207

iter.body250:                                     ; preds = %iter.cond249
  %i.cur255 = load i64, ptr %__iter_i248, align 8, !dbg !207
  %elem256 = call i64 @List.__index(i64 %call246, i64 %i.cur255), !dbg !207
  store i64 %elem256, ptr %el, align 8, !dbg !207
  %t257 = load i64, ptr %t245, align 8, !dbg !209
  %el258 = load i64, ptr %el, align 8, !dbg !209
  %a.ptr259 = inttoptr i64 %el258 to ptr, !dbg !209
  %call260 = call i64 @count_awaits_in_expr(ptr %a.ptr259), !dbg !209
  %add261 = add i64 %t257, %call260, !dbg !209
  store i64 %add261, ptr %t245, align 8, !dbg !209
  br label %iter.inc251, !dbg !209

iter.inc251:                                      ; preds = %iter.body250
  %i.inc262 = load i64, ptr %__iter_i248, align 8, !dbg !209
  %i.next263 = add i64 %i.inc262, 1, !dbg !209
  store i64 %i.next263, ptr %__iter_i248, align 8, !dbg !209
  br label %iter.cond249, !dbg !209

iter.end252:                                      ; preds = %iter.cond249
  %t264 = load i64, ptr %t245, align 8, !dbg !208
  ret i64 %t264, !dbg !208

match.arm265:                                     ; preds = %match.next241
  %subj.ptr2272 = inttoptr i64 %v.i64 to ptr, !dbg !208
  %pay.ptr273 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2272, i32 0, i32 1, !dbg !208
  %payload274 = load i64, ptr %pay.ptr273, align 8, !dbg !208
  %call275 = call i64 @IfExpr.__field_get_cond(i64 %payload274), !dbg !210
  %cond = alloca i64, align 8, !dbg !210
  store i64 %call275, ptr %cond, align 8, !dbg !210
    #dbg_declare(ptr %cond, !122, !DIExpression(), !211)
  %call276 = call i64 @IfExpr.__field_get_then_block(i64 %payload274), !dbg !212
  %tb = alloca i64, align 8, !dbg !212
  store i64 %call276, ptr %tb, align 8, !dbg !212
    #dbg_declare(ptr %tb, !123, !DIExpression(), !213)
  %t277 = alloca i64, align 8, !dbg !214
  %a.ptr278 = inttoptr i64 %call275 to ptr, !dbg !214
  %call279 = call i64 @count_awaits_in_expr(ptr %a.ptr278), !dbg !214
  store i64 %call279, ptr %t277, align 8, !dbg !214
    #dbg_declare(ptr %t277, !124, !DIExpression(), !215)
  %t280 = load i64, ptr %t277, align 8, !dbg !216
  %a.ptr281 = inttoptr i64 %call276 to ptr, !dbg !216
  %call282 = call i64 @count_awaits_in_block(ptr %a.ptr281), !dbg !216
  %add283 = add i64 %t280, %call282, !dbg !216
  store i64 %add283, ptr %t277, align 8, !dbg !216
  %call284 = call i64 @IfExpr.__field_get_else_branch(i64 %payload274), !dbg !217
  %eb_opt = alloca i64, align 8, !dbg !217
  store i64 %call284, ptr %eb_opt, align 8, !dbg !217
    #dbg_declare(ptr %eb_opt, !125, !DIExpression(), !218)
  %match.res285 = alloca i64, align 8, !dbg !217
  store i64 0, ptr %match.res285, align 8, !dbg !217
  %tag286 = and i64 %call284, 255, !dbg !217
  %tag.val289 = call i64 @Option.Some(), !dbg !217
  %match.cmp290 = icmp eq i64 %tag286, %tag.val289, !dbg !217
  br i1 %match.cmp290, label %match.arm288, label %match.next291, !dbg !217

match.next271:                                    ; preds = %match.next241
  %ctor.ptr303 = call ptr @Expr.Match(), !dbg !219
  %ctag.ptr304 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr303, i32 0, i32 0, !dbg !219
  %ctag.i8305 = load i8, ptr %ctag.ptr304, align 1, !dbg !219
  %ctag306 = zext i8 %ctag.i8305 to i64, !dbg !219
  %match.cmp307 = icmp eq i64 %tag, %ctag306, !dbg !219
  br i1 %match.cmp307, label %match.arm302, label %match.next308, !dbg !219

match.end287:                                     ; preds = %match.arm297, %match.next291, %match.arm288
  %match.val300 = load i64, ptr %match.res285, align 8, !dbg !220
  %t301 = load i64, ptr %t277, align 8, !dbg !219
  ret i64 %t301, !dbg !219

match.arm288:                                     ; preds = %match.arm265
  %payload292 = ashr i64 %call284, 8, !dbg !217
  %t293 = load i64, ptr %t277, align 8, !dbg !220
  %a.ptr294 = inttoptr i64 %payload292 to ptr, !dbg !220
  %call295 = call i64 @count_awaits_in_expr(ptr %a.ptr294), !dbg !220
  %add296 = add i64 %t293, %call295, !dbg !220
  store i64 %add296, ptr %t277, align 8, !dbg !220
  store i64 %add296, ptr %match.res285, align 8, !dbg !220
  br label %match.end287, !dbg !220

match.next291:                                    ; preds = %match.arm265
  %tag.val298 = call i64 @Option.None(), !dbg !220
  %match.cmp299 = icmp eq i64 %tag286, %tag.val298, !dbg !220
  br i1 %match.cmp299, label %match.arm297, label %match.end287, !dbg !220

match.arm297:                                     ; preds = %match.next291
  br label %match.end287, !dbg !220

match.arm302:                                     ; preds = %match.next271
  %subj.ptr2309 = inttoptr i64 %v.i64 to ptr, !dbg !219
  %pay.ptr310 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2309, i32 0, i32 1, !dbg !219
  %payload311 = load i64, ptr %pay.ptr310, align 8, !dbg !219
  %call312 = call i64 @MatchExpr.__field_get_subject(i64 %payload311), !dbg !221
  %subj = alloca i64, align 8, !dbg !221
  store i64 %call312, ptr %subj, align 8, !dbg !221
    #dbg_declare(ptr %subj, !126, !DIExpression(), !222)
  %t313 = alloca i64, align 8, !dbg !223
  %a.ptr314 = inttoptr i64 %call312 to ptr, !dbg !223
  %call315 = call i64 @count_awaits_in_expr(ptr %a.ptr314), !dbg !223
  store i64 %call315, ptr %t313, align 8, !dbg !223
    #dbg_declare(ptr %t313, !127, !DIExpression(), !224)
  %call316 = call i64 @MatchExpr.__field_get_arms(i64 %payload311), !dbg !225
  %arms = alloca i64, align 8, !dbg !225
  store i64 %call316, ptr %arms, align 8, !dbg !225
    #dbg_declare(ptr %arms, !128, !DIExpression(), !226)
  %len317 = call i64 @List.len(i64 %call316), !dbg !227
  %__iter_i318 = alloca i64, align 8, !dbg !227
  %a319 = alloca i64, align 8, !dbg !227
  store i64 0, ptr %__iter_i318, align 8, !dbg !227
  br label %iter.cond320, !dbg !227

match.next308:                                    ; preds = %match.next271
  %ctor.ptr338 = call ptr @Expr.Block(), !dbg !228
  %ctag.ptr339 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr338, i32 0, i32 0, !dbg !228
  %ctag.i8340 = load i8, ptr %ctag.ptr339, align 1, !dbg !228
  %ctag341 = zext i8 %ctag.i8340 to i64, !dbg !228
  %match.cmp342 = icmp eq i64 %tag, %ctag341, !dbg !228
  br i1 %match.cmp342, label %match.arm337, label %match.next343, !dbg !228

iter.cond320:                                     ; preds = %iter.inc322, %match.arm302
  %i324 = load i64, ptr %__iter_i318, align 8, !dbg !227
  %cmp325 = icmp slt i64 %i324, %len317, !dbg !227
  br i1 %cmp325, label %iter.body321, label %iter.end323, !dbg !227

iter.body321:                                     ; preds = %iter.cond320
  %i.cur326 = load i64, ptr %__iter_i318, align 8, !dbg !227
  %elem327 = call i64 @List.__index(i64 %call316, i64 %i.cur326), !dbg !227
  store i64 %elem327, ptr %a319, align 8, !dbg !227
  %a328 = load i64, ptr %a319, align 8, !dbg !229
  %call329 = call i64 @MatchArm.__field_get_body(i64 %a328), !dbg !229
  %ab = alloca i64, align 8, !dbg !229
  store i64 %call329, ptr %ab, align 8, !dbg !229
    #dbg_declare(ptr %ab, !129, !DIExpression(), !230)
  %t330 = load i64, ptr %t313, align 8, !dbg !231
  %a.ptr331 = inttoptr i64 %call329 to ptr, !dbg !231
  %call332 = call i64 @count_awaits_in_expr(ptr %a.ptr331), !dbg !231
  %add333 = add i64 %t330, %call332, !dbg !231
  store i64 %add333, ptr %t313, align 8, !dbg !231
  br label %iter.inc322, !dbg !231

iter.inc322:                                      ; preds = %iter.body321
  %i.inc334 = load i64, ptr %__iter_i318, align 8, !dbg !231
  %i.next335 = add i64 %i.inc334, 1, !dbg !231
  store i64 %i.next335, ptr %__iter_i318, align 8, !dbg !231
  br label %iter.cond320, !dbg !231

iter.end323:                                      ; preds = %iter.cond320
  %t336 = load i64, ptr %t313, align 8, !dbg !228
  ret i64 %t336, !dbg !228

match.arm337:                                     ; preds = %match.next308
  %subj.ptr2344 = inttoptr i64 %v.i64 to ptr, !dbg !228
  %pay.ptr345 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2344, i32 0, i32 1, !dbg !228
  %payload346 = load i64, ptr %pay.ptr345, align 8, !dbg !228
  %a.ptr347 = inttoptr i64 %payload346 to ptr, !dbg !232
  %call348 = call i64 @count_awaits_in_block(ptr %a.ptr347), !dbg !232
  ret i64 %call348, !dbg !232

match.next343:                                    ; preds = %match.next308
  %ctor.ptr350 = call ptr @Expr.Range(), !dbg !232
  %ctag.ptr351 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr350, i32 0, i32 0, !dbg !232
  %ctag.i8352 = load i8, ptr %ctag.ptr351, align 1, !dbg !232
  %ctag353 = zext i8 %ctag.i8352 to i64, !dbg !232
  %match.cmp354 = icmp eq i64 %tag, %ctag353, !dbg !232
  br i1 %match.cmp354, label %match.arm349, label %match.next355, !dbg !232

match.arm349:                                     ; preds = %match.next343
  %subj.ptr2356 = inttoptr i64 %v.i64 to ptr, !dbg !232
  %pay.ptr357 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2356, i32 0, i32 1, !dbg !232
  %payload358 = load i64, ptr %pay.ptr357, align 8, !dbg !232
  %call359 = call i64 @RangeExpr.__field_get_start(i64 %payload358), !dbg !233
  %rs_ = alloca i64, align 8, !dbg !233
  store i64 %call359, ptr %rs_, align 8, !dbg !233
    #dbg_declare(ptr %rs_, !130, !DIExpression(), !234)
  %call360 = call i64 @RangeExpr.__field_get_end(i64 %payload358), !dbg !235
  %re = alloca i64, align 8, !dbg !235
  store i64 %call360, ptr %re, align 8, !dbg !235
    #dbg_declare(ptr %re, !131, !DIExpression(), !236)
  %a.ptr361 = inttoptr i64 %call359 to ptr, !dbg !237
  %call362 = call i64 @count_awaits_in_expr(ptr %a.ptr361), !dbg !237
  %a.ptr363 = inttoptr i64 %call360 to ptr, !dbg !237
  %call364 = call i64 @count_awaits_in_expr(ptr %a.ptr363), !dbg !237
  %add365 = add i64 %call362, %call364, !dbg !237
  ret i64 %add365, !dbg !237

match.next355:                                    ; preds = %match.next343
  %ctor.ptr367 = call ptr @Expr.Unsafe(), !dbg !237
  %ctag.ptr368 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr367, i32 0, i32 0, !dbg !237
  %ctag.i8369 = load i8, ptr %ctag.ptr368, align 1, !dbg !237
  %ctag370 = zext i8 %ctag.i8369 to i64, !dbg !237
  %match.cmp371 = icmp eq i64 %tag, %ctag370, !dbg !237
  br i1 %match.cmp371, label %match.arm366, label %match.next372, !dbg !237

match.arm366:                                     ; preds = %match.next355
  %subj.ptr2373 = inttoptr i64 %v.i64 to ptr, !dbg !237
  %pay.ptr374 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2373, i32 0, i32 1, !dbg !237
  %payload375 = load i64, ptr %pay.ptr374, align 8, !dbg !237
  %call376 = call i64 @UnsafeExpr.__field_get_body(i64 %payload375), !dbg !238
  %ub = alloca i64, align 8, !dbg !238
  store i64 %call376, ptr %ub, align 8, !dbg !238
    #dbg_declare(ptr %ub, !132, !DIExpression(), !239)
  %a.ptr377 = inttoptr i64 %call376 to ptr, !dbg !240
  %call378 = call i64 @count_awaits_in_block(ptr %a.ptr377), !dbg !240
  ret i64 %call378, !dbg !240

match.next372:                                    ; preds = %match.next355
  %ctor.ptr380 = call ptr @Expr.Spread(), !dbg !240
  %ctag.ptr381 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr380, i32 0, i32 0, !dbg !240
  %ctag.i8382 = load i8, ptr %ctag.ptr381, align 1, !dbg !240
  %ctag383 = zext i8 %ctag.i8382 to i64, !dbg !240
  %match.cmp384 = icmp eq i64 %tag, %ctag383, !dbg !240
  br i1 %match.cmp384, label %match.arm379, label %match.next385, !dbg !240

match.arm379:                                     ; preds = %match.next372
  %subj.ptr2386 = inttoptr i64 %v.i64 to ptr, !dbg !240
  %pay.ptr387 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2386, i32 0, i32 1, !dbg !240
  %payload388 = load i64, ptr %pay.ptr387, align 8, !dbg !240
  %call389 = call i64 @SpreadExpr.__field_get_x(i64 %payload388), !dbg !241
  %x390 = alloca i64, align 8, !dbg !241
  store i64 %call389, ptr %x390, align 8, !dbg !241
    #dbg_declare(ptr %x390, !133, !DIExpression(), !242)
  %a.ptr391 = inttoptr i64 %call389 to ptr, !dbg !243
  %call392 = call i64 @count_awaits_in_expr(ptr %a.ptr391), !dbg !243
  ret i64 %call392, !dbg !243

match.next385:                                    ; preds = %match.next372
  %ctor.ptr394 = call ptr @Expr.Closure(), !dbg !243
  %ctag.ptr395 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr394, i32 0, i32 0, !dbg !243
  %ctag.i8396 = load i8, ptr %ctag.ptr395, align 1, !dbg !243
  %ctag397 = zext i8 %ctag.i8396 to i64, !dbg !243
  %match.cmp398 = icmp eq i64 %tag, %ctag397, !dbg !243
  br i1 %match.cmp398, label %match.arm393, label %match.next399, !dbg !243

match.arm393:                                     ; preds = %match.next385
  %subj.ptr2400 = inttoptr i64 %v.i64 to ptr, !dbg !243
  %pay.ptr401 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2400, i32 0, i32 1, !dbg !243
  %payload402 = load i64, ptr %pay.ptr401, align 8, !dbg !243
  ret i64 0, !dbg !244

match.next399:                                    ; preds = %match.next385
  %ctor.ptr404 = call ptr @Expr.Ident(), !dbg !244
  %ctag.ptr405 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr404, i32 0, i32 0, !dbg !244
  %ctag.i8406 = load i8, ptr %ctag.ptr405, align 1, !dbg !244
  %ctag407 = zext i8 %ctag.i8406 to i64, !dbg !244
  %match.cmp408 = icmp eq i64 %tag, %ctag407, !dbg !244
  br i1 %match.cmp408, label %match.arm403, label %match.next409, !dbg !244

match.arm403:                                     ; preds = %match.next399
  %subj.ptr2410 = inttoptr i64 %v.i64 to ptr, !dbg !244
  %pay.ptr411 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2410, i32 0, i32 1, !dbg !244
  %payload412 = load i64, ptr %pay.ptr411, align 8, !dbg !244
  ret i64 0, !dbg !245

match.next409:                                    ; preds = %match.next399
  %ctor.ptr414 = call ptr @Expr.IntLit(), !dbg !245
  %ctag.ptr415 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr414, i32 0, i32 0, !dbg !245
  %ctag.i8416 = load i8, ptr %ctag.ptr415, align 1, !dbg !245
  %ctag417 = zext i8 %ctag.i8416 to i64, !dbg !245
  %match.cmp418 = icmp eq i64 %tag, %ctag417, !dbg !245
  br i1 %match.cmp418, label %match.arm413, label %match.next419, !dbg !245

match.arm413:                                     ; preds = %match.next409
  %subj.ptr2420 = inttoptr i64 %v.i64 to ptr, !dbg !245
  %pay.ptr421 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2420, i32 0, i32 1, !dbg !245
  %payload422 = load i64, ptr %pay.ptr421, align 8, !dbg !245
  ret i64 0, !dbg !246

match.next419:                                    ; preds = %match.next409
  %ctor.ptr424 = call ptr @Expr.FloatLit(), !dbg !246
  %ctag.ptr425 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr424, i32 0, i32 0, !dbg !246
  %ctag.i8426 = load i8, ptr %ctag.ptr425, align 1, !dbg !246
  %ctag427 = zext i8 %ctag.i8426 to i64, !dbg !246
  %match.cmp428 = icmp eq i64 %tag, %ctag427, !dbg !246
  br i1 %match.cmp428, label %match.arm423, label %match.next429, !dbg !246

match.arm423:                                     ; preds = %match.next419
  %subj.ptr2430 = inttoptr i64 %v.i64 to ptr, !dbg !246
  %pay.ptr431 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2430, i32 0, i32 1, !dbg !246
  %payload432 = load i64, ptr %pay.ptr431, align 8, !dbg !246
  ret i64 0, !dbg !247

match.next429:                                    ; preds = %match.next419
  %ctor.ptr434 = call ptr @Expr.StringLit(), !dbg !247
  %ctag.ptr435 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr434, i32 0, i32 0, !dbg !247
  %ctag.i8436 = load i8, ptr %ctag.ptr435, align 1, !dbg !247
  %ctag437 = zext i8 %ctag.i8436 to i64, !dbg !247
  %match.cmp438 = icmp eq i64 %tag, %ctag437, !dbg !247
  br i1 %match.cmp438, label %match.arm433, label %match.next439, !dbg !247

match.arm433:                                     ; preds = %match.next429
  %subj.ptr2440 = inttoptr i64 %v.i64 to ptr, !dbg !247
  %pay.ptr441 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2440, i32 0, i32 1, !dbg !247
  %payload442 = load i64, ptr %pay.ptr441, align 8, !dbg !247
  ret i64 0, !dbg !248

match.next439:                                    ; preds = %match.next429
  %ctor.ptr444 = call ptr @Expr.BoolLit(), !dbg !248
  %ctag.ptr445 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr444, i32 0, i32 0, !dbg !248
  %ctag.i8446 = load i8, ptr %ctag.ptr445, align 1, !dbg !248
  %ctag447 = zext i8 %ctag.i8446 to i64, !dbg !248
  %match.cmp448 = icmp eq i64 %tag, %ctag447, !dbg !248
  br i1 %match.cmp448, label %match.arm443, label %match.end, !dbg !248

match.arm443:                                     ; preds = %match.next439
  %subj.ptr2449 = inttoptr i64 %v.i64 to ptr, !dbg !248
  %pay.ptr450 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2449, i32 0, i32 1, !dbg !248
  %payload451 = load i64, ptr %pay.ptr450, align 8, !dbg !248
  ret i64 0, !dbg !134
}

declare ptr @Stmt.Return(i64)

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare ptr @Stmt.Assign(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare ptr @Stmt.VarDecl(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare ptr @Stmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare ptr @Stmt.For(i64)

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @ForStmt.__field_get_body(i64)

declare ptr @Stmt.Break(i64)

declare ptr @Stmt.Continue(i64)

declare ptr @Stmt.Defer(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare ptr @Stmt.Errdefer(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @Expr.Await()

declare ptr @Expr.Binary(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare ptr @Expr.Unary(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare ptr @Expr.Call(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare ptr @Expr.Field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare ptr @Expr.Index(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare ptr @Expr.Slice(i64)

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare ptr @Expr.BitSlice(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare ptr @Expr.Propagate(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare ptr @Expr.Fallback(i64)

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare ptr @Expr.StructLiteral(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare ptr @Expr.ArrayLiteral(i64)

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare ptr @Expr.If(i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare ptr @Expr.Match(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare ptr @Expr.Block(i64)

declare ptr @Expr.Range(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare ptr @Expr.Spread(i64)

declare i64 @SpreadExpr.__field_get_x(i64)

declare ptr @Expr.Closure(i64)

declare ptr @Expr.Ident(i64)

declare ptr @Expr.IntLit(i64)

declare ptr @Expr.FloatLit(i64)

declare ptr @Expr.StringLit(i64)

declare ptr @Expr.BoolLit(i64)

define ptr @frame_struct_name(ptr %0) !dbg !249 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %fn_name, align 8, !dbg !134
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !250
  %concat = call ptr @__vela_string_concat(ptr %fn_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !250
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !250
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !250
  ret ptr %ret.ptr, !dbg !250
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @ctor_fn_name(ptr %0) !dbg !251 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !250
  store ptr %0, ptr %fn_name, align 8, !dbg !250
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !252
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %fn_name1), !dbg !252
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !252
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !252
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !252
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !252
  ret ptr %ret.ptr, !dbg !252
}

define ptr @poll_fn_name(ptr %0) !dbg !253 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %fn_name, align 8, !dbg !252
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !254
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %fn_name1), !dbg !254
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !254
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !254
  ret ptr %ret.ptr, !dbg !254
}

define internal ptr @pollable_field_name(i64 %0) !dbg !255 {
entry:
  %idx = alloca i64, align 8, !dbg !254
  store i64 %0, ptr %idx, align 8, !dbg !254
  %idx1 = load i64, ptr %idx, align 8, !dbg !256
  %istr = call ptr @__vela_i64_to_string(i64 %idx1), !dbg !256
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !256
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !256
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !256
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !256
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !256
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !256
  ret ptr %ret.ptr, !dbg !256
}

declare ptr @__vela_i64_to_string(i64)

define internal ptr @arg_field_name(ptr %0) !dbg !257 {
entry:
  %param_name = alloca ptr, align 8, !dbg !256
  store ptr %0, ptr %param_name, align 8, !dbg !256
  %param_name1 = load ptr, ptr %param_name, align 8, !dbg !258
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %param_name1), !dbg !258
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !258
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !258
  ret ptr %ret.ptr, !dbg !258
}

define internal ptr @build_frame_struct(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !259 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %fn_name, align 8, !dbg !258
  %fd = alloca ptr, align 8, !dbg !258
  store ptr %1, ptr %fd, align 8, !dbg !258
  %await_count = alloca i64, align 8, !dbg !258
  store i64 %2, ptr %await_count, align 8, !dbg !258
  %pos = alloca i64, align 8, !dbg !258
  store i64 %3, ptr %pos, align 8, !dbg !258
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !267
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !267
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !267
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !267
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !267
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !267
  %sm_ty = alloca i64, align 8, !dbg !267
  store i64 %enum.i64, ptr %sm_ty, align 8, !dbg !267
    #dbg_declare(ptr %sm_ty, !261, !DIExpression(), !268)
  %fields = alloca i64, align 8, !dbg !269
  %call = call i64 @List.new(), !dbg !269
  store i64 %call, ptr %fields, align 8, !dbg !269
    #dbg_declare(ptr %fields, !262, !DIExpression(), !270)
  %fields1 = load i64, ptr %fields, align 8, !dbg !269
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct2, i32 0, i32 0, !dbg !269
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !269
  %pos4 = load i64, ptr %pos, align 8, !dbg !269
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct2, i32 0, i32 1, !dbg !269
  store i64 %pos4, ptr %field5, align 8, !dbg !269
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct2, i32 0, i32 2, !dbg !269
  store i64 %enum.i64, ptr %field6, align 8, !dbg !269
  %struct.i647 = ptrtoint ptr %struct2 to i64, !dbg !269
  %call8 = call i64 @List.push(i64 %fields1, i64 %struct.i647), !dbg !269
  %fd9 = load i64, ptr %fd, align 8, !dbg !271
  %call10 = call i64 @FnDecl.__field_get_params(i64 %fd9), !dbg !271
  %params = alloca i64, align 8, !dbg !271
  store i64 %call10, ptr %params, align 8, !dbg !271
    #dbg_declare(ptr %params, !263, !DIExpression(), !272)
  %len = call i64 @List.len(i64 %call10), !dbg !273
  %__iter_i = alloca i64, align 8, !dbg !273
  %p = alloca i64, align 8, !dbg !273
  store i64 0, ptr %__iter_i, align 8, !dbg !273
  br label %iter.cond, !dbg !273

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !273
  %cmp = icmp slt i64 %i, %len, !dbg !273
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !273

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !273
  %elem = call i64 @List.__index(i64 %call10, i64 %i.cur), !dbg !273
  store i64 %elem, ptr %p, align 8, !dbg !273
  %p11 = load i64, ptr %p, align 8, !dbg !274
  %call12 = call i64 @Param.__field_get_name(i64 %p11), !dbg !274
  %pname = alloca i64, align 8, !dbg !274
  store i64 %call12, ptr %pname, align 8, !dbg !274
    #dbg_declare(ptr %pname, !264, !DIExpression(), !275)
  %p13 = load i64, ptr %p, align 8, !dbg !276
  %call14 = call i64 @Param.__field_get_pos(i64 %p13), !dbg !276
  %ppos = alloca i64, align 8, !dbg !276
  store i64 %call14, ptr %ppos, align 8, !dbg !276
    #dbg_declare(ptr %ppos, !265, !DIExpression(), !277)
  %fields15 = load i64, ptr %fields, align 8, !dbg !276
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !276
  %a.ptr = inttoptr i64 %call12 to ptr, !dbg !276
  %call17 = call ptr @arg_field_name(ptr %a.ptr), !dbg !276
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !276
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !276
  store i64 %r.nat, ptr %field18, align 8, !dbg !276
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !276
  store i64 %call14, ptr %field19, align 8, !dbg !276
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !276
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !276
  store i64 %TYPE_I64, ptr %field20, align 8, !dbg !276
  %struct.i6421 = ptrtoint ptr %struct16 to i64, !dbg !276
  %call22 = call i64 @List.push(i64 %fields15, i64 %struct.i6421), !dbg !276
  br label %iter.inc, !dbg !276

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !276
  %i.next = add i64 %i.inc, 1, !dbg !276
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !276
  br label %iter.cond, !dbg !276

iter.end:                                         ; preds = %iter.cond
  %i23 = alloca i64, align 8, !dbg !278
  store i64 0, ptr %i23, align 8, !dbg !278
    #dbg_declare(ptr %i23, !266, !DIExpression(), !279)
  br label %while.cond, !dbg !280

while.cond:                                       ; preds = %while.body, %iter.end
  %i24 = load i64, ptr %i23, align 8, !dbg !280
  %await_count25 = load i64, ptr %await_count, align 8, !dbg !280
  %lt = icmp slt i64 %i24, %await_count25, !dbg !280
  %lt.i64 = zext i1 %lt to i64, !dbg !280
  %cond = trunc i64 %lt.i64 to i1, !dbg !280
  br i1 %cond, label %while.body, label %while.end, !dbg !280

while.body:                                       ; preds = %while.cond
  %fields26 = load i64, ptr %fields, align 8, !dbg !280
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !280
  %i28 = load i64, ptr %i23, align 8, !dbg !280
  %call29 = call ptr @pollable_field_name(i64 %i28), !dbg !280
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !280
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !280
  store i64 %r.nat30, ptr %field31, align 8, !dbg !280
  %pos32 = load i64, ptr %pos, align 8, !dbg !280
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !280
  store i64 %pos32, ptr %field33, align 8, !dbg !280
  %TYPE_I6434 = load i64, ptr @TYPE_I64, align 8, !dbg !280
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !280
  store i64 %TYPE_I6434, ptr %field35, align 8, !dbg !280
  %struct.i6436 = ptrtoint ptr %struct27 to i64, !dbg !280
  %call37 = call i64 @List.push(i64 %fields26, i64 %struct.i6436), !dbg !280
  %i38 = load i64, ptr %i23, align 8, !dbg !281
  %add = add i64 %i38, 1, !dbg !281
  store i64 %add, ptr %i23, align 8, !dbg !281
  br label %while.cond, !dbg !281

while.end:                                        ; preds = %while.cond
  %fields39 = load i64, ptr %fields, align 8, !dbg !281
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !281
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !281
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field41, align 8, !dbg !281
  %pos42 = load i64, ptr %pos, align 8, !dbg !281
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !281
  store i64 %pos42, ptr %field43, align 8, !dbg !281
  %TYPE_I6444 = load i64, ptr @TYPE_I64, align 8, !dbg !281
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !281
  store i64 %TYPE_I6444, ptr %field45, align 8, !dbg !281
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !281
  %call47 = call i64 @List.push(i64 %fields39, i64 %struct.i6446), !dbg !281
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !282
  %fn_name49 = load ptr, ptr %fn_name, align 8, !dbg !282
  %v.i64 = ptrtoint ptr %fn_name49 to i64, !dbg !282
  %a.ptr50 = inttoptr i64 %v.i64 to ptr, !dbg !282
  %call51 = call ptr @frame_struct_name(ptr %a.ptr50), !dbg !282
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !282
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !282
  store i64 %r.nat52, ptr %field53, align 8, !dbg !282
  %pos54 = load i64, ptr %pos, align 8, !dbg !282
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !282
  store i64 %pos54, ptr %field55, align 8, !dbg !282
  %fields56 = load i64, ptr %fields, align 8, !dbg !282
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !282
  store i64 %fields56, ptr %field57, align 8, !dbg !282
  %call58 = call i64 @List.new(), !dbg !282
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !282
  store i64 %call58, ptr %field59, align 8, !dbg !282
  %fd60 = load i64, ptr %fd, align 8, !dbg !282
  %call61 = call i64 @FnDecl.__field_get_is_pub(i64 %fd60), !dbg !282
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 4, !dbg !282
  store i64 %call61, ptr %field62, align 8, !dbg !282
  %struct.i6463 = ptrtoint ptr %struct48 to i64, !dbg !282
  %enum.ptr64 = call ptr @HirDecl.Struct(i64 %struct.i6463), !dbg !282
  %enum.i6465 = ptrtoint ptr %enum.ptr64 to i64, !dbg !282
  %ret.ptr = inttoptr i64 %enum.i6465 to ptr, !dbg !282
  ret ptr %ret.ptr, !dbg !282
}

declare ptr @Type.Prim(i64)

declare i64 @List.push(i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

declare ptr @HirDecl.Struct(i64)

declare i64 @FnDecl.__field_get_is_pub(i64)

define internal i64 @build_ctor_fn(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !283 {
entry:
  %ctx = alloca ptr, align 8, !dbg !282
  store ptr %0, ptr %ctx, align 8, !dbg !282
  %fn_name = alloca ptr, align 8, !dbg !282
  store ptr %1, ptr %fn_name, align 8, !dbg !282
  %fd = alloca ptr, align 8, !dbg !282
  store ptr %2, ptr %fd, align 8, !dbg !282
  %await_count = alloca i64, align 8, !dbg !282
  store i64 %3, ptr %await_count, align 8, !dbg !282
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !307
  %v.i64 = ptrtoint ptr %fn_name1 to i64, !dbg !307
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !307
  %call = call ptr @frame_struct_name(ptr %a.ptr), !dbg !307
  %r.nat = ptrtoint ptr %call to i64, !dbg !307
  %frame_name = alloca i64, align 8, !dbg !307
  store i64 %r.nat, ptr %frame_name, align 8, !dbg !307
    #dbg_declare(ptr %frame_name, !285, !DIExpression(), !308)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !309
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !309
  store i64 %r.nat, ptr %field, align 8, !dbg !309
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !309
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !309
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !309
  %frame_ty = alloca i64, align 8, !dbg !309
  store i64 %enum.i64, ptr %frame_ty, align 8, !dbg !309
    #dbg_declare(ptr %frame_ty, !286, !DIExpression(), !310)
  %fd2 = load i64, ptr %fd, align 8, !dbg !311
  %call3 = call i64 @FnDecl.__field_get_pos(i64 %fd2), !dbg !311
  %pos = alloca i64, align 8, !dbg !311
  store i64 %call3, ptr %pos, align 8, !dbg !311
    #dbg_declare(ptr %pos, !287, !DIExpression(), !312)
  %fd4 = load i64, ptr %fd, align 8, !dbg !313
  %call5 = call i64 @FnDecl.__field_get_params(i64 %fd4), !dbg !313
  %fd_params = alloca i64, align 8, !dbg !313
  store i64 %call5, ptr %fd_params, align 8, !dbg !313
    #dbg_declare(ptr %fd_params, !288, !DIExpression(), !314)
  %fd6 = load i64, ptr %fd, align 8, !dbg !315
  %call7 = call i64 @FnDecl.__field_get_is_pub(i64 %fd6), !dbg !315
  %fd_is_pub = alloca i64, align 8, !dbg !315
  store i64 %call7, ptr %fd_is_pub, align 8, !dbg !315
    #dbg_declare(ptr %fd_is_pub, !289, !DIExpression(), !316)
  %params = alloca i64, align 8, !dbg !317
  %call8 = call i64 @List.new(), !dbg !317
  store i64 %call8, ptr %params, align 8, !dbg !317
    #dbg_declare(ptr %params, !290, !DIExpression(), !318)
  %len = call i64 @List.len(i64 %call5), !dbg !319
  %__iter_i = alloca i64, align 8, !dbg !319
  %p = alloca i64, align 8, !dbg !319
  store i64 0, ptr %__iter_i, align 8, !dbg !319
  br label %iter.cond, !dbg !319

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !319
  %cmp = icmp slt i64 %i, %len, !dbg !319
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !319

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !319
  %elem = call i64 @List.__index(i64 %call5, i64 %i.cur), !dbg !319
  store i64 %elem, ptr %p, align 8, !dbg !319
  %ctx9 = load ptr, ptr %ctx, align 8, !dbg !320
  %v.i6410 = ptrtoint ptr %ctx9 to i64, !dbg !320
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !320
  %call12 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr11), !dbg !320
  %pid = alloca i64, align 8, !dbg !320
  store i64 %call12, ptr %pid, align 8, !dbg !320
    #dbg_declare(ptr %pid, !291, !DIExpression(), !321)
  %p13 = load i64, ptr %p, align 8, !dbg !322
  %call14 = call i64 @Param.__field_get_name(i64 %p13), !dbg !322
  %pname = alloca i64, align 8, !dbg !322
  store i64 %call14, ptr %pname, align 8, !dbg !322
    #dbg_declare(ptr %pname, !292, !DIExpression(), !323)
  %p15 = load i64, ptr %p, align 8, !dbg !324
  %call16 = call i64 @Param.__field_get_pos(i64 %p15), !dbg !324
  %ppos = alloca i64, align 8, !dbg !324
  store i64 %call16, ptr %ppos, align 8, !dbg !324
    #dbg_declare(ptr %ppos, !293, !DIExpression(), !325)
  %params17 = load i64, ptr %params, align 8, !dbg !324
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !324
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !324
  store i64 %call14, ptr %field19, align 8, !dbg !324
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !324
  store i64 %call12, ptr %field20, align 8, !dbg !324
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !324
  store i64 %call16, ptr %field21, align 8, !dbg !324
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !324
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 3, !dbg !324
  store i64 %TYPE_I64, ptr %field22, align 8, !dbg !324
  %struct.i6423 = ptrtoint ptr %struct18 to i64, !dbg !324
  %call24 = call i64 @List.push(i64 %params17, i64 %struct.i6423), !dbg !324
  br label %iter.inc, !dbg !324

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !324
  %i.next = add i64 %i.inc, 1, !dbg !324
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !324
  br label %iter.cond, !dbg !324

iter.end:                                         ; preds = %iter.cond
  %field_inits = alloca i64, align 8, !dbg !326
  %call25 = call i64 @List.new(), !dbg !326
  store i64 %call25, ptr %field_inits, align 8, !dbg !326
    #dbg_declare(ptr %field_inits, !294, !DIExpression(), !327)
  %ctx26 = load ptr, ptr %ctx, align 8, !dbg !328
  %v.i6427 = ptrtoint ptr %ctx26 to i64, !dbg !328
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !328
  %call29 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr28), !dbg !328
  %struct30 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !328
  %field31 = getelementptr inbounds nuw { i64 }, ptr %struct30, i32 0, i32 0, !dbg !328
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field31, align 8, !dbg !328
  %struct.i6432 = ptrtoint ptr %struct30 to i64, !dbg !328
  %enum.ptr33 = call ptr @Type.Prim(i64 %struct.i6432), !dbg !328
  %enum.i6434 = ptrtoint ptr %enum.ptr33 to i64, !dbg !328
  %call35 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call29, i64 %enum.i6434, i64 %call3), !dbg !328
  %sm_callee = alloca i64, align 8, !dbg !328
  store i64 %call35, ptr %sm_callee, align 8, !dbg !328
    #dbg_declare(ptr %sm_callee, !295, !DIExpression(), !329)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !330
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !330
  store i64 %call35, ptr %field37, align 8, !dbg !330
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !330
  store i64 %call3, ptr %field38, align 8, !dbg !330
  %call39 = call i64 @List.new(), !dbg !330
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !330
  store i64 %call39, ptr %field40, align 8, !dbg !330
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !330
  %field42 = getelementptr inbounds nuw { i64 }, ptr %struct41, i32 0, i32 0, !dbg !330
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !330
  %struct.i6443 = ptrtoint ptr %struct41 to i64, !dbg !330
  %enum.ptr44 = call ptr @Type.Prim(i64 %struct.i6443), !dbg !330
  %enum.i6445 = ptrtoint ptr %enum.ptr44 to i64, !dbg !330
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !330
  store i64 %enum.i6445, ptr %field46, align 8, !dbg !330
  %struct.i6447 = ptrtoint ptr %struct36 to i64, !dbg !330
  %enum.ptr48 = call ptr @HirExpr.Call(i64 %struct.i6447), !dbg !330
  %enum.i6449 = ptrtoint ptr %enum.ptr48 to i64, !dbg !330
  %sm_call = alloca i64, align 8, !dbg !330
  store i64 %enum.i6449, ptr %sm_call, align 8, !dbg !330
    #dbg_declare(ptr %sm_call, !296, !DIExpression(), !331)
  %field_inits50 = load i64, ptr %field_inits, align 8, !dbg !330
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !330
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !330
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field52, align 8, !dbg !330
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !330
  store i64 %call3, ptr %field53, align 8, !dbg !330
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct51, i32 0, i32 2, !dbg !330
  store i64 %enum.i6449, ptr %field54, align 8, !dbg !330
  %struct.i6455 = ptrtoint ptr %struct51 to i64, !dbg !330
  %call56 = call i64 @List.push(i64 %field_inits50, i64 %struct.i6455), !dbg !330
  %pi = alloca i64, align 8, !dbg !332
  store i64 0, ptr %pi, align 8, !dbg !332
    #dbg_declare(ptr %pi, !297, !DIExpression(), !333)
  %len57 = call i64 @List.len(i64 %call5), !dbg !334
  %__iter_i58 = alloca i64, align 8, !dbg !334
  %p59 = alloca i64, align 8, !dbg !334
  store i64 0, ptr %__iter_i58, align 8, !dbg !334
  br label %iter.cond60, !dbg !334

iter.cond60:                                      ; preds = %iter.inc62, %iter.end
  %i64 = load i64, ptr %__iter_i58, align 8, !dbg !334
  %cmp65 = icmp slt i64 %i64, %len57, !dbg !334
  br i1 %cmp65, label %iter.body61, label %iter.end63, !dbg !334

iter.body61:                                      ; preds = %iter.cond60
  %i.cur66 = load i64, ptr %__iter_i58, align 8, !dbg !334
  %elem67 = call i64 @List.__index(i64 %call5, i64 %i.cur66), !dbg !334
  store i64 %elem67, ptr %p59, align 8, !dbg !334
  %p68 = load i64, ptr %p59, align 8, !dbg !335
  %call69 = call i64 @Param.__field_get_name(i64 %p68), !dbg !335
  %pname70 = alloca i64, align 8, !dbg !335
  store i64 %call69, ptr %pname70, align 8, !dbg !335
    #dbg_declare(ptr %pname70, !298, !DIExpression(), !336)
  %params71 = load i64, ptr %params, align 8, !dbg !337
  %pi72 = load i64, ptr %pi, align 8, !dbg !337
  %idx = call i64 @List.__index(i64 %params71, i64 %pi72), !dbg !337
  %param_entry = alloca i64, align 8, !dbg !337
  store i64 %idx, ptr %param_entry, align 8, !dbg !337
    #dbg_declare(ptr %param_entry, !299, !DIExpression(), !338)
  %call73 = call i64 @HirParam.__field_get_id(i64 %idx), !dbg !339
  %pid74 = alloca i64, align 8, !dbg !339
  store i64 %call73, ptr %pid74, align 8, !dbg !339
    #dbg_declare(ptr %pid74, !300, !DIExpression(), !340)
  %call75 = call i64 @HirParam.__field_get_pos(i64 %idx), !dbg !341
  %ppos76 = alloca i64, align 8, !dbg !341
  store i64 %call75, ptr %ppos76, align 8, !dbg !341
    #dbg_declare(ptr %ppos76, !301, !DIExpression(), !342)
  %TYPE_I6477 = load i64, ptr @TYPE_I64, align 8, !dbg !343
  %call78 = call i64 @hir_ident(i64 %call69, i64 %call73, i64 %TYPE_I6477, i64 %call75), !dbg !343
  %arg_ref = alloca i64, align 8, !dbg !343
  store i64 %call78, ptr %arg_ref, align 8, !dbg !343
    #dbg_declare(ptr %arg_ref, !302, !DIExpression(), !344)
  %field_inits79 = load i64, ptr %field_inits, align 8, !dbg !343
  %struct80 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !343
  %a.ptr81 = inttoptr i64 %call69 to ptr, !dbg !343
  %call82 = call ptr @arg_field_name(ptr %a.ptr81), !dbg !343
  %r.nat83 = ptrtoint ptr %call82 to i64, !dbg !343
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct80, i32 0, i32 0, !dbg !343
  store i64 %r.nat83, ptr %field84, align 8, !dbg !343
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct80, i32 0, i32 1, !dbg !343
  store i64 %call75, ptr %field85, align 8, !dbg !343
  %field86 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct80, i32 0, i32 2, !dbg !343
  store i64 %call78, ptr %field86, align 8, !dbg !343
  %struct.i6487 = ptrtoint ptr %struct80 to i64, !dbg !343
  %call88 = call i64 @List.push(i64 %field_inits79, i64 %struct.i6487), !dbg !343
  %pi89 = load i64, ptr %pi, align 8, !dbg !345
  %add = add i64 %pi89, 1, !dbg !345
  store i64 %add, ptr %pi, align 8, !dbg !345
  br label %iter.inc62, !dbg !345

iter.inc62:                                       ; preds = %iter.body61
  %i.inc90 = load i64, ptr %__iter_i58, align 8, !dbg !345
  %i.next91 = add i64 %i.inc90, 1, !dbg !345
  store i64 %i.next91, ptr %__iter_i58, align 8, !dbg !345
  br label %iter.cond60, !dbg !345

iter.end63:                                       ; preds = %iter.cond60
  %ai = alloca i64, align 8, !dbg !346
  store i64 0, ptr %ai, align 8, !dbg !346
    #dbg_declare(ptr %ai, !303, !DIExpression(), !347)
  br label %while.cond, !dbg !348

while.cond:                                       ; preds = %while.body, %iter.end63
  %ai92 = load i64, ptr %ai, align 8, !dbg !348
  %await_count93 = load i64, ptr %await_count, align 8, !dbg !348
  %lt = icmp slt i64 %ai92, %await_count93, !dbg !348
  %lt.i64 = zext i1 %lt to i64, !dbg !348
  %cond = trunc i64 %lt.i64 to i1, !dbg !348
  br i1 %cond, label %while.body, label %while.end, !dbg !348

while.body:                                       ; preds = %while.cond
  %field_inits94 = load i64, ptr %field_inits, align 8, !dbg !348
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %ai96 = load i64, ptr %ai, align 8, !dbg !348
  %call97 = call ptr @pollable_field_name(i64 %ai96), !dbg !348
  %r.nat98 = ptrtoint ptr %call97 to i64, !dbg !348
  %field99 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !348
  store i64 %r.nat98, ptr %field99, align 8, !dbg !348
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !348
  store i64 %call3, ptr %field100, align 8, !dbg !348
  %TYPE_I64101 = load i64, ptr @TYPE_I64, align 8, !dbg !348
  %call102 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64101, i64 %call3), !dbg !348
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !348
  store i64 %call102, ptr %field103, align 8, !dbg !348
  %struct.i64104 = ptrtoint ptr %struct95 to i64, !dbg !348
  %call105 = call i64 @List.push(i64 %field_inits94, i64 %struct.i64104), !dbg !348
  %ai106 = load i64, ptr %ai, align 8, !dbg !349
  %add107 = add i64 %ai106, 1, !dbg !349
  store i64 %add107, ptr %ai, align 8, !dbg !349
  br label %while.cond, !dbg !349

while.end:                                        ; preds = %while.cond
  %field_inits108 = load i64, ptr %field_inits, align 8, !dbg !349
  %struct109 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !349
  %field110 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct109, i32 0, i32 0, !dbg !349
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field110, align 8, !dbg !349
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct109, i32 0, i32 1, !dbg !349
  store i64 %call3, ptr %field111, align 8, !dbg !349
  %TYPE_I64112 = load i64, ptr @TYPE_I64, align 8, !dbg !349
  %call113 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64112, i64 %call3), !dbg !349
  %field114 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct109, i32 0, i32 2, !dbg !349
  store i64 %call113, ptr %field114, align 8, !dbg !349
  %struct.i64115 = ptrtoint ptr %struct109 to i64, !dbg !349
  %call116 = call i64 @List.push(i64 %field_inits108, i64 %struct.i64115), !dbg !349
  %struct117 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !350
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 0, !dbg !350
  store i64 %r.nat, ptr %field118, align 8, !dbg !350
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 1, !dbg !350
  store i64 %call3, ptr %field119, align 8, !dbg !350
  %field_inits120 = load i64, ptr %field_inits, align 8, !dbg !350
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 2, !dbg !350
  store i64 %field_inits120, ptr %field121, align 8, !dbg !350
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 3, !dbg !350
  store i64 %enum.i64, ptr %field122, align 8, !dbg !350
  %struct.i64123 = ptrtoint ptr %struct117 to i64, !dbg !350
  %enum.ptr124 = call ptr @HirExpr.StructLit(i64 %struct.i64123), !dbg !350
  %enum.i64125 = ptrtoint ptr %enum.ptr124 to i64, !dbg !350
  %struct_lit = alloca i64, align 8, !dbg !350
  store i64 %enum.i64125, ptr %struct_lit, align 8, !dbg !350
    #dbg_declare(ptr %struct_lit, !304, !DIExpression(), !351)
  %body_stmts = alloca i64, align 8, !dbg !352
  %call126 = call i64 @List.new(), !dbg !352
  store i64 %call126, ptr %body_stmts, align 8, !dbg !352
    #dbg_declare(ptr %body_stmts, !305, !DIExpression(), !353)
  %body_stmts127 = load i64, ptr %body_stmts, align 8, !dbg !352
  %struct128 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %field129 = getelementptr inbounds nuw { i64, i64 }, ptr %struct128, i32 0, i32 0, !dbg !352
  store i64 %call3, ptr %field129, align 8, !dbg !352
  %tag = call i64 @Option.Some(), !dbg !352
  %shl = shl i64 %enum.i64125, 8, !dbg !352
  %enum = or i64 %shl, %tag, !dbg !352
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %struct128, i32 0, i32 1, !dbg !352
  store i64 %enum, ptr %field130, align 8, !dbg !352
  %struct.i64131 = ptrtoint ptr %struct128 to i64, !dbg !352
  %enum.ptr132 = call ptr @HirStmt.Return(i64 %struct.i64131), !dbg !352
  %enum.i64133 = ptrtoint ptr %enum.ptr132 to i64, !dbg !352
  %call134 = call i64 @List.push(i64 %body_stmts127, i64 %enum.i64133), !dbg !352
  %struct135 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !354
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 0, !dbg !354
  store i64 %call3, ptr %field136, align 8, !dbg !354
  %body_stmts137 = load i64, ptr %body_stmts, align 8, !dbg !354
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 1, !dbg !354
  store i64 %body_stmts137, ptr %field138, align 8, !dbg !354
  %etag = call i64 @Option.None(), !dbg !354
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 2, !dbg !354
  store i64 %etag, ptr %field139, align 8, !dbg !354
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 3, !dbg !354
  store i64 %enum.i64, ptr %field140, align 8, !dbg !354
  %struct.i64141 = ptrtoint ptr %struct135 to i64, !dbg !354
  %body = alloca i64, align 8, !dbg !354
  store i64 %struct.i64141, ptr %body, align 8, !dbg !354
    #dbg_declare(ptr %body, !306, !DIExpression(), !355)
  %struct142 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %fn_name143 = load ptr, ptr %fn_name, align 8, !dbg !356
  %v.i64144 = ptrtoint ptr %fn_name143 to i64, !dbg !356
  %a.ptr145 = inttoptr i64 %v.i64144 to ptr, !dbg !356
  %call146 = call ptr @ctor_fn_name(ptr %a.ptr145), !dbg !356
  %r.nat147 = ptrtoint ptr %call146 to i64, !dbg !356
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 0, !dbg !356
  store i64 %r.nat147, ptr %field148, align 8, !dbg !356
  %ctx149 = load ptr, ptr %ctx, align 8, !dbg !356
  %v.i64150 = ptrtoint ptr %ctx149 to i64, !dbg !356
  %a.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !356
  %call152 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr151), !dbg !356
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 1, !dbg !356
  store i64 %call152, ptr %field153, align 8, !dbg !356
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 2, !dbg !356
  store i64 %call3, ptr %field154, align 8, !dbg !356
  %params155 = load i64, ptr %params, align 8, !dbg !356
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 3, !dbg !356
  store i64 %params155, ptr %field156, align 8, !dbg !356
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 4, !dbg !356
  store i64 %enum.i64, ptr %field157, align 8, !dbg !356
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 5, !dbg !356
  store i64 %struct.i64141, ptr %field158, align 8, !dbg !356
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 6, !dbg !356
  store i64 %call7, ptr %field159, align 8, !dbg !356
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 7, !dbg !356
  store i64 0, ptr %field160, align 8, !dbg !356
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 8, !dbg !356
  store i64 %r.nat, ptr %field161, align 8, !dbg !356
  %struct.i64162 = ptrtoint ptr %struct142 to i64, !dbg !356
  ret i64 %struct.i64162, !dbg !356
}

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @hir_ident(i64, i64, i64, i64)

declare ptr @HirExpr.Call(i64)

declare i64 @HirParam.__field_get_id(i64)

declare i64 @HirParam.__field_get_pos(i64)

declare i64 @hir_int_lit(i64, i64, i64)

declare ptr @HirExpr.StructLit(i64)

declare ptr @HirStmt.Return(i64)

define internal ptr @build_poll_fn(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !357 {
entry:
  %ctx = alloca ptr, align 8, !dbg !356
  store ptr %0, ptr %ctx, align 8, !dbg !356
  %fn_name = alloca ptr, align 8, !dbg !356
  store ptr %1, ptr %fn_name, align 8, !dbg !356
  %fd = alloca ptr, align 8, !dbg !356
  store ptr %2, ptr %fd, align 8, !dbg !356
  %await_count = alloca i64, align 8, !dbg !356
  store i64 %3, ptr %await_count, align 8, !dbg !356
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !374
  %v.i64 = ptrtoint ptr %fn_name1 to i64, !dbg !374
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !374
  %call = call ptr @frame_struct_name(ptr %a.ptr), !dbg !374
  %r.nat = ptrtoint ptr %call to i64, !dbg !374
  %frame_name = alloca i64, align 8, !dbg !374
  store i64 %r.nat, ptr %frame_name, align 8, !dbg !374
    #dbg_declare(ptr %frame_name, !359, !DIExpression(), !375)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !376
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !376
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !376
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !376
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !376
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !376
  %poll_result_ty = alloca i64, align 8, !dbg !376
  store i64 %enum.i64, ptr %poll_result_ty, align 8, !dbg !376
    #dbg_declare(ptr %poll_result_ty, !360, !DIExpression(), !377)
  %fd2 = load i64, ptr %fd, align 8, !dbg !378
  %call3 = call i64 @FnDecl.__field_get_pos(i64 %fd2), !dbg !378
  %pos = alloca i64, align 8, !dbg !378
  store i64 %call3, ptr %pos, align 8, !dbg !378
    #dbg_declare(ptr %pos, !361, !DIExpression(), !379)
  %fd4 = load i64, ptr %fd, align 8, !dbg !380
  %call5 = call i64 @FnDecl.__field_get_is_pub(i64 %fd4), !dbg !380
  %fd_is_pub = alloca i64, align 8, !dbg !380
  store i64 %call5, ptr %fd_is_pub, align 8, !dbg !380
    #dbg_declare(ptr %fd_is_pub, !362, !DIExpression(), !381)
  %params = alloca i64, align 8, !dbg !382
  %call6 = call i64 @List.new(), !dbg !382
  store i64 %call6, ptr %params, align 8, !dbg !382
    #dbg_declare(ptr %params, !363, !DIExpression(), !383)
  %ctx7 = load ptr, ptr %ctx, align 8, !dbg !384
  %v.i648 = ptrtoint ptr %ctx7 to i64, !dbg !384
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !384
  %call10 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr9), !dbg !384
  %frame_pid = alloca i64, align 8, !dbg !384
  store i64 %call10, ptr %frame_pid, align 8, !dbg !384
    #dbg_declare(ptr %frame_pid, !364, !DIExpression(), !385)
  %params11 = load i64, ptr %params, align 8, !dbg !384
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !384
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !384
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !384
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !384
  store i64 %call10, ptr %field14, align 8, !dbg !384
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 2, !dbg !384
  store i64 %call3, ptr %field15, align 8, !dbg !384
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !384
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 3, !dbg !384
  store i64 %TYPE_I64, ptr %field16, align 8, !dbg !384
  %struct.i6417 = ptrtoint ptr %struct12 to i64, !dbg !384
  %call18 = call i64 @List.push(i64 %params11, i64 %struct.i6417), !dbg !384
  %ctx19 = load ptr, ptr %ctx, align 8, !dbg !386
  %v.i6420 = ptrtoint ptr %ctx19 to i64, !dbg !386
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !386
  %call22 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr21), !dbg !386
  %waker_pid = alloca i64, align 8, !dbg !386
  store i64 %call22, ptr %waker_pid, align 8, !dbg !386
    #dbg_declare(ptr %waker_pid, !365, !DIExpression(), !387)
  %params23 = load i64, ptr %params, align 8, !dbg !386
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !386
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !386
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !386
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !386
  store i64 %call22, ptr %field26, align 8, !dbg !386
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !386
  store i64 %call3, ptr %field27, align 8, !dbg !386
  %TYPE_I6428 = load i64, ptr @TYPE_I64, align 8, !dbg !386
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 3, !dbg !386
  store i64 %TYPE_I6428, ptr %field29, align 8, !dbg !386
  %struct.i6430 = ptrtoint ptr %struct24 to i64, !dbg !386
  %call31 = call i64 @List.push(i64 %params23, i64 %struct.i6430), !dbg !386
  %cases = alloca i64, align 8, !dbg !388
  %call32 = call i64 @List.new(), !dbg !388
  store i64 %call32, ptr %cases, align 8, !dbg !388
    #dbg_declare(ptr %cases, !366, !DIExpression(), !389)
  %blocks = alloca i64, align 8, !dbg !390
  %call33 = call i64 @List.new(), !dbg !390
  store i64 %call33, ptr %blocks, align 8, !dbg !390
    #dbg_declare(ptr %blocks, !367, !DIExpression(), !391)
  %cases34 = load i64, ptr %cases, align 8, !dbg !390
  %call35 = call i64 @List.push(i64 %cases34, i64 0), !dbg !390
  %blocks36 = load i64, ptr %blocks, align 8, !dbg !390
  %call37 = call i64 @hir_block_empty(i64 %call3), !dbg !390
  %call38 = call i64 @List.push(i64 %blocks36, i64 %call37), !dbg !390
  %k = alloca i64, align 8, !dbg !392
  store i64 1, ptr %k, align 8, !dbg !392
    #dbg_declare(ptr %k, !368, !DIExpression(), !393)
  br label %while.cond, !dbg !394

while.cond:                                       ; preds = %while.body, %entry
  %k39 = load i64, ptr %k, align 8, !dbg !394
  %await_count40 = load i64, ptr %await_count, align 8, !dbg !394
  %le = icmp sle i64 %k39, %await_count40, !dbg !394
  %le.i64 = zext i1 %le to i64, !dbg !394
  %cond = trunc i64 %le.i64 to i1, !dbg !394
  br i1 %cond, label %while.body, label %while.end, !dbg !394

while.body:                                       ; preds = %while.cond
  %stmts = alloca i64, align 8, !dbg !395
  %call41 = call i64 @List.new(), !dbg !395
  store i64 %call41, ptr %stmts, align 8, !dbg !395
    #dbg_declare(ptr %stmts, !369, !DIExpression(), !396)
  %stmts42 = load i64, ptr %stmts, align 8, !dbg !395
  %struct43 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !395
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 0, !dbg !395
  store i64 %call3, ptr %field44, align 8, !dbg !395
  %k45 = load i64, ptr %k, align 8, !dbg !395
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 1, !dbg !395
  store i64 %k45, ptr %field46, align 8, !dbg !395
  %k47 = load i64, ptr %k, align 8, !dbg !395
  %sub = sub i64 %k47, 1, !dbg !395
  %call48 = call ptr @pollable_field_name(i64 %sub), !dbg !395
  %r.nat49 = ptrtoint ptr %call48 to i64, !dbg !395
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 2, !dbg !395
  store i64 %r.nat49, ptr %field50, align 8, !dbg !395
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 3, !dbg !395
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field51, align 8, !dbg !395
  %k52 = load i64, ptr %k, align 8, !dbg !395
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 4, !dbg !395
  store i64 %k52, ptr %field53, align 8, !dbg !395
  %struct.i6454 = ptrtoint ptr %struct43 to i64, !dbg !395
  %enum.ptr55 = call ptr @HirStmt.AwaitPoint(i64 %struct.i6454), !dbg !395
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !395
  %call57 = call i64 @List.push(i64 %stmts42, i64 %enum.i6456), !dbg !395
  %stmts58 = load i64, ptr %stmts, align 8, !dbg !395
  %struct59 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !395
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct59, i32 0, i32 0, !dbg !395
  store i64 %call3, ptr %field60, align 8, !dbg !395
  %k61 = load i64, ptr %k, align 8, !dbg !395
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %struct59, i32 0, i32 1, !dbg !395
  store i64 %k61, ptr %field62, align 8, !dbg !395
  %struct.i6463 = ptrtoint ptr %struct59 to i64, !dbg !395
  %enum.ptr64 = call ptr @HirStmt.Suspend(i64 %struct.i6463), !dbg !395
  %enum.i6465 = ptrtoint ptr %enum.ptr64 to i64, !dbg !395
  %call66 = call i64 @List.push(i64 %stmts58, i64 %enum.i6465), !dbg !395
  %stmts67 = load i64, ptr %stmts, align 8, !dbg !395
  %struct68 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !395
  %field69 = getelementptr inbounds nuw { i64, i64 }, ptr %struct68, i32 0, i32 0, !dbg !395
  store i64 %call3, ptr %field69, align 8, !dbg !395
  %k70 = load i64, ptr %k, align 8, !dbg !395
  %field71 = getelementptr inbounds nuw { i64, i64 }, ptr %struct68, i32 0, i32 1, !dbg !395
  store i64 %k70, ptr %field71, align 8, !dbg !395
  %struct.i6472 = ptrtoint ptr %struct68 to i64, !dbg !395
  %enum.ptr73 = call ptr @HirStmt.Resume(i64 %struct.i6472), !dbg !395
  %enum.i6474 = ptrtoint ptr %enum.ptr73 to i64, !dbg !395
  %call75 = call i64 @List.push(i64 %stmts67, i64 %enum.i6474), !dbg !395
  %cases76 = load i64, ptr %cases, align 8, !dbg !395
  %k77 = load i64, ptr %k, align 8, !dbg !395
  %call78 = call i64 @List.push(i64 %cases76, i64 %k77), !dbg !395
  %blocks79 = load i64, ptr %blocks, align 8, !dbg !395
  %struct80 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !395
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 0, !dbg !395
  store i64 %call3, ptr %field81, align 8, !dbg !395
  %stmts82 = load i64, ptr %stmts, align 8, !dbg !395
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 1, !dbg !395
  store i64 %stmts82, ptr %field83, align 8, !dbg !395
  %etag = call i64 @Option.None(), !dbg !395
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 2, !dbg !395
  store i64 %etag, ptr %field84, align 8, !dbg !395
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !395
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 3, !dbg !395
  store i64 %TYPE_VOID, ptr %field85, align 8, !dbg !395
  %struct.i6486 = ptrtoint ptr %struct80 to i64, !dbg !395
  %call87 = call i64 @List.push(i64 %blocks79, i64 %struct.i6486), !dbg !395
  %k88 = load i64, ptr %k, align 8, !dbg !397
  %add = add i64 %k88, 1, !dbg !397
  store i64 %add, ptr %k, align 8, !dbg !397
  br label %while.cond, !dbg !397

while.end:                                        ; preds = %while.cond
  %body_stmts = alloca i64, align 8, !dbg !398
  %call89 = call i64 @List.new(), !dbg !398
  store i64 %call89, ptr %body_stmts, align 8, !dbg !398
    #dbg_declare(ptr %body_stmts, !370, !DIExpression(), !399)
  %body_stmts90 = load i64, ptr %body_stmts, align 8, !dbg !398
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !398
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !398
  store i64 %call3, ptr %field92, align 8, !dbg !398
  %cases93 = load i64, ptr %cases, align 8, !dbg !398
  %field94 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !398
  store i64 %cases93, ptr %field94, align 8, !dbg !398
  %blocks95 = load i64, ptr %blocks, align 8, !dbg !398
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !398
  store i64 %blocks95, ptr %field96, align 8, !dbg !398
  %struct.i6497 = ptrtoint ptr %struct91 to i64, !dbg !398
  %enum.ptr98 = call ptr @HirStmt.EntrySwitch(i64 %struct.i6497), !dbg !398
  %enum.i6499 = ptrtoint ptr %enum.ptr98 to i64, !dbg !398
  %call100 = call i64 @List.push(i64 %body_stmts90, i64 %enum.i6499), !dbg !398
  %ctx101 = load ptr, ptr %ctx, align 8, !dbg !400
  %v.i64102 = ptrtoint ptr %ctx101 to i64, !dbg !400
  %a.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !400
  %call104 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr103), !dbg !400
  %call105 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call104, i64 %enum.i64, i64 %call3), !dbg !400
  %pending_callee = alloca i64, align 8, !dbg !400
  store i64 %call105, ptr %pending_callee, align 8, !dbg !400
    #dbg_declare(ptr %pending_callee, !371, !DIExpression(), !401)
  %struct106 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !402
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 0, !dbg !402
  store i64 %call105, ptr %field107, align 8, !dbg !402
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 1, !dbg !402
  store i64 %call3, ptr %field108, align 8, !dbg !402
  %call109 = call i64 @List.new(), !dbg !402
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 2, !dbg !402
  store i64 %call109, ptr %field110, align 8, !dbg !402
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct106, i32 0, i32 3, !dbg !402
  store i64 %enum.i64, ptr %field111, align 8, !dbg !402
  %struct.i64112 = ptrtoint ptr %struct106 to i64, !dbg !402
  %enum.ptr113 = call ptr @HirExpr.Call(i64 %struct.i64112), !dbg !402
  %enum.i64114 = ptrtoint ptr %enum.ptr113 to i64, !dbg !402
  %pending_call = alloca i64, align 8, !dbg !402
  store i64 %enum.i64114, ptr %pending_call, align 8, !dbg !402
    #dbg_declare(ptr %pending_call, !372, !DIExpression(), !403)
  %body_stmts115 = load i64, ptr %body_stmts, align 8, !dbg !402
  %struct116 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !402
  %field117 = getelementptr inbounds nuw { i64, i64 }, ptr %struct116, i32 0, i32 0, !dbg !402
  store i64 %call3, ptr %field117, align 8, !dbg !402
  %tag = call i64 @Option.Some(), !dbg !402
  %shl = shl i64 %enum.i64114, 8, !dbg !402
  %enum = or i64 %shl, %tag, !dbg !402
  %field118 = getelementptr inbounds nuw { i64, i64 }, ptr %struct116, i32 0, i32 1, !dbg !402
  store i64 %enum, ptr %field118, align 8, !dbg !402
  %struct.i64119 = ptrtoint ptr %struct116 to i64, !dbg !402
  %enum.ptr120 = call ptr @HirStmt.Return(i64 %struct.i64119), !dbg !402
  %enum.i64121 = ptrtoint ptr %enum.ptr120 to i64, !dbg !402
  %call122 = call i64 @List.push(i64 %body_stmts115, i64 %enum.i64121), !dbg !402
  %struct123 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !404
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 0, !dbg !404
  store i64 %call3, ptr %field124, align 8, !dbg !404
  %body_stmts125 = load i64, ptr %body_stmts, align 8, !dbg !404
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 1, !dbg !404
  store i64 %body_stmts125, ptr %field126, align 8, !dbg !404
  %etag127 = call i64 @Option.None(), !dbg !404
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 2, !dbg !404
  store i64 %etag127, ptr %field128, align 8, !dbg !404
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 3, !dbg !404
  store i64 %enum.i64, ptr %field129, align 8, !dbg !404
  %struct.i64130 = ptrtoint ptr %struct123 to i64, !dbg !404
  %body = alloca i64, align 8, !dbg !404
  store i64 %struct.i64130, ptr %body, align 8, !dbg !404
    #dbg_declare(ptr %body, !373, !DIExpression(), !405)
  %struct131 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !406
  %fn_name132 = load ptr, ptr %fn_name, align 8, !dbg !406
  %v.i64133 = ptrtoint ptr %fn_name132 to i64, !dbg !406
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !406
  %call135 = call ptr @poll_fn_name(ptr %a.ptr134), !dbg !406
  %r.nat136 = ptrtoint ptr %call135 to i64, !dbg !406
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 0, !dbg !406
  store i64 %r.nat136, ptr %field137, align 8, !dbg !406
  %ctx138 = load ptr, ptr %ctx, align 8, !dbg !406
  %v.i64139 = ptrtoint ptr %ctx138 to i64, !dbg !406
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !406
  %call141 = call i64 @AsyncLowerCtx.gen_id(ptr %a.ptr140), !dbg !406
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 1, !dbg !406
  store i64 %call141, ptr %field142, align 8, !dbg !406
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 2, !dbg !406
  store i64 %call3, ptr %field143, align 8, !dbg !406
  %params144 = load i64, ptr %params, align 8, !dbg !406
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 3, !dbg !406
  store i64 %params144, ptr %field145, align 8, !dbg !406
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 4, !dbg !406
  store i64 %enum.i64, ptr %field146, align 8, !dbg !406
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 5, !dbg !406
  store i64 %struct.i64130, ptr %field147, align 8, !dbg !406
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 6, !dbg !406
  store i64 %call5, ptr %field148, align 8, !dbg !406
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 7, !dbg !406
  store i64 1, ptr %field149, align 8, !dbg !406
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct131, i32 0, i32 8, !dbg !406
  store i64 %r.nat, ptr %field150, align 8, !dbg !406
  %struct.i64151 = ptrtoint ptr %struct131 to i64, !dbg !406
  %ret.ptr = inttoptr i64 %struct.i64151 to ptr, !dbg !406
  ret ptr %ret.ptr, !dbg !406
}

declare i64 @hir_block_empty(i64)

declare i64 @HirStmt.AwaitPoint(i64)

declare i64 @HirStmt.Suspend(i64)

declare i64 @HirStmt.Resume(i64)

declare i64 @HirStmt.EntrySwitch(i64)

define internal i1 @name_exists_in(ptr %0, ptr %1) !dbg !407 {
entry:
  %names = alloca ptr, align 8, !dbg !406
  store ptr %0, ptr %names, align 8, !dbg !406
  %needle = alloca ptr, align 8, !dbg !406
  store ptr %1, ptr %needle, align 8, !dbg !406
  %names1 = load i64, ptr %names, align 8, !dbg !411
  %call = call i64 @List.len(i64 %names1), !dbg !411
  %n = alloca i64, align 8, !dbg !411
  store i64 %call, ptr %n, align 8, !dbg !411
    #dbg_declare(ptr %n, !409, !DIExpression(), !412)
  %i = alloca i64, align 8, !dbg !413
  store i64 0, ptr %i, align 8, !dbg !413
    #dbg_declare(ptr %i, !410, !DIExpression(), !414)
  br label %while.cond, !dbg !415

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !415
  %lt = icmp slt i64 %i2, %call, !dbg !415
  %lt.i64 = zext i1 %lt to i64, !dbg !415
  %cond = trunc i64 %lt.i64 to i1, !dbg !415
  br i1 %cond, label %while.body, label %while.end, !dbg !415

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !415
  %i4 = load i64, ptr %i, align 8, !dbg !415
  %idx = call i64 @List.__index(i64 %names3, i64 %i4), !dbg !415
  %needle5 = load ptr, ptr %needle, align 8, !dbg !415
  %v.i64 = ptrtoint ptr %needle5 to i64, !dbg !415
  %call6 = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !415
  %cond7 = trunc i64 %call6 to i1, !dbg !415
  br i1 %cond7, label %then, label %else, !dbg !415

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !416

then:                                             ; preds = %while.body
  ret i1 true, !dbg !417

else:                                             ; preds = %while.body
  br label %merge, !dbg !417

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !418
  %add = add i64 %i8, 1, !dbg !418
  store i64 %add, ptr %i, align 8, !dbg !418
  br label %while.cond, !dbg !418
}

declare i64 @str_eq(ptr, ptr)

define ptr @lower_async_fn(ptr %0, ptr %1, ptr %2) !dbg !419 {
entry:
  %ctx = alloca ptr, align 8, !dbg !416
  store ptr %0, ptr %ctx, align 8, !dbg !416
  %fd = alloca ptr, align 8, !dbg !416
  store ptr %1, ptr %fd, align 8, !dbg !416
  %existing_names = alloca ptr, align 8, !dbg !416
  store ptr %2, ptr %existing_names, align 8, !dbg !416
  %fd1 = load i64, ptr %fd, align 8, !dbg !429
  %call = call i64 @FnDecl.__field_get_name(i64 %fd1), !dbg !429
  %fn_name = alloca i64, align 8, !dbg !429
  store i64 %call, ptr %fn_name, align 8, !dbg !429
    #dbg_declare(ptr %fn_name, !421, !DIExpression(), !430)
  %fd2 = load i64, ptr %fd, align 8, !dbg !431
  %call3 = call i64 @FnDecl.__field_get_body_block(i64 %fd2), !dbg !431
  %body_block = alloca i64, align 8, !dbg !431
  store i64 %call3, ptr %body_block, align 8, !dbg !431
    #dbg_declare(ptr %body_block, !422, !DIExpression(), !432)
  %fd4 = load i64, ptr %fd, align 8, !dbg !433
  %call5 = call i64 @FnDecl.__field_get_pos(i64 %fd4), !dbg !433
  %pos = alloca i64, align 8, !dbg !433
  store i64 %call5, ptr %pos, align 8, !dbg !433
    #dbg_declare(ptr %pos, !423, !DIExpression(), !434)
  %a.ptr = inttoptr i64 %call3 to ptr, !dbg !435
  %call6 = call i64 @count_awaits_in_block(ptr %a.ptr), !dbg !435
  %await_count = alloca i64, align 8, !dbg !435
  store i64 %call6, ptr %await_count, align 8, !dbg !435
    #dbg_declare(ptr %await_count, !424, !DIExpression(), !436)
  %a.ptr7 = inttoptr i64 %call to ptr, !dbg !437
  %call8 = call ptr @frame_struct_name(ptr %a.ptr7), !dbg !437
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !437
  %frame_nm = alloca i64, align 8, !dbg !437
  store i64 %r.nat, ptr %frame_nm, align 8, !dbg !437
    #dbg_declare(ptr %frame_nm, !425, !DIExpression(), !438)
  %a.ptr9 = inttoptr i64 %call to ptr, !dbg !439
  %call10 = call ptr @ctor_fn_name(ptr %a.ptr9), !dbg !439
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !439
  %ctor_nm = alloca i64, align 8, !dbg !439
  store i64 %r.nat11, ptr %ctor_nm, align 8, !dbg !439
    #dbg_declare(ptr %ctor_nm, !426, !DIExpression(), !440)
  %a.ptr12 = inttoptr i64 %call to ptr, !dbg !441
  %call13 = call ptr @poll_fn_name(ptr %a.ptr12), !dbg !441
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !441
  %poll_nm = alloca i64, align 8, !dbg !441
  store i64 %r.nat14, ptr %poll_nm, align 8, !dbg !441
    #dbg_declare(ptr %poll_nm, !427, !DIExpression(), !442)
  %existing_names15 = load i64, ptr %existing_names, align 8, !dbg !441
  %a.ptr16 = inttoptr i64 %existing_names15 to ptr, !dbg !441
  %a.ptr17 = inttoptr i64 %r.nat to ptr, !dbg !441
  %call18 = call i1 @name_exists_in(ptr %a.ptr16, ptr %a.ptr17), !dbg !441
  %p.nat = zext i1 %call18 to i64, !dbg !441
  %cond = trunc i64 %p.nat to i1, !dbg !441
  br i1 %cond, label %then, label %else, !dbg !441

then:                                             ; preds = %entry
  %ctx19 = load ptr, ptr %ctx, align 8, !dbg !441
  %v.i64 = ptrtoint ptr %ctx19 to i64, !dbg !441
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !441
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !441
  %errors = load i64, ptr %field, align 8, !dbg !441
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !441
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !441
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !441
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !441
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !441
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !441
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %r.nat), !dbg !441
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !441
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !441
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !441
  %call26 = call i64 @List.push(i64 %errors, i64 %concat.i6425), !dbg !441
  br label %merge, !dbg !441

else:                                             ; preds = %entry
  br label %merge, !dbg !441

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call26, %then ], [ 0, %else ], !dbg !441
  %existing_names27 = load i64, ptr %existing_names, align 8, !dbg !441
  %a.ptr28 = inttoptr i64 %existing_names27 to ptr, !dbg !441
  %a.ptr29 = inttoptr i64 %r.nat11 to ptr, !dbg !441
  %call30 = call i1 @name_exists_in(ptr %a.ptr28, ptr %a.ptr29), !dbg !441
  %p.nat31 = zext i1 %call30 to i64, !dbg !441
  %cond32 = trunc i64 %p.nat31 to i1, !dbg !441
  br i1 %cond32, label %then33, label %else34, !dbg !441

then33:                                           ; preds = %merge
  %ctx36 = load ptr, ptr %ctx, align 8, !dbg !441
  %v.i6437 = ptrtoint ptr %ctx36 to i64, !dbg !441
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !441
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !441
  %errors40 = load i64, ptr %field39, align 8, !dbg !441
  %istr41 = call ptr @__vela_i64_to_string(i64 %call), !dbg !441
  %istr.i6442 = ptrtoint ptr %istr41 to i64, !dbg !441
  %concat43 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %istr.i6442), !dbg !441
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !441
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !441
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !441
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %r.nat11), !dbg !441
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !441
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !441
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !441
  %call51 = call i64 @List.push(i64 %errors40, i64 %concat.i6450), !dbg !441
  br label %merge35, !dbg !441

else34:                                           ; preds = %merge
  br label %merge35, !dbg !441

merge35:                                          ; preds = %else34, %then33
  %ifval52 = phi i64 [ %call51, %then33 ], [ 0, %else34 ], !dbg !441
  %existing_names53 = load i64, ptr %existing_names, align 8, !dbg !441
  %a.ptr54 = inttoptr i64 %existing_names53 to ptr, !dbg !441
  %a.ptr55 = inttoptr i64 %r.nat14 to ptr, !dbg !441
  %call56 = call i1 @name_exists_in(ptr %a.ptr54, ptr %a.ptr55), !dbg !441
  %p.nat57 = zext i1 %call56 to i64, !dbg !441
  %cond58 = trunc i64 %p.nat57 to i1, !dbg !441
  br i1 %cond58, label %then59, label %else60, !dbg !441

then59:                                           ; preds = %merge35
  %ctx62 = load ptr, ptr %ctx, align 8, !dbg !441
  %v.i6463 = ptrtoint ptr %ctx62 to i64, !dbg !441
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !441
  %field65 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !441
  %errors66 = load i64, ptr %field65, align 8, !dbg !441
  %istr67 = call ptr @__vela_i64_to_string(i64 %call), !dbg !441
  %istr.i6468 = ptrtoint ptr %istr67 to i64, !dbg !441
  %concat69 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr.i6468), !dbg !441
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !441
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !441
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !441
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 %r.nat14), !dbg !441
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !441
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !441
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !441
  %call77 = call i64 @List.push(i64 %errors66, i64 %concat.i6476), !dbg !441
  br label %merge61, !dbg !441

else60:                                           ; preds = %merge35
  br label %merge61, !dbg !441

merge61:                                          ; preds = %else60, %then59
  %ifval78 = phi i64 [ %call77, %then59 ], [ 0, %else60 ], !dbg !441
  %out = alloca i64, align 8, !dbg !443
  %call79 = call i64 @List.new(), !dbg !443
  store i64 %call79, ptr %out, align 8, !dbg !443
    #dbg_declare(ptr %out, !428, !DIExpression(), !444)
  %out80 = load i64, ptr %out, align 8, !dbg !443
  %fd81 = load i64, ptr %fd, align 8, !dbg !443
  %a.ptr82 = inttoptr i64 %call to ptr, !dbg !443
  %a.ptr83 = inttoptr i64 %fd81 to ptr, !dbg !443
  %a.ptr84 = inttoptr i64 %call5 to ptr, !dbg !443
  %call85 = call ptr @build_frame_struct(ptr %a.ptr82, ptr %a.ptr83, i64 %call6, ptr %a.ptr84), !dbg !443
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !443
  %call87 = call i64 @List.push(i64 %out80, i64 %r.nat86), !dbg !443
  %out88 = load i64, ptr %out, align 8, !dbg !443
  %ctx89 = load ptr, ptr %ctx, align 8, !dbg !443
  %v.i6490 = ptrtoint ptr %ctx89 to i64, !dbg !443
  %fd91 = load i64, ptr %fd, align 8, !dbg !443
  %a.ptr92 = inttoptr i64 %v.i6490 to ptr, !dbg !443
  %a.ptr93 = inttoptr i64 %call to ptr, !dbg !443
  %a.ptr94 = inttoptr i64 %fd91 to ptr, !dbg !443
  %call95 = call i64 @build_ctor_fn(ptr %a.ptr92, ptr %a.ptr93, ptr %a.ptr94, i64 %call6), !dbg !443
  %enum.ptr = call ptr @HirDecl.Fn(i64 %call95), !dbg !443
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !443
  %call96 = call i64 @List.push(i64 %out88, i64 %enum.i64), !dbg !443
  %out97 = load i64, ptr %out, align 8, !dbg !443
  %ctx98 = load ptr, ptr %ctx, align 8, !dbg !443
  %v.i6499 = ptrtoint ptr %ctx98 to i64, !dbg !443
  %fd100 = load i64, ptr %fd, align 8, !dbg !443
  %a.ptr101 = inttoptr i64 %v.i6499 to ptr, !dbg !443
  %a.ptr102 = inttoptr i64 %call to ptr, !dbg !443
  %a.ptr103 = inttoptr i64 %fd100 to ptr, !dbg !443
  %call104 = call ptr @build_poll_fn(ptr %a.ptr101, ptr %a.ptr102, ptr %a.ptr103, i64 %call6), !dbg !443
  %r.nat105 = ptrtoint ptr %call104 to i64, !dbg !443
  %enum.ptr106 = call ptr @HirDecl.Fn(i64 %r.nat105), !dbg !443
  %enum.i64107 = ptrtoint ptr %enum.ptr106 to i64, !dbg !443
  %call108 = call i64 @List.push(i64 %out97, i64 %enum.i64107), !dbg !443
  %out109 = load i64, ptr %out, align 8, !dbg !445
  %ret.ptr = inttoptr i64 %out109 to ptr, !dbg !445
  ret ptr %ret.ptr, !dbg !445
}

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_body_block(i64)

declare ptr @HirDecl.Fn(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_async.vl", directory: ".")
!2 = distinct !DISubprogram(name: "AsyncLowerCtx.new", linkageName: "AsyncLowerCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 66, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "AsyncLowerCtx.gen_id", linkageName: "AsyncLowerCtx.gen_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "id", scope: !6, file: !1, line: 73, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 73, column: 9, scope: !6)
!11 = !DILocation(line: 73, scope: !6)
!12 = !DILocation(line: 74, column: 22, scope: !6)
!13 = !DILocation(line: 75, column: 9, scope: !6)
!14 = distinct !DISubprogram(name: "AsyncLowerCtx.get_next_id", linkageName: "AsyncLowerCtx.get_next_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 79, column: 9, scope: !14)
!16 = distinct !DISubprogram(name: "count_awaits_in_block", linkageName: "count_awaits_in_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19}
!18 = !DILocalVariable(name: "total", scope: !16, file: !1, line: 91, type: !9)
!19 = !DILocalVariable(name: "stmts", scope: !16, file: !1, line: 92, type: !9)
!20 = !DILocation(line: 91, column: 5, scope: !16)
!21 = !DILocation(line: 91, scope: !16)
!22 = !DILocation(line: 92, column: 5, scope: !16)
!23 = !DILocation(line: 92, scope: !16)
!24 = !DILocation(line: 93, column: 5, scope: !16)
!25 = !DILocation(line: 94, column: 15, scope: !16)
!26 = !DILocation(line: 96, column: 5, scope: !16)
!27 = distinct !DISubprogram(name: "count_awaits_in_stmt", linkageName: "count_awaits_in_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44}
!29 = !DILocalVariable(name: "e", scope: !27, file: !1, line: 102, type: !9)
!30 = !DILocalVariable(name: "v_opt", scope: !27, file: !1, line: 106, type: !9)
!31 = !DILocalVariable(name: "tgt", scope: !27, file: !1, line: 113, type: !9)
!32 = !DILocalVariable(name: "val", scope: !27, file: !1, line: 114, type: !9)
!33 = !DILocalVariable(name: "v_opt", scope: !27, file: !1, line: 118, type: !9)
!34 = !DILocalVariable(name: "val", scope: !27, file: !1, line: 125, type: !9)
!35 = !DILocalVariable(name: "t", scope: !27, file: !1, line: 129, type: !9)
!36 = !DILocalVariable(name: "it_opt", scope: !27, file: !1, line: 130, type: !9)
!37 = !DILocalVariable(name: "ie", scope: !27, file: !1, line: 133, type: !9)
!38 = !DILocalVariable(name: "r_opt", scope: !27, file: !1, line: 138, type: !9)
!39 = !DILocalVariable(name: "rs_", scope: !27, file: !1, line: 141, type: !9)
!40 = !DILocalVariable(name: "re", scope: !27, file: !1, line: 142, type: !9)
!41 = !DILocalVariable(name: "c_opt", scope: !27, file: !1, line: 148, type: !9)
!42 = !DILocalVariable(name: "fb", scope: !27, file: !1, line: 153, type: !9)
!43 = !DILocalVariable(name: "call", scope: !27, file: !1, line: 160, type: !9)
!44 = !DILocalVariable(name: "call", scope: !27, file: !1, line: 164, type: !9)
!45 = !DILocation(line: 165, column: 13, scope: !27)
!46 = !DILocation(line: 102, column: 13, scope: !27)
!47 = !DILocation(line: 102, scope: !27)
!48 = !DILocation(line: 103, column: 13, scope: !27)
!49 = !DILocation(line: 106, column: 13, scope: !27)
!50 = !DILocation(line: 106, scope: !27)
!51 = !DILocation(line: 109, column: 34, scope: !27)
!52 = !DILocation(line: 108, column: 37, scope: !27)
!53 = !DILocation(line: 113, column: 13, scope: !27)
!54 = !DILocation(line: 113, scope: !27)
!55 = !DILocation(line: 114, column: 13, scope: !27)
!56 = !DILocation(line: 114, scope: !27)
!57 = !DILocation(line: 115, column: 13, scope: !27)
!58 = !DILocation(line: 118, column: 13, scope: !27)
!59 = !DILocation(line: 118, scope: !27)
!60 = !DILocation(line: 121, column: 34, scope: !27)
!61 = !DILocation(line: 120, column: 37, scope: !27)
!62 = !DILocation(line: 125, column: 13, scope: !27)
!63 = !DILocation(line: 125, scope: !27)
!64 = !DILocation(line: 126, column: 13, scope: !27)
!65 = !DILocation(line: 129, column: 13, scope: !27)
!66 = !DILocation(line: 129, scope: !27)
!67 = !DILocation(line: 130, column: 13, scope: !27)
!68 = !DILocation(line: 130, scope: !27)
!69 = !DILocation(line: 155, column: 13, scope: !27)
!70 = !DILocation(line: 134, column: 23, scope: !27)
!71 = !DILocation(line: 138, column: 13, scope: !27)
!72 = !DILocation(line: 138, scope: !27)
!73 = !DILocation(line: 133, column: 21, scope: !27)
!74 = !DILocation(line: 133, scope: !27)
!75 = !DILocation(line: 144, column: 23, scope: !27)
!76 = !DILocation(line: 148, column: 13, scope: !27)
!77 = !DILocation(line: 148, scope: !27)
!78 = !DILocation(line: 141, column: 21, scope: !27)
!79 = !DILocation(line: 141, scope: !27)
!80 = !DILocation(line: 142, column: 21, scope: !27)
!81 = !DILocation(line: 142, scope: !27)
!82 = !DILocation(line: 143, column: 23, scope: !27)
!83 = !DILocation(line: 150, column: 39, scope: !27)
!84 = !DILocation(line: 153, column: 13, scope: !27)
!85 = !DILocation(line: 153, scope: !27)
!86 = !DILocation(line: 154, column: 15, scope: !27)
!87 = !DILocation(line: 157, column: 28, scope: !27)
!88 = !DILocation(line: 158, column: 31, scope: !27)
!89 = !DILocation(line: 160, column: 13, scope: !27)
!90 = !DILocation(line: 160, scope: !27)
!91 = !DILocation(line: 161, column: 13, scope: !27)
!92 = !DILocation(line: 164, column: 13, scope: !27)
!93 = !DILocation(line: 164, scope: !27)
!94 = distinct !DISubprogram(name: "count_awaits_in_expr", linkageName: "count_awaits_in_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133}
!96 = !DILocalVariable(name: "l", scope: !94, file: !1, line: 174, type: !9)
!97 = !DILocalVariable(name: "r", scope: !94, file: !1, line: 175, type: !9)
!98 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 179, type: !9)
!99 = !DILocalVariable(name: "callee", scope: !94, file: !1, line: 183, type: !9)
!100 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 184, type: !9)
!101 = !DILocalVariable(name: "args", scope: !94, file: !1, line: 185, type: !9)
!102 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 192, type: !9)
!103 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 196, type: !9)
!104 = !DILocalVariable(name: "idx", scope: !94, file: !1, line: 197, type: !9)
!105 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 201, type: !9)
!106 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 202, type: !9)
!107 = !DILocalVariable(name: "lo_opt", scope: !94, file: !1, line: 203, type: !9)
!108 = !DILocalVariable(name: "hi_opt", scope: !94, file: !1, line: 208, type: !9)
!109 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 216, type: !9)
!110 = !DILocalVariable(name: "hi", scope: !94, file: !1, line: 217, type: !9)
!111 = !DILocalVariable(name: "lo", scope: !94, file: !1, line: 218, type: !9)
!112 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 219, type: !9)
!113 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 225, type: !9)
!114 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 229, type: !9)
!115 = !DILocalVariable(name: "d", scope: !94, file: !1, line: 230, type: !9)
!116 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 234, type: !9)
!117 = !DILocalVariable(name: "flds", scope: !94, file: !1, line: 235, type: !9)
!118 = !DILocalVariable(name: "fv", scope: !94, file: !1, line: 237, type: !9)
!119 = !DILocalVariable(name: "sp_opt", scope: !94, file: !1, line: 240, type: !9)
!120 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 248, type: !9)
!121 = !DILocalVariable(name: "els", scope: !94, file: !1, line: 249, type: !9)
!122 = !DILocalVariable(name: "cond", scope: !94, file: !1, line: 256, type: !9)
!123 = !DILocalVariable(name: "tb", scope: !94, file: !1, line: 257, type: !9)
!124 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 258, type: !9)
!125 = !DILocalVariable(name: "eb_opt", scope: !94, file: !1, line: 260, type: !9)
!126 = !DILocalVariable(name: "subj", scope: !94, file: !1, line: 268, type: !9)
!127 = !DILocalVariable(name: "t", scope: !94, file: !1, line: 269, type: !9)
!128 = !DILocalVariable(name: "arms", scope: !94, file: !1, line: 270, type: !9)
!129 = !DILocalVariable(name: "ab", scope: !94, file: !1, line: 272, type: !9)
!130 = !DILocalVariable(name: "rs_", scope: !94, file: !1, line: 279, type: !9)
!131 = !DILocalVariable(name: "re", scope: !94, file: !1, line: 280, type: !9)
!132 = !DILocalVariable(name: "ub", scope: !94, file: !1, line: 284, type: !9)
!133 = !DILocalVariable(name: "x", scope: !94, file: !1, line: 288, type: !9)
!134 = !DILocation(line: 296, column: 30, scope: !94)
!135 = !DILocation(line: 172, column: 28, scope: !94)
!136 = !DILocation(line: 174, column: 13, scope: !94)
!137 = !DILocation(line: 174, scope: !94)
!138 = !DILocation(line: 175, column: 13, scope: !94)
!139 = !DILocation(line: 175, scope: !94)
!140 = !DILocation(line: 176, column: 13, scope: !94)
!141 = !DILocation(line: 179, column: 13, scope: !94)
!142 = !DILocation(line: 179, scope: !94)
!143 = !DILocation(line: 180, column: 13, scope: !94)
!144 = !DILocation(line: 183, column: 13, scope: !94)
!145 = !DILocation(line: 183, scope: !94)
!146 = !DILocation(line: 184, column: 13, scope: !94)
!147 = !DILocation(line: 184, scope: !94)
!148 = !DILocation(line: 185, column: 13, scope: !94)
!149 = !DILocation(line: 185, scope: !94)
!150 = !DILocation(line: 186, column: 13, scope: !94)
!151 = !DILocation(line: 189, column: 13, scope: !94)
!152 = !DILocation(line: 187, column: 19, scope: !94)
!153 = !DILocation(line: 192, column: 13, scope: !94)
!154 = !DILocation(line: 192, scope: !94)
!155 = !DILocation(line: 193, column: 13, scope: !94)
!156 = !DILocation(line: 196, column: 13, scope: !94)
!157 = !DILocation(line: 196, scope: !94)
!158 = !DILocation(line: 197, column: 13, scope: !94)
!159 = !DILocation(line: 197, scope: !94)
!160 = !DILocation(line: 198, column: 13, scope: !94)
!161 = !DILocation(line: 201, column: 13, scope: !94)
!162 = !DILocation(line: 201, scope: !94)
!163 = !DILocation(line: 202, column: 13, scope: !94)
!164 = !DILocation(line: 202, scope: !94)
!165 = !DILocation(line: 203, column: 13, scope: !94)
!166 = !DILocation(line: 203, scope: !94)
!167 = !DILocation(line: 213, column: 13, scope: !94)
!168 = !DILocation(line: 205, column: 39, scope: !94)
!169 = !DILocation(line: 208, column: 13, scope: !94)
!170 = !DILocation(line: 208, scope: !94)
!171 = !DILocation(line: 210, column: 39, scope: !94)
!172 = !DILocation(line: 216, column: 13, scope: !94)
!173 = !DILocation(line: 216, scope: !94)
!174 = !DILocation(line: 217, column: 13, scope: !94)
!175 = !DILocation(line: 217, scope: !94)
!176 = !DILocation(line: 218, column: 13, scope: !94)
!177 = !DILocation(line: 218, scope: !94)
!178 = !DILocation(line: 219, column: 13, scope: !94)
!179 = !DILocation(line: 219, scope: !94)
!180 = !DILocation(line: 220, column: 15, scope: !94)
!181 = !DILocation(line: 221, column: 15, scope: !94)
!182 = !DILocation(line: 222, column: 13, scope: !94)
!183 = !DILocation(line: 225, column: 13, scope: !94)
!184 = !DILocation(line: 225, scope: !94)
!185 = !DILocation(line: 226, column: 13, scope: !94)
!186 = !DILocation(line: 229, column: 13, scope: !94)
!187 = !DILocation(line: 229, scope: !94)
!188 = !DILocation(line: 230, column: 13, scope: !94)
!189 = !DILocation(line: 230, scope: !94)
!190 = !DILocation(line: 231, column: 13, scope: !94)
!191 = !DILocation(line: 234, column: 13, scope: !94)
!192 = !DILocation(line: 234, scope: !94)
!193 = !DILocation(line: 235, column: 13, scope: !94)
!194 = !DILocation(line: 235, scope: !94)
!195 = !DILocation(line: 236, column: 13, scope: !94)
!196 = !DILocation(line: 245, column: 13, scope: !94)
!197 = !DILocation(line: 237, column: 17, scope: !94)
!198 = !DILocation(line: 237, scope: !94)
!199 = !DILocation(line: 238, column: 19, scope: !94)
!200 = !DILocation(line: 240, column: 13, scope: !94)
!201 = !DILocation(line: 240, scope: !94)
!202 = !DILocation(line: 242, column: 39, scope: !94)
!203 = !DILocation(line: 248, column: 13, scope: !94)
!204 = !DILocation(line: 248, scope: !94)
!205 = !DILocation(line: 249, column: 13, scope: !94)
!206 = !DILocation(line: 249, scope: !94)
!207 = !DILocation(line: 250, column: 13, scope: !94)
!208 = !DILocation(line: 253, column: 13, scope: !94)
!209 = !DILocation(line: 251, column: 19, scope: !94)
!210 = !DILocation(line: 256, column: 13, scope: !94)
!211 = !DILocation(line: 256, scope: !94)
!212 = !DILocation(line: 257, column: 13, scope: !94)
!213 = !DILocation(line: 257, scope: !94)
!214 = !DILocation(line: 258, column: 13, scope: !94)
!215 = !DILocation(line: 258, scope: !94)
!216 = !DILocation(line: 259, column: 15, scope: !94)
!217 = !DILocation(line: 260, column: 13, scope: !94)
!218 = !DILocation(line: 260, scope: !94)
!219 = !DILocation(line: 265, column: 13, scope: !94)
!220 = !DILocation(line: 262, column: 40, scope: !94)
!221 = !DILocation(line: 268, column: 13, scope: !94)
!222 = !DILocation(line: 268, scope: !94)
!223 = !DILocation(line: 269, column: 13, scope: !94)
!224 = !DILocation(line: 269, scope: !94)
!225 = !DILocation(line: 270, column: 13, scope: !94)
!226 = !DILocation(line: 270, scope: !94)
!227 = !DILocation(line: 271, column: 13, scope: !94)
!228 = !DILocation(line: 275, column: 13, scope: !94)
!229 = !DILocation(line: 272, column: 17, scope: !94)
!230 = !DILocation(line: 272, scope: !94)
!231 = !DILocation(line: 273, column: 19, scope: !94)
!232 = !DILocation(line: 277, column: 28, scope: !94)
!233 = !DILocation(line: 279, column: 13, scope: !94)
!234 = !DILocation(line: 279, scope: !94)
!235 = !DILocation(line: 280, column: 13, scope: !94)
!236 = !DILocation(line: 280, scope: !94)
!237 = !DILocation(line: 281, column: 13, scope: !94)
!238 = !DILocation(line: 284, column: 13, scope: !94)
!239 = !DILocation(line: 284, scope: !94)
!240 = !DILocation(line: 285, column: 13, scope: !94)
!241 = !DILocation(line: 288, column: 13, scope: !94)
!242 = !DILocation(line: 288, scope: !94)
!243 = !DILocation(line: 289, column: 13, scope: !94)
!244 = !DILocation(line: 291, column: 30, scope: !94)
!245 = !DILocation(line: 292, column: 28, scope: !94)
!246 = !DILocation(line: 293, column: 29, scope: !94)
!247 = !DILocation(line: 294, column: 31, scope: !94)
!248 = !DILocation(line: 295, column: 32, scope: !94)
!249 = distinct !DISubprogram(name: "frame_struct_name", linkageName: "frame_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 308, column: 5, scope: !249)
!251 = distinct !DISubprogram(name: "ctor_fn_name", linkageName: "ctor_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!252 = !DILocation(line: 312, column: 5, scope: !251)
!253 = distinct !DISubprogram(name: "poll_fn_name", linkageName: "poll_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!254 = !DILocation(line: 316, column: 5, scope: !253)
!255 = distinct !DISubprogram(name: "pollable_field_name", linkageName: "pollable_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!256 = !DILocation(line: 320, column: 5, scope: !255)
!257 = distinct !DISubprogram(name: "arg_field_name", linkageName: "arg_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!258 = !DILocation(line: 328, column: 5, scope: !257)
!259 = distinct !DISubprogram(name: "build_frame_struct", linkageName: "build_frame_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263, !264, !265, !266}
!261 = !DILocalVariable(name: "sm_ty", scope: !259, file: !1, line: 343, type: !9)
!262 = !DILocalVariable(name: "fields", scope: !259, file: !1, line: 344, type: !9)
!263 = !DILocalVariable(name: "params", scope: !259, file: !1, line: 348, type: !9)
!264 = !DILocalVariable(name: "pname", scope: !259, file: !1, line: 350, type: !9)
!265 = !DILocalVariable(name: "ppos", scope: !259, file: !1, line: 351, type: !9)
!266 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 357, type: !9)
!267 = !DILocation(line: 343, column: 5, scope: !259)
!268 = !DILocation(line: 343, scope: !259)
!269 = !DILocation(line: 344, column: 5, scope: !259)
!270 = !DILocation(line: 344, scope: !259)
!271 = !DILocation(line: 348, column: 5, scope: !259)
!272 = !DILocation(line: 348, scope: !259)
!273 = !DILocation(line: 349, column: 5, scope: !259)
!274 = !DILocation(line: 350, column: 9, scope: !259)
!275 = !DILocation(line: 350, scope: !259)
!276 = !DILocation(line: 351, column: 9, scope: !259)
!277 = !DILocation(line: 351, scope: !259)
!278 = !DILocation(line: 357, column: 5, scope: !259)
!279 = !DILocation(line: 357, scope: !259)
!280 = !DILocation(line: 358, column: 5, scope: !259)
!281 = !DILocation(line: 362, column: 11, scope: !259)
!282 = !DILocation(line: 367, column: 5, scope: !259)
!283 = distinct !DISubprogram(name: "build_ctor_fn", linkageName: "build_ctor_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306}
!285 = !DILocalVariable(name: "frame_name", scope: !283, file: !1, line: 386, type: !9)
!286 = !DILocalVariable(name: "frame_ty", scope: !283, file: !1, line: 387, type: !9)
!287 = !DILocalVariable(name: "pos", scope: !283, file: !1, line: 388, type: !9)
!288 = !DILocalVariable(name: "fd_params", scope: !283, file: !1, line: 389, type: !9)
!289 = !DILocalVariable(name: "fd_is_pub", scope: !283, file: !1, line: 390, type: !9)
!290 = !DILocalVariable(name: "params", scope: !283, file: !1, line: 393, type: !9)
!291 = !DILocalVariable(name: "pid", scope: !283, file: !1, line: 395, type: !9)
!292 = !DILocalVariable(name: "pname", scope: !283, file: !1, line: 396, type: !9)
!293 = !DILocalVariable(name: "ppos", scope: !283, file: !1, line: 397, type: !9)
!294 = !DILocalVariable(name: "field_inits", scope: !283, file: !1, line: 402, type: !9)
!295 = !DILocalVariable(name: "sm_callee", scope: !283, file: !1, line: 405, type: !9)
!296 = !DILocalVariable(name: "sm_call", scope: !283, file: !1, line: 407, type: !9)
!297 = !DILocalVariable(name: "pi", scope: !283, file: !1, line: 416, type: !9)
!298 = !DILocalVariable(name: "pname", scope: !283, file: !1, line: 418, type: !9)
!299 = !DILocalVariable(name: "param_entry", scope: !283, file: !1, line: 419, type: !9)
!300 = !DILocalVariable(name: "pid", scope: !283, file: !1, line: 420, type: !9)
!301 = !DILocalVariable(name: "ppos", scope: !283, file: !1, line: 421, type: !9)
!302 = !DILocalVariable(name: "arg_ref", scope: !283, file: !1, line: 422, type: !9)
!303 = !DILocalVariable(name: "ai", scope: !283, file: !1, line: 430, type: !9)
!304 = !DILocalVariable(name: "struct_lit", scope: !283, file: !1, line: 444, type: !9)
!305 = !DILocalVariable(name: "body_stmts", scope: !283, file: !1, line: 448, type: !9)
!306 = !DILocalVariable(name: "body", scope: !283, file: !1, line: 452, type: !9)
!307 = !DILocation(line: 386, column: 5, scope: !283)
!308 = !DILocation(line: 386, scope: !283)
!309 = !DILocation(line: 387, column: 5, scope: !283)
!310 = !DILocation(line: 387, scope: !283)
!311 = !DILocation(line: 388, column: 5, scope: !283)
!312 = !DILocation(line: 388, scope: !283)
!313 = !DILocation(line: 389, column: 5, scope: !283)
!314 = !DILocation(line: 389, scope: !283)
!315 = !DILocation(line: 390, column: 5, scope: !283)
!316 = !DILocation(line: 390, scope: !283)
!317 = !DILocation(line: 393, column: 5, scope: !283)
!318 = !DILocation(line: 393, scope: !283)
!319 = !DILocation(line: 394, column: 5, scope: !283)
!320 = !DILocation(line: 395, column: 9, scope: !283)
!321 = !DILocation(line: 395, scope: !283)
!322 = !DILocation(line: 396, column: 9, scope: !283)
!323 = !DILocation(line: 396, scope: !283)
!324 = !DILocation(line: 397, column: 9, scope: !283)
!325 = !DILocation(line: 397, scope: !283)
!326 = !DILocation(line: 402, column: 5, scope: !283)
!327 = !DILocation(line: 402, scope: !283)
!328 = !DILocation(line: 405, column: 5, scope: !283)
!329 = !DILocation(line: 405, scope: !283)
!330 = !DILocation(line: 407, column: 5, scope: !283)
!331 = !DILocation(line: 407, scope: !283)
!332 = !DILocation(line: 416, column: 5, scope: !283)
!333 = !DILocation(line: 416, scope: !283)
!334 = !DILocation(line: 417, column: 5, scope: !283)
!335 = !DILocation(line: 418, column: 9, scope: !283)
!336 = !DILocation(line: 418, scope: !283)
!337 = !DILocation(line: 419, column: 9, scope: !283)
!338 = !DILocation(line: 419, scope: !283)
!339 = !DILocation(line: 420, column: 9, scope: !283)
!340 = !DILocation(line: 420, scope: !283)
!341 = !DILocation(line: 421, column: 9, scope: !283)
!342 = !DILocation(line: 421, scope: !283)
!343 = !DILocation(line: 422, column: 9, scope: !283)
!344 = !DILocation(line: 422, scope: !283)
!345 = !DILocation(line: 426, column: 12, scope: !283)
!346 = !DILocation(line: 430, column: 5, scope: !283)
!347 = !DILocation(line: 430, scope: !283)
!348 = !DILocation(line: 431, column: 5, scope: !283)
!349 = !DILocation(line: 436, column: 12, scope: !283)
!350 = !DILocation(line: 444, column: 5, scope: !283)
!351 = !DILocation(line: 444, scope: !283)
!352 = !DILocation(line: 448, column: 5, scope: !283)
!353 = !DILocation(line: 448, scope: !283)
!354 = !DILocation(line: 452, column: 5, scope: !283)
!355 = !DILocation(line: 452, scope: !283)
!356 = !DILocation(line: 457, column: 5, scope: !283)
!357 = distinct !DISubprogram(name: "build_poll_fn", linkageName: "build_poll_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !358)
!358 = !{!359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373}
!359 = !DILocalVariable(name: "frame_name", scope: !357, file: !1, line: 496, type: !9)
!360 = !DILocalVariable(name: "poll_result_ty", scope: !357, file: !1, line: 497, type: !9)
!361 = !DILocalVariable(name: "pos", scope: !357, file: !1, line: 498, type: !9)
!362 = !DILocalVariable(name: "fd_is_pub", scope: !357, file: !1, line: 499, type: !9)
!363 = !DILocalVariable(name: "params", scope: !357, file: !1, line: 502, type: !9)
!364 = !DILocalVariable(name: "frame_pid", scope: !357, file: !1, line: 503, type: !9)
!365 = !DILocalVariable(name: "waker_pid", scope: !357, file: !1, line: 507, type: !9)
!366 = !DILocalVariable(name: "cases", scope: !357, file: !1, line: 513, type: !9)
!367 = !DILocalVariable(name: "blocks", scope: !357, file: !1, line: 514, type: !9)
!368 = !DILocalVariable(name: "k", scope: !357, file: !1, line: 522, type: !9)
!369 = !DILocalVariable(name: "stmts", scope: !357, file: !1, line: 524, type: !9)
!370 = !DILocalVariable(name: "body_stmts", scope: !357, file: !1, line: 546, type: !9)
!371 = !DILocalVariable(name: "pending_callee", scope: !357, file: !1, line: 553, type: !9)
!372 = !DILocalVariable(name: "pending_call", scope: !357, file: !1, line: 555, type: !9)
!373 = !DILocalVariable(name: "body", scope: !357, file: !1, line: 563, type: !9)
!374 = !DILocation(line: 496, column: 5, scope: !357)
!375 = !DILocation(line: 496, scope: !357)
!376 = !DILocation(line: 497, column: 5, scope: !357)
!377 = !DILocation(line: 497, scope: !357)
!378 = !DILocation(line: 498, column: 5, scope: !357)
!379 = !DILocation(line: 498, scope: !357)
!380 = !DILocation(line: 499, column: 5, scope: !357)
!381 = !DILocation(line: 499, scope: !357)
!382 = !DILocation(line: 502, column: 5, scope: !357)
!383 = !DILocation(line: 502, scope: !357)
!384 = !DILocation(line: 503, column: 5, scope: !357)
!385 = !DILocation(line: 503, scope: !357)
!386 = !DILocation(line: 507, column: 5, scope: !357)
!387 = !DILocation(line: 507, scope: !357)
!388 = !DILocation(line: 513, column: 5, scope: !357)
!389 = !DILocation(line: 513, scope: !357)
!390 = !DILocation(line: 514, column: 5, scope: !357)
!391 = !DILocation(line: 514, scope: !357)
!392 = !DILocation(line: 522, column: 5, scope: !357)
!393 = !DILocation(line: 522, scope: !357)
!394 = !DILocation(line: 523, column: 5, scope: !357)
!395 = !DILocation(line: 524, column: 9, scope: !357)
!396 = !DILocation(line: 524, scope: !357)
!397 = !DILocation(line: 543, column: 11, scope: !357)
!398 = !DILocation(line: 546, column: 5, scope: !357)
!399 = !DILocation(line: 546, scope: !357)
!400 = !DILocation(line: 553, column: 5, scope: !357)
!401 = !DILocation(line: 553, scope: !357)
!402 = !DILocation(line: 555, column: 5, scope: !357)
!403 = !DILocation(line: 555, scope: !357)
!404 = !DILocation(line: 563, column: 5, scope: !357)
!405 = !DILocation(line: 563, scope: !357)
!406 = !DILocation(line: 568, column: 5, scope: !357)
!407 = distinct !DISubprogram(name: "name_exists_in", linkageName: "name_exists_in", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !408)
!408 = !{!409, !410}
!409 = !DILocalVariable(name: "n", scope: !407, file: !1, line: 590, type: !9)
!410 = !DILocalVariable(name: "i", scope: !407, file: !1, line: 591, type: !9)
!411 = !DILocation(line: 590, column: 5, scope: !407)
!412 = !DILocation(line: 590, scope: !407)
!413 = !DILocation(line: 591, column: 5, scope: !407)
!414 = !DILocation(line: 591, scope: !407)
!415 = !DILocation(line: 592, column: 5, scope: !407)
!416 = !DILocation(line: 598, column: 5, scope: !407)
!417 = !DILocation(line: 594, column: 13, scope: !407)
!418 = !DILocation(line: 596, column: 11, scope: !407)
!419 = distinct !DISubprogram(name: "lower_async_fn", linkageName: "lower_async_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !420)
!420 = !{!421, !422, !423, !424, !425, !426, !427, !428}
!421 = !DILocalVariable(name: "fn_name", scope: !419, file: !1, line: 618, type: !9)
!422 = !DILocalVariable(name: "body_block", scope: !419, file: !1, line: 619, type: !9)
!423 = !DILocalVariable(name: "pos", scope: !419, file: !1, line: 620, type: !9)
!424 = !DILocalVariable(name: "await_count", scope: !419, file: !1, line: 621, type: !9)
!425 = !DILocalVariable(name: "frame_nm", scope: !419, file: !1, line: 625, type: !9)
!426 = !DILocalVariable(name: "ctor_nm", scope: !419, file: !1, line: 626, type: !9)
!427 = !DILocalVariable(name: "poll_nm", scope: !419, file: !1, line: 627, type: !9)
!428 = !DILocalVariable(name: "out", scope: !419, file: !1, line: 638, type: !9)
!429 = !DILocation(line: 618, column: 5, scope: !419)
!430 = !DILocation(line: 618, scope: !419)
!431 = !DILocation(line: 619, column: 5, scope: !419)
!432 = !DILocation(line: 619, scope: !419)
!433 = !DILocation(line: 620, column: 5, scope: !419)
!434 = !DILocation(line: 620, scope: !419)
!435 = !DILocation(line: 621, column: 5, scope: !419)
!436 = !DILocation(line: 621, scope: !419)
!437 = !DILocation(line: 625, column: 5, scope: !419)
!438 = !DILocation(line: 625, scope: !419)
!439 = !DILocation(line: 626, column: 5, scope: !419)
!440 = !DILocation(line: 626, scope: !419)
!441 = !DILocation(line: 627, column: 5, scope: !419)
!442 = !DILocation(line: 627, scope: !419)
!443 = !DILocation(line: 638, column: 5, scope: !419)
!444 = !DILocation(line: 638, scope: !419)
!445 = !DILocation(line: 642, column: 5, scope: !419)

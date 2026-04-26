; ModuleID = 'bootstrap/stage2/src/mir/borrow.vl'
source_filename = "bootstrap/stage2/src/mir/borrow.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }
%MirRVal = type { i8, i64 }

@BORROW_OWNED = constant i64 0
@BORROW_MUT = constant i64 -1
@.vstr = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"cannot create mutable borrow: already mutably borrowed\00" }>
@.vstr.1 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"cannot create mutable borrow: shared borrows exist\00" }>
@.vstr.2 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"cannot create shared borrow: already mutably borrowed\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

define i64 @BorrowError.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BorrowError.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowError.__field_get_local_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %local_name = load i64, ptr %f.ptr, align 8
  ret i64 %local_name
}

define i64 @BorrowError.__field_set_local_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @BorrowError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @BorrowResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowResult.__field_get_num_borrows_tracked(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %num_borrows_tracked = load i64, ptr %f.ptr, align 8
  ret i64 %num_borrows_tracked
}

define i64 @BorrowResult.__field_set_num_borrows_tracked(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @check_borrows(ptr %0, ptr %1) !dbg !2 {
entry:
  %body = alloca ptr, align 8
  store ptr %0, ptr %body, align 8
  %cfg = alloca ptr, align 8
  store ptr %1, ptr %cfg, align 8
  %errors = alloca i64, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !16
  store i64 %call, ptr %errors, align 8, !dbg !16
    #dbg_declare(ptr %errors, !6, !DIExpression(), !17)
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !18
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !18
  %fget = call i64 @CfgInfo.__field_get_num_blocks(ptr %xm.ptr), !dbg !18
  %n = alloca i64, align 8, !dbg !18
  store i64 %fget, ptr %n, align 8, !dbg !18
    #dbg_declare(ptr %n, !8, !DIExpression(), !19)
  %body2 = load i64, ptr %body, align 8, !dbg !20
  %xm.ptr3 = inttoptr i64 %body2 to ptr, !dbg !20
  %fget4 = call i64 @MirBody.__field_get_locals(ptr %xm.ptr3), !dbg !20
  %call5 = call i64 @List.len(i64 %fget4), !dbg !20
  %num_locals = alloca i64, align 8, !dbg !20
  store i64 %call5, ptr %num_locals, align 8, !dbg !20
    #dbg_declare(ptr %num_locals, !9, !DIExpression(), !21)
  %eq = icmp eq i64 %fget, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %or.l = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !20

or.rhs:                                           ; preds = %entry
  %eq6 = icmp eq i64 %call5, 0, !dbg !20
  %eq.i647 = zext i1 %eq6 to i64, !dbg !20
  br label %or.merge, !dbg !20

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i647, %or.rhs ], !dbg !20
  %cond = trunc i64 %or to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %or.merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %errors8 = load i64, ptr %errors, align 8, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %errors8, ptr %field, align 8, !dbg !22
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 0, ptr %field9, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22

else:                                             ; preds = %or.merge
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %borrow_state = alloca i64, align 8, !dbg !23
  %call10 = call i64 @List.new(), !dbg !23
  store i64 %call10, ptr %borrow_state, align 8, !dbg !23
    #dbg_declare(ptr %borrow_state, !10, !DIExpression(), !24)
  %mul = mul i64 %fget, %call5, !dbg !25
  %i = alloca i64, align 8, !dbg !25
  store i64 0, ptr %i, align 8, !dbg !25
  br label %for.cond, !dbg !25

for.cond:                                         ; preds = %for.inc, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !25
  %cmp = icmp slt i64 %i11, %mul, !dbg !25
  br i1 %cmp, label %for.body, label %for.end, !dbg !25

for.body:                                         ; preds = %for.cond
  %borrow_state12 = load i64, ptr %borrow_state, align 8, !dbg !25
  %call13 = call i64 @List.push(i64 %borrow_state12, i64 0), !dbg !25
  br label %for.inc, !dbg !25

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !25
  %i.next = add i64 %i.cur, 1, !dbg !25
  store i64 %i.next, ptr %i, align 8, !dbg !25
  br label %for.cond, !dbg !25

for.end:                                          ; preds = %for.cond
  %total_borrows = alloca i64, align 8, !dbg !26
  store i64 0, ptr %total_borrows, align 8, !dbg !26
    #dbg_declare(ptr %total_borrows, !11, !DIExpression(), !27)
  %cfg14 = load i64, ptr %cfg, align 8, !dbg !28
  %xm.ptr15 = inttoptr i64 %cfg14 to ptr, !dbg !28
  %fget16 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr15), !dbg !28
  %call17 = call i64 @List.len(i64 %fget16), !dbg !28
  %ri = alloca i64, align 8, !dbg !28
  store i64 0, ptr %ri, align 8, !dbg !28
  br label %for.cond18, !dbg !28

for.cond18:                                       ; preds = %for.inc20, %for.end
  %i22 = load i64, ptr %ri, align 8, !dbg !28
  %cmp23 = icmp slt i64 %i22, %call17, !dbg !28
  br i1 %cmp23, label %for.body19, label %for.end21, !dbg !28

for.body19:                                       ; preds = %for.cond18
  %cfg24 = load i64, ptr %cfg, align 8, !dbg !29
  %xm.ptr25 = inttoptr i64 %cfg24 to ptr, !dbg !29
  %fget26 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr25), !dbg !29
  %ri27 = load i64, ptr %ri, align 8, !dbg !29
  %idx = call i64 @List.__index(i64 %fget26, i64 %ri27), !dbg !29
  %bid = alloca i64, align 8, !dbg !29
  store i64 %idx, ptr %bid, align 8, !dbg !29
    #dbg_declare(ptr %bid, !12, !DIExpression(), !30)
  %cfg28 = load i64, ptr %cfg, align 8, !dbg !29
  %call29 = call i64 @is_reachable(i64 %cfg28, i64 %idx), !dbg !29
  %not.cmp = icmp eq i64 %call29, 0, !dbg !29
  %not = zext i1 %not.cmp to i64, !dbg !29
  %cond30 = trunc i64 %not to i1, !dbg !29
  br i1 %cond30, label %then31, label %else32, !dbg !29

for.inc20:                                        ; preds = %for.end43
  %i.cur58 = load i64, ptr %ri, align 8, !dbg !31
  %i.next59 = add i64 %i.cur58, 1, !dbg !31
  store i64 %i.next59, ptr %ri, align 8, !dbg !31
  br label %for.cond18, !dbg !31

for.end21:                                        ; preds = %for.cond18
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %errors61 = load i64, ptr %errors, align 8, !dbg !32
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !32
  store i64 %errors61, ptr %field62, align 8, !dbg !32
  %total_borrows63 = load i64, ptr %total_borrows, align 8, !dbg !32
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !32
  store i64 %total_borrows63, ptr %field64, align 8, !dbg !32
  %struct.i6465 = ptrtoint ptr %struct60 to i64, !dbg !32
  %ret.ptr66 = inttoptr i64 %struct.i6465 to ptr, !dbg !32
  ret ptr %ret.ptr66, !dbg !32

then31:                                           ; preds = %for.body19
  br label %merge33, !dbg !33

else32:                                           ; preds = %for.body19
  br label %merge33, !dbg !33

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !33
  %body34 = load i64, ptr %body, align 8, !dbg !34
  %xm.ptr35 = inttoptr i64 %body34 to ptr, !dbg !34
  %fget36 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr35), !dbg !34
  %idx37 = call i64 @List.__index(i64 %fget36, i64 %idx), !dbg !34
  %blk = alloca i64, align 8, !dbg !34
  store i64 %idx37, ptr %blk, align 8, !dbg !34
    #dbg_declare(ptr %blk, !13, !DIExpression(), !35)
  %call38 = call i64 @MirBlock.__field_get_stmts(i64 %idx37), !dbg !36
  %blk_stmts = alloca i64, align 8, !dbg !36
  store i64 %call38, ptr %blk_stmts, align 8, !dbg !36
    #dbg_declare(ptr %blk_stmts, !14, !DIExpression(), !37)
  %call39 = call i64 @List.len(i64 %call38), !dbg !38
  %si = alloca i64, align 8, !dbg !38
  store i64 0, ptr %si, align 8, !dbg !38
  br label %for.cond40, !dbg !38

for.cond40:                                       ; preds = %for.inc42, %merge33
  %i44 = load i64, ptr %si, align 8, !dbg !38
  %cmp45 = icmp slt i64 %i44, %call39, !dbg !38
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !38

for.body41:                                       ; preds = %for.cond40
  %si46 = load i64, ptr %si, align 8, !dbg !31
  %idx47 = call i64 @List.__index(i64 %call38, i64 %si46), !dbg !31
  %stmt = alloca i64, align 8, !dbg !31
  store i64 %idx47, ptr %stmt, align 8, !dbg !31
    #dbg_declare(ptr %stmt, !15, !DIExpression(), !39)
  %body48 = load i64, ptr %body, align 8, !dbg !31
  %borrow_state49 = load i64, ptr %borrow_state, align 8, !dbg !31
  %errors50 = load i64, ptr %errors, align 8, !dbg !31
  %total_borrows51 = load i64, ptr %total_borrows, align 8, !dbg !31
  %a.ptr = inttoptr i64 %idx47 to ptr, !dbg !31
  %a.ptr52 = inttoptr i64 %body48 to ptr, !dbg !31
  %a.ptr53 = inttoptr i64 %borrow_state49 to ptr, !dbg !31
  %a.ptr54 = inttoptr i64 %errors50 to ptr, !dbg !31
  %a.ptr55 = inttoptr i64 %total_borrows51 to ptr, !dbg !31
  call void @check_stmt(ptr %a.ptr, i64 %idx, i64 %call5, ptr %a.ptr52, ptr %a.ptr53, i64 %fget, ptr %a.ptr54, ptr %a.ptr55), !dbg !31
  br label %for.inc42, !dbg !31

for.inc42:                                        ; preds = %for.body41
  %i.cur56 = load i64, ptr %si, align 8, !dbg !31
  %i.next57 = add i64 %i.cur56, 1, !dbg !31
  store i64 %i.next57, ptr %si, align 8, !dbg !31
  br label %for.cond40, !dbg !31

for.end43:                                        ; preds = %for.cond40
  br label %for.inc20, !dbg !31
}

declare i64 @List.new()

declare i64 @CfgInfo.__field_get_num_blocks(i64)

declare i64 @List.len(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.push(i64, i64)

declare i64 @CfgInfo.__field_get_rpo_order(i64)

declare i64 @List.__index(i64, i64)

declare i64 @is_reachable(i64, i64)

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @MirBlock.__field_get_stmts(i64)

define internal void @check_stmt(ptr %0, i64 %1, i64 %2, ptr %3, ptr %4, i64 %5, ptr %6, ptr %7) !dbg !40 {
entry:
  %stmt = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %stmt, align 8, !dbg !32
  %bid = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %bid, align 8, !dbg !32
  %num_locals = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %num_locals, align 8, !dbg !32
  %body = alloca ptr, align 8, !dbg !32
  store ptr %3, ptr %body, align 8, !dbg !32
  %state = alloca ptr, align 8, !dbg !32
  store ptr %4, ptr %state, align 8, !dbg !32
  %num_blocks = alloca i64, align 8, !dbg !32
  store i64 %5, ptr %num_blocks, align 8, !dbg !32
  %errors = alloca ptr, align 8, !dbg !32
  store ptr %6, ptr %errors, align 8, !dbg !32
  %total = alloca ptr, align 8, !dbg !32
  store ptr %7, ptr %total, align 8, !dbg !32
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !32
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !32
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !32
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %is.null = icmp eq i64 %fget, 0, !dbg !32
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !32

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !32
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !32
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !32
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !32
  br label %tag.done, !dbg !32

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !32
  br label %tag.done, !dbg !32

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !32
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !32
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !32
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !32
  %ctag = zext i8 %ctag.i8 to i64, !dbg !32
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; preds = %match.arm54, %match.next33, %merge, %match.arm17, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  ret void, !dbg !45

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !32
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !32
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !32
  %stmt2 = load i64, ptr %stmt, align 8, !dbg !32
  %xm.ptr3 = inttoptr i64 %stmt2 to ptr, !dbg !32
  %fget4 = call i64 @MirStmt.__field_get_pos(ptr %xm.ptr3), !dbg !32
  %bid5 = load i64, ptr %bid, align 8, !dbg !32
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !32
  %body7 = load i64, ptr %body, align 8, !dbg !32
  %state8 = load i64, ptr %state, align 8, !dbg !32
  %num_blocks9 = load i64, ptr %num_blocks, align 8, !dbg !32
  %errors10 = load i64, ptr %errors, align 8, !dbg !32
  %total11 = load i64, ptr %total, align 8, !dbg !32
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !32
  %a.ptr12 = inttoptr i64 %fget4 to ptr, !dbg !32
  %a.ptr13 = inttoptr i64 %body7 to ptr, !dbg !32
  %a.ptr14 = inttoptr i64 %state8 to ptr, !dbg !32
  %a.ptr15 = inttoptr i64 %errors10 to ptr, !dbg !32
  %a.ptr16 = inttoptr i64 %total11 to ptr, !dbg !32
  call void @check_assign_borrow(ptr %a.ptr, ptr %a.ptr12, i64 %bid5, i64 %num_locals6, ptr %a.ptr13, ptr %a.ptr14, i64 %num_blocks9, ptr %a.ptr15, ptr %a.ptr16), !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  br label %match.end, !dbg !32

match.next:                                       ; preds = %tag.done
  %ctor.ptr18 = call ptr @MirInstr.Call(), !dbg !32
  %ctag.ptr19 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr18, i32 0, i32 0, !dbg !32
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !32
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !32
  %match.cmp22 = icmp eq i64 %tag, %ctag21, !dbg !32
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !32

match.arm17:                                      ; preds = %match.next
  %subj.ptr224 = inttoptr i64 %fget to ptr, !dbg !32
  %pay.ptr25 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr224, i32 0, i32 1, !dbg !32
  %payload26 = load i64, ptr %pay.ptr25, align 8, !dbg !32
  br label %match.end, !dbg !32

match.next23:                                     ; preds = %match.next
  %ctor.ptr28 = call ptr @MirInstr.Drop(), !dbg !32
  %ctag.ptr29 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr28, i32 0, i32 0, !dbg !32
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !32
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !32
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !32
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !32

match.arm27:                                      ; preds = %match.next23
  %subj.ptr234 = inttoptr i64 %fget to ptr, !dbg !32
  %pay.ptr35 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr234, i32 0, i32 1, !dbg !32
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !32
  %call = call i64 @DropMirInstr.__field_get_place(i64 %payload36), !dbg !46
  %d_place = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %d_place, align 8, !dbg !46
    #dbg_declare(ptr %d_place, !42, !DIExpression(), !47)
  %call37 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !48
  %lid = alloca i64, align 8, !dbg !48
  store i64 %call37, ptr %lid, align 8, !dbg !48
    #dbg_declare(ptr %lid, !43, !DIExpression(), !49)
  %num_locals38 = load i64, ptr %num_locals, align 8, !dbg !48
  %lt = icmp slt i64 %call37, %num_locals38, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

match.next33:                                     ; preds = %match.next23
  %ctor.ptr55 = call ptr @MirInstr.Phi(), !dbg !45
  %ctag.ptr56 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr55, i32 0, i32 0, !dbg !45
  %ctag.i857 = load i8, ptr %ctag.ptr56, align 1, !dbg !45
  %ctag58 = zext i8 %ctag.i857 to i64, !dbg !45
  %match.cmp59 = icmp eq i64 %tag, %ctag58, !dbg !45
  br i1 %match.cmp59, label %match.arm54, label %match.end, !dbg !45

then:                                             ; preds = %match.arm27
  %bid39 = load i64, ptr %bid, align 8, !dbg !45
  %num_locals40 = load i64, ptr %num_locals, align 8, !dbg !45
  %mul = mul i64 %bid39, %num_locals40, !dbg !45
  %add = add i64 %mul, %call37, !dbg !45
  %idx = alloca i64, align 8, !dbg !45
  store i64 %add, ptr %idx, align 8, !dbg !45
    #dbg_declare(ptr %idx, !44, !DIExpression(), !50)
  %state41 = load i64, ptr %state, align 8, !dbg !45
  %call42 = call i64 @List.len(i64 %state41), !dbg !45
  %lt43 = icmp slt i64 %add, %call42, !dbg !45
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !45
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !45
  br i1 %cond45, label %then46, label %else47, !dbg !45

else:                                             ; preds = %match.arm27
  br label %merge, !dbg !45

merge:                                            ; preds = %else, %merge48
  %ifval53 = phi i64 [ %ifval, %merge48 ], [ 0, %else ], !dbg !45
  store i64 %ifval53, ptr %match.res, align 8, !dbg !45
  br label %match.end, !dbg !45

then46:                                           ; preds = %then
  %state49 = load i64, ptr %state, align 8, !dbg !45
  %state50 = load i64, ptr %state, align 8, !dbg !45
  %call51 = call i64 @List.len(i64 %state50), !dbg !45
  %a.ptr52 = inttoptr i64 %state49 to ptr, !dbg !45
  call void @release_borrow(ptr %a.ptr52, i64 %add, i64 %call51), !dbg !45
  br label %merge48, !dbg !45

else47:                                           ; preds = %then
  br label %merge48, !dbg !45

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ 0, %then46 ], [ 0, %else47 ], !dbg !45
  br label %merge, !dbg !45

match.arm54:                                      ; preds = %match.next33
  %subj.ptr260 = inttoptr i64 %fget to ptr, !dbg !45
  %pay.ptr61 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr260, i32 0, i32 1, !dbg !45
  %payload62 = load i64, ptr %pay.ptr61, align 8, !dbg !45
  br label %match.end, !dbg !45
}

declare i64 @MirStmt.__field_get_kind(i64)

declare ptr @MirInstr.Assign(i64)

define internal void @check_assign_borrow(ptr %0, i64 %1, i64 %2, i64 %3, ptr %4, ptr %5, i64 %6, ptr %7, ptr %8) !dbg !51 {
entry:
  %a = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %a, align 8, !dbg !45
  %pos = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %pos, align 8, !dbg !45
  %bid = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %bid, align 8, !dbg !45
  %num_locals = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %num_locals, align 8, !dbg !45
  %body = alloca ptr, align 8, !dbg !45
  store ptr %4, ptr %body, align 8, !dbg !45
  %state = alloca ptr, align 8, !dbg !45
  store ptr %5, ptr %state, align 8, !dbg !45
  %total_len = alloca i64, align 8, !dbg !45
  store i64 %6, ptr %total_len, align 8, !dbg !45
  %errors = alloca ptr, align 8, !dbg !45
  store ptr %7, ptr %errors, align 8, !dbg !45
  %total = alloca ptr, align 8, !dbg !45
  store ptr %8, ptr %total, align 8, !dbg !45
  %a1 = load i64, ptr %a, align 8, !dbg !45
  %xm.ptr = inttoptr i64 %a1 to ptr, !dbg !45
  %fget = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr), !dbg !45
  %match.res = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res, align 8, !dbg !45
  %is.null = icmp eq i64 %fget, 0, !dbg !45
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !45

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !45
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !45
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !45
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !45
  br label %tag.done, !dbg !45

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !45
  br label %tag.done, !dbg !45

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !45
  %ctor.ptr = call ptr @MirRVal.Ref(), !dbg !45
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !45
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !45
  %ctag = zext i8 %ctag.i8 to i64, !dbg !45
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !45
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !45

match.end:                                        ; preds = %match.arm116, %match.next112, %match.arm106, %match.arm96, %match.arm86, %match.arm76, %merge21
  %match.val = load i64, ptr %match.res, align 8, !dbg !59
  ret void, !dbg !59

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !45
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !45
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !45
  %call = call i64 @RefMirRVal.__field_get_place(i64 %payload), !dbg !60
  %r_place = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %r_place, align 8, !dbg !60
    #dbg_declare(ptr %r_place, !53, !DIExpression(), !61)
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !62
  %borrowed_lid = alloca i64, align 8, !dbg !62
  store i64 %call2, ptr %borrowed_lid, align 8, !dbg !62
    #dbg_declare(ptr %borrowed_lid, !54, !DIExpression(), !63)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !62
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !62
  %ge.i64 = zext i1 %ge to i64, !dbg !62
  %cond = trunc i64 %ge.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

match.next:                                       ; preds = %tag.done
  %ctor.ptr77 = call ptr @MirRVal.Use(), !dbg !59
  %ctag.ptr78 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr77, i32 0, i32 0, !dbg !59
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !59
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !59
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !59
  br i1 %match.cmp81, label %match.arm76, label %match.next82, !dbg !59

then:                                             ; preds = %match.arm
  ret void, !dbg !64

else:                                             ; preds = %match.arm
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %bid4 = load i64, ptr %bid, align 8, !dbg !65
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !65
  %mul = mul i64 %bid4, %num_locals5, !dbg !65
  %add = add i64 %mul, %call2, !dbg !65
  %idx = alloca i64, align 8, !dbg !65
  store i64 %add, ptr %idx, align 8, !dbg !65
    #dbg_declare(ptr %idx, !55, !DIExpression(), !66)
  %state6 = load i64, ptr %state, align 8, !dbg !65
  %call7 = call i64 @List.len(i64 %state6), !dbg !65
  %ge8 = icmp sge i64 %add, %call7, !dbg !65
  %ge.i649 = zext i1 %ge8 to i64, !dbg !65
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !65
  br i1 %cond10, label %then11, label %else12, !dbg !65

then11:                                           ; preds = %merge
  ret void, !dbg !67

else12:                                           ; preds = %merge
  br label %merge13, !dbg !67

merge13:                                          ; preds = %else12
  %state14 = load i64, ptr %state, align 8, !dbg !68
  %idx15 = call i64 @List.__index(i64 %state14, i64 %add), !dbg !68
  %current = alloca i64, align 8, !dbg !68
  store i64 %idx15, ptr %current, align 8, !dbg !68
    #dbg_declare(ptr %current, !56, !DIExpression(), !69)
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !68
  %fget17 = call i64 @RefMirRVal.__field_get_mutable(ptr %xm.ptr16), !dbg !68
  %cond18 = trunc i64 %fget17 to i1, !dbg !68
  br i1 %cond18, label %then19, label %else20, !dbg !68

then19:                                           ; preds = %merge13
  %ne = icmp ne i64 %idx15, 0, !dbg !68
  %ne.i64 = zext i1 %ne to i64, !dbg !68
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !68
  br i1 %cond22, label %then23, label %else24, !dbg !68

else20:                                           ; preds = %merge13
  %eq50 = icmp eq i64 %idx15, -1, !dbg !70
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !70
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !70
  br i1 %cond52, label %then53, label %else54, !dbg !70

merge21:                                          ; preds = %merge55, %merge25
  %ifval75 = phi i64 [ %ifval49, %merge25 ], [ %ifval74, %merge55 ], !dbg !59
  store i64 %ifval75, ptr %match.res, align 8, !dbg !59
  br label %match.end, !dbg !59

then23:                                           ; preds = %then19
  %body26 = load i64, ptr %body, align 8, !dbg !70
  %a.ptr = inttoptr i64 %body26 to ptr, !dbg !70
  %call27 = call ptr @local_name(ptr %a.ptr, i64 %call2), !dbg !70
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !70
  %name = alloca i64, align 8, !dbg !70
  store i64 %r.nat, ptr %name, align 8, !dbg !70
    #dbg_declare(ptr %name, !57, !DIExpression(), !71)
  %eq = icmp eq i64 %idx15, -1, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond28 = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond28, label %then29, label %else30, !dbg !70

else24:                                           ; preds = %then19
  %state45 = load i64, ptr %state, align 8, !dbg !70
  %state46 = load i64, ptr %state, align 8, !dbg !70
  %call47 = call i64 @List.len(i64 %state46), !dbg !70
  %a.ptr48 = inttoptr i64 %state45 to ptr, !dbg !70
  call void @set_borrow(ptr %a.ptr48, i64 %add, i64 -1, i64 %call47), !dbg !70
  br label %merge25, !dbg !70

merge25:                                          ; preds = %else24, %merge31
  %ifval49 = phi i64 [ %ifval, %merge31 ], [ 0, %else24 ], !dbg !70
  br label %merge21, !dbg !70

then29:                                           ; preds = %then23
  %errors32 = load i64, ptr %errors, align 8, !dbg !70
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %pos33 = load i64, ptr %pos, align 8, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %pos33, ptr %field, align 8, !dbg !70
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 %r.nat, ptr %field34, align 8, !dbg !70
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  %call36 = call i64 @List.push(i64 %errors32, i64 %struct.i64), !dbg !70
  br label %merge31, !dbg !70

else30:                                           ; preds = %then23
  %errors37 = load i64, ptr %errors, align 8, !dbg !70
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %pos39 = load i64, ptr %pos, align 8, !dbg !70
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !70
  store i64 %pos39, ptr %field40, align 8, !dbg !70
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !70
  store i64 %r.nat, ptr %field41, align 8, !dbg !70
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct38, i32 0, i32 2, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !70
  %struct.i6443 = ptrtoint ptr %struct38 to i64, !dbg !70
  %call44 = call i64 @List.push(i64 %errors37, i64 %struct.i6443), !dbg !70
  br label %merge31, !dbg !70

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %call36, %then29 ], [ %call44, %else30 ], !dbg !70
  br label %merge25, !dbg !70

then53:                                           ; preds = %else20
  %body56 = load i64, ptr %body, align 8, !dbg !59
  %a.ptr57 = inttoptr i64 %body56 to ptr, !dbg !59
  %call58 = call ptr @local_name(ptr %a.ptr57, i64 %call2), !dbg !59
  %r.nat59 = ptrtoint ptr %call58 to i64, !dbg !59
  %name60 = alloca i64, align 8, !dbg !59
  store i64 %r.nat59, ptr %name60, align 8, !dbg !59
    #dbg_declare(ptr %name60, !58, !DIExpression(), !72)
  %errors61 = load i64, ptr %errors, align 8, !dbg !59
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %pos63 = load i64, ptr %pos, align 8, !dbg !59
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !59
  store i64 %pos63, ptr %field64, align 8, !dbg !59
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !59
  store i64 %r.nat59, ptr %field65, align 8, !dbg !59
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct62, i32 0, i32 2, !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field66, align 8, !dbg !59
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !59
  %call68 = call i64 @List.push(i64 %errors61, i64 %struct.i6467), !dbg !59
  br label %merge55, !dbg !59

else54:                                           ; preds = %else20
  %state69 = load i64, ptr %state, align 8, !dbg !59
  %add70 = add i64 %idx15, 1, !dbg !59
  %state71 = load i64, ptr %state, align 8, !dbg !59
  %call72 = call i64 @List.len(i64 %state71), !dbg !59
  %a.ptr73 = inttoptr i64 %state69 to ptr, !dbg !59
  call void @set_borrow(ptr %a.ptr73, i64 %add, i64 %add70, i64 %call72), !dbg !59
  br label %merge55, !dbg !59

merge55:                                          ; preds = %else54, %then53
  %ifval74 = phi i64 [ %call68, %then53 ], [ 0, %else54 ], !dbg !59
  br label %merge21, !dbg !59

match.arm76:                                      ; preds = %match.next
  %subj.ptr283 = inttoptr i64 %fget to ptr, !dbg !59
  %pay.ptr84 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr283, i32 0, i32 1, !dbg !59
  %payload85 = load i64, ptr %pay.ptr84, align 8, !dbg !59
  br label %match.end, !dbg !59

match.next82:                                     ; preds = %match.next
  %ctor.ptr87 = call ptr @MirRVal.BinaryOp(), !dbg !59
  %ctag.ptr88 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr87, i32 0, i32 0, !dbg !59
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !59
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !59
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !59
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !59

match.arm86:                                      ; preds = %match.next82
  %subj.ptr293 = inttoptr i64 %fget to ptr, !dbg !59
  %pay.ptr94 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr293, i32 0, i32 1, !dbg !59
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !59
  br label %match.end, !dbg !59

match.next92:                                     ; preds = %match.next82
  %ctor.ptr97 = call ptr @MirRVal.UnaryOp(), !dbg !59
  %ctag.ptr98 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr97, i32 0, i32 0, !dbg !59
  %ctag.i899 = load i8, ptr %ctag.ptr98, align 1, !dbg !59
  %ctag100 = zext i8 %ctag.i899 to i64, !dbg !59
  %match.cmp101 = icmp eq i64 %tag, %ctag100, !dbg !59
  br i1 %match.cmp101, label %match.arm96, label %match.next102, !dbg !59

match.arm96:                                      ; preds = %match.next92
  %subj.ptr2103 = inttoptr i64 %fget to ptr, !dbg !59
  %pay.ptr104 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2103, i32 0, i32 1, !dbg !59
  %payload105 = load i64, ptr %pay.ptr104, align 8, !dbg !59
  br label %match.end, !dbg !59

match.next102:                                    ; preds = %match.next92
  %ctor.ptr107 = call ptr @MirRVal.Aggregate(), !dbg !59
  %ctag.ptr108 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr107, i32 0, i32 0, !dbg !59
  %ctag.i8109 = load i8, ptr %ctag.ptr108, align 1, !dbg !59
  %ctag110 = zext i8 %ctag.i8109 to i64, !dbg !59
  %match.cmp111 = icmp eq i64 %tag, %ctag110, !dbg !59
  br i1 %match.cmp111, label %match.arm106, label %match.next112, !dbg !59

match.arm106:                                     ; preds = %match.next102
  %subj.ptr2113 = inttoptr i64 %fget to ptr, !dbg !59
  %pay.ptr114 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2113, i32 0, i32 1, !dbg !59
  %payload115 = load i64, ptr %pay.ptr114, align 8, !dbg !59
  br label %match.end, !dbg !59

match.next112:                                    ; preds = %match.next102
  %ctor.ptr117 = call ptr @MirRVal.Cast(), !dbg !59
  %ctag.ptr118 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr117, i32 0, i32 0, !dbg !59
  %ctag.i8119 = load i8, ptr %ctag.ptr118, align 1, !dbg !59
  %ctag120 = zext i8 %ctag.i8119 to i64, !dbg !59
  %match.cmp121 = icmp eq i64 %tag, %ctag120, !dbg !59
  br i1 %match.cmp121, label %match.arm116, label %match.end, !dbg !59

match.arm116:                                     ; preds = %match.next112
  %subj.ptr2122 = inttoptr i64 %fget to ptr, !dbg !59
  %pay.ptr123 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2122, i32 0, i32 1, !dbg !59
  %payload124 = load i64, ptr %pay.ptr123, align 8, !dbg !59
  br label %match.end, !dbg !59
}

declare i64 @MirStmt.__field_get_pos(i64)

declare ptr @MirInstr.Call(i64)

declare ptr @MirInstr.Drop(i64)

declare i64 @DropMirInstr.__field_get_place(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

define internal void @release_borrow(ptr %0, i64 %1, i64 %2) !dbg !73 {
entry:
  %state = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %state, align 8, !dbg !59
  %idx = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %idx, align 8, !dbg !59
  %len = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %len, align 8, !dbg !59
  ret void, !dbg !59
}

declare ptr @MirInstr.Phi(i64)

declare i64 @AssignMirInstr.__field_get_value(i64)

declare ptr @MirRVal.Ref(i64)

declare i64 @RefMirRVal.__field_get_place(i64)

declare i64 @RefMirRVal.__field_get_mutable(i64)

define internal ptr @local_name(ptr %0, i64 %1) !dbg !74 {
entry:
  %body = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %body, align 8, !dbg !59
  %lid = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %lid, align 8, !dbg !59
  %body1 = load i64, ptr %body, align 8, !dbg !78
  %call = call i64 @MirBody.__field_get_locals(i64 %body1), !dbg !78
  %locals = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %locals, align 8, !dbg !78
    #dbg_declare(ptr %locals, !76, !DIExpression(), !79)
  %lid2 = load i64, ptr %lid, align 8, !dbg !78
  %call3 = call i64 @List.len(i64 %call), !dbg !78
  %lt = icmp slt i64 %lid2, %call3, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %lid4 = load i64, ptr %lid, align 8, !dbg !80
  %call5 = call i64 @List.__index(i64 %call, i64 %lid4), !dbg !80
  %local = alloca i64, align 8, !dbg !80
  store i64 %call5, ptr %local, align 8, !dbg !80
    #dbg_declare(ptr %local, !77, !DIExpression(), !81)
  %call6 = call i64 @MirLocal.__field_get_name(i64 %call5), !dbg !82
  %ret.ptr = inttoptr i64 %call6 to ptr, !dbg !82
  ret ptr %ret.ptr, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !83
}

define internal void @set_borrow(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !84 {
entry:
  %state = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %state, align 8, !dbg !59
  %idx = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %idx, align 8, !dbg !59
  %val = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %val, align 8, !dbg !59
  %len = alloca i64, align 8, !dbg !59
  store i64 %3, ptr %len, align 8, !dbg !59
  ret void, !dbg !59
}

declare ptr @MirRVal.Use(i64)

declare ptr @MirRVal.BinaryOp(i64)

declare ptr @MirRVal.UnaryOp(i64)

declare ptr @MirRVal.Aggregate(i64)

declare ptr @MirRVal.Cast(i64)

declare i64 @MirLocal.__field_get_name(i64)

define i1 @has_borrow_errors(ptr %0) !dbg !85 {
entry:
  %result = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %result, align 8, !dbg !83
  %result1 = load ptr, ptr %result, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !86
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !86
  %errors = load i64, ptr %field, align 8, !dbg !86
  %call = call i64 @List.len(i64 %errors), !dbg !86
  %gt = icmp sgt i64 %call, 0, !dbg !86
  %gt.i64 = zext i1 %gt to i64, !dbg !86
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !86
  ret i1 %r.i1, !dbg !86
}

define i64 @borrow_error_count(ptr %0) !dbg !87 {
entry:
  %result = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %result, align 8, !dbg !86
  %result1 = load ptr, ptr %result, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !88
  %errors = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @List.len(i64 %errors), !dbg !88
  ret i64 %call, !dbg !88
}

define ptr @get_borrow_error(ptr %0, i64 %1) !dbg !89 {
entry:
  %result = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %result, align 8, !dbg !88
  %idx = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %idx, align 8, !dbg !88
  %result1 = load ptr, ptr %result, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %errors = load i64, ptr %field, align 8, !dbg !90
  %idx2 = load i64, ptr %idx, align 8, !dbg !90
  %idx3 = call i64 @List.__index(i64 %errors, i64 %idx2), !dbg !90
  %ret.ptr = inttoptr i64 %idx3 to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/borrow.vl", directory: ".")
!2 = distinct !DISubprogram(name: "check_borrows", linkageName: "check_borrows", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15}
!6 = !DILocalVariable(name: "errors", scope: !2, file: !1, line: 52, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 53, type: !7)
!9 = !DILocalVariable(name: "num_locals", scope: !2, file: !1, line: 54, type: !7)
!10 = !DILocalVariable(name: "borrow_state", scope: !2, file: !1, line: 60, type: !7)
!11 = !DILocalVariable(name: "total_borrows", scope: !2, file: !1, line: 65, type: !7)
!12 = !DILocalVariable(name: "bid", scope: !2, file: !1, line: 67, type: !7)
!13 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 71, type: !7)
!14 = !DILocalVariable(name: "blk_stmts", scope: !2, file: !1, line: 73, type: !7)
!15 = !DILocalVariable(name: "stmt", scope: !2, file: !1, line: 76, type: !7)
!16 = !DILocation(line: 52, column: 5, scope: !2)
!17 = !DILocation(line: 52, scope: !2)
!18 = !DILocation(line: 53, column: 5, scope: !2)
!19 = !DILocation(line: 53, scope: !2)
!20 = !DILocation(line: 54, column: 5, scope: !2)
!21 = !DILocation(line: 54, scope: !2)
!22 = !DILocation(line: 56, column: 9, scope: !2)
!23 = !DILocation(line: 60, column: 5, scope: !2)
!24 = !DILocation(line: 60, scope: !2)
!25 = !DILocation(line: 61, column: 5, scope: !2)
!26 = !DILocation(line: 65, column: 5, scope: !2)
!27 = !DILocation(line: 65, scope: !2)
!28 = !DILocation(line: 66, column: 5, scope: !2)
!29 = !DILocation(line: 67, column: 9, scope: !2)
!30 = !DILocation(line: 67, scope: !2)
!31 = !DILocation(line: 76, column: 13, scope: !2)
!32 = !DILocation(line: 81, column: 5, scope: !2)
!33 = !DILocation(line: 69, column: 13, scope: !2)
!34 = !DILocation(line: 71, column: 9, scope: !2)
!35 = !DILocation(line: 71, scope: !2)
!36 = !DILocation(line: 73, column: 9, scope: !2)
!37 = !DILocation(line: 73, scope: !2)
!38 = !DILocation(line: 75, column: 9, scope: !2)
!39 = !DILocation(line: 76, scope: !2)
!40 = distinct !DISubprogram(name: "check_stmt", linkageName: "check_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43, !44}
!42 = !DILocalVariable(name: "d_place", scope: !40, file: !1, line: 100, type: !7)
!43 = !DILocalVariable(name: "lid", scope: !40, file: !1, line: 101, type: !7)
!44 = !DILocalVariable(name: "idx", scope: !40, file: !1, line: 103, type: !7)
!45 = !DILocation(line: 103, column: 17, scope: !40)
!46 = !DILocation(line: 100, column: 13, scope: !40)
!47 = !DILocation(line: 100, scope: !40)
!48 = !DILocation(line: 101, column: 13, scope: !40)
!49 = !DILocation(line: 101, scope: !40)
!50 = !DILocation(line: 103, scope: !40)
!51 = distinct !DISubprogram(name: "check_assign_borrow", linkageName: "check_assign_borrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57, !58}
!53 = !DILocalVariable(name: "r_place", scope: !51, file: !1, line: 122, type: !7)
!54 = !DILocalVariable(name: "borrowed_lid", scope: !51, file: !1, line: 123, type: !7)
!55 = !DILocalVariable(name: "idx", scope: !51, file: !1, line: 127, type: !7)
!56 = !DILocalVariable(name: "current", scope: !51, file: !1, line: 131, type: !7)
!57 = !DILocalVariable(name: "name", scope: !51, file: !1, line: 135, type: !7)
!58 = !DILocalVariable(name: "name", scope: !51, file: !1, line: 153, type: !7)
!59 = !DILocation(line: 153, column: 21, scope: !51)
!60 = !DILocation(line: 122, column: 13, scope: !51)
!61 = !DILocation(line: 122, scope: !51)
!62 = !DILocation(line: 123, column: 13, scope: !51)
!63 = !DILocation(line: 123, scope: !51)
!64 = !DILocation(line: 125, column: 17, scope: !51)
!65 = !DILocation(line: 127, column: 13, scope: !51)
!66 = !DILocation(line: 127, scope: !51)
!67 = !DILocation(line: 129, column: 17, scope: !51)
!68 = !DILocation(line: 131, column: 13, scope: !51)
!69 = !DILocation(line: 131, scope: !51)
!70 = !DILocation(line: 135, column: 21, scope: !51)
!71 = !DILocation(line: 135, scope: !51)
!72 = !DILocation(line: 153, scope: !51)
!73 = distinct !DISubprogram(name: "release_borrow", linkageName: "release_borrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = distinct !DISubprogram(name: "local_name", linkageName: "local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "locals", scope: !74, file: !1, line: 192, type: !7)
!77 = !DILocalVariable(name: "local", scope: !74, file: !1, line: 194, type: !7)
!78 = !DILocation(line: 192, column: 5, scope: !74)
!79 = !DILocation(line: 192, scope: !74)
!80 = !DILocation(line: 194, column: 9, scope: !74)
!81 = !DILocation(line: 194, scope: !74)
!82 = !DILocation(line: 195, column: 9, scope: !74)
!83 = !DILocation(line: 197, column: 5, scope: !74)
!84 = distinct !DISubprogram(name: "set_borrow", linkageName: "set_borrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = distinct !DISubprogram(name: "has_borrow_errors", linkageName: "has_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 205, column: 5, scope: !85)
!87 = distinct !DISubprogram(name: "borrow_error_count", linkageName: "borrow_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 209, column: 5, scope: !87)
!89 = distinct !DISubprogram(name: "get_borrow_error", linkageName: "get_borrow_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 213, column: 5, scope: !89)

; ModuleID = 'bootstrap/stage2/src/mir/borrow.vl'
source_filename = "bootstrap/stage2/src/mir/borrow.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@BORROW_OWNED = constant i64 0
@BORROW_MUT = constant i64 -1
@.vstr = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"cannot create mutable borrow: already mutably borrowed\00" }>
@.vstr.1 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"cannot create mutable borrow: shared borrows exist\00" }>
@.vstr.2 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"cannot create shared borrow: already mutably borrowed\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

define i64 @BorrowError.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BorrowError.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowError.__field_get_local_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %local_name = load i64, ptr %f.ptr, align 8
  ret i64 %local_name
}

define i64 @BorrowError.__field_set_local_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @BorrowError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @BorrowResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BorrowResult.__field_get_num_borrows_tracked(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %num_borrows_tracked = load i64, ptr %f.ptr, align 8
  ret i64 %num_borrows_tracked
}

define i64 @BorrowResult.__field_set_num_borrows_tracked(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @check_borrows(i64 %0, i64 %1) !dbg !2 {
entry:
  %body = alloca i64, align 8
  store i64 %0, ptr %body, align 8
  %cfg = alloca i64, align 8
  store i64 %1, ptr %cfg, align 8
  %errors = alloca i64, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !16
  store i64 %call, ptr %errors, align 8, !dbg !16, !tbaa !17
    #dbg_declare(ptr %errors, !6, !DIExpression(), !21)
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !22, !tbaa !17
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %num_blocks = load i64, ptr %field, align 8, !dbg !22
  %n = alloca i64, align 8, !dbg !22
  store i64 %num_blocks, ptr %n, align 8, !dbg !22
    #dbg_declare(ptr %n, !8, !DIExpression(), !23)
  %body2 = load i64, ptr %body, align 8, !dbg !24, !tbaa !17
  %s.ptr3 = inttoptr i64 %body2 to ptr, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !24
  %locals = load i64, ptr %field4, align 8, !dbg !24
  %call5 = call i64 @List.len(i64 %locals), !dbg !24
  %num_locals = alloca i64, align 8, !dbg !24
  store i64 %call5, ptr %num_locals, align 8, !dbg !24
    #dbg_declare(ptr %num_locals, !9, !DIExpression(), !25)
  %eq = icmp eq i64 %num_blocks, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %or.l = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !24

or.rhs:                                           ; preds = %entry
  %eq6 = icmp eq i64 %call5, 0, !dbg !24
  %eq.i647 = zext i1 %eq6 to i64, !dbg !24
  br label %or.merge, !dbg !24

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i647, %or.rhs ], !dbg !24
  %cond = trunc i64 %or to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %or.merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %errors8 = load i64, ptr %errors, align 8, !dbg !26, !tbaa !17
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %errors8, ptr %field9, align 8, !dbg !26
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 0, ptr %field10, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26

else:                                             ; preds = %or.merge
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %borrow_state = alloca i64, align 8, !dbg !27
  %call11 = call i64 @List.new(), !dbg !27
  store i64 %call11, ptr %borrow_state, align 8, !dbg !27, !tbaa !17
    #dbg_declare(ptr %borrow_state, !10, !DIExpression(), !28)
  %mul = mul i64 %num_blocks, %call5, !dbg !29
  %i = alloca i64, align 8, !dbg !29
  store i64 0, ptr %i, align 8, !dbg !29
  br label %for.cond, !dbg !29

for.cond:                                         ; preds = %for.inc, %merge
  %i12 = load i64, ptr %i, align 8, !dbg !29
  %cmp = icmp slt i64 %i12, %mul, !dbg !29
  br i1 %cmp, label %for.body, label %for.end, !dbg !29

for.body:                                         ; preds = %for.cond
  %borrow_state13 = load i64, ptr %borrow_state, align 8, !dbg !29, !tbaa !17
  %call14 = call i64 @List.push(i64 %borrow_state13, i64 0), !dbg !29
  br label %for.inc, !dbg !29

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !29
  %i.next = add i64 %i.cur, 1, !dbg !29
  store i64 %i.next, ptr %i, align 8, !dbg !29
  br label %for.cond, !dbg !29

for.end:                                          ; preds = %for.cond
  %total_borrows = alloca i64, align 8, !dbg !30
  store i64 0, ptr %total_borrows, align 8, !dbg !30, !tbaa !17
    #dbg_declare(ptr %total_borrows, !11, !DIExpression(), !31)
  %cfg15 = load i64, ptr %cfg, align 8, !dbg !32, !tbaa !17
  %s.ptr16 = inttoptr i64 %cfg15 to ptr, !dbg !32
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 8, !dbg !32
  %rpo_order = load i64, ptr %field17, align 8, !dbg !32
  %call18 = call i64 @List.len(i64 %rpo_order), !dbg !32
  %ri = alloca i64, align 8, !dbg !32
  store i64 0, ptr %ri, align 8, !dbg !32
  br label %for.cond19, !dbg !32

for.cond19:                                       ; preds = %for.inc21, %for.end
  %i23 = load i64, ptr %ri, align 8, !dbg !32
  %cmp24 = icmp slt i64 %i23, %call18, !dbg !32
  br i1 %cmp24, label %for.body20, label %for.end22, !dbg !32

for.body20:                                       ; preds = %for.cond19
  %cfg25 = load i64, ptr %cfg, align 8, !dbg !33, !tbaa !17
  %s.ptr26 = inttoptr i64 %cfg25 to ptr, !dbg !33
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 8, !dbg !33
  %rpo_order28 = load i64, ptr %field27, align 8, !dbg !33
  %ri29 = load i64, ptr %ri, align 8, !dbg !33, !tbaa !17
  %idx = call i64 @List.__index(i64 %rpo_order28, i64 %ri29), !dbg !33
  %bid = alloca i64, align 8, !dbg !33
  store i64 %idx, ptr %bid, align 8, !dbg !33
    #dbg_declare(ptr %bid, !12, !DIExpression(), !34)
  %cfg30 = load i64, ptr %cfg, align 8, !dbg !33, !tbaa !17
  %call31 = call i64 @is_reachable(i64 %cfg30, i64 %idx), !dbg !33
  %not.cmp = icmp eq i64 %call31, 0, !dbg !33
  %not = zext i1 %not.cmp to i64, !dbg !33
  %cond32 = trunc i64 %not to i1, !dbg !33
  br i1 %cond32, label %then33, label %else34, !dbg !33

for.inc21:                                        ; preds = %for.end45
  %i.cur58 = load i64, ptr %ri, align 8, !dbg !35
  %i.next59 = add i64 %i.cur58, 1, !dbg !35
  store i64 %i.next59, ptr %ri, align 8, !dbg !35
  br label %for.cond19, !dbg !35

for.end22:                                        ; preds = %for.cond19
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %errors61 = load i64, ptr %errors, align 8, !dbg !36, !tbaa !17
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !36
  store i64 %errors61, ptr %field62, align 8, !dbg !36
  %total_borrows63 = load i64, ptr %total_borrows, align 8, !dbg !36, !tbaa !17
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !36
  store i64 %total_borrows63, ptr %field64, align 8, !dbg !36
  %struct.i6465 = ptrtoint ptr %struct60 to i64, !dbg !36
  ret i64 %struct.i6465, !dbg !36

then33:                                           ; preds = %for.body20
  br label %merge35, !dbg !37

else34:                                           ; preds = %for.body20
  br label %merge35, !dbg !37

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !37
  %body36 = load i64, ptr %body, align 8, !dbg !38, !tbaa !17
  %s.ptr37 = inttoptr i64 %body36 to ptr, !dbg !38
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !38
  %blocks = load i64, ptr %field38, align 8, !dbg !38
  %idx39 = call i64 @List.__index(i64 %blocks, i64 %idx), !dbg !38
  %blk = alloca i64, align 8, !dbg !38
  store i64 %idx39, ptr %blk, align 8, !dbg !38
    #dbg_declare(ptr %blk, !13, !DIExpression(), !39)
  %call40 = call i64 @MirBlock.__field_get_stmts(i64 %idx39), !dbg !40
  %blk_stmts = alloca i64, align 8, !dbg !40
  store i64 %call40, ptr %blk_stmts, align 8, !dbg !40
    #dbg_declare(ptr %blk_stmts, !14, !DIExpression(), !41)
  %call41 = call i64 @List.len(i64 %call40), !dbg !42
  %si = alloca i64, align 8, !dbg !42
  store i64 0, ptr %si, align 8, !dbg !42
  br label %for.cond42, !dbg !42

for.cond42:                                       ; preds = %for.inc44, %merge35
  %i46 = load i64, ptr %si, align 8, !dbg !42
  %cmp47 = icmp slt i64 %i46, %call41, !dbg !42
  br i1 %cmp47, label %for.body43, label %for.end45, !dbg !42

for.body43:                                       ; preds = %for.cond42
  %si48 = load i64, ptr %si, align 8, !dbg !35, !tbaa !17
  %idx49 = call i64 @List.__index(i64 %call40, i64 %si48), !dbg !35
  %stmt = alloca i64, align 8, !dbg !35
  store i64 %idx49, ptr %stmt, align 8, !dbg !35
    #dbg_declare(ptr %stmt, !15, !DIExpression(), !43)
  %body50 = load i64, ptr %body, align 8, !dbg !35, !tbaa !17
  %borrow_state51 = load i64, ptr %borrow_state, align 8, !dbg !35, !tbaa !17
  %ref = load ptr, ptr %borrow_state, align 8, !dbg !35, !tbaa !44
  %errors52 = load i64, ptr %errors, align 8, !dbg !35, !tbaa !17
  %ref53 = load ptr, ptr %errors, align 8, !dbg !35, !tbaa !44
  %total_borrows54 = load i64, ptr %total_borrows, align 8, !dbg !35, !tbaa !17
  %call55 = call i64 @check_stmt(i64 %idx49, i64 %idx, i64 %call5, i64 %body50, ptr %ref, i64 %num_blocks, ptr %ref53, ptr %total_borrows), !dbg !35
  br label %for.inc44, !dbg !35

for.inc44:                                        ; preds = %for.body43
  %i.cur56 = load i64, ptr %si, align 8, !dbg !35
  %i.next57 = add i64 %i.cur56, 1, !dbg !35
  store i64 %i.next57, ptr %si, align 8, !dbg !35
  br label %for.cond42, !dbg !35

for.end45:                                        ; preds = %for.cond42
  br label %for.inc21, !dbg !35
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @is_reachable(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @check_stmt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) !dbg !46 {
entry:
  %stmt = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %stmt, align 8, !dbg !36
  %bid = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %bid, align 8, !dbg !36
  %num_locals = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %num_locals, align 8, !dbg !36
  %body = alloca i64, align 8, !dbg !36
  store i64 %3, ptr %body, align 8, !dbg !36
  %state = alloca i64, align 8, !dbg !36
  store i64 %4, ptr %state, align 8, !dbg !36
  %num_blocks = alloca i64, align 8, !dbg !36
  store i64 %5, ptr %num_blocks, align 8, !dbg !36
  %errors = alloca i64, align 8, !dbg !36
  store i64 %6, ptr %errors, align 8, !dbg !36
  %total = alloca i64, align 8, !dbg !36
  store i64 %7, ptr %total, align 8, !dbg !36
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !36, !tbaa !17
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !36
  %kind = load i64, ptr %field, align 8, !dbg !36
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %kind, 255, !dbg !36
  %match.cmp = icmp eq i64 %tag, 0, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

match.end:                                        ; preds = %match.arm37, %match.next18, %merge, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  ret i64 %match.val, !dbg !51

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !36
  %stmt2 = load i64, ptr %stmt, align 8, !dbg !36, !tbaa !17
  %s.ptr3 = inttoptr i64 %stmt2 to ptr, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !36
  %pos = load i64, ptr %field4, align 8, !dbg !36
  %bid5 = load i64, ptr %bid, align 8, !dbg !36, !tbaa !17
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !36, !tbaa !17
  %body7 = load i64, ptr %body, align 8, !dbg !36, !tbaa !17
  %state8 = load i64, ptr %state, align 8, !dbg !36, !tbaa !17
  %num_blocks9 = load i64, ptr %num_blocks, align 8, !dbg !36, !tbaa !17
  %errors10 = load i64, ptr %errors, align 8, !dbg !36, !tbaa !17
  %total11 = load i64, ptr %total, align 8, !dbg !36, !tbaa !17
  %call = call i64 @check_assign_borrow(i64 %payload, i64 %pos, i64 %bid5, i64 %num_locals6, i64 %body7, i64 %state8, i64 %num_blocks9, i64 %errors10, i64 %total11), !dbg !36
  store i64 %call, ptr %match.res, align 8, !dbg !36
  br label %match.end, !dbg !36

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !36
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !36

match.arm12:                                      ; preds = %match.next
  %payload15 = ashr i64 %kind, 8, !dbg !36
  br label %match.end, !dbg !36

match.next14:                                     ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 2, !dbg !36
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !36

match.arm16:                                      ; preds = %match.next14
  %payload19 = ashr i64 %kind, 8, !dbg !36
  %call20 = call i64 @DropMirInstr.__field_get_place(i64 %payload19), !dbg !52
  %d_place = alloca i64, align 8, !dbg !52
  store i64 %call20, ptr %d_place, align 8, !dbg !52
    #dbg_declare(ptr %d_place, !48, !DIExpression(), !53)
  %call21 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call20), !dbg !54
  %lid = alloca i64, align 8, !dbg !54
  store i64 %call21, ptr %lid, align 8, !dbg !54
    #dbg_declare(ptr %lid, !49, !DIExpression(), !55)
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !54, !tbaa !17
  %lt = icmp slt i64 %call21, %num_locals22, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

match.next18:                                     ; preds = %match.next14
  %match.cmp38 = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp38, label %match.arm37, label %match.end, !dbg !51

then:                                             ; preds = %match.arm16
  %bid23 = load i64, ptr %bid, align 8, !dbg !51, !tbaa !17
  %num_locals24 = load i64, ptr %num_locals, align 8, !dbg !51, !tbaa !17
  %mul = mul i64 %bid23, %num_locals24, !dbg !51
  %add = add i64 %mul, %call21, !dbg !51
  %idx = alloca i64, align 8, !dbg !51
  store i64 %add, ptr %idx, align 8, !dbg !51
    #dbg_declare(ptr %idx, !50, !DIExpression(), !56)
  %state25 = load i64, ptr %state, align 8, !dbg !51, !tbaa !17
  %tlen = call i64 @__typed_list_len(i64 %state25), !dbg !51
  %lt26 = icmp slt i64 %add, %tlen, !dbg !51
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !51
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !51
  br i1 %cond28, label %then29, label %else30, !dbg !51

else:                                             ; preds = %match.arm16
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %merge31
  %ifval36 = phi i64 [ %ifval, %merge31 ], [ 0, %else ], !dbg !51
  store i64 %ifval36, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

then29:                                           ; preds = %then
  %state32 = load i64, ptr %state, align 8, !dbg !51, !tbaa !17
  %state33 = load i64, ptr %state, align 8, !dbg !51, !tbaa !17
  %tlen34 = call i64 @__typed_list_len(i64 %state33), !dbg !51
  %call35 = call i64 @release_borrow(i64 %state32, i64 %add, i64 %tlen34), !dbg !51
  br label %merge31, !dbg !51

else30:                                           ; preds = %then
  br label %merge31, !dbg !51

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %call35, %then29 ], [ 0, %else30 ], !dbg !51
  br label %merge, !dbg !51

match.arm37:                                      ; preds = %match.next18
  %payload39 = ashr i64 %kind, 8, !dbg !51
  br label %match.end, !dbg !51
}

define internal i64 @check_assign_borrow(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8) !dbg !57 {
entry:
  %a = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %a, align 8, !dbg !51
  %pos = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %pos, align 8, !dbg !51
  %bid = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %bid, align 8, !dbg !51
  %num_locals = alloca i64, align 8, !dbg !51
  store i64 %3, ptr %num_locals, align 8, !dbg !51
  %body = alloca i64, align 8, !dbg !51
  store i64 %4, ptr %body, align 8, !dbg !51
  %state = alloca i64, align 8, !dbg !51
  store i64 %5, ptr %state, align 8, !dbg !51
  %total_len = alloca i64, align 8, !dbg !51
  store i64 %6, ptr %total_len, align 8, !dbg !51
  %errors = alloca i64, align 8, !dbg !51
  store i64 %7, ptr %errors, align 8, !dbg !51
  %total = alloca i64, align 8, !dbg !51
  store i64 %8, ptr %total, align 8, !dbg !51
  %a1 = load i64, ptr %a, align 8, !dbg !51, !tbaa !17
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  %value = load i64, ptr %field, align 8, !dbg !51
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %value, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.arm86, %match.next84, %match.arm82, %match.arm78, %match.arm74, %match.arm70, %merge19
  %match.val = load i64, ptr %match.res, align 8, !dbg !65
  ret i64 %match.val, !dbg !65

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %value, 8, !dbg !51
  %call = call i64 @RefMirRVal.__field_get_place(i64 %payload), !dbg !66
  %r_place = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %r_place, align 8, !dbg !66
    #dbg_declare(ptr %r_place, !59, !DIExpression(), !67)
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !68
  %borrowed_lid = alloca i64, align 8, !dbg !68
  store i64 %call2, ptr %borrowed_lid, align 8, !dbg !68
    #dbg_declare(ptr %borrowed_lid, !60, !DIExpression(), !69)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !68, !tbaa !17
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !68
  %ge.i64 = zext i1 %ge to i64, !dbg !68
  %cond = trunc i64 %ge.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

match.next:                                       ; preds = %entry
  %match.cmp71 = icmp eq i64 %tag, 0, !dbg !65
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !65

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !70

else:                                             ; preds = %match.arm
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %bid4 = load i64, ptr %bid, align 8, !dbg !71, !tbaa !17
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !71, !tbaa !17
  %mul = mul i64 %bid4, %num_locals5, !dbg !71
  %add = add i64 %mul, %call2, !dbg !71
  %idx = alloca i64, align 8, !dbg !71
  store i64 %add, ptr %idx, align 8, !dbg !71
    #dbg_declare(ptr %idx, !61, !DIExpression(), !72)
  %state6 = load i64, ptr %state, align 8, !dbg !71, !tbaa !17
  %tlen = call i64 @__typed_list_len(i64 %state6), !dbg !71
  %ge7 = icmp sge i64 %add, %tlen, !dbg !71
  %ge.i648 = zext i1 %ge7 to i64, !dbg !71
  %cond9 = trunc i64 %ge.i648 to i1, !dbg !71
  br i1 %cond9, label %then10, label %else11, !dbg !71

then10:                                           ; preds = %merge
  ret i64 0, !dbg !73

else11:                                           ; preds = %merge
  br label %merge12, !dbg !73

merge12:                                          ; preds = %else11
  %state13 = load i64, ptr %state, align 8, !dbg !74, !tbaa !17
  %tget = call i64 @__typed_list_get_8(i64 %state13, i64 %add), !dbg !74
  %current = alloca i64, align 8, !dbg !74
  store i64 %tget, ptr %current, align 8, !dbg !74
    #dbg_declare(ptr %current, !62, !DIExpression(), !75)
  %s.ptr14 = inttoptr i64 %payload to ptr, !dbg !74
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !74
  %mutable = load i64, ptr %field15, align 8, !dbg !74
  %cond16 = trunc i64 %mutable to i1, !dbg !74
  br i1 %cond16, label %then17, label %else18, !dbg !74

then17:                                           ; preds = %merge12
  %ne = icmp ne i64 %tget, 0, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond20, label %then21, label %else22, !dbg !74

else18:                                           ; preds = %merge12
  %eq47 = icmp eq i64 %tget, -1, !dbg !76
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !76
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !76
  br i1 %cond49, label %then50, label %else51, !dbg !76

merge19:                                          ; preds = %merge52, %merge23
  %ifval69 = phi i64 [ %ifval46, %merge23 ], [ %ifval68, %merge52 ], !dbg !65
  store i64 %ifval69, ptr %match.res, align 8, !dbg !65
  br label %match.end, !dbg !65

then21:                                           ; preds = %then17
  %body24 = load i64, ptr %body, align 8, !dbg !76, !tbaa !17
  %call25 = call i64 @local_name(i64 %body24, i64 %call2), !dbg !76
  %name = alloca i64, align 8, !dbg !76
  store i64 %call25, ptr %name, align 8, !dbg !76
    #dbg_declare(ptr %name, !63, !DIExpression(), !77)
  %eq = icmp eq i64 %tget, -1, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond26 = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond26, label %then27, label %else28, !dbg !76

else22:                                           ; preds = %then17
  %state42 = load i64, ptr %state, align 8, !dbg !76, !tbaa !17
  %state43 = load i64, ptr %state, align 8, !dbg !76, !tbaa !17
  %tlen44 = call i64 @__typed_list_len(i64 %state43), !dbg !76
  %call45 = call i64 @set_borrow(i64 %state42, i64 %add, i64 -1, i64 %tlen44), !dbg !76
  br label %merge23, !dbg !76

merge23:                                          ; preds = %else22, %merge29
  %ifval46 = phi i64 [ %ifval, %merge29 ], [ %call45, %else22 ], !dbg !76
  br label %merge19, !dbg !76

then27:                                           ; preds = %then21
  %errors30 = load i64, ptr %errors, align 8, !dbg !76, !tbaa !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %pos31 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !17
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !76
  store i64 %pos31, ptr %field32, align 8, !dbg !76
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !76
  store i64 %call25, ptr %field33, align 8, !dbg !76
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !76
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !76
  %9 = call i64 @__typed_list_push_8(i64 %errors30, i64 %struct.i64), !dbg !76
  br label %merge29, !dbg !76

else28:                                           ; preds = %then21
  %errors35 = load i64, ptr %errors, align 8, !dbg !76, !tbaa !17
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %pos37 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !17
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !76
  store i64 %pos37, ptr %field38, align 8, !dbg !76
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !76
  store i64 %call25, ptr %field39, align 8, !dbg !76
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field40, align 8, !dbg !76
  %struct.i6441 = ptrtoint ptr %struct36 to i64, !dbg !76
  %10 = call i64 @__typed_list_push_8(i64 %errors35, i64 %struct.i6441), !dbg !76
  br label %merge29, !dbg !76

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %9, %then27 ], [ %10, %else28 ], !dbg !76
  br label %merge23, !dbg !76

then50:                                           ; preds = %else18
  %body53 = load i64, ptr %body, align 8, !dbg !65, !tbaa !17
  %call54 = call i64 @local_name(i64 %body53, i64 %call2), !dbg !65
  %name55 = alloca i64, align 8, !dbg !65
  store i64 %call54, ptr %name55, align 8, !dbg !65
    #dbg_declare(ptr %name55, !64, !DIExpression(), !78)
  %errors56 = load i64, ptr %errors, align 8, !dbg !65, !tbaa !17
  %struct57 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %pos58 = load i64, ptr %pos, align 8, !dbg !65, !tbaa !17
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct57, i32 0, i32 0, !dbg !65
  store i64 %pos58, ptr %field59, align 8, !dbg !65
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct57, i32 0, i32 1, !dbg !65
  store i64 %call54, ptr %field60, align 8, !dbg !65
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct57, i32 0, i32 2, !dbg !65
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field61, align 8, !dbg !65
  %struct.i6462 = ptrtoint ptr %struct57 to i64, !dbg !65
  %11 = call i64 @__typed_list_push_8(i64 %errors56, i64 %struct.i6462), !dbg !65
  br label %merge52, !dbg !65

else51:                                           ; preds = %else18
  %state63 = load i64, ptr %state, align 8, !dbg !65, !tbaa !17
  %add64 = add i64 %tget, 1, !dbg !65
  %state65 = load i64, ptr %state, align 8, !dbg !65, !tbaa !17
  %tlen66 = call i64 @__typed_list_len(i64 %state65), !dbg !65
  %call67 = call i64 @set_borrow(i64 %state63, i64 %add, i64 %add64, i64 %tlen66), !dbg !65
  br label %merge52, !dbg !65

merge52:                                          ; preds = %else51, %then50
  %ifval68 = phi i64 [ %11, %then50 ], [ %call67, %else51 ], !dbg !65
  br label %merge19, !dbg !65

match.arm70:                                      ; preds = %match.next
  %payload73 = ashr i64 %value, 8, !dbg !65
  br label %match.end, !dbg !65

match.next72:                                     ; preds = %match.next
  %match.cmp75 = icmp eq i64 %tag, 1, !dbg !65
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !65

match.arm74:                                      ; preds = %match.next72
  %payload77 = ashr i64 %value, 8, !dbg !65
  br label %match.end, !dbg !65

match.next76:                                     ; preds = %match.next72
  %match.cmp79 = icmp eq i64 %tag, 2, !dbg !65
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !65

match.arm78:                                      ; preds = %match.next76
  %payload81 = ashr i64 %value, 8, !dbg !65
  br label %match.end, !dbg !65

match.next80:                                     ; preds = %match.next76
  %match.cmp83 = icmp eq i64 %tag, 4, !dbg !65
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !65

match.arm82:                                      ; preds = %match.next80
  %payload85 = ashr i64 %value, 8, !dbg !65
  br label %match.end, !dbg !65

match.next84:                                     ; preds = %match.next80
  %match.cmp87 = icmp eq i64 %tag, 5, !dbg !65
  br i1 %match.cmp87, label %match.arm86, label %match.end, !dbg !65

match.arm86:                                      ; preds = %match.next84
  %payload88 = ashr i64 %value, 8, !dbg !65
  br label %match.end, !dbg !65
}

declare i64 @DropMirInstr.__field_get_place(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @__typed_list_len(i64)

define internal i64 @release_borrow(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %state = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %state, align 8, !dbg !65
  %idx = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %idx, align 8, !dbg !65
  %len = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %len, align 8, !dbg !65
  ret i64 0, !dbg !65
}

declare i64 @RefMirRVal.__field_get_place(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @local_name(i64 %0, i64 %1) !dbg !80 {
entry:
  %body = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %body, align 8, !dbg !65
  %lid = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %lid, align 8, !dbg !65
  %body1 = load i64, ptr %body, align 8, !dbg !84, !tbaa !17
  %call = call i64 @MirBody.__field_get_locals(i64 %body1), !dbg !84
  %locals = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %locals, align 8, !dbg !84
    #dbg_declare(ptr %locals, !82, !DIExpression(), !85)
  %lid2 = load i64, ptr %lid, align 8, !dbg !84, !tbaa !17
  %call3 = call i64 @List.len(i64 %call), !dbg !84
  %lt = icmp slt i64 %lid2, %call3, !dbg !84
  %lt.i64 = zext i1 %lt to i64, !dbg !84
  %cond = trunc i64 %lt.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %lid4 = load i64, ptr %lid, align 8, !dbg !86, !tbaa !17
  %call5 = call i64 @List.__index(i64 %call, i64 %lid4), !dbg !86
  %local = alloca i64, align 8, !dbg !86
  store i64 %call5, ptr %local, align 8, !dbg !86
    #dbg_declare(ptr %local, !83, !DIExpression(), !87)
  %call6 = call i64 @MirLocal.__field_get_name(i64 %call5), !dbg !88
  ret i64 %call6, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !89
}

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @set_borrow(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !90 {
entry:
  %state = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %state, align 8, !dbg !65
  %idx = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %idx, align 8, !dbg !65
  %val = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %val, align 8, !dbg !65
  %len = alloca i64, align 8, !dbg !65
  store i64 %3, ptr %len, align 8, !dbg !65
  ret i64 0, !dbg !65
}

declare i64 @MirBody.__field_get_locals(i64)

declare i64 @MirLocal.__field_get_name(i64)

define i64 @has_borrow_errors(i64 %0) !dbg !91 {
entry:
  %result = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %result, align 8, !dbg !89
  %result1 = load i64, ptr %result, align 8, !dbg !92, !tbaa !17
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !92
  %errors = load i64, ptr %field, align 8, !dbg !92
  %call = call i64 @List.len(i64 %errors), !dbg !92
  %gt = icmp sgt i64 %call, 0, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  ret i64 %gt.i64, !dbg !92
}

define i64 @borrow_error_count(i64 %0) !dbg !93 {
entry:
  %result = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %result, align 8, !dbg !92
  %result1 = load i64, ptr %result, align 8, !dbg !94, !tbaa !17
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %errors = load i64, ptr %field, align 8, !dbg !94
  %call = call i64 @List.len(i64 %errors), !dbg !94
  ret i64 %call, !dbg !94
}

define i64 @get_borrow_error(i64 %0, i64 %1) !dbg !95 {
entry:
  %result = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %result, align 8, !dbg !94
  %idx = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %idx, align 8, !dbg !94
  %result1 = load i64, ptr %result, align 8, !dbg !96, !tbaa !17
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !96
  %errors = load i64, ptr %field, align 8, !dbg !96
  %idx2 = load i64, ptr %idx, align 8, !dbg !96, !tbaa !17
  %tget = call i64 @__typed_list_get_8(i64 %errors, i64 %idx2), !dbg !96
  ret i64 %tget, !dbg !96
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
!17 = !{!18, !18, i64 0}
!18 = !{!"vela_i64", !19, i64 0}
!19 = !{!"omnipotent_char", !20, i64 0}
!20 = !{!"Vela TBAA"}
!21 = !DILocation(line: 52, scope: !2)
!22 = !DILocation(line: 53, column: 5, scope: !2)
!23 = !DILocation(line: 53, scope: !2)
!24 = !DILocation(line: 54, column: 5, scope: !2)
!25 = !DILocation(line: 54, scope: !2)
!26 = !DILocation(line: 56, column: 9, scope: !2)
!27 = !DILocation(line: 60, column: 5, scope: !2)
!28 = !DILocation(line: 60, scope: !2)
!29 = !DILocation(line: 61, column: 5, scope: !2)
!30 = !DILocation(line: 65, column: 5, scope: !2)
!31 = !DILocation(line: 65, scope: !2)
!32 = !DILocation(line: 66, column: 5, scope: !2)
!33 = !DILocation(line: 67, column: 9, scope: !2)
!34 = !DILocation(line: 67, scope: !2)
!35 = !DILocation(line: 76, column: 13, scope: !2)
!36 = !DILocation(line: 81, column: 5, scope: !2)
!37 = !DILocation(line: 69, column: 13, scope: !2)
!38 = !DILocation(line: 71, column: 9, scope: !2)
!39 = !DILocation(line: 71, scope: !2)
!40 = !DILocation(line: 73, column: 9, scope: !2)
!41 = !DILocation(line: 73, scope: !2)
!42 = !DILocation(line: 75, column: 9, scope: !2)
!43 = !DILocation(line: 76, scope: !2)
!44 = !{!45, !45, i64 0}
!45 = !{!"vela_ptr", !19, i64 0}
!46 = distinct !DISubprogram(name: "check_stmt", linkageName: "check_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50}
!48 = !DILocalVariable(name: "d_place", scope: !46, file: !1, line: 100, type: !7)
!49 = !DILocalVariable(name: "lid", scope: !46, file: !1, line: 101, type: !7)
!50 = !DILocalVariable(name: "idx", scope: !46, file: !1, line: 103, type: !7)
!51 = !DILocation(line: 103, column: 17, scope: !46)
!52 = !DILocation(line: 100, column: 13, scope: !46)
!53 = !DILocation(line: 100, scope: !46)
!54 = !DILocation(line: 101, column: 13, scope: !46)
!55 = !DILocation(line: 101, scope: !46)
!56 = !DILocation(line: 103, scope: !46)
!57 = distinct !DISubprogram(name: "check_assign_borrow", linkageName: "check_assign_borrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60, !61, !62, !63, !64}
!59 = !DILocalVariable(name: "r_place", scope: !57, file: !1, line: 122, type: !7)
!60 = !DILocalVariable(name: "borrowed_lid", scope: !57, file: !1, line: 123, type: !7)
!61 = !DILocalVariable(name: "idx", scope: !57, file: !1, line: 127, type: !7)
!62 = !DILocalVariable(name: "current", scope: !57, file: !1, line: 131, type: !7)
!63 = !DILocalVariable(name: "name", scope: !57, file: !1, line: 135, type: !7)
!64 = !DILocalVariable(name: "name", scope: !57, file: !1, line: 153, type: !7)
!65 = !DILocation(line: 153, column: 21, scope: !57)
!66 = !DILocation(line: 122, column: 13, scope: !57)
!67 = !DILocation(line: 122, scope: !57)
!68 = !DILocation(line: 123, column: 13, scope: !57)
!69 = !DILocation(line: 123, scope: !57)
!70 = !DILocation(line: 125, column: 17, scope: !57)
!71 = !DILocation(line: 127, column: 13, scope: !57)
!72 = !DILocation(line: 127, scope: !57)
!73 = !DILocation(line: 129, column: 17, scope: !57)
!74 = !DILocation(line: 131, column: 13, scope: !57)
!75 = !DILocation(line: 131, scope: !57)
!76 = !DILocation(line: 135, column: 21, scope: !57)
!77 = !DILocation(line: 135, scope: !57)
!78 = !DILocation(line: 153, scope: !57)
!79 = distinct !DISubprogram(name: "release_borrow", linkageName: "release_borrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = distinct !DISubprogram(name: "local_name", linkageName: "local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "locals", scope: !80, file: !1, line: 192, type: !7)
!83 = !DILocalVariable(name: "local", scope: !80, file: !1, line: 194, type: !7)
!84 = !DILocation(line: 192, column: 5, scope: !80)
!85 = !DILocation(line: 192, scope: !80)
!86 = !DILocation(line: 194, column: 9, scope: !80)
!87 = !DILocation(line: 194, scope: !80)
!88 = !DILocation(line: 195, column: 9, scope: !80)
!89 = !DILocation(line: 197, column: 5, scope: !80)
!90 = distinct !DISubprogram(name: "set_borrow", linkageName: "set_borrow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = distinct !DISubprogram(name: "has_borrow_errors", linkageName: "has_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 205, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "borrow_error_count", linkageName: "borrow_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 209, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "get_borrow_error", linkageName: "get_borrow_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 213, column: 5, scope: !95)

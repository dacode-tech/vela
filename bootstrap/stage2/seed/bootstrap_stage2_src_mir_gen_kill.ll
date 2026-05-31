; ModuleID = 'bootstrap/stage2/src/mir/gen_kill.vl'
source_filename = "bootstrap/stage2/src/mir/gen_kill.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define internal i64 @gk_bit(i64 %0) !dbg !2 {
entry:
  %pos = alloca i64, align 8
  store i64 %0, ptr %pos, align 8
  %one = alloca i64, align 8, !dbg !8
  store i64 1, ptr %one, align 8, !dbg !8
    #dbg_declare(ptr %one, !6, !DIExpression(), !9)
  %pos1 = load i64, ptr %pos, align 8, !dbg !10, !tbaa !11
  %shl = shl i64 1, %pos1, !dbg !10
  ret i64 %shl, !dbg !10
}

define internal i64 @gk_add_bit(i64 %0, i64 %1) !dbg !15 {
entry:
  %set = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %set, align 8, !dbg !10
  %pos = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %pos, align 8, !dbg !10
  %pos1 = load i64, ptr %pos, align 8, !dbg !10, !tbaa !11
  %ge = icmp sge i64 %pos1, 64, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %cond = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !16, !tbaa !11
  ret i64 %set2, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !17, !tbaa !11
  %pos4 = load i64, ptr %pos, align 8, !dbg !17, !tbaa !11
  %call = call i64 @gk_bit(i64 %pos4), !dbg !17
  %or = or i64 %set3, %call, !dbg !17
  ret i64 %or, !dbg !17
}

define i64 @flat_stmt_reads(i64 %0, i64 %1) !dbg !18 {
entry:
  %stmt = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %stmt, align 8, !dbg !17
  %n = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %n, align 8, !dbg !17
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !17, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  %kind = load i64, ptr %field, align 8, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %kind, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next37
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  ret i64 %match.val, !dbg !22

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !17
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !23
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !23
  %value = load i64, ptr %field3, align 8, !dbg !23
  %n4 = load i64, ptr %n, align 8, !dbg !23, !tbaa !11
  %call = call i64 @flat_rval_reads(i64 %value, i64 %n4), !dbg !23
  %s.ptr5 = inttoptr i64 %payload to ptr, !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !23
  %dest = load i64, ptr %field6, align 8, !dbg !23
  %n7 = load i64, ptr %n, align 8, !dbg !23, !tbaa !11
  %call8 = call i64 @flat_proj_reads(i64 %dest, i64 %n7), !dbg !23
  %or = or i64 %call, %call8, !dbg !23
  ret i64 %or, !dbg !23

match.next:                                       ; preds = %entry
  %match.cmp10 = icmp eq i64 %tag, 1, !dbg !23
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !23

match.arm9:                                       ; preds = %match.next
  %payload12 = ashr i64 %kind, 8, !dbg !23
  %result = alloca i64, align 8, !dbg !24
  store i64 0, ptr %result, align 8, !dbg !24, !tbaa !11
    #dbg_declare(ptr %result, !20, !DIExpression(), !25)
  %s.ptr13 = inttoptr i64 %payload12 to ptr, !dbg !26
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !26
  %args = load i64, ptr %field14, align 8, !dbg !26
  %call15 = call i64 @List.len(i64 %args), !dbg !26
  %i = alloca i64, align 8, !dbg !26
  store i64 0, ptr %i, align 8, !dbg !26
  br label %for.cond, !dbg !26

match.next11:                                     ; preds = %match.next
  %match.cmp36 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !27

for.cond:                                         ; preds = %for.inc, %match.arm9
  %i16 = load i64, ptr %i, align 8, !dbg !26
  %cmp = icmp slt i64 %i16, %call15, !dbg !26
  br i1 %cmp, label %for.body, label %for.end, !dbg !26

for.body:                                         ; preds = %for.cond
  %result17 = load i64, ptr %result, align 8, !dbg !28, !tbaa !11
  %s.ptr18 = inttoptr i64 %payload12 to ptr, !dbg !28
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !28
  %args20 = load i64, ptr %field19, align 8, !dbg !28
  %i21 = load i64, ptr %i, align 8, !dbg !28, !tbaa !11
  %idx = call i64 @List.__index(i64 %args20, i64 %i21), !dbg !28
  %n22 = load i64, ptr %n, align 8, !dbg !28, !tbaa !11
  %call23 = call i64 @flat_op_reads(i64 %idx, i64 %n22), !dbg !28
  %or24 = or i64 %result17, %call23, !dbg !28
  store i64 %or24, ptr %result, align 8, !dbg !28, !tbaa !11
  br label %for.inc, !dbg !28

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !28
  %i.next = add i64 %i.cur, 1, !dbg !28
  store i64 %i.next, ptr %i, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.end:                                          ; preds = %for.cond
  %s.ptr25 = inttoptr i64 %payload12 to ptr, !dbg !28
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !28
  %has_dest = load i64, ptr %field26, align 8, !dbg !28
  %cond = trunc i64 %has_dest to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %for.end
  %result27 = load i64, ptr %result, align 8, !dbg !29, !tbaa !11
  %s.ptr28 = inttoptr i64 %payload12 to ptr, !dbg !29
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !29
  %dest30 = load i64, ptr %field29, align 8, !dbg !29
  %n31 = load i64, ptr %n, align 8, !dbg !29, !tbaa !11
  %call32 = call i64 @flat_proj_reads(i64 %dest30, i64 %n31), !dbg !29
  %or33 = or i64 %result27, %call32, !dbg !29
  store i64 %or33, ptr %result, align 8, !dbg !29, !tbaa !11
  br label %merge, !dbg !29

else:                                             ; preds = %for.end
  br label %merge, !dbg !29

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or33, %then ], [ 0, %else ], !dbg !29
  %result34 = load i64, ptr %result, align 8, !dbg !27, !tbaa !11
  ret i64 %result34, !dbg !27

match.arm35:                                      ; preds = %match.next11
  %payload38 = ashr i64 %kind, 8, !dbg !27
  %s.ptr39 = inttoptr i64 %payload38 to ptr, !dbg !30
  %field40 = getelementptr inbounds nuw { i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !30
  %place = load i64, ptr %field40, align 8, !dbg !30
  %n41 = load i64, ptr %n, align 8, !dbg !30, !tbaa !11
  %call42 = call i64 @flat_place_reads(i64 %place, i64 %n41), !dbg !30
  ret i64 %call42, !dbg !30

match.next37:                                     ; preds = %match.next11
  %match.cmp44 = icmp eq i64 %tag, 3, !dbg !30
  br i1 %match.cmp44, label %match.arm43, label %match.end, !dbg !30

match.arm43:                                      ; preds = %match.next37
  %payload45 = ashr i64 %kind, 8, !dbg !30
  %result46 = alloca i64, align 8, !dbg !31
  store i64 0, ptr %result46, align 8, !dbg !31, !tbaa !11
    #dbg_declare(ptr %result46, !21, !DIExpression(), !32)
  %s.ptr47 = inttoptr i64 %payload45 to ptr, !dbg !33
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !33
  %sources = load i64, ptr %field48, align 8, !dbg !33
  %call49 = call i64 @List.len(i64 %sources), !dbg !33
  %i50 = alloca i64, align 8, !dbg !33
  store i64 0, ptr %i50, align 8, !dbg !33
  br label %for.cond51, !dbg !33

for.cond51:                                       ; preds = %for.inc53, %match.arm43
  %i55 = load i64, ptr %i50, align 8, !dbg !33
  %cmp56 = icmp slt i64 %i55, %call49, !dbg !33
  br i1 %cmp56, label %for.body52, label %for.end54, !dbg !33

for.body52:                                       ; preds = %for.cond51
  %result57 = load i64, ptr %result46, align 8, !dbg !34, !tbaa !11
  %s.ptr58 = inttoptr i64 %payload45 to ptr, !dbg !34
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !34
  %sources60 = load i64, ptr %field59, align 8, !dbg !34
  %i61 = load i64, ptr %i50, align 8, !dbg !34, !tbaa !11
  %idx62 = call i64 @List.__index(i64 %sources60, i64 %i61), !dbg !34
  %n63 = load i64, ptr %n, align 8, !dbg !34, !tbaa !11
  %call64 = call i64 @flat_phi_source_reads(i64 %idx62, i64 %n63), !dbg !34
  %or65 = or i64 %result57, %call64, !dbg !34
  store i64 %or65, ptr %result46, align 8, !dbg !34, !tbaa !11
  br label %for.inc53, !dbg !34

for.inc53:                                        ; preds = %for.body52
  %i.cur66 = load i64, ptr %i50, align 8, !dbg !34
  %i.next67 = add i64 %i.cur66, 1, !dbg !34
  store i64 %i.next67, ptr %i50, align 8, !dbg !34
  br label %for.cond51, !dbg !34

for.end54:                                        ; preds = %for.cond51
  %result68 = load i64, ptr %result46, align 8, !dbg !22, !tbaa !11
  ret i64 %result68, !dbg !22
}

define internal i64 @flat_rval_reads(i64 %0, i64 %1) !dbg !35 {
entry:
  %rv = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %rv, align 8, !dbg !38
  %n = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %n, align 8, !dbg !38
  %rv1 = load i64, ptr %rv, align 8, !dbg !38, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %rv1, 255, !dbg !38
  %match.cmp = icmp eq i64 %tag, 0, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; preds = %match.next31
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  ret i64 %match.val, !dbg !40

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %rv1, 8, !dbg !38
  %n2 = load i64, ptr %n, align 8, !dbg !41, !tbaa !11
  %call = call i64 @flat_op_reads(i64 %payload, i64 %n2), !dbg !41
  ret i64 %call, !dbg !41

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !41
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !41

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %rv1, 8, !dbg !41
  %s.ptr = inttoptr i64 %payload6 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !42
  %left = load i64, ptr %field, align 8, !dbg !42
  %n7 = load i64, ptr %n, align 8, !dbg !42, !tbaa !11
  %call8 = call i64 @flat_op_reads(i64 %left, i64 %n7), !dbg !42
  %s.ptr9 = inttoptr i64 %payload6 to ptr, !dbg !42
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !42
  %right = load i64, ptr %field10, align 8, !dbg !42
  %n11 = load i64, ptr %n, align 8, !dbg !42, !tbaa !11
  %call12 = call i64 @flat_op_reads(i64 %right, i64 %n11), !dbg !42
  %or = or i64 %call8, %call12, !dbg !42
  ret i64 %or, !dbg !42

match.next5:                                      ; preds = %match.next
  %match.cmp14 = icmp eq i64 %tag, 2, !dbg !42
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !42

match.arm13:                                      ; preds = %match.next5
  %payload16 = ashr i64 %rv1, 8, !dbg !42
  %s.ptr17 = inttoptr i64 %payload16 to ptr, !dbg !43
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !43
  %operand = load i64, ptr %field18, align 8, !dbg !43
  %n19 = load i64, ptr %n, align 8, !dbg !43, !tbaa !11
  %call20 = call i64 @flat_op_reads(i64 %operand, i64 %n19), !dbg !43
  ret i64 %call20, !dbg !43

match.next15:                                     ; preds = %match.next5
  %match.cmp22 = icmp eq i64 %tag, 3, !dbg !43
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !43

match.arm21:                                      ; preds = %match.next15
  %payload24 = ashr i64 %rv1, 8, !dbg !43
  %s.ptr25 = inttoptr i64 %payload24 to ptr, !dbg !44
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !44
  %place = load i64, ptr %field26, align 8, !dbg !44
  %n27 = load i64, ptr %n, align 8, !dbg !44, !tbaa !11
  %call28 = call i64 @flat_place_reads(i64 %place, i64 %n27), !dbg !44
  ret i64 %call28, !dbg !44

match.next23:                                     ; preds = %match.next15
  %match.cmp30 = icmp eq i64 %tag, 4, !dbg !44
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !44

match.arm29:                                      ; preds = %match.next23
  %payload32 = ashr i64 %rv1, 8, !dbg !44
  %result = alloca i64, align 8, !dbg !45
  store i64 0, ptr %result, align 8, !dbg !45, !tbaa !11
    #dbg_declare(ptr %result, !37, !DIExpression(), !46)
  %s.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !47
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !47
  %operands = load i64, ptr %field34, align 8, !dbg !47
  %call35 = call i64 @List.len(i64 %operands), !dbg !47
  %i = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i, align 8, !dbg !47
  br label %for.cond, !dbg !47

match.next31:                                     ; preds = %match.next23
  %match.cmp47 = icmp eq i64 %tag, 5, !dbg !48
  br i1 %match.cmp47, label %match.arm46, label %match.end, !dbg !48

for.cond:                                         ; preds = %for.inc, %match.arm29
  %i36 = load i64, ptr %i, align 8, !dbg !47
  %cmp = icmp slt i64 %i36, %call35, !dbg !47
  br i1 %cmp, label %for.body, label %for.end, !dbg !47

for.body:                                         ; preds = %for.cond
  %result37 = load i64, ptr %result, align 8, !dbg !49, !tbaa !11
  %s.ptr38 = inttoptr i64 %payload32 to ptr, !dbg !49
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !49
  %operands40 = load i64, ptr %field39, align 8, !dbg !49
  %i41 = load i64, ptr %i, align 8, !dbg !49, !tbaa !11
  %idx = call i64 @List.__index(i64 %operands40, i64 %i41), !dbg !49
  %n42 = load i64, ptr %n, align 8, !dbg !49, !tbaa !11
  %call43 = call i64 @flat_op_reads(i64 %idx, i64 %n42), !dbg !49
  %or44 = or i64 %result37, %call43, !dbg !49
  store i64 %or44, ptr %result, align 8, !dbg !49, !tbaa !11
  br label %for.inc, !dbg !49

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !49
  %i.next = add i64 %i.cur, 1, !dbg !49
  store i64 %i.next, ptr %i, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.end:                                          ; preds = %for.cond
  %result45 = load i64, ptr %result, align 8, !dbg !48, !tbaa !11
  ret i64 %result45, !dbg !48

match.arm46:                                      ; preds = %match.next31
  %payload48 = ashr i64 %rv1, 8, !dbg !48
  %s.ptr49 = inttoptr i64 %payload48 to ptr, !dbg !40
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !40
  %operand51 = load i64, ptr %field50, align 8, !dbg !40
  %n52 = load i64, ptr %n, align 8, !dbg !40, !tbaa !11
  %call53 = call i64 @flat_op_reads(i64 %operand51, i64 %n52), !dbg !40
  ret i64 %call53, !dbg !40
}

define internal i64 @flat_proj_reads(i64 %0, i64 %1) !dbg !50 {
entry:
  %p = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %p, align 8, !dbg !53
  %n = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %n, align 8, !dbg !53
  %result = alloca i64, align 8, !dbg !55
  store i64 0, ptr %result, align 8, !dbg !55, !tbaa !11
    #dbg_declare(ptr %result, !52, !DIExpression(), !56)
  %p1 = load i64, ptr %p, align 8, !dbg !57, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !57
  %projections = load i64, ptr %field, align 8, !dbg !57
  %call = call i64 @List.len(i64 %projections), !dbg !57
  %i = alloca i64, align 8, !dbg !57
  store i64 0, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !57
  %cmp = icmp slt i64 %i2, %call, !dbg !57
  br i1 %cmp, label %for.body, label %for.end, !dbg !57

for.body:                                         ; preds = %for.cond
  %p3 = load i64, ptr %p, align 8, !dbg !57, !tbaa !11
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !57
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !57
  %projections6 = load i64, ptr %field5, align 8, !dbg !57
  %i7 = load i64, ptr %i, align 8, !dbg !57, !tbaa !11
  %idx = call i64 @List.__index(i64 %projections6, i64 %i7), !dbg !57
  %match.res = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res, align 8, !dbg !57
  %tag = and i64 %idx, 255, !dbg !57
  %match.cmp = icmp eq i64 %tag, 2, !dbg !57
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !57

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !58
  %i.next = add i64 %i.cur, 1, !dbg !58
  store i64 %i.next, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.end:                                          ; preds = %for.cond
  %result18 = load i64, ptr %result, align 8, !dbg !59, !tbaa !11
  ret i64 %result18, !dbg !59

match.end:                                        ; preds = %match.arm16, %match.next14, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !58
  br label %for.inc, !dbg !58

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %idx, 8, !dbg !57
  %result8 = load i64, ptr %result, align 8, !dbg !58, !tbaa !11
  %s.ptr9 = inttoptr i64 %payload to ptr, !dbg !58
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !58
  %index_local = load i64, ptr %field10, align 8, !dbg !58
  %call11 = call i64 @gk_add_bit(i64 %result8, i64 %index_local), !dbg !58
  store i64 %call11, ptr %result, align 8, !dbg !58, !tbaa !11
  store i64 %call11, ptr %match.res, align 8, !dbg !58
  br label %match.end, !dbg !58

match.next:                                       ; preds = %for.body
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !58
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !58

match.arm12:                                      ; preds = %match.next
  %payload15 = ashr i64 %idx, 8, !dbg !58
  br label %match.end, !dbg !58

match.next14:                                     ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 0, !dbg !58
  br i1 %match.cmp17, label %match.arm16, label %match.end, !dbg !58

match.arm16:                                      ; preds = %match.next14
  br label %match.end, !dbg !58
}

declare i64 @List.len(i64)

define internal i64 @flat_op_reads(i64 %0, i64 %1) !dbg !39 {
entry:
  %op = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %op, align 8, !dbg !60
  %n = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %n, align 8, !dbg !60
  %op1 = load i64, ptr %op, align 8, !dbg !60, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %op1, 255, !dbg !60
  %match.cmp = icmp eq i64 %tag, 1, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  ret i64 %match.val, !dbg !38

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %op1, 8, !dbg !60
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %local_id = load i64, ptr %field, align 8, !dbg !62
  %call = call i64 @gk_add_bit(i64 0, i64 %local_id), !dbg !62
  %n2 = load i64, ptr %n, align 8, !dbg !62, !tbaa !11
  %call3 = call i64 @flat_proj_reads(i64 %payload, i64 %n2), !dbg !62
  %or = or i64 %call, %call3, !dbg !62
  ret i64 %or, !dbg !62

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 0, !dbg !62
  br i1 %match.cmp5, label %match.arm4, label %match.end, !dbg !62

match.arm4:                                       ; preds = %match.next
  %payload6 = ashr i64 %op1, 8, !dbg !62
  ret i64 0, !dbg !38
}

declare i64 @List.__index(i64, i64)

define internal i64 @flat_place_reads(i64 %0, i64 %1) !dbg !54 {
entry:
  %p = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %p, align 8, !dbg !40
  %n = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %n, align 8, !dbg !40
  %p1 = load i64, ptr %p, align 8, !dbg !53, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %local_id = load i64, ptr %field, align 8, !dbg !53
  %call = call i64 @gk_add_bit(i64 0, i64 %local_id), !dbg !53
  %p2 = load i64, ptr %p, align 8, !dbg !53, !tbaa !11
  %n3 = load i64, ptr %n, align 8, !dbg !53, !tbaa !11
  %call4 = call i64 @flat_proj_reads(i64 %p2, i64 %n3), !dbg !53
  %or = or i64 %call, %call4, !dbg !53
  ret i64 %or, !dbg !53
}

define internal i64 @flat_phi_source_reads(i64 %0, i64 %1) !dbg !63 {
entry:
  %src = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %src, align 8, !dbg !64
  %n = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %n, align 8, !dbg !64
  %src1 = load i64, ptr %src, align 8, !dbg !66, !tbaa !11
  %s.ptr = inttoptr i64 %src1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !66
  %operand = load i64, ptr %field, align 8, !dbg !66
  %n2 = load i64, ptr %n, align 8, !dbg !66, !tbaa !11
  %call = call i64 @flat_op_reads(i64 %operand, i64 %n2), !dbg !66
  ret i64 %call, !dbg !66
}

define i64 @flat_stmt_writes(i64 %0, i64 %1) !dbg !67 {
entry:
  %stmt = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %stmt, align 8, !dbg !22
  %n = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %n, align 8, !dbg !22
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !22, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  %kind = load i64, ptr %field, align 8, !dbg !22
  %match.res = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  %tag = and i64 %kind, 255, !dbg !22
  %match.cmp = icmp eq i64 %tag, 0, !dbg !22
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !22

match.end:                                        ; preds = %match.next18
  %match.val = load i64, ptr %match.res, align 8, !dbg !68
  ret i64 %match.val, !dbg !68

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !22
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !69
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !69
  %dest = load i64, ptr %field3, align 8, !dbg !69
  %n4 = load i64, ptr %n, align 8, !dbg !69, !tbaa !11
  %call = call i64 @flat_place_write(i64 %dest, i64 %n4), !dbg !69
  ret i64 %call, !dbg !69

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !69
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !69

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %kind, 8, !dbg !69
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !69
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !69
  %has_dest = load i64, ptr %field10, align 8, !dbg !69
  %cond = trunc i64 %has_dest to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

match.next7:                                      ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 2, !dbg !70
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !70

then:                                             ; preds = %match.arm5
  %s.ptr11 = inttoptr i64 %payload8 to ptr, !dbg !71
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !71
  %dest13 = load i64, ptr %field12, align 8, !dbg !71
  %n14 = load i64, ptr %n, align 8, !dbg !71, !tbaa !11
  %call15 = call i64 @flat_place_write(i64 %dest13, i64 %n14), !dbg !71
  ret i64 %call15, !dbg !71

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  ret i64 0, !dbg !70

match.arm16:                                      ; preds = %match.next7
  %payload19 = ashr i64 %kind, 8, !dbg !70
  ret i64 0, !dbg !72

match.next18:                                     ; preds = %match.next7
  %match.cmp21 = icmp eq i64 %tag, 3, !dbg !72
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !72

match.arm20:                                      ; preds = %match.next18
  %payload22 = ashr i64 %kind, 8, !dbg !72
  %s.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !68
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !68
  %dest25 = load i64, ptr %field24, align 8, !dbg !68
  %n26 = load i64, ptr %n, align 8, !dbg !68, !tbaa !11
  %call27 = call i64 @flat_place_write(i64 %dest25, i64 %n26), !dbg !68
  ret i64 %call27, !dbg !68
}

define internal i64 @flat_place_write(i64 %0, i64 %1) !dbg !65 {
entry:
  %p = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %p, align 8, !dbg !59
  %n = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %n, align 8, !dbg !59
  %p1 = load i64, ptr %p, align 8, !dbg !59, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !59
  %projections = load i64, ptr %field, align 8, !dbg !59
  %call = call i64 @List.len(i64 %projections), !dbg !59
  %eq = icmp eq i64 %call, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !73, !tbaa !11
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !73
  %local_id = load i64, ptr %field4, align 8, !dbg !73
  %call5 = call i64 @gk_add_bit(i64 0, i64 %local_id), !dbg !73
  ret i64 %call5, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  ret i64 0, !dbg !64
}

define i64 @flat_term_reads(i64 %0, i64 %1) !dbg !61 {
entry:
  %term = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %term, align 8, !dbg !68
  %n = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %n, align 8, !dbg !68
  %term1 = load i64, ptr %term, align 8, !dbg !68, !tbaa !11
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %kind = load i64, ptr %field, align 8, !dbg !68
  %match.res = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res, align 8, !dbg !68
  %tag = and i64 %kind, 255, !dbg !68
  %match.cmp = icmp eq i64 %tag, 2, !dbg !68
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !68

match.end:                                        ; preds = %match.next26
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 %match.val, !dbg !60

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !68
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !74
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !74
  %cond = load i64, ptr %field3, align 8, !dbg !74
  %n4 = load i64, ptr %n, align 8, !dbg !74, !tbaa !11
  %call = call i64 @flat_op_reads(i64 %cond, i64 %n4), !dbg !74
  ret i64 %call, !dbg !74

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !74
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !74

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %kind, 8, !dbg !74
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !74
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !74
  %has_value = load i64, ptr %field10, align 8, !dbg !74
  %cond11 = trunc i64 %has_value to i1, !dbg !74
  br i1 %cond11, label %then, label %else, !dbg !74

match.next7:                                      ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 4, !dbg !75
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !75

then:                                             ; preds = %match.arm5
  %s.ptr12 = inttoptr i64 %payload8 to ptr, !dbg !76
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !76
  %value = load i64, ptr %field13, align 8, !dbg !76
  %n14 = load i64, ptr %n, align 8, !dbg !76, !tbaa !11
  %call15 = call i64 @flat_op_reads(i64 %value, i64 %n14), !dbg !76
  ret i64 %call15, !dbg !76

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  ret i64 0, !dbg !75

match.arm16:                                      ; preds = %match.next7
  %payload19 = ashr i64 %kind, 8, !dbg !75
  %s.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !77
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !77
  %discriminant = load i64, ptr %field21, align 8, !dbg !77
  %n22 = load i64, ptr %n, align 8, !dbg !77, !tbaa !11
  %call23 = call i64 @flat_op_reads(i64 %discriminant, i64 %n22), !dbg !77
  ret i64 %call23, !dbg !77

match.next18:                                     ; preds = %match.next7
  %match.cmp25 = icmp eq i64 %tag, 1, !dbg !77
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !77

match.arm24:                                      ; preds = %match.next18
  %payload27 = ashr i64 %kind, 8, !dbg !77
  ret i64 0, !dbg !78

match.next26:                                     ; preds = %match.next18
  %match.cmp29 = icmp eq i64 %tag, 0, !dbg !78
  br i1 %match.cmp29, label %match.arm28, label %match.end, !dbg !78

match.arm28:                                      ; preds = %match.next26
  ret i64 0, !dbg !60
}

define i64 @flat_stmt_borrow_count(i64 %0) !dbg !79 {
entry:
  %stmt = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %stmt, align 8, !dbg !66
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !66, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !66
  %kind = load i64, ptr %field, align 8, !dbg !66
  %match.res = alloca i64, align 8, !dbg !66
  store i64 0, ptr %match.res, align 8, !dbg !66
  %tag = and i64 %kind, 255, !dbg !66
  %match.cmp = icmp eq i64 %tag, 0, !dbg !66
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !66

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  ret i64 %match.val, !dbg !80

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !66
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !81
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !81
  %value = load i64, ptr %field3, align 8, !dbg !81
  %call = call i64 @flat_rval_borrow_count(i64 %value), !dbg !81
  ret i64 %call, !dbg !81

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !81
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !81

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %kind, 8, !dbg !81
  ret i64 0, !dbg !82

match.next6:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !82
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !82

match.arm8:                                       ; preds = %match.next6
  %payload11 = ashr i64 %kind, 8, !dbg !82
  ret i64 0, !dbg !83

match.next10:                                     ; preds = %match.next6
  %match.cmp13 = icmp eq i64 %tag, 3, !dbg !83
  br i1 %match.cmp13, label %match.arm12, label %match.end, !dbg !83

match.arm12:                                      ; preds = %match.next10
  %payload14 = ashr i64 %kind, 8, !dbg !83
  ret i64 0, !dbg !80
}

define internal i64 @flat_rval_borrow_count(i64 %0) !dbg !84 {
entry:
  %rv = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %rv, align 8, !dbg !85
  %rv1 = load i64, ptr %rv, align 8, !dbg !85, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %tag = and i64 %rv1, 255, !dbg !85
  %match.cmp = icmp eq i64 %tag, 3, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  ret i64 %match.val, !dbg !87

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %rv1, 8, !dbg !85
  ret i64 1, !dbg !88

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !88
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !88

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %rv1, 8, !dbg !88
  ret i64 0, !dbg !89

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !89
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !89

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %rv1, 8, !dbg !89
  ret i64 0, !dbg !90

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !90
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !90

match.arm10:                                      ; preds = %match.next8
  %payload13 = ashr i64 %rv1, 8, !dbg !90
  ret i64 0, !dbg !91

match.next12:                                     ; preds = %match.next8
  %match.cmp15 = icmp eq i64 %tag, 4, !dbg !91
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !91

match.arm14:                                      ; preds = %match.next12
  %payload17 = ashr i64 %rv1, 8, !dbg !91
  ret i64 0, !dbg !92

match.next16:                                     ; preds = %match.next12
  %match.cmp19 = icmp eq i64 %tag, 5, !dbg !92
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !92

match.arm18:                                      ; preds = %match.next16
  %payload20 = ashr i64 %rv1, 8, !dbg !92
  ret i64 0, !dbg !87
}

define i64 @flat_stmt_mut_borrow_count(i64 %0) !dbg !86 {
entry:
  %stmt = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %stmt, align 8, !dbg !80
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !80, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !80
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !80
  %kind = load i64, ptr %field, align 8, !dbg !80
  %match.res = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res, align 8, !dbg !80
  %tag = and i64 %kind, 255, !dbg !80
  %match.cmp = icmp eq i64 %tag, 0, !dbg !80
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !80

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  ret i64 %match.val, !dbg !85

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !80
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !93
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !93
  %value = load i64, ptr %field3, align 8, !dbg !93
  %call = call i64 @flat_rval_mut_borrow_count(i64 %value), !dbg !93
  ret i64 %call, !dbg !93

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !93
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !93

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %kind, 8, !dbg !93
  ret i64 0, !dbg !94

match.next6:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !94
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !94

match.arm8:                                       ; preds = %match.next6
  %payload11 = ashr i64 %kind, 8, !dbg !94
  ret i64 0, !dbg !95

match.next10:                                     ; preds = %match.next6
  %match.cmp13 = icmp eq i64 %tag, 3, !dbg !95
  br i1 %match.cmp13, label %match.arm12, label %match.end, !dbg !95

match.arm12:                                      ; preds = %match.next10
  %payload14 = ashr i64 %kind, 8, !dbg !95
  ret i64 0, !dbg !85
}

define internal i64 @flat_rval_mut_borrow_count(i64 %0) !dbg !96 {
entry:
  %rv = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %rv, align 8, !dbg !87
  %rv1 = load i64, ptr %rv, align 8, !dbg !87, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res, align 8, !dbg !87
  %tag = and i64 %rv1, 255, !dbg !87
  %match.cmp = icmp eq i64 %tag, 3, !dbg !87
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !87

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !97
  ret i64 %match.val, !dbg !97

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %rv1, 8, !dbg !87
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %mutable = load i64, ptr %field, align 8, !dbg !87
  %cond = trunc i64 %mutable to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !98
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !98

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !99

else:                                             ; preds = %match.arm
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  ret i64 0, !dbg !98

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %rv1, 8, !dbg !98
  ret i64 0, !dbg !100

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !100
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !100

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %rv1, 8, !dbg !100
  ret i64 0, !dbg !101

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !101
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !101

match.arm10:                                      ; preds = %match.next8
  %payload13 = ashr i64 %rv1, 8, !dbg !101
  ret i64 0, !dbg !102

match.next12:                                     ; preds = %match.next8
  %match.cmp15 = icmp eq i64 %tag, 4, !dbg !102
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !102

match.arm14:                                      ; preds = %match.next12
  %payload17 = ashr i64 %rv1, 8, !dbg !102
  ret i64 0, !dbg !103

match.next16:                                     ; preds = %match.next12
  %match.cmp19 = icmp eq i64 %tag, 5, !dbg !103
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !103

match.arm18:                                      ; preds = %match.next16
  %payload20 = ashr i64 %rv1, 8, !dbg !103
  ret i64 0, !dbg !97
}

define i64 @flat_stmt_arg_escapes(i64 %0, i64 %1) !dbg !104 {
entry:
  %stmt = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %stmt, align 8, !dbg !97
  %n = alloca i64, align 8, !dbg !97
  store i64 %1, ptr %n, align 8, !dbg !97
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !97, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !97
  %kind = load i64, ptr %field, align 8, !dbg !97
  %match.res = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res, align 8, !dbg !97
  %tag = and i64 %kind, 255, !dbg !97
  %match.cmp = icmp eq i64 %tag, 1, !dbg !97
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !97

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !107
  ret i64 %match.val, !dbg !107

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !97
  %result = alloca i64, align 8, !dbg !108
  store i64 0, ptr %result, align 8, !dbg !108, !tbaa !11
    #dbg_declare(ptr %result, !106, !DIExpression(), !109)
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !110
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !110
  %args = load i64, ptr %field3, align 8, !dbg !110
  %call = call i64 @List.len(i64 %args), !dbg !110
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110
  br label %for.cond, !dbg !110

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 0, !dbg !111
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !111

for.cond:                                         ; preds = %for.inc, %match.arm
  %i4 = load i64, ptr %i, align 8, !dbg !110
  %cmp = icmp slt i64 %i4, %call, !dbg !110
  br i1 %cmp, label %for.body, label %for.end, !dbg !110

for.body:                                         ; preds = %for.cond
  %result5 = load i64, ptr %result, align 8, !dbg !112, !tbaa !11
  %s.ptr6 = inttoptr i64 %payload to ptr, !dbg !112
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !112
  %args8 = load i64, ptr %field7, align 8, !dbg !112
  %i9 = load i64, ptr %i, align 8, !dbg !112, !tbaa !11
  %idx = call i64 @List.__index(i64 %args8, i64 %i9), !dbg !112
  %n10 = load i64, ptr %n, align 8, !dbg !112, !tbaa !11
  %call11 = call i64 @flat_op_escape_bits(i64 %idx, i64 %n10), !dbg !112
  %or = or i64 %result5, %call11, !dbg !112
  store i64 %or, ptr %result, align 8, !dbg !112, !tbaa !11
  br label %for.inc, !dbg !112

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !112
  %i.next = add i64 %i.cur, 1, !dbg !112
  store i64 %i.next, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  %result12 = load i64, ptr %result, align 8, !dbg !111, !tbaa !11
  ret i64 %result12, !dbg !111

match.arm13:                                      ; preds = %match.next
  %payload16 = ashr i64 %kind, 8, !dbg !111
  ret i64 0, !dbg !113

match.next15:                                     ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 2, !dbg !113
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !113

match.arm17:                                      ; preds = %match.next15
  %payload20 = ashr i64 %kind, 8, !dbg !113
  ret i64 0, !dbg !114

match.next19:                                     ; preds = %match.next15
  %match.cmp22 = icmp eq i64 %tag, 3, !dbg !114
  br i1 %match.cmp22, label %match.arm21, label %match.end, !dbg !114

match.arm21:                                      ; preds = %match.next19
  %payload23 = ashr i64 %kind, 8, !dbg !114
  ret i64 0, !dbg !107
}

define internal i64 @flat_op_escape_bits(i64 %0, i64 %1) !dbg !115 {
entry:
  %op = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %op, align 8, !dbg !116
  %n = alloca i64, align 8, !dbg !116
  store i64 %1, ptr %n, align 8, !dbg !116
  %op1 = load i64, ptr %op, align 8, !dbg !116, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res, align 8, !dbg !116
  %tag = and i64 %op1, 255, !dbg !116
  %match.cmp = icmp eq i64 %tag, 1, !dbg !116
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !116

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  ret i64 %match.val, !dbg !118

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %op1, 8, !dbg !116
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %local_id = load i64, ptr %field, align 8, !dbg !119
  %call = call i64 @gk_add_bit(i64 0, i64 %local_id), !dbg !119
  ret i64 %call, !dbg !119

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !119
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !119

match.arm2:                                       ; preds = %match.next
  %payload4 = ashr i64 %op1, 8, !dbg !119
  ret i64 0, !dbg !118
}

define i64 @flat_term_return_escapes(i64 %0, i64 %1) !dbg !117 {
entry:
  %term = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %term, align 8, !dbg !107
  %n = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %n, align 8, !dbg !107
  %term1 = load i64, ptr %term, align 8, !dbg !107, !tbaa !11
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %kind = load i64, ptr %field, align 8, !dbg !107
  %match.res = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res, align 8, !dbg !107
  %tag = and i64 %kind, 255, !dbg !107
  %match.cmp = icmp eq i64 %tag, 3, !dbg !107
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !107

match.end:                                        ; preds = %match.next17
  %match.val = load i64, ptr %match.res, align 8, !dbg !116
  ret i64 %match.val, !dbg !116

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !107
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !107
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !107
  %has_value = load i64, ptr %field3, align 8, !dbg !107
  %cond = trunc i64 %has_value to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

match.next:                                       ; preds = %entry
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !120
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !120

then:                                             ; preds = %match.arm
  %s.ptr4 = inttoptr i64 %payload to ptr, !dbg !121
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !121
  %value = load i64, ptr %field5, align 8, !dbg !121
  %n6 = load i64, ptr %n, align 8, !dbg !121, !tbaa !11
  %call = call i64 @flat_op_escape_bits(i64 %value, i64 %n6), !dbg !121
  ret i64 %call, !dbg !121

else:                                             ; preds = %match.arm
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  ret i64 0, !dbg !120

match.arm7:                                       ; preds = %match.next
  %payload10 = ashr i64 %kind, 8, !dbg !120
  ret i64 0, !dbg !122

match.next9:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !122
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !122

match.arm11:                                      ; preds = %match.next9
  %payload14 = ashr i64 %kind, 8, !dbg !122
  ret i64 0, !dbg !123

match.next13:                                     ; preds = %match.next9
  %match.cmp16 = icmp eq i64 %tag, 1, !dbg !123
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !123

match.arm15:                                      ; preds = %match.next13
  %payload18 = ashr i64 %kind, 8, !dbg !123
  ret i64 0, !dbg !124

match.next17:                                     ; preds = %match.next13
  %match.cmp20 = icmp eq i64 %tag, 0, !dbg !124
  br i1 %match.cmp20, label %match.arm19, label %match.end, !dbg !124

match.arm19:                                      ; preds = %match.next17
  ret i64 0, !dbg !116
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/gen_kill.vl", directory: ".")
!2 = distinct !DISubprogram(name: "gk_bit", linkageName: "gk_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "one", scope: !2, file: !1, line: 27, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 27, column: 5, scope: !2)
!9 = !DILocation(line: 27, scope: !2)
!10 = !DILocation(line: 28, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = distinct !DISubprogram(name: "gk_add_bit", linkageName: "gk_add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 32, column: 20, scope: !15)
!17 = !DILocation(line: 33, column: 5, scope: !15)
!18 = distinct !DISubprogram(name: "flat_stmt_reads", linkageName: "flat_stmt_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21}
!20 = !DILocalVariable(name: "result", scope: !18, file: !1, line: 46, type: !7)
!21 = !DILocalVariable(name: "result", scope: !18, file: !1, line: 59, type: !7)
!22 = !DILocation(line: 63, column: 13, scope: !18)
!23 = !DILocation(line: 43, column: 13, scope: !18)
!24 = !DILocation(line: 46, column: 13, scope: !18)
!25 = !DILocation(line: 46, scope: !18)
!26 = !DILocation(line: 47, column: 13, scope: !18)
!27 = !DILocation(line: 53, column: 13, scope: !18)
!28 = !DILocation(line: 48, column: 24, scope: !18)
!29 = !DILocation(line: 51, column: 24, scope: !18)
!30 = !DILocation(line: 56, column: 13, scope: !18)
!31 = !DILocation(line: 59, column: 13, scope: !18)
!32 = !DILocation(line: 59, scope: !18)
!33 = !DILocation(line: 60, column: 13, scope: !18)
!34 = !DILocation(line: 61, column: 24, scope: !18)
!35 = distinct !DISubprogram(name: "flat_rval_reads", linkageName: "flat_rval_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "result", scope: !35, file: !1, line: 119, type: !7)
!38 = !DILocation(line: 106, column: 32, scope: !39)
!39 = distinct !DISubprogram(name: "flat_op_reads", linkageName: "flat_op_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 125, column: 30, scope: !35)
!41 = !DILocation(line: 112, column: 30, scope: !35)
!42 = !DILocation(line: 114, column: 13, scope: !35)
!43 = !DILocation(line: 116, column: 33, scope: !35)
!44 = !DILocation(line: 117, column: 29, scope: !35)
!45 = !DILocation(line: 119, column: 13, scope: !35)
!46 = !DILocation(line: 119, scope: !35)
!47 = !DILocation(line: 120, column: 13, scope: !35)
!48 = !DILocation(line: 123, column: 13, scope: !35)
!49 = !DILocation(line: 121, column: 24, scope: !35)
!50 = distinct !DISubprogram(name: "flat_proj_reads", linkageName: "flat_proj_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "result", scope: !50, file: !1, line: 134, type: !7)
!53 = !DILocation(line: 130, column: 5, scope: !54)
!54 = distinct !DISubprogram(name: "flat_place_reads", linkageName: "flat_place_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 134, column: 5, scope: !50)
!56 = !DILocation(line: 134, scope: !50)
!57 = !DILocation(line: 135, column: 5, scope: !50)
!58 = !DILocation(line: 138, column: 24, scope: !50)
!59 = !DILocation(line: 144, column: 5, scope: !50)
!60 = !DILocation(line: 93, column: 38, scope: !61)
!61 = distinct !DISubprogram(name: "flat_term_reads", linkageName: "flat_term_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 104, column: 13, scope: !39)
!63 = distinct !DISubprogram(name: "flat_phi_source_reads", linkageName: "flat_phi_source_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 151, column: 5, scope: !65)
!65 = distinct !DISubprogram(name: "flat_place_write", linkageName: "flat_place_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 157, column: 5, scope: !63)
!67 = distinct !DISubprogram(name: "flat_stmt_writes", linkageName: "flat_stmt_writes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 76, column: 30, scope: !67)
!69 = !DILocation(line: 70, column: 33, scope: !67)
!70 = !DILocation(line: 73, column: 13, scope: !67)
!71 = !DILocation(line: 72, column: 29, scope: !67)
!72 = !DILocation(line: 75, column: 31, scope: !67)
!73 = !DILocation(line: 149, column: 9, scope: !65)
!74 = !DILocation(line: 86, column: 36, scope: !61)
!75 = !DILocation(line: 89, column: 13, scope: !61)
!76 = !DILocation(line: 88, column: 30, scope: !61)
!77 = !DILocation(line: 91, column: 36, scope: !61)
!78 = !DILocation(line: 92, column: 34, scope: !61)
!79 = distinct !DISubprogram(name: "flat_stmt_borrow_count", linkageName: "flat_stmt_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 170, column: 30, scope: !79)
!81 = !DILocation(line: 167, column: 33, scope: !79)
!82 = !DILocation(line: 168, column: 31, scope: !79)
!83 = !DILocation(line: 169, column: 31, scope: !79)
!84 = distinct !DISubprogram(name: "flat_rval_borrow_count", linkageName: "flat_rval_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 180, column: 30, scope: !86)
!86 = distinct !DISubprogram(name: "flat_stmt_mut_borrow_count", linkageName: "flat_stmt_mut_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 191, column: 30, scope: !84)
!88 = !DILocation(line: 186, column: 29, scope: !84)
!89 = !DILocation(line: 187, column: 30, scope: !84)
!90 = !DILocation(line: 188, column: 34, scope: !84)
!91 = !DILocation(line: 189, column: 33, scope: !84)
!92 = !DILocation(line: 190, column: 35, scope: !84)
!93 = !DILocation(line: 177, column: 33, scope: !86)
!94 = !DILocation(line: 178, column: 31, scope: !86)
!95 = !DILocation(line: 179, column: 31, scope: !86)
!96 = distinct !DISubprogram(name: "flat_rval_mut_borrow_count", linkageName: "flat_rval_mut_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 205, column: 30, scope: !96)
!98 = !DILocation(line: 199, column: 13, scope: !96)
!99 = !DILocation(line: 198, column: 28, scope: !96)
!100 = !DILocation(line: 201, column: 30, scope: !96)
!101 = !DILocation(line: 202, column: 34, scope: !96)
!102 = !DILocation(line: 203, column: 33, scope: !96)
!103 = !DILocation(line: 204, column: 35, scope: !96)
!104 = distinct !DISubprogram(name: "flat_stmt_arg_escapes", linkageName: "flat_stmt_arg_escapes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106}
!106 = !DILocalVariable(name: "result", scope: !104, file: !1, line: 218, type: !7)
!107 = !DILocation(line: 226, column: 30, scope: !104)
!108 = !DILocation(line: 218, column: 13, scope: !104)
!109 = !DILocation(line: 218, scope: !104)
!110 = !DILocation(line: 219, column: 13, scope: !104)
!111 = !DILocation(line: 222, column: 13, scope: !104)
!112 = !DILocation(line: 220, column: 24, scope: !104)
!113 = !DILocation(line: 224, column: 33, scope: !104)
!114 = !DILocation(line: 225, column: 31, scope: !104)
!115 = distinct !DISubprogram(name: "flat_op_escape_bits", linkageName: "flat_op_escape_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 241, column: 38, scope: !117)
!117 = distinct !DISubprogram(name: "flat_term_return_escapes", linkageName: "flat_term_return_escapes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 248, column: 32, scope: !115)
!119 = !DILocation(line: 247, column: 29, scope: !115)
!120 = !DILocation(line: 236, column: 13, scope: !117)
!121 = !DILocation(line: 235, column: 30, scope: !117)
!122 = !DILocation(line: 238, column: 36, scope: !117)
!123 = !DILocation(line: 239, column: 36, scope: !117)
!124 = !DILocation(line: 240, column: 34, scope: !117)

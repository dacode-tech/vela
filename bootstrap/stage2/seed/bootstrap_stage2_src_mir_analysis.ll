; ModuleID = 'bootstrap/stage2/src/mir/analysis.vl'
source_filename = "bootstrap/stage2/src/mir/analysis.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }
%MirTermKind = type { i8, i64 }
%MirRVal = type { i8, i64 }
%MirProj = type { i8, i64 }
%MirOp = type { i8, i64 }

define internal i64 @bit(i64 %0) !dbg !2 {
entry:
  %pos = alloca i64, align 8
  store i64 %0, ptr %pos, align 8
  %one = alloca i64, align 8, !dbg !8
  store i64 1, ptr %one, align 8, !dbg !8
    #dbg_declare(ptr %one, !6, !DIExpression(), !9)
  %pos1 = load i64, ptr %pos, align 8, !dbg !10
  %shl = shl i64 1, %pos1, !dbg !10
  ret i64 %shl, !dbg !10
}

define i1 @has_bit(i64 %0, i64 %1) !dbg !11 {
entry:
  %set = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %set, align 8, !dbg !10
  %pos = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %pos, align 8, !dbg !10
  %pos1 = load i64, ptr %pos, align 8, !dbg !10
  %ge = icmp sge i64 %pos1, 64, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %cond = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i1 false, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !13
  %pos3 = load i64, ptr %pos, align 8, !dbg !13
  %call = call i64 @bit(i64 %pos3), !dbg !13
  %and = and i64 %set2, %call, !dbg !13
  %ne = icmp ne i64 %and, 0, !dbg !13
  %ne.i64 = zext i1 %ne to i64, !dbg !13
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !13
  ret i1 %r.i1, !dbg !13
}

define internal i64 @add_bit(i64 %0, i64 %1) !dbg !14 {
entry:
  %set = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %set, align 8, !dbg !13
  %pos = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %pos, align 8, !dbg !13
  %pos1 = load i64, ptr %pos, align 8, !dbg !13
  %ge = icmp sge i64 %pos1, 64, !dbg !13
  %ge.i64 = zext i1 %ge to i64, !dbg !13
  %cond = trunc i64 %ge.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !15
  ret i64 %set2, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !16
  %pos4 = load i64, ptr %pos, align 8, !dbg !16
  %call = call i64 @bit(i64 %pos4), !dbg !16
  %or = or i64 %set3, %call, !dbg !16
  ret i64 %or, !dbg !16
}

define i64 @LivenessInfo.__field_get_num_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !16
  %num_blocks = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %num_blocks, !dbg !16
}

define i64 @LivenessInfo.__field_set_num_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_num_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !16
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %num_locals, !dbg !16
}

define i64 @LivenessInfo.__field_set_num_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_gen(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !16
  %gen = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %gen, !dbg !16
}

define i64 @LivenessInfo.__field_set_gen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_kill(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !16
  %kill = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %kill, !dbg !16
}

define i64 @LivenessInfo.__field_set_kill(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_live_in(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !16
  %live_in = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %live_in, !dbg !16
}

define i64 @LivenessInfo.__field_set_live_in(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_live_out(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !16
  %live_out = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %live_out, !dbg !16
}

define i64 @LivenessInfo.__field_set_live_out(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define ptr @compute_liveness(ptr %0, ptr %1) !dbg !17 {
entry:
  %body = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %body, align 8, !dbg !16
  %cfg = alloca ptr, align 8, !dbg !16
  store ptr %1, ptr %cfg, align 8, !dbg !16
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !37
  %fget = call i64 @CfgInfo.__field_get_num_blocks(ptr %xm.ptr), !dbg !37
  %n = alloca i64, align 8, !dbg !37
  store i64 %fget, ptr %n, align 8, !dbg !37
    #dbg_declare(ptr %n, !19, !DIExpression(), !38)
  %body2 = load i64, ptr %body, align 8, !dbg !39
  %xm.ptr3 = inttoptr i64 %body2 to ptr, !dbg !39
  %fget4 = call i64 @MirBody.__field_get_locals(ptr %xm.ptr3), !dbg !39
  %call = call i64 @List.len(i64 %fget4), !dbg !39
  %num_locals = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %num_locals, align 8, !dbg !39
    #dbg_declare(ptr %num_locals, !20, !DIExpression(), !40)
  %eq = icmp eq i64 %fget, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 0, ptr %field, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %call, ptr %field5, align 8, !dbg !41
  %call6 = call i64 @List.new(), !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %call6, ptr %field7, align 8, !dbg !41
  %call8 = call i64 @List.new(), !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call8, ptr %field9, align 8, !dbg !41
  %call10 = call i64 @List.new(), !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 %call10, ptr %field11, align 8, !dbg !41
  %call12 = call i64 @List.new(), !dbg !41
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 %call12, ptr %field13, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %gen = alloca i64, align 8, !dbg !42
  %call14 = call i64 @List.new(), !dbg !42
  store i64 %call14, ptr %gen, align 8, !dbg !42
    #dbg_declare(ptr %gen, !21, !DIExpression(), !43)
  %kill = alloca i64, align 8, !dbg !44
  %call15 = call i64 @List.new(), !dbg !44
  store i64 %call15, ptr %kill, align 8, !dbg !44
    #dbg_declare(ptr %kill, !22, !DIExpression(), !45)
  %bid = alloca i64, align 8, !dbg !46
  store i64 0, ptr %bid, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !46
  %cmp = icmp slt i64 %i, %fget, !dbg !46
  br i1 %cmp, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %body16 = load i64, ptr %body, align 8, !dbg !47
  %xm.ptr17 = inttoptr i64 %body16 to ptr, !dbg !47
  %fget18 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr17), !dbg !47
  %bid19 = load i64, ptr %bid, align 8, !dbg !47
  %idx = call i64 @List.__index(i64 %fget18, i64 %bid19), !dbg !47
  %blk = alloca i64, align 8, !dbg !47
  store i64 %idx, ptr %blk, align 8, !dbg !47
    #dbg_declare(ptr %blk, !23, !DIExpression(), !48)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !49
  %call20 = call i64 @block_gen_kill(ptr %a.ptr, i64 %call), !dbg !49
  %gk = alloca i64, align 8, !dbg !49
  store i64 %call20, ptr %gk, align 8, !dbg !49
    #dbg_declare(ptr %gk, !24, !DIExpression(), !50)
  %gen21 = load i64, ptr %gen, align 8, !dbg !49
  %xm.ptr22 = inttoptr i64 %call20 to ptr, !dbg !49
  %fget23 = call i64 @GenKill.__field_get_gen(ptr %xm.ptr22), !dbg !49
  %call24 = call i64 @List.push(i64 %gen21, i64 %fget23), !dbg !49
  %kill25 = load i64, ptr %kill, align 8, !dbg !49
  %xm.ptr26 = inttoptr i64 %call20 to ptr, !dbg !49
  %fget27 = call i64 @GenKill.__field_get_kill(ptr %xm.ptr26), !dbg !49
  %call28 = call i64 @List.push(i64 %kill25, i64 %fget27), !dbg !49
  br label %for.inc, !dbg !49

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !49
  %i.next = add i64 %i.cur, 1, !dbg !49
  store i64 %i.next, ptr %bid, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.end:                                          ; preds = %for.cond
  %live_in = alloca i64, align 8, !dbg !51
  %call29 = call i64 @List.new(), !dbg !51
  store i64 %call29, ptr %live_in, align 8, !dbg !51
    #dbg_declare(ptr %live_in, !25, !DIExpression(), !52)
  %live_out = alloca i64, align 8, !dbg !53
  %call30 = call i64 @List.new(), !dbg !53
  store i64 %call30, ptr %live_out, align 8, !dbg !53
    #dbg_declare(ptr %live_out, !26, !DIExpression(), !54)
  %bid31 = alloca i64, align 8, !dbg !55
  store i64 0, ptr %bid31, align 8, !dbg !55
  br label %for.cond32, !dbg !55

for.cond32:                                       ; preds = %for.inc34, %for.end
  %i36 = load i64, ptr %bid31, align 8, !dbg !55
  %cmp37 = icmp slt i64 %i36, %fget, !dbg !55
  br i1 %cmp37, label %for.body33, label %for.end35, !dbg !55

for.body33:                                       ; preds = %for.cond32
  %live_in38 = load i64, ptr %live_in, align 8, !dbg !55
  %call39 = call i64 @List.push(i64 %live_in38, i64 0), !dbg !55
  %live_out40 = load i64, ptr %live_out, align 8, !dbg !55
  %call41 = call i64 @List.push(i64 %live_out40, i64 0), !dbg !55
  br label %for.inc34, !dbg !55

for.inc34:                                        ; preds = %for.body33
  %i.cur42 = load i64, ptr %bid31, align 8, !dbg !55
  %i.next43 = add i64 %i.cur42, 1, !dbg !55
  store i64 %i.next43, ptr %bid31, align 8, !dbg !55
  br label %for.cond32, !dbg !55

for.end35:                                        ; preds = %for.cond32
  %changed = alloca i64, align 8, !dbg !56
  store i64 1, ptr %changed, align 8, !dbg !56
    #dbg_declare(ptr %changed, !27, !DIExpression(), !57)
  %iters = alloca i64, align 8, !dbg !58
  store i64 0, ptr %iters, align 8, !dbg !58
    #dbg_declare(ptr %iters, !28, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %for.end59, %for.end35
  %changed44 = load i64, ptr %changed, align 8, !dbg !60
  %cond45 = trunc i64 %changed44 to i1, !dbg !60
  br i1 %cond45, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %iters46 = load i64, ptr %iters, align 8, !dbg !60
  %gt = icmp sgt i64 %iters46, 1000, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond47 = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond47, label %then48, label %else49, !dbg !60

while.end:                                        ; preds = %then48, %while.cond
  %struct124 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 0, !dbg !61
  store i64 %fget, ptr %field125, align 8, !dbg !61
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 1, !dbg !61
  store i64 %call, ptr %field126, align 8, !dbg !61
  %gen127 = load i64, ptr %gen, align 8, !dbg !61
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 2, !dbg !61
  store i64 %gen127, ptr %field128, align 8, !dbg !61
  %kill129 = load i64, ptr %kill, align 8, !dbg !61
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 3, !dbg !61
  store i64 %kill129, ptr %field130, align 8, !dbg !61
  %live_in131 = load i64, ptr %live_in, align 8, !dbg !61
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 4, !dbg !61
  store i64 %live_in131, ptr %field132, align 8, !dbg !61
  %live_out133 = load i64, ptr %live_out, align 8, !dbg !61
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 5, !dbg !61
  store i64 %live_out133, ptr %field134, align 8, !dbg !61
  %struct.i64135 = ptrtoint ptr %struct124 to i64, !dbg !61
  %ret.ptr136 = inttoptr i64 %struct.i64135 to ptr, !dbg !61
  ret ptr %ret.ptr136, !dbg !61

then48:                                           ; preds = %while.body
  br label %while.end, !dbg !62

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !62

merge50:                                          ; preds = %else49, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else49 ], !dbg !62
  %iters51 = load i64, ptr %iters, align 8, !dbg !63
  %add = add i64 %iters51, 1, !dbg !63
  store i64 %add, ptr %iters, align 8, !dbg !63
  store i64 0, ptr %changed, align 8, !dbg !64
  %cfg52 = load i64, ptr %cfg, align 8, !dbg !65
  %xm.ptr53 = inttoptr i64 %cfg52 to ptr, !dbg !65
  %fget54 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr53), !dbg !65
  %call55 = call i64 @List.len(i64 %fget54), !dbg !65
  %rpo_len = alloca i64, align 8, !dbg !65
  store i64 %call55, ptr %rpo_len, align 8, !dbg !65
    #dbg_declare(ptr %rpo_len, !29, !DIExpression(), !66)
  %ri_plus = alloca i64, align 8, !dbg !67
  store i64 0, ptr %ri_plus, align 8, !dbg !67
  br label %for.cond56, !dbg !67

post.break:                                       ; No predecessors!
  br label %merge50, !dbg !62

for.cond56:                                       ; preds = %for.inc58, %merge50
  %i60 = load i64, ptr %ri_plus, align 8, !dbg !67
  %cmp61 = icmp slt i64 %i60, %call55, !dbg !67
  br i1 %cmp61, label %for.body57, label %for.end59, !dbg !67

for.body57:                                       ; preds = %for.cond56
  %sub = sub i64 %call55, 1, !dbg !68
  %ri_plus62 = load i64, ptr %ri_plus, align 8, !dbg !68
  %sub63 = sub i64 %sub, %ri_plus62, !dbg !68
  %ri = alloca i64, align 8, !dbg !68
  store i64 %sub63, ptr %ri, align 8, !dbg !68
    #dbg_declare(ptr %ri, !30, !DIExpression(), !69)
  %cfg64 = load i64, ptr %cfg, align 8, !dbg !70
  %xm.ptr65 = inttoptr i64 %cfg64 to ptr, !dbg !70
  %fget66 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr65), !dbg !70
  %idx67 = call i64 @List.__index(i64 %fget66, i64 %sub63), !dbg !70
  %bid68 = alloca i64, align 8, !dbg !70
  store i64 %idx67, ptr %bid68, align 8, !dbg !70
    #dbg_declare(ptr %bid68, !31, !DIExpression(), !71)
  %new_out = alloca i64, align 8, !dbg !72
  store i64 0, ptr %new_out, align 8, !dbg !72
    #dbg_declare(ptr %new_out, !32, !DIExpression(), !73)
  %cfg69 = load i64, ptr %cfg, align 8, !dbg !74
  %call70 = call i64 @get_succs(i64 %cfg69, i64 %idx67), !dbg !74
  %succs = alloca i64, align 8, !dbg !74
  store i64 %call70, ptr %succs, align 8, !dbg !74
    #dbg_declare(ptr %succs, !33, !DIExpression(), !75)
  %call71 = call i64 @List.len(i64 %call70), !dbg !76
  %si = alloca i64, align 8, !dbg !76
  store i64 0, ptr %si, align 8, !dbg !76
  br label %for.cond72, !dbg !76

for.inc58:                                        ; preds = %merge115
  %i.cur122 = load i64, ptr %ri_plus, align 8, !dbg !77
  %i.next123 = add i64 %i.cur122, 1, !dbg !77
  store i64 %i.next123, ptr %ri_plus, align 8, !dbg !77
  br label %for.cond56, !dbg !77

for.end59:                                        ; preds = %for.cond56
  br label %while.cond, !dbg !77

for.cond72:                                       ; preds = %for.inc74, %for.body57
  %i76 = load i64, ptr %si, align 8, !dbg !76
  %cmp77 = icmp slt i64 %i76, %call71, !dbg !76
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !76

for.body73:                                       ; preds = %for.cond72
  %si78 = load i64, ptr %si, align 8, !dbg !78
  %idx79 = call i64 @List.__index(i64 %call70, i64 %si78), !dbg !78
  %succ = alloca i64, align 8, !dbg !78
  store i64 %idx79, ptr %succ, align 8, !dbg !78
    #dbg_declare(ptr %succ, !34, !DIExpression(), !79)
  %lt = icmp slt i64 %idx79, %fget, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond80 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond80, label %then81, label %else82, !dbg !78

for.inc74:                                        ; preds = %merge83
  %i.cur88 = load i64, ptr %si, align 8, !dbg !80
  %i.next89 = add i64 %i.cur88, 1, !dbg !80
  store i64 %i.next89, ptr %si, align 8, !dbg !80
  br label %for.cond72, !dbg !80

for.end75:                                        ; preds = %for.cond72
  %new_out90 = load i64, ptr %new_out, align 8, !dbg !81
  %new_out91 = load i64, ptr %new_out, align 8, !dbg !81
  %kill92 = load i64, ptr %kill, align 8, !dbg !81
  %idx93 = call i64 @List.__index(i64 %kill92, i64 %idx67), !dbg !81
  %and = and i64 %new_out91, %idx93, !dbg !81
  %xor = xor i64 %new_out90, %and, !dbg !81
  %diff = alloca i64, align 8, !dbg !81
  store i64 %xor, ptr %diff, align 8, !dbg !81
    #dbg_declare(ptr %diff, !35, !DIExpression(), !82)
  %gen94 = load i64, ptr %gen, align 8, !dbg !83
  %idx95 = call i64 @List.__index(i64 %gen94, i64 %idx67), !dbg !83
  %or96 = or i64 %idx95, %xor, !dbg !83
  %new_in = alloca i64, align 8, !dbg !83
  store i64 %or96, ptr %new_in, align 8, !dbg !83
    #dbg_declare(ptr %new_in, !36, !DIExpression(), !84)
  %live_in97 = load i64, ptr %live_in, align 8, !dbg !83
  %idx98 = call i64 @List.__index(i64 %live_in97, i64 %idx67), !dbg !83
  %ne = icmp ne i64 %or96, %idx98, !dbg !83
  %ne.i64 = zext i1 %ne to i64, !dbg !83
  %cond99 = trunc i64 %ne.i64 to i1, !dbg !83
  br i1 %cond99, label %then100, label %else101, !dbg !83

then81:                                           ; preds = %for.body73
  %new_out84 = load i64, ptr %new_out, align 8, !dbg !80
  %live_in85 = load i64, ptr %live_in, align 8, !dbg !80
  %idx86 = call i64 @List.__index(i64 %live_in85, i64 %idx79), !dbg !80
  %or = or i64 %new_out84, %idx86, !dbg !80
  store i64 %or, ptr %new_out, align 8, !dbg !80
  br label %merge83, !dbg !80

else82:                                           ; preds = %for.body73
  br label %merge83, !dbg !80

merge83:                                          ; preds = %else82, %then81
  %ifval87 = phi i64 [ %or, %then81 ], [ 0, %else82 ], !dbg !80
  br label %for.inc74, !dbg !80

then100:                                          ; preds = %for.end75
  %live_in103 = load i64, ptr %live_in, align 8, !dbg !85
  %a.ptr104 = inttoptr i64 %live_in103 to ptr, !dbg !85
  %call105 = call ptr @set_u64(ptr %a.ptr104, i64 %idx67, i64 %or96, i64 %fget), !dbg !85
  %r.nat = ptrtoint ptr %call105 to i64, !dbg !85
  store i64 %r.nat, ptr %live_in, align 8, !dbg !85
  store i64 1, ptr %changed, align 8, !dbg !86
  br label %merge102, !dbg !86

else101:                                          ; preds = %for.end75
  br label %merge102, !dbg !86

merge102:                                         ; preds = %else101, %then100
  %ifval106 = phi i64 [ 1, %then100 ], [ 0, %else101 ], !dbg !86
  %new_out107 = load i64, ptr %new_out, align 8, !dbg !86
  %live_out108 = load i64, ptr %live_out, align 8, !dbg !86
  %idx109 = call i64 @List.__index(i64 %live_out108, i64 %idx67), !dbg !86
  %ne110 = icmp ne i64 %new_out107, %idx109, !dbg !86
  %ne.i64111 = zext i1 %ne110 to i64, !dbg !86
  %cond112 = trunc i64 %ne.i64111 to i1, !dbg !86
  br i1 %cond112, label %then113, label %else114, !dbg !86

then113:                                          ; preds = %merge102
  %live_out116 = load i64, ptr %live_out, align 8, !dbg !87
  %new_out117 = load i64, ptr %new_out, align 8, !dbg !87
  %a.ptr118 = inttoptr i64 %live_out116 to ptr, !dbg !87
  %call119 = call ptr @set_u64(ptr %a.ptr118, i64 %idx67, i64 %new_out117, i64 %fget), !dbg !87
  %r.nat120 = ptrtoint ptr %call119 to i64, !dbg !87
  store i64 %r.nat120, ptr %live_out, align 8, !dbg !87
  store i64 1, ptr %changed, align 8, !dbg !77
  br label %merge115, !dbg !77

else114:                                          ; preds = %merge102
  br label %merge115, !dbg !77

merge115:                                         ; preds = %else114, %then113
  %ifval121 = phi i64 [ 1, %then113 ], [ 0, %else114 ], !dbg !77
  br label %for.inc58, !dbg !77
}

declare i64 @CfgInfo.__field_get_num_blocks(i64)

declare i64 @List.len(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @block_gen_kill(ptr %0, i64 %1) !dbg !88 {
entry:
  %blk = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %blk, align 8, !dbg !61
  %num_locals = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %num_locals, align 8, !dbg !61
  %gen = alloca i64, align 8, !dbg !95
  store i64 0, ptr %gen, align 8, !dbg !95
    #dbg_declare(ptr %gen, !90, !DIExpression(), !96)
  %kill = alloca i64, align 8, !dbg !97
  store i64 0, ptr %kill, align 8, !dbg !97
    #dbg_declare(ptr %kill, !91, !DIExpression(), !98)
  %blk1 = load i64, ptr %blk, align 8, !dbg !99
  %xm.ptr = inttoptr i64 %blk1 to ptr, !dbg !99
  %fget = call i64 @MirBlock.__field_get_stmts(ptr %xm.ptr), !dbg !99
  %call = call i64 @List.len(i64 %fget), !dbg !99
  %si = alloca i64, align 8, !dbg !99
  store i64 0, ptr %si, align 8, !dbg !99
  br label %for.cond, !dbg !99

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !99
  %cmp = icmp slt i64 %i, %call, !dbg !99
  br i1 %cmp, label %for.body, label %for.end, !dbg !99

for.body:                                         ; preds = %for.cond
  %blk2 = load i64, ptr %blk, align 8, !dbg !100
  %xm.ptr3 = inttoptr i64 %blk2 to ptr, !dbg !100
  %fget4 = call i64 @MirBlock.__field_get_stmts(ptr %xm.ptr3), !dbg !100
  %si5 = load i64, ptr %si, align 8, !dbg !100
  %idx = call i64 @List.__index(i64 %fget4, i64 %si5), !dbg !100
  %stmt = alloca i64, align 8, !dbg !100
  store i64 %idx, ptr %stmt, align 8, !dbg !100
    #dbg_declare(ptr %stmt, !92, !DIExpression(), !101)
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !102
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !102
  %call7 = call i64 @stmt_gen_kill(ptr %a.ptr, i64 %num_locals6), !dbg !102
  %gk = alloca i64, align 8, !dbg !102
  store i64 %call7, ptr %gk, align 8, !dbg !102
    #dbg_declare(ptr %gk, !93, !DIExpression(), !103)
  %gen8 = load i64, ptr %gen, align 8, !dbg !104
  %s.ptr = inttoptr i64 %call7 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !104
  %gen9 = load i64, ptr %field, align 8, !dbg !104
  %s.ptr10 = inttoptr i64 %call7 to ptr, !dbg !104
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !104
  %gen12 = load i64, ptr %field11, align 8, !dbg !104
  %kill13 = load i64, ptr %kill, align 8, !dbg !104
  %and = and i64 %gen12, %kill13, !dbg !104
  %xor = xor i64 %gen9, %and, !dbg !104
  %or = or i64 %gen8, %xor, !dbg !104
  store i64 %or, ptr %gen, align 8, !dbg !104
  %kill14 = load i64, ptr %kill, align 8, !dbg !105
  %s.ptr15 = inttoptr i64 %call7 to ptr, !dbg !105
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !105
  %kill17 = load i64, ptr %field16, align 8, !dbg !105
  %or18 = or i64 %kill14, %kill17, !dbg !105
  store i64 %or18, ptr %kill, align 8, !dbg !105
  br label %for.inc, !dbg !105

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !105
  %i.next = add i64 %i.cur, 1, !dbg !105
  store i64 %i.next, ptr %si, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.end:                                          ; preds = %for.cond
  %blk19 = load i64, ptr %blk, align 8, !dbg !106
  %xm.ptr20 = inttoptr i64 %blk19 to ptr, !dbg !106
  %fget21 = call i64 @MirBlock.__field_get_terminator(ptr %xm.ptr20), !dbg !106
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !106
  %a.ptr23 = inttoptr i64 %fget21 to ptr, !dbg !106
  %call24 = call i64 @term_gen_kill(ptr %a.ptr23, i64 %num_locals22), !dbg !106
  %tgk = alloca i64, align 8, !dbg !106
  store i64 %call24, ptr %tgk, align 8, !dbg !106
    #dbg_declare(ptr %tgk, !94, !DIExpression(), !107)
  %gen25 = load i64, ptr %gen, align 8, !dbg !108
  %s.ptr26 = inttoptr i64 %call24 to ptr, !dbg !108
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !108
  %gen28 = load i64, ptr %field27, align 8, !dbg !108
  %s.ptr29 = inttoptr i64 %call24 to ptr, !dbg !108
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !108
  %gen31 = load i64, ptr %field30, align 8, !dbg !108
  %kill32 = load i64, ptr %kill, align 8, !dbg !108
  %and33 = and i64 %gen31, %kill32, !dbg !108
  %xor34 = xor i64 %gen28, %and33, !dbg !108
  %or35 = or i64 %gen25, %xor34, !dbg !108
  store i64 %or35, ptr %gen, align 8, !dbg !108
  %kill36 = load i64, ptr %kill, align 8, !dbg !109
  %s.ptr37 = inttoptr i64 %call24 to ptr, !dbg !109
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !109
  %kill39 = load i64, ptr %field38, align 8, !dbg !109
  %or40 = or i64 %kill36, %kill39, !dbg !109
  store i64 %or40, ptr %kill, align 8, !dbg !109
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %gen41 = load i64, ptr %gen, align 8, !dbg !110
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %gen41, ptr %field42, align 8, !dbg !110
  %kill43 = load i64, ptr %kill, align 8, !dbg !110
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 %kill43, ptr %field44, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  ret i64 %struct.i64, !dbg !110
}

declare i64 @List.push(i64, i64)

define i64 @GenKill.__field_get_gen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !61
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %gen = load i64, ptr %f.ptr, align 8, !dbg !61
  ret i64 %gen, !dbg !61
}

define i64 @GenKill.__field_get_kill(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !61
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !61
  %kill = load i64, ptr %f.ptr, align 8, !dbg !61
  ret i64 %kill, !dbg !61
}

declare i64 @CfgInfo.__field_get_rpo_order(i64)

declare i64 @get_succs(i64, i64)

define ptr @set_u64(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !111 {
entry:
  %list = alloca i64, align 8, !dbg !114
  store ptr %0, ptr %list, align 8, !dbg !114
  %idx = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %idx, align 8, !dbg !114
  %val = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %val, align 8, !dbg !114
  %len = alloca i64, align 8, !dbg !114
  store i64 %3, ptr %len, align 8, !dbg !114
  %result = alloca i64, align 8, !dbg !116
  %call = call i64 @List.new(), !dbg !116
  store i64 %call, ptr %result, align 8, !dbg !116
    #dbg_declare(ptr %result, !113, !DIExpression(), !117)
  %len1 = load i64, ptr %len, align 8, !dbg !118
  %i = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i, align 8, !dbg !118
  br label %for.cond, !dbg !118

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !118
  %cmp = icmp slt i64 %i2, %len1, !dbg !118
  br i1 %cmp, label %for.body, label %for.end, !dbg !118

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !118
  %idx4 = load i64, ptr %idx, align 8, !dbg !118
  %eq = icmp eq i64 %i3, %idx4, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !118
  %i.next = add i64 %i.cur, 1, !dbg !118
  store i64 %i.next, ptr %i, align 8, !dbg !118
  br label %for.cond, !dbg !118

for.end:                                          ; preds = %for.cond
  %result13 = load i64, ptr %result, align 8, !dbg !119
  %ret.ptr = inttoptr i64 %result13 to ptr, !dbg !119
  ret ptr %ret.ptr, !dbg !119

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !118
  %val6 = load i64, ptr %val, align 8, !dbg !118
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !118
  br label %merge, !dbg !118

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !118
  %list9 = load i64, ptr %list, align 8, !dbg !118
  %i10 = load i64, ptr %i, align 8, !dbg !118
  %idx11 = call i64 @List.__index(i64 %list9, i64 %i10), !dbg !118
  %call12 = call i64 @List.push(i64 %result8, i64 %idx11), !dbg !118
  br label %merge, !dbg !118

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call12, %else ], !dbg !118
  br label %for.inc, !dbg !118
}

define i64 @GenKill.__field_set_gen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !61
  store i64 %1, ptr %f.ptr, align 8, !dbg !61
  ret i64 0, !dbg !61
}

define i64 @GenKill.__field_set_kill(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !61
  store i64 %1, ptr %f.ptr, align 8, !dbg !61
  ret i64 0, !dbg !61
}

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @stmt_gen_kill(ptr %0, i64 %1) !dbg !120 {
entry:
  %stmt = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %stmt, align 8, !dbg !110
  %num_locals = alloca i64, align 8, !dbg !110
  store i64 %1, ptr %num_locals, align 8, !dbg !110
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !110
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !110
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !110
  %match.res = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res, align 8, !dbg !110
  %is.null = icmp eq i64 %fget, 0, !dbg !110
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !110

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !110
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !110
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !110
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !110
  br label %tag.done, !dbg !110

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !110
  br label %tag.done, !dbg !110

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !110
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !110
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !110
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !110
  %ctag = zext i8 %ctag.i8 to i64, !dbg !110
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !110
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !110

match.end:                                        ; preds = %match.next68
  %match.val = load i64, ptr %match.res, align 8, !dbg !129
  ret i64 %match.val, !dbg !129

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !110
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !110
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !110
  %gen = alloca i64, align 8, !dbg !130
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !130
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !130
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !130
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !130
  %call = call i64 @rval_reads(ptr %a.ptr, i64 %num_locals4), !dbg !130
  store i64 %call, ptr %gen, align 8, !dbg !130
    #dbg_declare(ptr %gen, !122, !DIExpression(), !131)
  %gen5 = load i64, ptr %gen, align 8, !dbg !132
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !132
  %fget7 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr6), !dbg !132
  %num_locals8 = load i64, ptr %num_locals, align 8, !dbg !132
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !132
  %call10 = call i64 @proj_reads(ptr %a.ptr9, i64 %num_locals8), !dbg !132
  %or = or i64 %gen5, %call10, !dbg !132
  store i64 %or, ptr %gen, align 8, !dbg !132
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !133
  %fget12 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr11), !dbg !133
  %num_locals13 = load i64, ptr %num_locals, align 8, !dbg !133
  %a.ptr14 = inttoptr i64 %fget12 to ptr, !dbg !133
  %call15 = call i64 @place_write(ptr %a.ptr14, i64 %num_locals13), !dbg !133
  %kill = alloca i64, align 8, !dbg !133
  store i64 %call15, ptr %kill, align 8, !dbg !133
    #dbg_declare(ptr %kill, !123, !DIExpression(), !134)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !135
  %gen16 = load i64, ptr %gen, align 8, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !135
  store i64 %gen16, ptr %field, align 8, !dbg !135
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !135
  store i64 %call15, ptr %field17, align 8, !dbg !135
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !135
  ret i64 %struct.i64, !dbg !135

match.next:                                       ; preds = %tag.done
  %ctor.ptr19 = call ptr @MirInstr.Call(), !dbg !135
  %ctag.ptr20 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr19, i32 0, i32 0, !dbg !135
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !135
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !135
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !135
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !135

match.arm18:                                      ; preds = %match.next
  %subj.ptr225 = inttoptr i64 %fget to ptr, !dbg !135
  %pay.ptr26 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr225, i32 0, i32 1, !dbg !135
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !135
  %gen28 = alloca i64, align 8, !dbg !136
  store i64 0, ptr %gen28, align 8, !dbg !136
    #dbg_declare(ptr %gen28, !124, !DIExpression(), !137)
  %xm.ptr29 = inttoptr i64 %payload27 to ptr, !dbg !138
  %fget30 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr29), !dbg !138
  %call31 = call i64 @List.len(i64 %fget30), !dbg !138
  %i = alloca i64, align 8, !dbg !138
  store i64 0, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

match.next24:                                     ; preds = %match.next
  %ctor.ptr63 = call ptr @MirInstr.Drop(), !dbg !139
  %ctag.ptr64 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !139
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !139
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !139
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !139
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !139

for.cond:                                         ; preds = %for.inc, %match.arm18
  %i32 = load i64, ptr %i, align 8, !dbg !138
  %cmp = icmp slt i64 %i32, %call31, !dbg !138
  br i1 %cmp, label %for.body, label %for.end, !dbg !138

for.body:                                         ; preds = %for.cond
  %gen33 = load i64, ptr %gen28, align 8, !dbg !140
  %xm.ptr34 = inttoptr i64 %payload27 to ptr, !dbg !140
  %fget35 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr34), !dbg !140
  %i36 = load i64, ptr %i, align 8, !dbg !140
  %idx = call i64 @List.__index(i64 %fget35, i64 %i36), !dbg !140
  %num_locals37 = load i64, ptr %num_locals, align 8, !dbg !140
  %a.ptr38 = inttoptr i64 %idx to ptr, !dbg !140
  %call39 = call i64 @op_reads(ptr %a.ptr38, i64 %num_locals37), !dbg !140
  %or40 = or i64 %gen33, %call39, !dbg !140
  store i64 %or40, ptr %gen28, align 8, !dbg !140
  br label %for.inc, !dbg !140

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !140
  %i.next = add i64 %i.cur, 1, !dbg !140
  store i64 %i.next, ptr %i, align 8, !dbg !140
  br label %for.cond, !dbg !140

for.end:                                          ; preds = %for.cond
  %kill41 = alloca i64, align 8, !dbg !141
  store i64 0, ptr %kill41, align 8, !dbg !141
    #dbg_declare(ptr %kill41, !125, !DIExpression(), !142)
  %xm.ptr42 = inttoptr i64 %payload27 to ptr, !dbg !141
  %fget43 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr42), !dbg !141
  %cond = trunc i64 %fget43 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %for.end
  %xm.ptr44 = inttoptr i64 %payload27 to ptr, !dbg !143
  %fget45 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr44), !dbg !143
  %num_locals46 = load i64, ptr %num_locals, align 8, !dbg !143
  %a.ptr47 = inttoptr i64 %fget45 to ptr, !dbg !143
  %call48 = call i64 @place_write(ptr %a.ptr47, i64 %num_locals46), !dbg !143
  store i64 %call48, ptr %kill41, align 8, !dbg !143
  %gen49 = load i64, ptr %gen28, align 8, !dbg !144
  %xm.ptr50 = inttoptr i64 %payload27 to ptr, !dbg !144
  %fget51 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr50), !dbg !144
  %num_locals52 = load i64, ptr %num_locals, align 8, !dbg !144
  %a.ptr53 = inttoptr i64 %fget51 to ptr, !dbg !144
  %call54 = call i64 @proj_reads(ptr %a.ptr53, i64 %num_locals52), !dbg !144
  %or55 = or i64 %gen49, %call54, !dbg !144
  store i64 %or55, ptr %gen28, align 8, !dbg !144
  br label %merge, !dbg !144

else:                                             ; preds = %for.end
  br label %merge, !dbg !144

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or55, %then ], [ 0, %else ], !dbg !144
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %gen57 = load i64, ptr %gen28, align 8, !dbg !139
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !139
  store i64 %gen57, ptr %field58, align 8, !dbg !139
  %kill59 = load i64, ptr %kill41, align 8, !dbg !139
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !139
  store i64 %kill59, ptr %field60, align 8, !dbg !139
  %struct.i6461 = ptrtoint ptr %struct56 to i64, !dbg !139
  ret i64 %struct.i6461, !dbg !139

match.arm62:                                      ; preds = %match.next24
  %subj.ptr269 = inttoptr i64 %fget to ptr, !dbg !139
  %pay.ptr70 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr269, i32 0, i32 1, !dbg !139
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !139
  %xm.ptr72 = inttoptr i64 %payload71 to ptr, !dbg !145
  %fget73 = call i64 @DropMirInstr.__field_get_place(ptr %xm.ptr72), !dbg !145
  %num_locals74 = load i64, ptr %num_locals, align 8, !dbg !145
  %a.ptr75 = inttoptr i64 %fget73 to ptr, !dbg !145
  %call76 = call i64 @op_reads_place(ptr %a.ptr75, i64 %num_locals74), !dbg !145
  %gen77 = alloca i64, align 8, !dbg !145
  store i64 %call76, ptr %gen77, align 8, !dbg !145
    #dbg_declare(ptr %gen77, !126, !DIExpression(), !146)
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field79 = getelementptr inbounds nuw { i64, i64 }, ptr %struct78, i32 0, i32 0, !dbg !147
  store i64 %call76, ptr %field79, align 8, !dbg !147
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !147
  store i64 0, ptr %field80, align 8, !dbg !147
  %struct.i6481 = ptrtoint ptr %struct78 to i64, !dbg !147
  ret i64 %struct.i6481, !dbg !147

match.next68:                                     ; preds = %match.next24
  %ctor.ptr83 = call ptr @MirInstr.Phi(), !dbg !147
  %ctag.ptr84 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr83, i32 0, i32 0, !dbg !147
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !147
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !147
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !147
  br i1 %match.cmp87, label %match.arm82, label %match.end, !dbg !147

match.arm82:                                      ; preds = %match.next68
  %subj.ptr288 = inttoptr i64 %fget to ptr, !dbg !147
  %pay.ptr89 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr288, i32 0, i32 1, !dbg !147
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !147
  %gen91 = alloca i64, align 8, !dbg !148
  store i64 0, ptr %gen91, align 8, !dbg !148
    #dbg_declare(ptr %gen91, !127, !DIExpression(), !149)
  %xm.ptr92 = inttoptr i64 %payload90 to ptr, !dbg !150
  %fget93 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr92), !dbg !150
  %call94 = call i64 @List.len(i64 %fget93), !dbg !150
  %i95 = alloca i64, align 8, !dbg !150
  store i64 0, ptr %i95, align 8, !dbg !150
  br label %for.cond96, !dbg !150

for.cond96:                                       ; preds = %for.inc98, %match.arm82
  %i100 = load i64, ptr %i95, align 8, !dbg !150
  %cmp101 = icmp slt i64 %i100, %call94, !dbg !150
  br i1 %cmp101, label %for.body97, label %for.end99, !dbg !150

for.body97:                                       ; preds = %for.cond96
  %gen102 = load i64, ptr %gen91, align 8, !dbg !151
  %xm.ptr103 = inttoptr i64 %payload90 to ptr, !dbg !151
  %fget104 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr103), !dbg !151
  %i105 = load i64, ptr %i95, align 8, !dbg !151
  %idx106 = call i64 @List.__index(i64 %fget104, i64 %i105), !dbg !151
  %num_locals107 = load i64, ptr %num_locals, align 8, !dbg !151
  %a.ptr108 = inttoptr i64 %idx106 to ptr, !dbg !151
  %call109 = call i64 @op_reads(ptr %a.ptr108, i64 %num_locals107), !dbg !151
  %or110 = or i64 %gen102, %call109, !dbg !151
  store i64 %or110, ptr %gen91, align 8, !dbg !151
  br label %for.inc98, !dbg !151

for.inc98:                                        ; preds = %for.body97
  %i.cur111 = load i64, ptr %i95, align 8, !dbg !151
  %i.next112 = add i64 %i.cur111, 1, !dbg !151
  store i64 %i.next112, ptr %i95, align 8, !dbg !151
  br label %for.cond96, !dbg !151

for.end99:                                        ; preds = %for.cond96
  %xm.ptr113 = inttoptr i64 %payload90 to ptr, !dbg !152
  %fget114 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr113), !dbg !152
  %num_locals115 = load i64, ptr %num_locals, align 8, !dbg !152
  %a.ptr116 = inttoptr i64 %fget114 to ptr, !dbg !152
  %call117 = call i64 @place_write(ptr %a.ptr116, i64 %num_locals115), !dbg !152
  %kill118 = alloca i64, align 8, !dbg !152
  store i64 %call117, ptr %kill118, align 8, !dbg !152
    #dbg_declare(ptr %kill118, !128, !DIExpression(), !153)
  %struct119 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !129
  %gen120 = load i64, ptr %gen91, align 8, !dbg !129
  %field121 = getelementptr inbounds nuw { i64, i64 }, ptr %struct119, i32 0, i32 0, !dbg !129
  store i64 %gen120, ptr %field121, align 8, !dbg !129
  %field122 = getelementptr inbounds nuw { i64, i64 }, ptr %struct119, i32 0, i32 1, !dbg !129
  store i64 %call117, ptr %field122, align 8, !dbg !129
  %struct.i64123 = ptrtoint ptr %struct119 to i64, !dbg !129
  ret i64 %struct.i64123, !dbg !129
}

define internal i64 @term_gen_kill(ptr %0, i64 %1) !dbg !154 {
entry:
  %term = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %term, align 8, !dbg !129
  %num_locals = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %num_locals, align 8, !dbg !129
  %term1 = load i64, ptr %term, align 8, !dbg !129
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !129
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !129
  %match.res = alloca i64, align 8, !dbg !129
  store i64 0, ptr %match.res, align 8, !dbg !129
  %is.null = icmp eq i64 %fget, 0, !dbg !129
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !129

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !129
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !129
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !129
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !129
  br label %tag.done, !dbg !129

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !129
  br label %tag.done, !dbg !129

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !129
  %ctor.ptr = call ptr @MirTermKind.Branch(), !dbg !129
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !129
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !129
  %ctag = zext i8 %ctag.i8 to i64, !dbg !129
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !129
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !129

match.end:                                        ; preds = %match.next53
  %match.val = load i64, ptr %match.res, align 8, !dbg !157
  ret i64 %match.val, !dbg !157

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !129
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !129
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !129
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !158
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !158
  %fget3 = call i64 @BranchMirTermKind.__field_get_cond(ptr %xm.ptr2), !dbg !158
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !158
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !158
  %call = call i64 @op_reads(ptr %a.ptr, i64 %num_locals4), !dbg !158
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !158
  store i64 %call, ptr %field, align 8, !dbg !158
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !158
  store i64 0, ptr %field5, align 8, !dbg !158
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !158
  ret i64 %struct.i64, !dbg !158

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @MirTermKind.Return(), !dbg !158
  %ctag.ptr8 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr7, i32 0, i32 0, !dbg !158
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !158
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !158
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !158
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !158

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %fget to ptr, !dbg !158
  %pay.ptr14 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr213, i32 0, i32 1, !dbg !158
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !158
  %gen = alloca i64, align 8, !dbg !159
  store i64 0, ptr %gen, align 8, !dbg !159
    #dbg_declare(ptr %gen, !156, !DIExpression(), !160)
  %xm.ptr16 = inttoptr i64 %payload15 to ptr, !dbg !159
  %fget17 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr16), !dbg !159
  %cond = trunc i64 %fget17 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

match.next12:                                     ; preds = %match.next
  %ctor.ptr29 = call ptr @MirTermKind.Switch(), !dbg !161
  %ctag.ptr30 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr29, i32 0, i32 0, !dbg !161
  %ctag.i831 = load i8, ptr %ctag.ptr30, align 1, !dbg !161
  %ctag32 = zext i8 %ctag.i831 to i64, !dbg !161
  %match.cmp33 = icmp eq i64 %tag, %ctag32, !dbg !161
  br i1 %match.cmp33, label %match.arm28, label %match.next34, !dbg !161

then:                                             ; preds = %match.arm6
  %xm.ptr18 = inttoptr i64 %payload15 to ptr, !dbg !162
  %fget19 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr18), !dbg !162
  %num_locals20 = load i64, ptr %num_locals, align 8, !dbg !162
  %a.ptr21 = inttoptr i64 %fget19 to ptr, !dbg !162
  %call22 = call i64 @op_reads(ptr %a.ptr21, i64 %num_locals20), !dbg !162
  store i64 %call22, ptr %gen, align 8, !dbg !162
  br label %merge, !dbg !162

else:                                             ; preds = %match.arm6
  br label %merge, !dbg !162

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call22, %then ], [ 0, %else ], !dbg !162
  %struct23 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %gen24 = load i64, ptr %gen, align 8, !dbg !161
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 0, !dbg !161
  store i64 %gen24, ptr %field25, align 8, !dbg !161
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 1, !dbg !161
  store i64 0, ptr %field26, align 8, !dbg !161
  %struct.i6427 = ptrtoint ptr %struct23 to i64, !dbg !161
  ret i64 %struct.i6427, !dbg !161

match.arm28:                                      ; preds = %match.next12
  %subj.ptr235 = inttoptr i64 %fget to ptr, !dbg !161
  %pay.ptr36 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr235, i32 0, i32 1, !dbg !161
  %payload37 = load i64, ptr %pay.ptr36, align 8, !dbg !161
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %xm.ptr39 = inttoptr i64 %payload37 to ptr, !dbg !163
  %fget40 = call i64 @SwitchMirTermKind.__field_get_discriminant(ptr %xm.ptr39), !dbg !163
  %num_locals41 = load i64, ptr %num_locals, align 8, !dbg !163
  %a.ptr42 = inttoptr i64 %fget40 to ptr, !dbg !163
  %call43 = call i64 @op_reads(ptr %a.ptr42, i64 %num_locals41), !dbg !163
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !163
  store i64 %call43, ptr %field44, align 8, !dbg !163
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !163
  store i64 0, ptr %field45, align 8, !dbg !163
  %struct.i6446 = ptrtoint ptr %struct38 to i64, !dbg !163
  ret i64 %struct.i6446, !dbg !163

match.next34:                                     ; preds = %match.next12
  %ctor.ptr48 = call ptr @MirTermKind.Goto(), !dbg !163
  %ctag.ptr49 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr48, i32 0, i32 0, !dbg !163
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !163
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !163
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !163
  br i1 %match.cmp52, label %match.arm47, label %match.next53, !dbg !163

match.arm47:                                      ; preds = %match.next34
  %subj.ptr254 = inttoptr i64 %fget to ptr, !dbg !163
  %pay.ptr55 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr254, i32 0, i32 1, !dbg !163
  %payload56 = load i64, ptr %pay.ptr55, align 8, !dbg !163
  %struct57 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !164
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct57, i32 0, i32 0, !dbg !164
  store i64 0, ptr %field58, align 8, !dbg !164
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct57, i32 0, i32 1, !dbg !164
  store i64 0, ptr %field59, align 8, !dbg !164
  %struct.i6460 = ptrtoint ptr %struct57 to i64, !dbg !164
  ret i64 %struct.i6460, !dbg !164

match.next53:                                     ; preds = %match.next34
  %ctor.ptr62 = call ptr @MirTermKind.Unreachable(), !dbg !164
  %ctag.ptr63 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr62, i32 0, i32 0, !dbg !164
  %ctag.i864 = load i8, ptr %ctag.ptr63, align 1, !dbg !164
  %ctag65 = zext i8 %ctag.i864 to i64, !dbg !164
  %match.cmp66 = icmp eq i64 %tag, %ctag65, !dbg !164
  br i1 %match.cmp66, label %match.arm61, label %match.end, !dbg !164

match.arm61:                                      ; preds = %match.next53
  %struct67 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %struct67, i32 0, i32 0, !dbg !157
  store i64 0, ptr %field68, align 8, !dbg !157
  %field69 = getelementptr inbounds nuw { i64, i64 }, ptr %struct67, i32 0, i32 1, !dbg !157
  store i64 0, ptr %field69, align 8, !dbg !157
  %struct.i6470 = ptrtoint ptr %struct67 to i64, !dbg !157
  ret i64 %struct.i6470, !dbg !157
}

declare i64 @MirBlock.__field_get_terminator(i64)

declare i64 @MirStmt.__field_get_kind(i64)

declare i64 @MirInstr.Assign()

define internal i64 @rval_reads(ptr %0, i64 %1) !dbg !165 {
entry:
  %rv = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %rv, align 8, !dbg !168
  %n = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %n, align 8, !dbg !168
  %rv1 = load ptr, ptr %rv, align 8, !dbg !168
  %v.i64 = ptrtoint ptr %rv1 to i64, !dbg !168
  %match.res = alloca i64, align 8, !dbg !168
  store i64 0, ptr %match.res, align 8, !dbg !168
  %is.null = icmp eq i64 %v.i64, 0, !dbg !168
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !168

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !168
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !168
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !168
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !168
  br label %tag.done, !dbg !168

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !168
  br label %tag.done, !dbg !168

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !168
  %ctor.ptr = call ptr @MirRVal.Use(), !dbg !168
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !168
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !168
  %ctag = zext i8 %ctag.i8 to i64, !dbg !168
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !168
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !168

match.end:                                        ; preds = %match.next57
  %match.val = load i64, ptr %match.res, align 8, !dbg !170
  ret i64 %match.val, !dbg !170

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !168
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !168
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !168
  %n2 = load i64, ptr %n, align 8, !dbg !171
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !171
  %call = call i64 @op_reads(ptr %a.ptr, i64 %n2), !dbg !171
  ret i64 %call, !dbg !171

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @MirRVal.BinaryOp(), !dbg !171
  %ctag.ptr5 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr4, i32 0, i32 0, !dbg !171
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !171
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !171
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !171
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !171

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !171
  %pay.ptr11 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr210, i32 0, i32 1, !dbg !171
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !171
  %xm.ptr = inttoptr i64 %payload12 to ptr, !dbg !172
  %fget = call i64 @BinaryOpMirRVal.__field_get_left(ptr %xm.ptr), !dbg !172
  %n13 = load i64, ptr %n, align 8, !dbg !172
  %a.ptr14 = inttoptr i64 %fget to ptr, !dbg !172
  %call15 = call i64 @op_reads(ptr %a.ptr14, i64 %n13), !dbg !172
  %xm.ptr16 = inttoptr i64 %payload12 to ptr, !dbg !172
  %fget17 = call i64 @BinaryOpMirRVal.__field_get_right(ptr %xm.ptr16), !dbg !172
  %n18 = load i64, ptr %n, align 8, !dbg !172
  %a.ptr19 = inttoptr i64 %fget17 to ptr, !dbg !172
  %call20 = call i64 @op_reads(ptr %a.ptr19, i64 %n18), !dbg !172
  %or = or i64 %call15, %call20, !dbg !172
  ret i64 %or, !dbg !172

match.next9:                                      ; preds = %match.next
  %ctor.ptr22 = call ptr @MirRVal.UnaryOp(), !dbg !172
  %ctag.ptr23 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr22, i32 0, i32 0, !dbg !172
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !172
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !172
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !172
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !172

match.arm21:                                      ; preds = %match.next9
  %subj.ptr228 = inttoptr i64 %v.i64 to ptr, !dbg !172
  %pay.ptr29 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr228, i32 0, i32 1, !dbg !172
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !172
  %xm.ptr31 = inttoptr i64 %payload30 to ptr, !dbg !173
  %fget32 = call i64 @UnaryOpMirRVal.__field_get_operand(ptr %xm.ptr31), !dbg !173
  %n33 = load i64, ptr %n, align 8, !dbg !173
  %a.ptr34 = inttoptr i64 %fget32 to ptr, !dbg !173
  %call35 = call i64 @op_reads(ptr %a.ptr34, i64 %n33), !dbg !173
  ret i64 %call35, !dbg !173

match.next27:                                     ; preds = %match.next9
  %ctor.ptr37 = call ptr @MirRVal.Ref(), !dbg !173
  %ctag.ptr38 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr37, i32 0, i32 0, !dbg !173
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !173
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !173
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !173
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !173

match.arm36:                                      ; preds = %match.next27
  %subj.ptr243 = inttoptr i64 %v.i64 to ptr, !dbg !173
  %pay.ptr44 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr243, i32 0, i32 1, !dbg !173
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !173
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !174
  %fget47 = call i64 @RefMirRVal.__field_get_place(ptr %xm.ptr46), !dbg !174
  %n48 = load i64, ptr %n, align 8, !dbg !174
  %a.ptr49 = inttoptr i64 %fget47 to ptr, !dbg !174
  %call50 = call i64 @op_reads_place(ptr %a.ptr49, i64 %n48), !dbg !174
  ret i64 %call50, !dbg !174

match.next42:                                     ; preds = %match.next27
  %ctor.ptr52 = call ptr @MirRVal.Aggregate(), !dbg !174
  %ctag.ptr53 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr52, i32 0, i32 0, !dbg !174
  %ctag.i854 = load i8, ptr %ctag.ptr53, align 1, !dbg !174
  %ctag55 = zext i8 %ctag.i854 to i64, !dbg !174
  %match.cmp56 = icmp eq i64 %tag, %ctag55, !dbg !174
  br i1 %match.cmp56, label %match.arm51, label %match.next57, !dbg !174

match.arm51:                                      ; preds = %match.next42
  %subj.ptr258 = inttoptr i64 %v.i64 to ptr, !dbg !174
  %pay.ptr59 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr258, i32 0, i32 1, !dbg !174
  %payload60 = load i64, ptr %pay.ptr59, align 8, !dbg !174
  %result = alloca i64, align 8, !dbg !175
  store i64 0, ptr %result, align 8, !dbg !175
    #dbg_declare(ptr %result, !167, !DIExpression(), !176)
  %xm.ptr61 = inttoptr i64 %payload60 to ptr, !dbg !177
  %fget62 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr61), !dbg !177
  %call63 = call i64 @List.len(i64 %fget62), !dbg !177
  %i = alloca i64, align 8, !dbg !177
  store i64 0, ptr %i, align 8, !dbg !177
  br label %for.cond, !dbg !177

match.next57:                                     ; preds = %match.next42
  %ctor.ptr75 = call ptr @MirRVal.Cast(), !dbg !178
  %ctag.ptr76 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr75, i32 0, i32 0, !dbg !178
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !178
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !178
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !178
  br i1 %match.cmp79, label %match.arm74, label %match.end, !dbg !178

for.cond:                                         ; preds = %for.inc, %match.arm51
  %i64 = load i64, ptr %i, align 8, !dbg !177
  %cmp = icmp slt i64 %i64, %call63, !dbg !177
  br i1 %cmp, label %for.body, label %for.end, !dbg !177

for.body:                                         ; preds = %for.cond
  %result65 = load i64, ptr %result, align 8, !dbg !179
  %xm.ptr66 = inttoptr i64 %payload60 to ptr, !dbg !179
  %fget67 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr66), !dbg !179
  %i68 = load i64, ptr %i, align 8, !dbg !179
  %idx = call i64 @List.__index(i64 %fget67, i64 %i68), !dbg !179
  %n69 = load i64, ptr %n, align 8, !dbg !179
  %a.ptr70 = inttoptr i64 %idx to ptr, !dbg !179
  %call71 = call i64 @op_reads(ptr %a.ptr70, i64 %n69), !dbg !179
  %or72 = or i64 %result65, %call71, !dbg !179
  store i64 %or72, ptr %result, align 8, !dbg !179
  br label %for.inc, !dbg !179

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !179
  %i.next = add i64 %i.cur, 1, !dbg !179
  store i64 %i.next, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.end:                                          ; preds = %for.cond
  %result73 = load i64, ptr %result, align 8, !dbg !178
  ret i64 %result73, !dbg !178

match.arm74:                                      ; preds = %match.next57
  %subj.ptr280 = inttoptr i64 %v.i64 to ptr, !dbg !178
  %pay.ptr81 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr280, i32 0, i32 1, !dbg !178
  %payload82 = load i64, ptr %pay.ptr81, align 8, !dbg !178
  %xm.ptr83 = inttoptr i64 %payload82 to ptr, !dbg !170
  %fget84 = call i64 @CastMirRVal.__field_get_operand(ptr %xm.ptr83), !dbg !170
  %n85 = load i64, ptr %n, align 8, !dbg !170
  %a.ptr86 = inttoptr i64 %fget84 to ptr, !dbg !170
  %call87 = call i64 @op_reads(ptr %a.ptr86, i64 %n85), !dbg !170
  ret i64 %call87, !dbg !170
}

declare i64 @AssignMirInstr.__field_get_value(i64)

define internal i64 @proj_reads(ptr %0, i64 %1) !dbg !180 {
entry:
  %p = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %p, align 8, !dbg !183
  %n = alloca i64, align 8, !dbg !183
  store i64 %1, ptr %n, align 8, !dbg !183
  %result = alloca i64, align 8, !dbg !187
  store i64 0, ptr %result, align 8, !dbg !187
    #dbg_declare(ptr %result, !182, !DIExpression(), !188)
  %p1 = load i64, ptr %p, align 8, !dbg !189
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !189
  %fget = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr), !dbg !189
  %call = call i64 @List.len(i64 %fget), !dbg !189
  %i = alloca i64, align 8, !dbg !189
  store i64 0, ptr %i, align 8, !dbg !189
  br label %for.cond, !dbg !189

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !189
  %cmp = icmp slt i64 %i2, %call, !dbg !189
  br i1 %cmp, label %for.body, label %for.end, !dbg !189

for.body:                                         ; preds = %for.cond
  %p3 = load i64, ptr %p, align 8, !dbg !189
  %xm.ptr4 = inttoptr i64 %p3 to ptr, !dbg !189
  %fget5 = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr4), !dbg !189
  %i6 = load i64, ptr %i, align 8, !dbg !189
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !189
  %match.res = alloca i64, align 8, !dbg !189
  store i64 0, ptr %match.res, align 8, !dbg !189
  %is.null = icmp eq i64 %idx, 0, !dbg !189
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !189

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !190
  %i.next = add i64 %i.cur, 1, !dbg !190
  store i64 %i.next, ptr %i, align 8, !dbg !190
  br label %for.cond, !dbg !190

for.end:                                          ; preds = %for.cond
  %result27 = load i64, ptr %result, align 8, !dbg !191
  ret i64 %result27, !dbg !191

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !189
  %tag.ptr = getelementptr inbounds nuw %MirProj, ptr %subj.ptr, i32 0, i32 0, !dbg !189
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !189
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !189
  br label %tag.done, !dbg !189

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !189
  br label %tag.done, !dbg !189

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !189
  %ctor.ptr = call ptr @MirProj.Index(), !dbg !189
  %ctag.ptr = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr, i32 0, i32 0, !dbg !189
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !189
  %ctag = zext i8 %ctag.i8 to i64, !dbg !189
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !189
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !189

match.end:                                        ; preds = %match.arm21, %match.next17, %match.arm11, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !190
  br label %for.inc, !dbg !190

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !189
  %pay.ptr = getelementptr inbounds nuw %MirProj, ptr %subj.ptr2, i32 0, i32 1, !dbg !189
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !189
  %result7 = load i64, ptr %result, align 8, !dbg !190
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !190
  %fget9 = call i64 @IndexMirProj.__field_get_index_local(ptr %xm.ptr8), !dbg !190
  %call10 = call i64 @add_bit(i64 %result7, i64 %fget9), !dbg !190
  store i64 %call10, ptr %result, align 8, !dbg !190
  store i64 %call10, ptr %match.res, align 8, !dbg !190
  br label %match.end, !dbg !190

match.next:                                       ; preds = %tag.done
  %ctor.ptr12 = call ptr @MirProj.Field(), !dbg !190
  %ctag.ptr13 = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr12, i32 0, i32 0, !dbg !190
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !190
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !190
  %match.cmp16 = icmp eq i64 %tag, %ctag15, !dbg !190
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !190

match.arm11:                                      ; preds = %match.next
  %subj.ptr218 = inttoptr i64 %idx to ptr, !dbg !190
  %pay.ptr19 = getelementptr inbounds nuw %MirProj, ptr %subj.ptr218, i32 0, i32 1, !dbg !190
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !190
  br label %match.end, !dbg !190

match.next17:                                     ; preds = %match.next
  %ctor.ptr22 = call ptr @MirProj.Deref(), !dbg !190
  %ctag.ptr23 = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr22, i32 0, i32 0, !dbg !190
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !190
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !190
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !190
  br i1 %match.cmp26, label %match.arm21, label %match.end, !dbg !190

match.arm21:                                      ; preds = %match.next17
  br label %match.end, !dbg !190
}

declare i64 @AssignMirInstr.__field_get_dest(i64)

define internal i64 @place_write(ptr %0, i64 %1) !dbg !169 {
entry:
  %p = alloca ptr, align 8, !dbg !191
  store ptr %0, ptr %p, align 8, !dbg !191
  %n = alloca i64, align 8, !dbg !191
  store i64 %1, ptr %n, align 8, !dbg !191
  %p1 = load i64, ptr %p, align 8, !dbg !191
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !191
  %fget = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr), !dbg !191
  %call = call i64 @List.len(i64 %fget), !dbg !191
  %eq = icmp eq i64 %call, 0, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %cond = trunc i64 %eq.i64 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !192
  %xm.ptr3 = inttoptr i64 %p2 to ptr, !dbg !192
  %fget4 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr3), !dbg !192
  %call5 = call i64 @add_bit(i64 0, i64 %fget4), !dbg !192
  ret i64 %call5, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  ret i64 0, !dbg !168
}

declare i64 @MirInstr.Call()

declare i64 @CallMirInstr.__field_get_args(i64)

define internal i64 @op_reads(ptr %0, i64 %1) !dbg !193 {
entry:
  %op = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %op, align 8, !dbg !157
  %n = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %n, align 8, !dbg !157
  %op1 = load ptr, ptr %op, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !157
  %match.res = alloca i64, align 8, !dbg !157
  store i64 0, ptr %match.res, align 8, !dbg !157
  %is.null = icmp eq i64 %v.i64, 0, !dbg !157
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !157

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !157
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !157
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !157
  br label %tag.done, !dbg !157

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !157
  br label %tag.done, !dbg !157

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !157
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !157
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !157
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !157
  %ctag = zext i8 %ctag.i8 to i64, !dbg !157
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !157
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !157

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !194
  ret i64 %match.val, !dbg !194

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !157
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !157
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !157
  %n2 = load i64, ptr %n, align 8, !dbg !195
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !195
  %call = call i64 @op_reads_place(ptr %a.ptr, i64 %n2), !dbg !195
  ret i64 %call, !dbg !195

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @MirOp.Constant(), !dbg !195
  %ctag.ptr5 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr4, i32 0, i32 0, !dbg !195
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !195
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !195
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !195
  br i1 %match.cmp8, label %match.arm3, label %match.end, !dbg !195

match.arm3:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !195
  %pay.ptr10 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr29, i32 0, i32 1, !dbg !195
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !195
  ret i64 0, !dbg !194
}

declare i64 @CallMirInstr.__field_get_has_dest(i64)

declare i64 @CallMirInstr.__field_get_dest(i64)

declare i64 @MirInstr.Drop()

define internal i64 @op_reads_place(ptr %0, i64 %1) !dbg !184 {
entry:
  %p = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %p, align 8, !dbg !194
  %n = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %n, align 8, !dbg !194
  %result = alloca i64, align 8, !dbg !196
  %p1 = load i64, ptr %p, align 8, !dbg !196
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !196
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !196
  %call = call i64 @add_bit(i64 0, i64 %fget), !dbg !196
  store i64 %call, ptr %result, align 8, !dbg !196
    #dbg_declare(ptr %result, !186, !DIExpression(), !197)
  %result2 = load i64, ptr %result, align 8, !dbg !198
  %p3 = load i64, ptr %p, align 8, !dbg !198
  %n4 = load i64, ptr %n, align 8, !dbg !198
  %a.ptr = inttoptr i64 %p3 to ptr, !dbg !198
  %call5 = call i64 @proj_reads(ptr %a.ptr, i64 %n4), !dbg !198
  %or = or i64 %result2, %call5, !dbg !198
  store i64 %or, ptr %result, align 8, !dbg !198
  %result6 = load i64, ptr %result, align 8, !dbg !183
  ret i64 %result6, !dbg !183
}

declare i64 @DropMirInstr.__field_get_place(i64)

declare i64 @MirInstr.Phi()

declare i64 @PhiMirInstr.__field_get_sources(i64)

declare i64 @PhiMirInstr.__field_get_dest(i64)

declare i64 @MirTerminator.__field_get_kind(i64)

declare i64 @MirTermKind.Branch()

declare i64 @BranchMirTermKind.__field_get_cond(i64)

declare i64 @MirTermKind.Return()

declare i64 @ReturnMirTermKind.__field_get_has_value(i64)

declare i64 @ReturnMirTermKind.__field_get_value(i64)

declare i64 @MirTermKind.Switch()

declare i64 @SwitchMirTermKind.__field_get_discriminant(i64)

declare i64 @MirTermKind.Goto()

declare i64 @MirTermKind.Unreachable()

declare i64 @MirOp.Place()

declare i64 @MirOp.Constant()

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @PlaceMirOp.__field_get_projections(i64)

declare i64 @MirProj.Index()

declare i64 @IndexMirProj.__field_get_index_local(i64)

declare i64 @MirProj.Field()

declare i64 @MirProj.Deref()

declare i64 @MirRVal.Use()

declare i64 @MirRVal.BinaryOp()

declare i64 @BinaryOpMirRVal.__field_get_left(i64)

declare i64 @BinaryOpMirRVal.__field_get_right(i64)

declare i64 @MirRVal.UnaryOp()

declare i64 @UnaryOpMirRVal.__field_get_operand(i64)

declare i64 @MirRVal.Ref()

declare i64 @RefMirRVal.__field_get_place(i64)

declare i64 @MirRVal.Aggregate()

declare i64 @AggregateMirRVal.__field_get_operands(i64)

declare i64 @MirRVal.Cast()

declare i64 @CastMirRVal.__field_get_operand(i64)

define i64 @UseDefInfo.__field_get_num_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !170
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !170
  ret i64 %num_locals, !dbg !170
}

define i64 @UseDefInfo.__field_set_num_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !170
  store i64 %1, ptr %f.ptr, align 8, !dbg !170
  ret i64 0, !dbg !170
}

define i64 @UseDefInfo.__field_get_def_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !170
  %def_block = load i64, ptr %f.ptr, align 8, !dbg !170
  ret i64 %def_block, !dbg !170
}

define i64 @UseDefInfo.__field_set_def_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !170
  store i64 %1, ptr %f.ptr, align 8, !dbg !170
  ret i64 0, !dbg !170
}

define i64 @UseDefInfo.__field_get_def_stmt(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !170
  %def_stmt = load i64, ptr %f.ptr, align 8, !dbg !170
  ret i64 %def_stmt, !dbg !170
}

define i64 @UseDefInfo.__field_set_def_stmt(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !170
  store i64 %1, ptr %f.ptr, align 8, !dbg !170
  ret i64 0, !dbg !170
}

define i64 @UseDefInfo.__field_get_use_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !170
  %use_count = load i64, ptr %f.ptr, align 8, !dbg !170
  ret i64 %use_count, !dbg !170
}

define i64 @UseDefInfo.__field_set_use_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !170
  store i64 %1, ptr %f.ptr, align 8, !dbg !170
  ret i64 0, !dbg !170
}

define ptr @compute_use_def(ptr %0) !dbg !199 {
entry:
  %body = alloca ptr, align 8, !dbg !170
  store ptr %0, ptr %body, align 8, !dbg !170
  %body1 = load i64, ptr %body, align 8, !dbg !211
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !211
  %fget = call i64 @MirBody.__field_get_locals(ptr %xm.ptr), !dbg !211
  %call = call i64 @List.len(i64 %fget), !dbg !211
  %num_locals = alloca i64, align 8, !dbg !211
  store i64 %call, ptr %num_locals, align 8, !dbg !211
    #dbg_declare(ptr %num_locals, !201, !DIExpression(), !212)
  %body2 = load i64, ptr %body, align 8, !dbg !213
  %xm.ptr3 = inttoptr i64 %body2 to ptr, !dbg !213
  %fget4 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr3), !dbg !213
  %call5 = call i64 @List.len(i64 %fget4), !dbg !213
  %sentinel = alloca i64, align 8, !dbg !213
  store i64 %call5, ptr %sentinel, align 8, !dbg !213
    #dbg_declare(ptr %sentinel, !202, !DIExpression(), !214)
  %def_block = alloca i64, align 8, !dbg !215
  %call6 = call i64 @List.new(), !dbg !215
  store i64 %call6, ptr %def_block, align 8, !dbg !215
    #dbg_declare(ptr %def_block, !203, !DIExpression(), !216)
  %def_stmt = alloca i64, align 8, !dbg !217
  %call7 = call i64 @List.new(), !dbg !217
  store i64 %call7, ptr %def_stmt, align 8, !dbg !217
    #dbg_declare(ptr %def_stmt, !204, !DIExpression(), !218)
  %use_count = alloca i64, align 8, !dbg !219
  %call8 = call i64 @List.new(), !dbg !219
  store i64 %call8, ptr %use_count, align 8, !dbg !219
    #dbg_declare(ptr %use_count, !205, !DIExpression(), !220)
  %i = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i, align 8, !dbg !221
  br label %for.cond, !dbg !221

for.cond:                                         ; preds = %for.inc, %entry
  %i9 = load i64, ptr %i, align 8, !dbg !221
  %cmp = icmp slt i64 %i9, %call, !dbg !221
  br i1 %cmp, label %for.body, label %for.end, !dbg !221

for.body:                                         ; preds = %for.cond
  %def_block10 = load i64, ptr %def_block, align 8, !dbg !221
  %call11 = call i64 @List.push(i64 %def_block10, i64 %call5), !dbg !221
  %def_stmt12 = load i64, ptr %def_stmt, align 8, !dbg !221
  %call13 = call i64 @List.push(i64 %def_stmt12, i64 0), !dbg !221
  %use_count14 = load i64, ptr %use_count, align 8, !dbg !221
  %call15 = call i64 @List.push(i64 %use_count14, i64 0), !dbg !221
  br label %for.inc, !dbg !221

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !221
  %i.next = add i64 %i.cur, 1, !dbg !221
  store i64 %i.next, ptr %i, align 8, !dbg !221
  br label %for.cond, !dbg !221

for.end:                                          ; preds = %for.cond
  %body16 = load i64, ptr %body, align 8, !dbg !222
  %xm.ptr17 = inttoptr i64 %body16 to ptr, !dbg !222
  %fget18 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr17), !dbg !222
  %call19 = call i64 @List.len(i64 %fget18), !dbg !222
  %bid = alloca i64, align 8, !dbg !222
  store i64 0, ptr %bid, align 8, !dbg !222
  br label %for.cond20, !dbg !222

for.cond20:                                       ; preds = %for.inc22, %for.end
  %i24 = load i64, ptr %bid, align 8, !dbg !222
  %cmp25 = icmp slt i64 %i24, %call19, !dbg !222
  br i1 %cmp25, label %for.body21, label %for.end23, !dbg !222

for.body21:                                       ; preds = %for.cond20
  %body26 = load i64, ptr %body, align 8, !dbg !223
  %xm.ptr27 = inttoptr i64 %body26 to ptr, !dbg !223
  %fget28 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr27), !dbg !223
  %bid29 = load i64, ptr %bid, align 8, !dbg !223
  %idx = call i64 @List.__index(i64 %fget28, i64 %bid29), !dbg !223
  %blk = alloca i64, align 8, !dbg !223
  store i64 %idx, ptr %blk, align 8, !dbg !223
    #dbg_declare(ptr %blk, !206, !DIExpression(), !224)
  %call30 = call i64 @List.len(i64 %idx), !dbg !225
  %si = alloca i64, align 8, !dbg !225
  store i64 0, ptr %si, align 8, !dbg !225
  br label %for.cond31, !dbg !225

for.inc22:                                        ; preds = %for.end104
  %i.cur126 = load i64, ptr %bid, align 8, !dbg !226
  %i.next127 = add i64 %i.cur126, 1, !dbg !226
  store i64 %i.next127, ptr %bid, align 8, !dbg !226
  br label %for.cond20, !dbg !226

for.end23:                                        ; preds = %for.cond20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !227
  store i64 %call, ptr %field, align 8, !dbg !227
  %def_block128 = load i64, ptr %def_block, align 8, !dbg !227
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !227
  store i64 %def_block128, ptr %field129, align 8, !dbg !227
  %def_stmt130 = load i64, ptr %def_stmt, align 8, !dbg !227
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !227
  store i64 %def_stmt130, ptr %field131, align 8, !dbg !227
  %use_count132 = load i64, ptr %use_count, align 8, !dbg !227
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !227
  store i64 %use_count132, ptr %field133, align 8, !dbg !227
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !227
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !227
  ret ptr %ret.ptr, !dbg !227

for.cond31:                                       ; preds = %for.inc33, %for.body21
  %i35 = load i64, ptr %si, align 8, !dbg !225
  %cmp36 = icmp slt i64 %i35, %call30, !dbg !225
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !225

for.body32:                                       ; preds = %for.cond31
  %si37 = load i64, ptr %si, align 8, !dbg !228
  %idx38 = call i64 @List.__index(i64 %idx, i64 %si37), !dbg !228
  %stmt = alloca i64, align 8, !dbg !228
  store i64 %idx38, ptr %stmt, align 8, !dbg !228
    #dbg_declare(ptr %stmt, !207, !DIExpression(), !229)
  %a.ptr = inttoptr i64 %idx38 to ptr, !dbg !230
  %call39 = call i64 @stmt_defs(ptr %a.ptr), !dbg !230
  %kill = alloca i64, align 8, !dbg !230
  store i64 %call39, ptr %kill, align 8, !dbg !230
    #dbg_declare(ptr %kill, !208, !DIExpression(), !231)
  %lid = alloca i64, align 8, !dbg !232
  store i64 0, ptr %lid, align 8, !dbg !232
  br label %for.cond40, !dbg !232

for.inc33:                                        ; preds = %for.end75
  %i.cur96 = load i64, ptr %si, align 8, !dbg !233
  %i.next97 = add i64 %i.cur96, 1, !dbg !233
  store i64 %i.next97, ptr %si, align 8, !dbg !233
  br label %for.cond31, !dbg !233

for.end34:                                        ; preds = %for.cond31
  %a.ptr98 = inttoptr i64 %idx to ptr, !dbg !234
  %call99 = call i64 @term_uses(ptr %a.ptr98, i64 %call), !dbg !234
  %tgen = alloca i64, align 8, !dbg !234
  store i64 %call99, ptr %tgen, align 8, !dbg !234
    #dbg_declare(ptr %tgen, !210, !DIExpression(), !235)
  %lid100 = alloca i64, align 8, !dbg !236
  store i64 0, ptr %lid100, align 8, !dbg !236
  br label %for.cond101, !dbg !236

for.cond40:                                       ; preds = %for.inc42, %for.body32
  %i44 = load i64, ptr %lid, align 8, !dbg !232
  %cmp45 = icmp slt i64 %i44, %call, !dbg !232
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !232

for.body41:                                       ; preds = %for.cond40
  %lid46 = load i64, ptr %lid, align 8, !dbg !232
  %call47 = call i1 @has_bit(i64 %call39, i64 %lid46), !dbg !232
  %p.nat = zext i1 %call47 to i64, !dbg !232
  %cond = trunc i64 %p.nat to i1, !dbg !232
  br i1 %cond, label %then, label %else, !dbg !232

for.inc42:                                        ; preds = %merge
  %i.cur67 = load i64, ptr %lid, align 8, !dbg !237
  %i.next68 = add i64 %i.cur67, 1, !dbg !237
  store i64 %i.next68, ptr %lid, align 8, !dbg !237
  br label %for.cond40, !dbg !237

for.end43:                                        ; preds = %for.cond40
  %a.ptr69 = inttoptr i64 %idx38 to ptr, !dbg !238
  %call70 = call i64 @stmt_uses(ptr %a.ptr69, i64 %call), !dbg !238
  %gen = alloca i64, align 8, !dbg !238
  store i64 %call70, ptr %gen, align 8, !dbg !238
    #dbg_declare(ptr %gen, !209, !DIExpression(), !239)
  %lid71 = alloca i64, align 8, !dbg !240
  store i64 0, ptr %lid71, align 8, !dbg !240
  br label %for.cond72, !dbg !240

then:                                             ; preds = %for.body41
  %def_block48 = load i64, ptr %def_block, align 8, !dbg !232
  %lid49 = load i64, ptr %lid, align 8, !dbg !232
  %idx50 = call i64 @List.__index(i64 %def_block48, i64 %lid49), !dbg !232
  %eq = icmp eq i64 %idx50, %call5, !dbg !232
  %eq.i64 = zext i1 %eq to i64, !dbg !232
  %cond51 = trunc i64 %eq.i64 to i1, !dbg !232
  br i1 %cond51, label %then52, label %else53, !dbg !232

else:                                             ; preds = %for.body41
  br label %merge, !dbg !237

merge:                                            ; preds = %else, %merge54
  %ifval66 = phi i64 [ %ifval, %merge54 ], [ 0, %else ], !dbg !237
  br label %for.inc42, !dbg !237

then52:                                           ; preds = %then
  %def_block55 = load i64, ptr %def_block, align 8, !dbg !241
  %lid56 = load i64, ptr %lid, align 8, !dbg !241
  %bid57 = load i64, ptr %bid, align 8, !dbg !241
  %a.ptr58 = inttoptr i64 %def_block55 to ptr, !dbg !241
  %call59 = call ptr @set_u64(ptr %a.ptr58, i64 %lid56, i64 %bid57, i64 %call), !dbg !241
  %r.nat = ptrtoint ptr %call59 to i64, !dbg !241
  store i64 %r.nat, ptr %def_block, align 8, !dbg !241
  %def_stmt60 = load i64, ptr %def_stmt, align 8, !dbg !237
  %lid61 = load i64, ptr %lid, align 8, !dbg !237
  %si62 = load i64, ptr %si, align 8, !dbg !237
  %a.ptr63 = inttoptr i64 %def_stmt60 to ptr, !dbg !237
  %call64 = call ptr @set_u64(ptr %a.ptr63, i64 %lid61, i64 %si62, i64 %call), !dbg !237
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !237
  store i64 %r.nat65, ptr %def_stmt, align 8, !dbg !237
  br label %merge54, !dbg !237

else53:                                           ; preds = %then
  br label %merge54, !dbg !237

merge54:                                          ; preds = %else53, %then52
  %ifval = phi i64 [ %r.nat65, %then52 ], [ 0, %else53 ], !dbg !237
  br label %merge, !dbg !237

for.cond72:                                       ; preds = %for.inc74, %for.end43
  %i76 = load i64, ptr %lid71, align 8, !dbg !240
  %cmp77 = icmp slt i64 %i76, %call, !dbg !240
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !240

for.body73:                                       ; preds = %for.cond72
  %lid78 = load i64, ptr %lid71, align 8, !dbg !240
  %call79 = call i1 @has_bit(i64 %call70, i64 %lid78), !dbg !240
  %p.nat80 = zext i1 %call79 to i64, !dbg !240
  %cond81 = trunc i64 %p.nat80 to i1, !dbg !240
  br i1 %cond81, label %then82, label %else83, !dbg !240

for.inc74:                                        ; preds = %merge84
  %i.cur94 = load i64, ptr %lid71, align 8, !dbg !233
  %i.next95 = add i64 %i.cur94, 1, !dbg !233
  store i64 %i.next95, ptr %lid71, align 8, !dbg !233
  br label %for.cond72, !dbg !233

for.end75:                                        ; preds = %for.cond72
  br label %for.inc33, !dbg !233

then82:                                           ; preds = %for.body73
  %use_count85 = load i64, ptr %use_count, align 8, !dbg !233
  %lid86 = load i64, ptr %lid71, align 8, !dbg !233
  %use_count87 = load i64, ptr %use_count, align 8, !dbg !233
  %lid88 = load i64, ptr %lid71, align 8, !dbg !233
  %idx89 = call i64 @List.__index(i64 %use_count87, i64 %lid88), !dbg !233
  %add = add i64 %idx89, 1, !dbg !233
  %a.ptr90 = inttoptr i64 %use_count85 to ptr, !dbg !233
  %call91 = call ptr @set_u64(ptr %a.ptr90, i64 %lid86, i64 %add, i64 %call), !dbg !233
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !233
  store i64 %r.nat92, ptr %use_count, align 8, !dbg !233
  br label %merge84, !dbg !233

else83:                                           ; preds = %for.body73
  br label %merge84, !dbg !233

merge84:                                          ; preds = %else83, %then82
  %ifval93 = phi i64 [ %r.nat92, %then82 ], [ 0, %else83 ], !dbg !233
  br label %for.inc74, !dbg !233

for.cond101:                                      ; preds = %for.inc103, %for.end34
  %i105 = load i64, ptr %lid100, align 8, !dbg !236
  %cmp106 = icmp slt i64 %i105, %call, !dbg !236
  br i1 %cmp106, label %for.body102, label %for.end104, !dbg !236

for.body102:                                      ; preds = %for.cond101
  %lid107 = load i64, ptr %lid100, align 8, !dbg !236
  %call108 = call i1 @has_bit(i64 %call99, i64 %lid107), !dbg !236
  %p.nat109 = zext i1 %call108 to i64, !dbg !236
  %cond110 = trunc i64 %p.nat109 to i1, !dbg !236
  br i1 %cond110, label %then111, label %else112, !dbg !236

for.inc103:                                       ; preds = %merge113
  %i.cur124 = load i64, ptr %lid100, align 8, !dbg !226
  %i.next125 = add i64 %i.cur124, 1, !dbg !226
  store i64 %i.next125, ptr %lid100, align 8, !dbg !226
  br label %for.cond101, !dbg !226

for.end104:                                       ; preds = %for.cond101
  br label %for.inc22, !dbg !226

then111:                                          ; preds = %for.body102
  %use_count114 = load i64, ptr %use_count, align 8, !dbg !226
  %lid115 = load i64, ptr %lid100, align 8, !dbg !226
  %use_count116 = load i64, ptr %use_count, align 8, !dbg !226
  %lid117 = load i64, ptr %lid100, align 8, !dbg !226
  %idx118 = call i64 @List.__index(i64 %use_count116, i64 %lid117), !dbg !226
  %add119 = add i64 %idx118, 1, !dbg !226
  %a.ptr120 = inttoptr i64 %use_count114 to ptr, !dbg !226
  %call121 = call ptr @set_u64(ptr %a.ptr120, i64 %lid115, i64 %add119, i64 %call), !dbg !226
  %r.nat122 = ptrtoint ptr %call121 to i64, !dbg !226
  store i64 %r.nat122, ptr %use_count, align 8, !dbg !226
  br label %merge113, !dbg !226

else112:                                          ; preds = %for.body102
  br label %merge113, !dbg !226

merge113:                                         ; preds = %else112, %then111
  %ifval123 = phi i64 [ %r.nat122, %then111 ], [ 0, %else112 ], !dbg !226
  br label %for.inc103, !dbg !226
}

define internal i64 @stmt_defs(ptr %0) !dbg !242 {
entry:
  %stmt = alloca ptr, align 8, !dbg !227
  store ptr %0, ptr %stmt, align 8, !dbg !227
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !227
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !227
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !227
  %match.res = alloca i64, align 8, !dbg !227
  store i64 0, ptr %match.res, align 8, !dbg !227
  %is.null = icmp eq i64 %fget, 0, !dbg !227
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !227

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !227
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !227
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !227
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !227
  br label %tag.done, !dbg !227

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !227
  br label %tag.done, !dbg !227

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !227
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !227
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !227
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !227
  %ctag = zext i8 %ctag.i8 to i64, !dbg !227
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !227
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !227

match.end:                                        ; preds = %match.next26
  %match.val = load i64, ptr %match.res, align 8, !dbg !243
  ret i64 %match.val, !dbg !243

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !227
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !227
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !227
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !244
  %fget3 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr2), !dbg !244
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !244
  %call = call i64 @place_write(ptr %a.ptr, i64 64), !dbg !244
  ret i64 %call, !dbg !244

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @MirInstr.Call(), !dbg !244
  %ctag.ptr6 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !244
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !244
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !244
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !244
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !244

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %fget to ptr, !dbg !244
  %pay.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr211, i32 0, i32 1, !dbg !244
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !244
  %xm.ptr14 = inttoptr i64 %payload13 to ptr, !dbg !244
  %fget15 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr14), !dbg !244
  %cond = trunc i64 %fget15 to i1, !dbg !244
  br i1 %cond, label %then, label %else, !dbg !244

match.next10:                                     ; preds = %match.next
  %ctor.ptr21 = call ptr @MirInstr.Drop(), !dbg !245
  %ctag.ptr22 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !245
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !245
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !245
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !245
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !245

then:                                             ; preds = %match.arm4
  %xm.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !246
  %fget17 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr16), !dbg !246
  %a.ptr18 = inttoptr i64 %fget17 to ptr, !dbg !246
  %call19 = call i64 @place_write(ptr %a.ptr18, i64 64), !dbg !246
  ret i64 %call19, !dbg !246

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !246

merge:                                            ; preds = %else
  ret i64 0, !dbg !245

match.arm20:                                      ; preds = %match.next10
  %subj.ptr227 = inttoptr i64 %fget to ptr, !dbg !245
  %pay.ptr28 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr227, i32 0, i32 1, !dbg !245
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !245
  ret i64 0, !dbg !247

match.next26:                                     ; preds = %match.next10
  %ctor.ptr31 = call ptr @MirInstr.Phi(), !dbg !247
  %ctag.ptr32 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr31, i32 0, i32 0, !dbg !247
  %ctag.i833 = load i8, ptr %ctag.ptr32, align 1, !dbg !247
  %ctag34 = zext i8 %ctag.i833 to i64, !dbg !247
  %match.cmp35 = icmp eq i64 %tag, %ctag34, !dbg !247
  br i1 %match.cmp35, label %match.arm30, label %match.end, !dbg !247

match.arm30:                                      ; preds = %match.next26
  %subj.ptr236 = inttoptr i64 %fget to ptr, !dbg !247
  %pay.ptr37 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr236, i32 0, i32 1, !dbg !247
  %payload38 = load i64, ptr %pay.ptr37, align 8, !dbg !247
  %xm.ptr39 = inttoptr i64 %payload38 to ptr, !dbg !243
  %fget40 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr39), !dbg !243
  %a.ptr41 = inttoptr i64 %fget40 to ptr, !dbg !243
  %call42 = call i64 @place_write(ptr %a.ptr41, i64 64), !dbg !243
  ret i64 %call42, !dbg !243
}

define i64 @stmt_uses(ptr %0, i64 %1) !dbg !248 {
entry:
  %stmt = alloca ptr, align 8, !dbg !243
  store ptr %0, ptr %stmt, align 8, !dbg !243
  %n = alloca i64, align 8, !dbg !243
  store i64 %1, ptr %n, align 8, !dbg !243
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !243
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !243
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !243
  %match.res = alloca i64, align 8, !dbg !243
  store i64 0, ptr %match.res, align 8, !dbg !243
  %is.null = icmp eq i64 %fget, 0, !dbg !243
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !243

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !243
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !243
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !243
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !243
  br label %tag.done, !dbg !243

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !243
  br label %tag.done, !dbg !243

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !243
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !243
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !243
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !243
  %ctag = zext i8 %ctag.i8 to i64, !dbg !243
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !243
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !243

match.end:                                        ; preds = %match.next48
  %match.val = load i64, ptr %match.res, align 8, !dbg !252
  ret i64 %match.val, !dbg !252

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !243
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !243
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !243
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !253
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !253
  %n4 = load i64, ptr %n, align 8, !dbg !253
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !253
  %call = call i64 @rval_reads(ptr %a.ptr, i64 %n4), !dbg !253
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !253
  %fget6 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr5), !dbg !253
  %n7 = load i64, ptr %n, align 8, !dbg !253
  %a.ptr8 = inttoptr i64 %fget6 to ptr, !dbg !253
  %call9 = call i64 @proj_reads(ptr %a.ptr8, i64 %n7), !dbg !253
  %or = or i64 %call, %call9, !dbg !253
  ret i64 %or, !dbg !253

match.next:                                       ; preds = %tag.done
  %ctor.ptr11 = call ptr @MirInstr.Call(), !dbg !253
  %ctag.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr11, i32 0, i32 0, !dbg !253
  %ctag.i813 = load i8, ptr %ctag.ptr12, align 1, !dbg !253
  %ctag14 = zext i8 %ctag.i813 to i64, !dbg !253
  %match.cmp15 = icmp eq i64 %tag, %ctag14, !dbg !253
  br i1 %match.cmp15, label %match.arm10, label %match.next16, !dbg !253

match.arm10:                                      ; preds = %match.next
  %subj.ptr217 = inttoptr i64 %fget to ptr, !dbg !253
  %pay.ptr18 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr217, i32 0, i32 1, !dbg !253
  %payload19 = load i64, ptr %pay.ptr18, align 8, !dbg !253
  %result = alloca i64, align 8, !dbg !254
  store i64 0, ptr %result, align 8, !dbg !254
    #dbg_declare(ptr %result, !250, !DIExpression(), !255)
  %xm.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !256
  %fget21 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr20), !dbg !256
  %call22 = call i64 @List.len(i64 %fget21), !dbg !256
  %i = alloca i64, align 8, !dbg !256
  store i64 0, ptr %i, align 8, !dbg !256
  br label %for.cond, !dbg !256

match.next16:                                     ; preds = %match.next
  %ctor.ptr43 = call ptr @MirInstr.Drop(), !dbg !257
  %ctag.ptr44 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr43, i32 0, i32 0, !dbg !257
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !257
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !257
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !257
  br i1 %match.cmp47, label %match.arm42, label %match.next48, !dbg !257

for.cond:                                         ; preds = %for.inc, %match.arm10
  %i23 = load i64, ptr %i, align 8, !dbg !256
  %cmp = icmp slt i64 %i23, %call22, !dbg !256
  br i1 %cmp, label %for.body, label %for.end, !dbg !256

for.body:                                         ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !258
  %xm.ptr25 = inttoptr i64 %payload19 to ptr, !dbg !258
  %fget26 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr25), !dbg !258
  %i27 = load i64, ptr %i, align 8, !dbg !258
  %idx = call i64 @List.__index(i64 %fget26, i64 %i27), !dbg !258
  %n28 = load i64, ptr %n, align 8, !dbg !258
  %a.ptr29 = inttoptr i64 %idx to ptr, !dbg !258
  %call30 = call i64 @op_reads(ptr %a.ptr29, i64 %n28), !dbg !258
  %or31 = or i64 %result24, %call30, !dbg !258
  store i64 %or31, ptr %result, align 8, !dbg !258
  br label %for.inc, !dbg !258

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !258
  %i.next = add i64 %i.cur, 1, !dbg !258
  store i64 %i.next, ptr %i, align 8, !dbg !258
  br label %for.cond, !dbg !258

for.end:                                          ; preds = %for.cond
  %xm.ptr32 = inttoptr i64 %payload19 to ptr, !dbg !258
  %fget33 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr32), !dbg !258
  %cond = trunc i64 %fget33 to i1, !dbg !258
  br i1 %cond, label %then, label %else, !dbg !258

then:                                             ; preds = %for.end
  %result34 = load i64, ptr %result, align 8, !dbg !259
  %xm.ptr35 = inttoptr i64 %payload19 to ptr, !dbg !259
  %fget36 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr35), !dbg !259
  %n37 = load i64, ptr %n, align 8, !dbg !259
  %a.ptr38 = inttoptr i64 %fget36 to ptr, !dbg !259
  %call39 = call i64 @proj_reads(ptr %a.ptr38, i64 %n37), !dbg !259
  %or40 = or i64 %result34, %call39, !dbg !259
  store i64 %or40, ptr %result, align 8, !dbg !259
  br label %merge, !dbg !259

else:                                             ; preds = %for.end
  br label %merge, !dbg !259

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or40, %then ], [ 0, %else ], !dbg !259
  %result41 = load i64, ptr %result, align 8, !dbg !257
  ret i64 %result41, !dbg !257

match.arm42:                                      ; preds = %match.next16
  %subj.ptr249 = inttoptr i64 %fget to ptr, !dbg !257
  %pay.ptr50 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr249, i32 0, i32 1, !dbg !257
  %payload51 = load i64, ptr %pay.ptr50, align 8, !dbg !257
  %xm.ptr52 = inttoptr i64 %payload51 to ptr, !dbg !260
  %fget53 = call i64 @DropMirInstr.__field_get_place(ptr %xm.ptr52), !dbg !260
  %n54 = load i64, ptr %n, align 8, !dbg !260
  %a.ptr55 = inttoptr i64 %fget53 to ptr, !dbg !260
  %call56 = call i64 @op_reads_place(ptr %a.ptr55, i64 %n54), !dbg !260
  ret i64 %call56, !dbg !260

match.next48:                                     ; preds = %match.next16
  %ctor.ptr58 = call ptr @MirInstr.Phi(), !dbg !260
  %ctag.ptr59 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr58, i32 0, i32 0, !dbg !260
  %ctag.i860 = load i8, ptr %ctag.ptr59, align 1, !dbg !260
  %ctag61 = zext i8 %ctag.i860 to i64, !dbg !260
  %match.cmp62 = icmp eq i64 %tag, %ctag61, !dbg !260
  br i1 %match.cmp62, label %match.arm57, label %match.end, !dbg !260

match.arm57:                                      ; preds = %match.next48
  %subj.ptr263 = inttoptr i64 %fget to ptr, !dbg !260
  %pay.ptr64 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr263, i32 0, i32 1, !dbg !260
  %payload65 = load i64, ptr %pay.ptr64, align 8, !dbg !260
  %result66 = alloca i64, align 8, !dbg !261
  store i64 0, ptr %result66, align 8, !dbg !261
    #dbg_declare(ptr %result66, !251, !DIExpression(), !262)
  %xm.ptr67 = inttoptr i64 %payload65 to ptr, !dbg !263
  %fget68 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr67), !dbg !263
  %call69 = call i64 @List.len(i64 %fget68), !dbg !263
  %i70 = alloca i64, align 8, !dbg !263
  store i64 0, ptr %i70, align 8, !dbg !263
  br label %for.cond71, !dbg !263

for.cond71:                                       ; preds = %for.inc73, %match.arm57
  %i75 = load i64, ptr %i70, align 8, !dbg !263
  %cmp76 = icmp slt i64 %i75, %call69, !dbg !263
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !263

for.body72:                                       ; preds = %for.cond71
  %result77 = load i64, ptr %result66, align 8, !dbg !264
  %xm.ptr78 = inttoptr i64 %payload65 to ptr, !dbg !264
  %fget79 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr78), !dbg !264
  %i80 = load i64, ptr %i70, align 8, !dbg !264
  %idx81 = call i64 @List.__index(i64 %fget79, i64 %i80), !dbg !264
  %n82 = load i64, ptr %n, align 8, !dbg !264
  %a.ptr83 = inttoptr i64 %idx81 to ptr, !dbg !264
  %call84 = call i64 @op_reads(ptr %a.ptr83, i64 %n82), !dbg !264
  %or85 = or i64 %result77, %call84, !dbg !264
  store i64 %or85, ptr %result66, align 8, !dbg !264
  br label %for.inc73, !dbg !264

for.inc73:                                        ; preds = %for.body72
  %i.cur86 = load i64, ptr %i70, align 8, !dbg !264
  %i.next87 = add i64 %i.cur86, 1, !dbg !264
  store i64 %i.next87, ptr %i70, align 8, !dbg !264
  br label %for.cond71, !dbg !264

for.end74:                                        ; preds = %for.cond71
  %result88 = load i64, ptr %result66, align 8, !dbg !252
  ret i64 %result88, !dbg !252
}

define i64 @term_uses(ptr %0, i64 %1) !dbg !265 {
entry:
  %term = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %term, align 8, !dbg !252
  %n = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %n, align 8, !dbg !252
  %term1 = load i64, ptr %term, align 8, !dbg !252
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !252
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !252
  %match.res = alloca i64, align 8, !dbg !252
  store i64 0, ptr %match.res, align 8, !dbg !252
  %is.null = icmp eq i64 %fget, 0, !dbg !252
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !252

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !252
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !252
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !252
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !252
  br label %tag.done, !dbg !252

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !252
  br label %tag.done, !dbg !252

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !252
  %ctor.ptr = call ptr @MirTermKind.Branch(), !dbg !252
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !252
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !252
  %ctag = zext i8 %ctag.i8 to i64, !dbg !252
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !252
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !252

match.end:                                        ; preds = %match.next43
  %match.val = load i64, ptr %match.res, align 8, !dbg !266
  ret i64 %match.val, !dbg !266

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !252
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !252
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !252
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !267
  %fget3 = call i64 @BranchMirTermKind.__field_get_cond(ptr %xm.ptr2), !dbg !267
  %n4 = load i64, ptr %n, align 8, !dbg !267
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !267
  %call = call i64 @op_reads(ptr %a.ptr, i64 %n4), !dbg !267
  ret i64 %call, !dbg !267

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirTermKind.Return(), !dbg !267
  %ctag.ptr7 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr6, i32 0, i32 0, !dbg !267
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !267
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !267
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !267
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !267

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %fget to ptr, !dbg !267
  %pay.ptr13 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr212, i32 0, i32 1, !dbg !267
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !267
  %xm.ptr15 = inttoptr i64 %payload14 to ptr, !dbg !267
  %fget16 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr15), !dbg !267
  %cond = trunc i64 %fget16 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

match.next11:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @MirTermKind.Switch(), !dbg !268
  %ctag.ptr24 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr23, i32 0, i32 0, !dbg !268
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !268
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !268
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !268
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !268

then:                                             ; preds = %match.arm5
  %xm.ptr17 = inttoptr i64 %payload14 to ptr, !dbg !269
  %fget18 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr17), !dbg !269
  %n19 = load i64, ptr %n, align 8, !dbg !269
  %a.ptr20 = inttoptr i64 %fget18 to ptr, !dbg !269
  %call21 = call i64 @op_reads(ptr %a.ptr20, i64 %n19), !dbg !269
  ret i64 %call21, !dbg !269

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !269

merge:                                            ; preds = %else
  ret i64 0, !dbg !268

match.arm22:                                      ; preds = %match.next11
  %subj.ptr229 = inttoptr i64 %fget to ptr, !dbg !268
  %pay.ptr30 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr229, i32 0, i32 1, !dbg !268
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !268
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !270
  %fget33 = call i64 @SwitchMirTermKind.__field_get_discriminant(ptr %xm.ptr32), !dbg !270
  %n34 = load i64, ptr %n, align 8, !dbg !270
  %a.ptr35 = inttoptr i64 %fget33 to ptr, !dbg !270
  %call36 = call i64 @op_reads(ptr %a.ptr35, i64 %n34), !dbg !270
  ret i64 %call36, !dbg !270

match.next28:                                     ; preds = %match.next11
  %ctor.ptr38 = call ptr @MirTermKind.Goto(), !dbg !270
  %ctag.ptr39 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr38, i32 0, i32 0, !dbg !270
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !270
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !270
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !270
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !270

match.arm37:                                      ; preds = %match.next28
  %subj.ptr244 = inttoptr i64 %fget to ptr, !dbg !270
  %pay.ptr45 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr244, i32 0, i32 1, !dbg !270
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !270
  ret i64 0, !dbg !271

match.next43:                                     ; preds = %match.next28
  %ctor.ptr48 = call ptr @MirTermKind.Unreachable(), !dbg !271
  %ctag.ptr49 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr48, i32 0, i32 0, !dbg !271
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !271
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !271
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !271
  br i1 %match.cmp52, label %match.arm47, label %match.end, !dbg !271

match.arm47:                                      ; preds = %match.next43
  ret i64 0, !dbg !266
}

define i1 @is_live_at_exit(ptr %0, i64 %1, i64 %2) !dbg !272 {
entry:
  %info = alloca ptr, align 8, !dbg !266
  store ptr %0, ptr %info, align 8, !dbg !266
  %block_id = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %block_id, align 8, !dbg !266
  %local_id = alloca i64, align 8, !dbg !266
  store i64 %2, ptr %local_id, align 8, !dbg !266
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !266
  %info2 = load ptr, ptr %info, align 8, !dbg !266
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !266
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !266
  %num_blocks = load i64, ptr %field, align 8, !dbg !266
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !266
  %ge.i64 = zext i1 %ge to i64, !dbg !266
  %cond = trunc i64 %ge.i64 to i1, !dbg !266
  br i1 %cond, label %then, label %else, !dbg !266

then:                                             ; preds = %entry
  ret i1 false, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !274
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !274
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !274
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !274
  %live_out = load i64, ptr %field6, align 8, !dbg !274
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !274
  %idx = call i64 @List.__index(i64 %live_out, i64 %block_id7), !dbg !274
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !274
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !274
  %p.nat = zext i1 %call to i64, !dbg !274
  %r.i1 = trunc i64 %p.nat to i1, !dbg !274
  ret i1 %r.i1, !dbg !274
}

define i1 @is_live_at_entry(ptr %0, i64 %1, i64 %2) !dbg !275 {
entry:
  %info = alloca ptr, align 8, !dbg !274
  store ptr %0, ptr %info, align 8, !dbg !274
  %block_id = alloca i64, align 8, !dbg !274
  store i64 %1, ptr %block_id, align 8, !dbg !274
  %local_id = alloca i64, align 8, !dbg !274
  store i64 %2, ptr %local_id, align 8, !dbg !274
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !274
  %info2 = load ptr, ptr %info, align 8, !dbg !274
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !274
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !274
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !274
  %num_blocks = load i64, ptr %field, align 8, !dbg !274
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !274
  %ge.i64 = zext i1 %ge to i64, !dbg !274
  %cond = trunc i64 %ge.i64 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  ret i1 false, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !277
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !277
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !277
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !277
  %live_in = load i64, ptr %field6, align 8, !dbg !277
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !277
  %idx = call i64 @List.__index(i64 %live_in, i64 %block_id7), !dbg !277
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !277
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !277
  %p.nat = zext i1 %call to i64, !dbg !277
  %r.i1 = trunc i64 %p.nat to i1, !dbg !277
  ret i1 %r.i1, !dbg !277
}

define i1 @is_generated(ptr %0, i64 %1, i64 %2) !dbg !278 {
entry:
  %info = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %info, align 8, !dbg !277
  %block_id = alloca i64, align 8, !dbg !277
  store i64 %1, ptr %block_id, align 8, !dbg !277
  %local_id = alloca i64, align 8, !dbg !277
  store i64 %2, ptr %local_id, align 8, !dbg !277
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !277
  %info2 = load ptr, ptr %info, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !277
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !277
  %num_blocks = load i64, ptr %field, align 8, !dbg !277
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !277
  %ge.i64 = zext i1 %ge to i64, !dbg !277
  %cond = trunc i64 %ge.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  ret i1 false, !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !280
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !280
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !280
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !280
  %gen = load i64, ptr %field6, align 8, !dbg !280
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !280
  %idx = call i64 @List.__index(i64 %gen, i64 %block_id7), !dbg !280
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !280
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !280
  %p.nat = zext i1 %call to i64, !dbg !280
  %r.i1 = trunc i64 %p.nat to i1, !dbg !280
  ret i1 %r.i1, !dbg !280
}

define i1 @is_killed(ptr %0, i64 %1, i64 %2) !dbg !281 {
entry:
  %info = alloca ptr, align 8, !dbg !280
  store ptr %0, ptr %info, align 8, !dbg !280
  %block_id = alloca i64, align 8, !dbg !280
  store i64 %1, ptr %block_id, align 8, !dbg !280
  %local_id = alloca i64, align 8, !dbg !280
  store i64 %2, ptr %local_id, align 8, !dbg !280
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !280
  %info2 = load ptr, ptr %info, align 8, !dbg !280
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !280
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !280
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !280
  %num_blocks = load i64, ptr %field, align 8, !dbg !280
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !280
  %ge.i64 = zext i1 %ge to i64, !dbg !280
  %cond = trunc i64 %ge.i64 to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  ret i1 false, !dbg !282

else:                                             ; preds = %entry
  br label %merge, !dbg !282

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !283
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !283
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !283
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !283
  %kill = load i64, ptr %field6, align 8, !dbg !283
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !283
  %idx = call i64 @List.__index(i64 %kill, i64 %block_id7), !dbg !283
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !283
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !283
  %p.nat = zext i1 %call to i64, !dbg !283
  %r.i1 = trunc i64 %p.nat to i1, !dbg !283
  ret i1 %r.i1, !dbg !283
}

define i1 @has_uses(ptr %0, i64 %1) !dbg !284 {
entry:
  %info = alloca ptr, align 8, !dbg !283
  store ptr %0, ptr %info, align 8, !dbg !283
  %local_id = alloca i64, align 8, !dbg !283
  store i64 %1, ptr %local_id, align 8, !dbg !283
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !283
  %info2 = load ptr, ptr %info, align 8, !dbg !283
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !283
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !283
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !283
  %num_locals = load i64, ptr %field, align 8, !dbg !283
  %ge = icmp sge i64 %local_id1, %num_locals, !dbg !283
  %ge.i64 = zext i1 %ge to i64, !dbg !283
  %cond = trunc i64 %ge.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret i1 false, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !286
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !286
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !286
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !286
  %use_count = load i64, ptr %field6, align 8, !dbg !286
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !286
  %idx = call i64 @List.__index(i64 %use_count, i64 %local_id7), !dbg !286
  %gt = icmp sgt i64 %idx, 0, !dbg !286
  %gt.i64 = zext i1 %gt to i64, !dbg !286
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !286
  ret i1 %r.i1, !dbg !286
}

define i64 @get_use_count(ptr %0, i64 %1) !dbg !287 {
entry:
  %info = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %info, align 8, !dbg !286
  %local_id = alloca i64, align 8, !dbg !286
  store i64 %1, ptr %local_id, align 8, !dbg !286
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !286
  %info2 = load ptr, ptr %info, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !286
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !286
  %num_locals = load i64, ptr %field, align 8, !dbg !286
  %ge = icmp sge i64 %local_id1, %num_locals, !dbg !286
  %ge.i64 = zext i1 %ge to i64, !dbg !286
  %cond = trunc i64 %ge.i64 to i1, !dbg !286
  br i1 %cond, label %then, label %else, !dbg !286

then:                                             ; preds = %entry
  ret i64 0, !dbg !288

else:                                             ; preds = %entry
  br label %merge, !dbg !288

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !289
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !289
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !289
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !289
  %use_count = load i64, ptr %field6, align 8, !dbg !289
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !289
  %idx = call i64 @List.__index(i64 %use_count, i64 %local_id7), !dbg !289
  ret i64 %idx, !dbg !289
}

define i1 @is_pure_assign(ptr %0) !dbg !115 {
entry:
  %stmt = alloca ptr, align 8, !dbg !289
  store ptr %0, ptr %stmt, align 8, !dbg !289
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !289
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !289
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !289
  %match.res = alloca i64, align 8, !dbg !289
  store i64 0, ptr %match.res, align 8, !dbg !289
  %is.null = icmp eq i64 %fget, 0, !dbg !289
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !289

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !289
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !289
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !289
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !289
  br label %tag.done, !dbg !289

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !289
  br label %tag.done, !dbg !289

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !289
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !289
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !289
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !289
  %ctag = zext i8 %ctag.i8 to i64, !dbg !289
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !289
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !289

match.end:                                        ; preds = %match.next18
  %match.val = load i64, ptr %match.res, align 8, !dbg !114
  %r.i1 = trunc i64 %match.val to i1, !dbg !114
  ret i1 %r.i1, !dbg !114

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !289
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !289
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !289
  ret i1 true, !dbg !290

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @MirInstr.Call(), !dbg !290
  %ctag.ptr4 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !290
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !290
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !290
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !290
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !290

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %fget to ptr, !dbg !290
  %pay.ptr10 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr29, i32 0, i32 1, !dbg !290
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !290
  ret i1 false, !dbg !291

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @MirInstr.Drop(), !dbg !291
  %ctag.ptr14 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !291
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !291
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !291
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !291
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !291

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %fget to ptr, !dbg !291
  %pay.ptr20 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr219, i32 0, i32 1, !dbg !291
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !291
  ret i1 false, !dbg !292

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @MirInstr.Phi(), !dbg !292
  %ctag.ptr24 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !292
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !292
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !292
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !292
  br i1 %match.cmp27, label %match.arm22, label %match.end, !dbg !292

match.arm22:                                      ; preds = %match.next18
  %subj.ptr228 = inttoptr i64 %fget to ptr, !dbg !292
  %pay.ptr29 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr228, i32 0, i32 1, !dbg !292
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !292
  ret i1 true, !dbg !114
}

define ptr @set_bool(ptr %0, i64 %1, i1 %2, i64 %3) !dbg !293 {
entry:
  %list = alloca i64, align 8, !dbg !119
  store ptr %0, ptr %list, align 8, !dbg !119
  %idx = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %idx, align 8, !dbg !119
  %val = alloca i64, align 8, !dbg !119
  %p.nat = zext i1 %2 to i64, !dbg !119
  store i64 %p.nat, ptr %val, align 8, !dbg !119
  %len = alloca i64, align 8, !dbg !119
  store i64 %3, ptr %len, align 8, !dbg !119
  %result = alloca i64, align 8, !dbg !296
  %call = call i64 @List.new(), !dbg !296
  store i64 %call, ptr %result, align 8, !dbg !296
    #dbg_declare(ptr %result, !295, !DIExpression(), !297)
  %len1 = load i64, ptr %len, align 8, !dbg !298
  %i = alloca i64, align 8, !dbg !298
  store i64 0, ptr %i, align 8, !dbg !298
  br label %for.cond, !dbg !298

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !298
  %cmp = icmp slt i64 %i2, %len1, !dbg !298
  br i1 %cmp, label %for.body, label %for.end, !dbg !298

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !298
  %idx4 = load i64, ptr %idx, align 8, !dbg !298
  %eq = icmp eq i64 %i3, %idx4, !dbg !298
  %eq.i64 = zext i1 %eq to i64, !dbg !298
  %cond = trunc i64 %eq.i64 to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !298
  %i.next = add i64 %i.cur, 1, !dbg !298
  store i64 %i.next, ptr %i, align 8, !dbg !298
  br label %for.cond, !dbg !298

for.end:                                          ; preds = %for.cond
  %result13 = load i64, ptr %result, align 8, !dbg !299
  %ret.ptr = inttoptr i64 %result13 to ptr, !dbg !299
  ret ptr %ret.ptr, !dbg !299

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !298
  %val6 = load i64, ptr %val, align 8, !dbg !298
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !298
  br label %merge, !dbg !298

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !298
  %list9 = load i64, ptr %list, align 8, !dbg !298
  %i10 = load i64, ptr %i, align 8, !dbg !298
  %idx11 = call i64 @List.__index(i64 %list9, i64 %i10), !dbg !298
  %call12 = call i64 @List.push(i64 %result8, i64 %idx11), !dbg !298
  br label %merge, !dbg !298

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call12, %else ], !dbg !298
  br label %for.inc, !dbg !298
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/analysis.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bit", linkageName: "bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "one", scope: !2, file: !1, line: 27, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 27, column: 5, scope: !2)
!9 = !DILocation(line: 27, scope: !2)
!10 = !DILocation(line: 28, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "has_bit", linkageName: "has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 33, column: 9, scope: !11)
!13 = !DILocation(line: 35, column: 5, scope: !11)
!14 = distinct !DISubprogram(name: "add_bit", linkageName: "add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 40, column: 9, scope: !14)
!16 = !DILocation(line: 42, column: 5, scope: !14)
!17 = distinct !DISubprogram(name: "compute_liveness", linkageName: "compute_liveness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36}
!19 = !DILocalVariable(name: "n", scope: !17, file: !1, line: 59, type: !7)
!20 = !DILocalVariable(name: "num_locals", scope: !17, file: !1, line: 60, type: !7)
!21 = !DILocalVariable(name: "gen", scope: !17, file: !1, line: 69, type: !7)
!22 = !DILocalVariable(name: "kill", scope: !17, file: !1, line: 70, type: !7)
!23 = !DILocalVariable(name: "blk", scope: !17, file: !1, line: 72, type: !7)
!24 = !DILocalVariable(name: "gk", scope: !17, file: !1, line: 73, type: !7)
!25 = !DILocalVariable(name: "live_in", scope: !17, file: !1, line: 78, type: !7)
!26 = !DILocalVariable(name: "live_out", scope: !17, file: !1, line: 79, type: !7)
!27 = !DILocalVariable(name: "changed", scope: !17, file: !1, line: 85, type: !7)
!28 = !DILocalVariable(name: "iters", scope: !17, file: !1, line: 86, type: !7)
!29 = !DILocalVariable(name: "rpo_len", scope: !17, file: !1, line: 94, type: !7)
!30 = !DILocalVariable(name: "ri", scope: !17, file: !1, line: 96, type: !7)
!31 = !DILocalVariable(name: "bid", scope: !17, file: !1, line: 97, type: !7)
!32 = !DILocalVariable(name: "new_out", scope: !17, file: !1, line: 99, type: !7)
!33 = !DILocalVariable(name: "succs", scope: !17, file: !1, line: 100, type: !7)
!34 = !DILocalVariable(name: "succ", scope: !17, file: !1, line: 102, type: !7)
!35 = !DILocalVariable(name: "diff", scope: !17, file: !1, line: 109, type: !7)
!36 = !DILocalVariable(name: "new_in", scope: !17, file: !1, line: 110, type: !7)
!37 = !DILocation(line: 59, column: 5, scope: !17)
!38 = !DILocation(line: 59, scope: !17)
!39 = !DILocation(line: 60, column: 5, scope: !17)
!40 = !DILocation(line: 60, scope: !17)
!41 = !DILocation(line: 62, column: 9, scope: !17)
!42 = !DILocation(line: 69, column: 5, scope: !17)
!43 = !DILocation(line: 69, scope: !17)
!44 = !DILocation(line: 70, column: 5, scope: !17)
!45 = !DILocation(line: 70, scope: !17)
!46 = !DILocation(line: 71, column: 5, scope: !17)
!47 = !DILocation(line: 72, column: 9, scope: !17)
!48 = !DILocation(line: 72, scope: !17)
!49 = !DILocation(line: 73, column: 9, scope: !17)
!50 = !DILocation(line: 73, scope: !17)
!51 = !DILocation(line: 78, column: 5, scope: !17)
!52 = !DILocation(line: 78, scope: !17)
!53 = !DILocation(line: 79, column: 5, scope: !17)
!54 = !DILocation(line: 79, scope: !17)
!55 = !DILocation(line: 80, column: 5, scope: !17)
!56 = !DILocation(line: 85, column: 5, scope: !17)
!57 = !DILocation(line: 85, scope: !17)
!58 = !DILocation(line: 86, column: 5, scope: !17)
!59 = !DILocation(line: 86, scope: !17)
!60 = !DILocation(line: 87, column: 5, scope: !17)
!61 = !DILocation(line: 121, column: 5, scope: !17)
!62 = !DILocation(line: 89, column: 13, scope: !17)
!63 = !DILocation(line: 91, column: 15, scope: !17)
!64 = !DILocation(line: 92, column: 17, scope: !17)
!65 = !DILocation(line: 94, column: 9, scope: !17)
!66 = !DILocation(line: 94, scope: !17)
!67 = !DILocation(line: 95, column: 9, scope: !17)
!68 = !DILocation(line: 96, column: 13, scope: !17)
!69 = !DILocation(line: 96, scope: !17)
!70 = !DILocation(line: 97, column: 13, scope: !17)
!71 = !DILocation(line: 97, scope: !17)
!72 = !DILocation(line: 99, column: 13, scope: !17)
!73 = !DILocation(line: 99, scope: !17)
!74 = !DILocation(line: 100, column: 13, scope: !17)
!75 = !DILocation(line: 100, scope: !17)
!76 = !DILocation(line: 101, column: 13, scope: !17)
!77 = !DILocation(line: 117, column: 25, scope: !17)
!78 = !DILocation(line: 102, column: 17, scope: !17)
!79 = !DILocation(line: 102, scope: !17)
!80 = !DILocation(line: 104, column: 29, scope: !17)
!81 = !DILocation(line: 109, column: 13, scope: !17)
!82 = !DILocation(line: 109, scope: !17)
!83 = !DILocation(line: 110, column: 13, scope: !17)
!84 = !DILocation(line: 110, scope: !17)
!85 = !DILocation(line: 112, column: 25, scope: !17)
!86 = !DILocation(line: 113, column: 25, scope: !17)
!87 = !DILocation(line: 116, column: 26, scope: !17)
!88 = distinct !DISubprogram(name: "block_gen_kill", linkageName: "block_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94}
!90 = !DILocalVariable(name: "gen", scope: !88, file: !1, line: 141, type: !7)
!91 = !DILocalVariable(name: "kill", scope: !88, file: !1, line: 142, type: !7)
!92 = !DILocalVariable(name: "stmt", scope: !88, file: !1, line: 145, type: !7)
!93 = !DILocalVariable(name: "gk", scope: !88, file: !1, line: 146, type: !7)
!94 = !DILocalVariable(name: "tgk", scope: !88, file: !1, line: 152, type: !7)
!95 = !DILocation(line: 141, column: 5, scope: !88)
!96 = !DILocation(line: 141, scope: !88)
!97 = !DILocation(line: 142, column: 5, scope: !88)
!98 = !DILocation(line: 142, scope: !88)
!99 = !DILocation(line: 144, column: 5, scope: !88)
!100 = !DILocation(line: 145, column: 9, scope: !88)
!101 = !DILocation(line: 145, scope: !88)
!102 = !DILocation(line: 146, column: 9, scope: !88)
!103 = !DILocation(line: 146, scope: !88)
!104 = !DILocation(line: 148, column: 13, scope: !88)
!105 = !DILocation(line: 149, column: 14, scope: !88)
!106 = !DILocation(line: 152, column: 5, scope: !88)
!107 = !DILocation(line: 152, scope: !88)
!108 = !DILocation(line: 153, column: 9, scope: !88)
!109 = !DILocation(line: 154, column: 10, scope: !88)
!110 = !DILocation(line: 155, column: 5, scope: !88)
!111 = distinct !DISubprogram(name: "set_u64", linkageName: "set_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113}
!113 = !DILocalVariable(name: "result", scope: !111, file: !1, line: 481, type: !7)
!114 = !DILocation(line: 472, column: 30, scope: !115)
!115 = distinct !DISubprogram(name: "is_pure_assign", linkageName: "is_pure_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 481, column: 5, scope: !111)
!117 = !DILocation(line: 481, scope: !111)
!118 = !DILocation(line: 482, column: 5, scope: !111)
!119 = !DILocation(line: 489, column: 5, scope: !111)
!120 = distinct !DISubprogram(name: "stmt_gen_kill", linkageName: "stmt_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128}
!122 = !DILocalVariable(name: "gen", scope: !120, file: !1, line: 161, type: !7)
!123 = !DILocalVariable(name: "kill", scope: !120, file: !1, line: 164, type: !7)
!124 = !DILocalVariable(name: "gen", scope: !120, file: !1, line: 168, type: !7)
!125 = !DILocalVariable(name: "kill", scope: !120, file: !1, line: 172, type: !7)
!126 = !DILocalVariable(name: "gen", scope: !120, file: !1, line: 180, type: !7)
!127 = !DILocalVariable(name: "gen", scope: !120, file: !1, line: 184, type: !7)
!128 = !DILocalVariable(name: "kill", scope: !120, file: !1, line: 188, type: !7)
!129 = !DILocation(line: 189, column: 13, scope: !120)
!130 = !DILocation(line: 161, column: 13, scope: !120)
!131 = !DILocation(line: 161, scope: !120)
!132 = !DILocation(line: 163, column: 17, scope: !120)
!133 = !DILocation(line: 164, column: 13, scope: !120)
!134 = !DILocation(line: 164, scope: !120)
!135 = !DILocation(line: 165, column: 13, scope: !120)
!136 = !DILocation(line: 168, column: 13, scope: !120)
!137 = !DILocation(line: 168, scope: !120)
!138 = !DILocation(line: 169, column: 13, scope: !120)
!139 = !DILocation(line: 177, column: 13, scope: !120)
!140 = !DILocation(line: 170, column: 21, scope: !120)
!141 = !DILocation(line: 172, column: 13, scope: !120)
!142 = !DILocation(line: 172, scope: !120)
!143 = !DILocation(line: 174, column: 22, scope: !120)
!144 = !DILocation(line: 175, column: 21, scope: !120)
!145 = !DILocation(line: 180, column: 13, scope: !120)
!146 = !DILocation(line: 180, scope: !120)
!147 = !DILocation(line: 181, column: 13, scope: !120)
!148 = !DILocation(line: 184, column: 13, scope: !120)
!149 = !DILocation(line: 184, scope: !120)
!150 = !DILocation(line: 185, column: 13, scope: !120)
!151 = !DILocation(line: 186, column: 21, scope: !120)
!152 = !DILocation(line: 188, column: 13, scope: !120)
!153 = !DILocation(line: 188, scope: !120)
!154 = distinct !DISubprogram(name: "term_gen_kill", linkageName: "term_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156}
!156 = !DILocalVariable(name: "gen", scope: !154, file: !1, line: 200, type: !7)
!157 = !DILocation(line: 213, column: 13, scope: !154)
!158 = !DILocation(line: 197, column: 13, scope: !154)
!159 = !DILocation(line: 200, column: 13, scope: !154)
!160 = !DILocation(line: 200, scope: !154)
!161 = !DILocation(line: 204, column: 13, scope: !154)
!162 = !DILocation(line: 202, column: 21, scope: !154)
!163 = !DILocation(line: 207, column: 13, scope: !154)
!164 = !DILocation(line: 210, column: 13, scope: !154)
!165 = distinct !DISubprogram(name: "rval_reads", linkageName: "rval_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167}
!167 = !DILocalVariable(name: "result", scope: !165, file: !1, line: 277, type: !7)
!168 = !DILocation(line: 259, column: 5, scope: !169)
!169 = distinct !DISubprogram(name: "place_write", linkageName: "place_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!170 = !DILocation(line: 284, column: 13, scope: !165)
!171 = !DILocation(line: 265, column: 13, scope: !165)
!172 = !DILocation(line: 268, column: 13, scope: !165)
!173 = !DILocation(line: 271, column: 13, scope: !165)
!174 = !DILocation(line: 274, column: 13, scope: !165)
!175 = !DILocation(line: 277, column: 13, scope: !165)
!176 = !DILocation(line: 277, scope: !165)
!177 = !DILocation(line: 278, column: 13, scope: !165)
!178 = !DILocation(line: 281, column: 13, scope: !165)
!179 = !DILocation(line: 279, column: 24, scope: !165)
!180 = distinct !DISubprogram(name: "proj_reads", linkageName: "proj_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182}
!182 = !DILocalVariable(name: "result", scope: !180, file: !1, line: 240, type: !7)
!183 = !DILocation(line: 236, column: 5, scope: !184)
!184 = distinct !DISubprogram(name: "op_reads_place", linkageName: "op_reads_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186}
!186 = !DILocalVariable(name: "result", scope: !184, file: !1, line: 234, type: !7)
!187 = !DILocation(line: 240, column: 5, scope: !180)
!188 = !DILocation(line: 240, scope: !180)
!189 = !DILocation(line: 241, column: 5, scope: !180)
!190 = !DILocation(line: 244, column: 24, scope: !180)
!191 = !DILocation(line: 250, column: 5, scope: !180)
!192 = !DILocation(line: 257, column: 9, scope: !169)
!193 = distinct !DISubprogram(name: "op_reads", linkageName: "op_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 228, column: 13, scope: !193)
!195 = !DILocation(line: 225, column: 13, scope: !193)
!196 = !DILocation(line: 234, column: 5, scope: !184)
!197 = !DILocation(line: 234, scope: !184)
!198 = !DILocation(line: 235, column: 12, scope: !184)
!199 = distinct !DISubprogram(name: "compute_use_def", linkageName: "compute_use_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202, !203, !204, !205, !206, !207, !208, !209, !210}
!201 = !DILocalVariable(name: "num_locals", scope: !199, file: !1, line: 303, type: !7)
!202 = !DILocalVariable(name: "sentinel", scope: !199, file: !1, line: 304, type: !7)
!203 = !DILocalVariable(name: "def_block", scope: !199, file: !1, line: 305, type: !7)
!204 = !DILocalVariable(name: "def_stmt", scope: !199, file: !1, line: 306, type: !7)
!205 = !DILocalVariable(name: "use_count", scope: !199, file: !1, line: 307, type: !7)
!206 = !DILocalVariable(name: "blk", scope: !199, file: !1, line: 314, type: !7)
!207 = !DILocalVariable(name: "stmt", scope: !199, file: !1, line: 316, type: !7)
!208 = !DILocalVariable(name: "kill", scope: !199, file: !1, line: 318, type: !7)
!209 = !DILocalVariable(name: "gen", scope: !199, file: !1, line: 328, type: !7)
!210 = !DILocalVariable(name: "tgen", scope: !199, file: !1, line: 337, type: !7)
!211 = !DILocation(line: 303, column: 5, scope: !199)
!212 = !DILocation(line: 303, scope: !199)
!213 = !DILocation(line: 304, column: 5, scope: !199)
!214 = !DILocation(line: 304, scope: !199)
!215 = !DILocation(line: 305, column: 5, scope: !199)
!216 = !DILocation(line: 305, scope: !199)
!217 = !DILocation(line: 306, column: 5, scope: !199)
!218 = !DILocation(line: 306, scope: !199)
!219 = !DILocation(line: 307, column: 5, scope: !199)
!220 = !DILocation(line: 307, scope: !199)
!221 = !DILocation(line: 308, column: 5, scope: !199)
!222 = !DILocation(line: 313, column: 5, scope: !199)
!223 = !DILocation(line: 314, column: 9, scope: !199)
!224 = !DILocation(line: 314, scope: !199)
!225 = !DILocation(line: 315, column: 9, scope: !199)
!226 = !DILocation(line: 340, column: 27, scope: !199)
!227 = !DILocation(line: 345, column: 5, scope: !199)
!228 = !DILocation(line: 316, column: 13, scope: !199)
!229 = !DILocation(line: 316, scope: !199)
!230 = !DILocation(line: 318, column: 13, scope: !199)
!231 = !DILocation(line: 318, scope: !199)
!232 = !DILocation(line: 319, column: 13, scope: !199)
!233 = !DILocation(line: 331, column: 31, scope: !199)
!234 = !DILocation(line: 337, column: 9, scope: !199)
!235 = !DILocation(line: 337, scope: !199)
!236 = !DILocation(line: 338, column: 9, scope: !199)
!237 = !DILocation(line: 323, column: 34, scope: !199)
!238 = !DILocation(line: 328, column: 13, scope: !199)
!239 = !DILocation(line: 328, scope: !199)
!240 = !DILocation(line: 329, column: 13, scope: !199)
!241 = !DILocation(line: 322, column: 35, scope: !199)
!242 = distinct !DISubprogram(name: "stmt_defs", linkageName: "stmt_defs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!243 = !DILocation(line: 368, column: 13, scope: !242)
!244 = !DILocation(line: 356, column: 13, scope: !242)
!245 = !DILocation(line: 362, column: 13, scope: !242)
!246 = !DILocation(line: 360, column: 17, scope: !242)
!247 = !DILocation(line: 365, column: 13, scope: !242)
!248 = distinct !DISubprogram(name: "stmt_uses", linkageName: "stmt_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251}
!250 = !DILocalVariable(name: "result", scope: !248, file: !1, line: 379, type: !7)
!251 = !DILocalVariable(name: "result", scope: !248, file: !1, line: 392, type: !7)
!252 = !DILocation(line: 396, column: 13, scope: !248)
!253 = !DILocation(line: 376, column: 13, scope: !248)
!254 = !DILocation(line: 379, column: 13, scope: !248)
!255 = !DILocation(line: 379, scope: !248)
!256 = !DILocation(line: 380, column: 13, scope: !248)
!257 = !DILocation(line: 386, column: 13, scope: !248)
!258 = !DILocation(line: 381, column: 24, scope: !248)
!259 = !DILocation(line: 384, column: 24, scope: !248)
!260 = !DILocation(line: 389, column: 13, scope: !248)
!261 = !DILocation(line: 392, column: 13, scope: !248)
!262 = !DILocation(line: 392, scope: !248)
!263 = !DILocation(line: 393, column: 13, scope: !248)
!264 = !DILocation(line: 394, column: 24, scope: !248)
!265 = distinct !DISubprogram(name: "term_uses", linkageName: "term_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!266 = !DILocation(line: 416, column: 38, scope: !265)
!267 = !DILocation(line: 404, column: 13, scope: !265)
!268 = !DILocation(line: 410, column: 13, scope: !265)
!269 = !DILocation(line: 408, column: 17, scope: !265)
!270 = !DILocation(line: 413, column: 13, scope: !265)
!271 = !DILocation(line: 415, column: 34, scope: !265)
!272 = distinct !DISubprogram(name: "is_live_at_exit", linkageName: "is_live_at_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = !DILocation(line: 426, column: 9, scope: !272)
!274 = !DILocation(line: 428, column: 5, scope: !272)
!275 = distinct !DISubprogram(name: "is_live_at_entry", linkageName: "is_live_at_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 433, column: 9, scope: !275)
!277 = !DILocation(line: 435, column: 5, scope: !275)
!278 = distinct !DISubprogram(name: "is_generated", linkageName: "is_generated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!279 = !DILocation(line: 440, column: 9, scope: !278)
!280 = !DILocation(line: 442, column: 5, scope: !278)
!281 = distinct !DISubprogram(name: "is_killed", linkageName: "is_killed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!282 = !DILocation(line: 447, column: 9, scope: !281)
!283 = !DILocation(line: 449, column: 5, scope: !281)
!284 = distinct !DISubprogram(name: "has_uses", linkageName: "has_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!285 = !DILocation(line: 454, column: 9, scope: !284)
!286 = !DILocation(line: 456, column: 5, scope: !284)
!287 = distinct !DISubprogram(name: "get_use_count", linkageName: "get_use_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!288 = !DILocation(line: 461, column: 9, scope: !287)
!289 = !DILocation(line: 463, column: 5, scope: !287)
!290 = !DILocation(line: 469, column: 33, scope: !115)
!291 = !DILocation(line: 470, column: 31, scope: !115)
!292 = !DILocation(line: 471, column: 31, scope: !115)
!293 = distinct !DISubprogram(name: "set_bool", linkageName: "set_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !294)
!294 = !{!295}
!295 = !DILocalVariable(name: "result", scope: !293, file: !1, line: 493, type: !7)
!296 = !DILocation(line: 493, column: 5, scope: !293)
!297 = !DILocation(line: 493, scope: !293)
!298 = !DILocation(line: 494, column: 5, scope: !293)
!299 = !DILocation(line: 501, column: 5, scope: !293)

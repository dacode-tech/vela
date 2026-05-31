; ModuleID = 'bootstrap/stage2/src/mir/analysis.vl'
source_filename = "bootstrap/stage2/src/mir/analysis.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define internal i64 @bit(i64 %0) !dbg !2 {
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

define i64 @has_bit(i64 %0, i64 %1) !dbg !15 {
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
  ret i64 0, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !17, !tbaa !11
  %pos3 = load i64, ptr %pos, align 8, !dbg !17, !tbaa !11
  %call = call i64 @bit(i64 %pos3), !dbg !17
  %and = and i64 %set2, %call, !dbg !17
  %ne = icmp ne i64 %and, 0, !dbg !17
  %ne.i64 = zext i1 %ne to i64, !dbg !17
  ret i64 %ne.i64, !dbg !17
}

define internal i64 @add_bit(i64 %0, i64 %1) !dbg !18 {
entry:
  %set = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %set, align 8, !dbg !17
  %pos = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %pos, align 8, !dbg !17
  %pos1 = load i64, ptr %pos, align 8, !dbg !17, !tbaa !11
  %ge = icmp sge i64 %pos1, 64, !dbg !17
  %ge.i64 = zext i1 %ge to i64, !dbg !17
  %cond = trunc i64 %ge.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !19, !tbaa !11
  ret i64 %set2, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !20, !tbaa !11
  %pos4 = load i64, ptr %pos, align 8, !dbg !20, !tbaa !11
  %call = call i64 @bit(i64 %pos4), !dbg !20
  %or = or i64 %set3, %call, !dbg !20
  ret i64 %or, !dbg !20
}

define i64 @LivenessInfo.__field_get_num_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !20
  %num_blocks = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %num_blocks, !dbg !20
}

define i64 @LivenessInfo.__field_set_num_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @LivenessInfo.__field_get_num_locals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !20
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %num_locals, !dbg !20
}

define i64 @LivenessInfo.__field_set_num_locals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @LivenessInfo.__field_get_gen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !20
  %gen = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %gen, !dbg !20
}

define i64 @LivenessInfo.__field_set_gen(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @LivenessInfo.__field_get_kill(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !20
  %kill = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %kill, !dbg !20
}

define i64 @LivenessInfo.__field_set_kill(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @LivenessInfo.__field_get_live_in(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !20
  %live_in = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %live_in, !dbg !20
}

define i64 @LivenessInfo.__field_set_live_in(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @LivenessInfo.__field_get_live_out(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !20
  %live_out = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %live_out, !dbg !20
}

define i64 @LivenessInfo.__field_set_live_out(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !20
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @compute_liveness(i64 %0, i64 %1) !dbg !21 {
entry:
  %body = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %body, align 8, !dbg !20
  %cfg = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %cfg, align 8, !dbg !20
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !41, !tbaa !11
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %num_blocks = load i64, ptr %field, align 8, !dbg !41
  %n = alloca i64, align 8, !dbg !41
  store i64 %num_blocks, ptr %n, align 8, !dbg !41
    #dbg_declare(ptr %n, !23, !DIExpression(), !42)
  %body2 = load i64, ptr %body, align 8, !dbg !43, !tbaa !11
  %s.ptr3 = inttoptr i64 %body2 to ptr, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !43
  %locals = load i64, ptr %field4, align 8, !dbg !43
  %call = call i64 @List.len(i64 %locals), !dbg !43
  %num_locals = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %num_locals, align 8, !dbg !43
    #dbg_declare(ptr %num_locals, !24, !DIExpression(), !44)
  %eq = icmp eq i64 %num_blocks, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 0, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %call, ptr %field6, align 8, !dbg !45
  %call7 = call i64 @List.new(), !dbg !45
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 %call7, ptr %field8, align 8, !dbg !45
  %call9 = call i64 @List.new(), !dbg !45
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %call9, ptr %field10, align 8, !dbg !45
  %call11 = call i64 @List.new(), !dbg !45
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 %call11, ptr %field12, align 8, !dbg !45
  %call13 = call i64 @List.new(), !dbg !45
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 %call13, ptr %field14, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %gen = alloca i64, align 8, !dbg !46
  %call15 = call i64 @List.new(), !dbg !46
  store i64 %call15, ptr %gen, align 8, !dbg !46, !tbaa !11
    #dbg_declare(ptr %gen, !25, !DIExpression(), !47)
  %kill = alloca i64, align 8, !dbg !48
  %call16 = call i64 @List.new(), !dbg !48
  store i64 %call16, ptr %kill, align 8, !dbg !48, !tbaa !11
    #dbg_declare(ptr %kill, !26, !DIExpression(), !49)
  %bid = alloca i64, align 8, !dbg !50
  store i64 0, ptr %bid, align 8, !dbg !50
  br label %for.cond, !dbg !50

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !50
  %cmp = icmp slt i64 %i, %num_blocks, !dbg !50
  br i1 %cmp, label %for.body, label %for.end, !dbg !50

for.body:                                         ; preds = %for.cond
  %body17 = load i64, ptr %body, align 8, !dbg !51, !tbaa !11
  %s.ptr18 = inttoptr i64 %body17 to ptr, !dbg !51
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !51
  %blocks = load i64, ptr %field19, align 8, !dbg !51
  %bid20 = load i64, ptr %bid, align 8, !dbg !51, !tbaa !11
  %idx = call i64 @List.__index(i64 %blocks, i64 %bid20), !dbg !51
  %blk = alloca i64, align 8, !dbg !51
  store i64 %idx, ptr %blk, align 8, !dbg !51
    #dbg_declare(ptr %blk, !27, !DIExpression(), !52)
  %call21 = call i64 @block_gen_kill(i64 %idx, i64 %call), !dbg !53
  %gk = alloca i64, align 8, !dbg !53
  store i64 %call21, ptr %gk, align 8, !dbg !53
    #dbg_declare(ptr %gk, !28, !DIExpression(), !54)
  %gen22 = load i64, ptr %gen, align 8, !dbg !53, !tbaa !11
  %s.ptr23 = inttoptr i64 %call21 to ptr, !dbg !53
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !53
  %gen25 = load i64, ptr %field24, align 8, !dbg !53
  %call26 = call i64 @List.push(i64 %gen22, i64 %gen25), !dbg !53
  %kill27 = load i64, ptr %kill, align 8, !dbg !53, !tbaa !11
  %s.ptr28 = inttoptr i64 %call21 to ptr, !dbg !53
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !53
  %kill30 = load i64, ptr %field29, align 8, !dbg !53
  %call31 = call i64 @List.push(i64 %kill27, i64 %kill30), !dbg !53
  br label %for.inc, !dbg !53

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !53
  %i.next = add i64 %i.cur, 1, !dbg !53
  store i64 %i.next, ptr %bid, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.end:                                          ; preds = %for.cond
  %live_in = alloca i64, align 8, !dbg !55
  %call32 = call i64 @List.new(), !dbg !55
  store i64 %call32, ptr %live_in, align 8, !dbg !55, !tbaa !11
    #dbg_declare(ptr %live_in, !29, !DIExpression(), !56)
  %live_out = alloca i64, align 8, !dbg !57
  %call33 = call i64 @List.new(), !dbg !57
  store i64 %call33, ptr %live_out, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %live_out, !30, !DIExpression(), !58)
  %bid34 = alloca i64, align 8, !dbg !59
  store i64 0, ptr %bid34, align 8, !dbg !59
  br label %for.cond35, !dbg !59

for.cond35:                                       ; preds = %for.inc37, %for.end
  %i39 = load i64, ptr %bid34, align 8, !dbg !59
  %cmp40 = icmp slt i64 %i39, %num_blocks, !dbg !59
  br i1 %cmp40, label %for.body36, label %for.end38, !dbg !59

for.body36:                                       ; preds = %for.cond35
  %live_in41 = load i64, ptr %live_in, align 8, !dbg !59, !tbaa !11
  %call42 = call i64 @List.push(i64 %live_in41, i64 0), !dbg !59
  %live_out43 = load i64, ptr %live_out, align 8, !dbg !59, !tbaa !11
  %call44 = call i64 @List.push(i64 %live_out43, i64 0), !dbg !59
  br label %for.inc37, !dbg !59

for.inc37:                                        ; preds = %for.body36
  %i.cur45 = load i64, ptr %bid34, align 8, !dbg !59
  %i.next46 = add i64 %i.cur45, 1, !dbg !59
  store i64 %i.next46, ptr %bid34, align 8, !dbg !59
  br label %for.cond35, !dbg !59

for.end38:                                        ; preds = %for.cond35
  %changed = alloca i64, align 8, !dbg !60
  store i64 1, ptr %changed, align 8, !dbg !60, !tbaa !11
    #dbg_declare(ptr %changed, !31, !DIExpression(), !61)
  %iters = alloca i64, align 8, !dbg !62
  store i64 0, ptr %iters, align 8, !dbg !62, !tbaa !11
    #dbg_declare(ptr %iters, !32, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %for.end62, %for.end38
  %changed47 = load i64, ptr %changed, align 8, !dbg !64, !tbaa !11
  %cond48 = trunc i64 %changed47 to i1, !dbg !64
  br i1 %cond48, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %iters49 = load i64, ptr %iters, align 8, !dbg !64, !tbaa !11
  %gt = icmp sgt i64 %iters49, 1000, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond50, label %then51, label %else52, !dbg !64

while.end:                                        ; preds = %then51, %while.cond
  %struct125 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 0, !dbg !65
  store i64 %num_blocks, ptr %field126, align 8, !dbg !65
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 1, !dbg !65
  store i64 %call, ptr %field127, align 8, !dbg !65
  %gen128 = load i64, ptr %gen, align 8, !dbg !65, !tbaa !11
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 2, !dbg !65
  store i64 %gen128, ptr %field129, align 8, !dbg !65
  %kill130 = load i64, ptr %kill, align 8, !dbg !65, !tbaa !11
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 3, !dbg !65
  store i64 %kill130, ptr %field131, align 8, !dbg !65
  %live_in132 = load i64, ptr %live_in, align 8, !dbg !65, !tbaa !11
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 4, !dbg !65
  store i64 %live_in132, ptr %field133, align 8, !dbg !65
  %live_out134 = load i64, ptr %live_out, align 8, !dbg !65, !tbaa !11
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 5, !dbg !65
  store i64 %live_out134, ptr %field135, align 8, !dbg !65
  %struct.i64136 = ptrtoint ptr %struct125 to i64, !dbg !65
  ret i64 %struct.i64136, !dbg !65

then51:                                           ; preds = %while.body
  br label %while.end, !dbg !66

else52:                                           ; preds = %while.body
  br label %merge53, !dbg !66

merge53:                                          ; preds = %else52, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else52 ], !dbg !66
  %iters54 = load i64, ptr %iters, align 8, !dbg !67, !tbaa !11
  %add = add i64 %iters54, 1, !dbg !67
  store i64 %add, ptr %iters, align 8, !dbg !67, !tbaa !11
  store i64 0, ptr %changed, align 8, !dbg !68, !tbaa !11
  %cfg55 = load i64, ptr %cfg, align 8, !dbg !69, !tbaa !11
  %s.ptr56 = inttoptr i64 %cfg55 to ptr, !dbg !69
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 8, !dbg !69
  %rpo_order = load i64, ptr %field57, align 8, !dbg !69
  %call58 = call i64 @List.len(i64 %rpo_order), !dbg !69
  %rpo_len = alloca i64, align 8, !dbg !69
  store i64 %call58, ptr %rpo_len, align 8, !dbg !69
    #dbg_declare(ptr %rpo_len, !33, !DIExpression(), !70)
  %ri_plus = alloca i64, align 8, !dbg !71
  store i64 0, ptr %ri_plus, align 8, !dbg !71
  br label %for.cond59, !dbg !71

post.break:                                       ; No predecessors!
  br label %merge53, !dbg !66

for.cond59:                                       ; preds = %for.inc61, %merge53
  %i63 = load i64, ptr %ri_plus, align 8, !dbg !71
  %cmp64 = icmp slt i64 %i63, %call58, !dbg !71
  br i1 %cmp64, label %for.body60, label %for.end62, !dbg !71

for.body60:                                       ; preds = %for.cond59
  %sub = sub i64 %call58, 1, !dbg !72
  %ri_plus65 = load i64, ptr %ri_plus, align 8, !dbg !72, !tbaa !11
  %sub66 = sub i64 %sub, %ri_plus65, !dbg !72
  %ri = alloca i64, align 8, !dbg !72
  store i64 %sub66, ptr %ri, align 8, !dbg !72
    #dbg_declare(ptr %ri, !34, !DIExpression(), !73)
  %cfg67 = load i64, ptr %cfg, align 8, !dbg !74, !tbaa !11
  %s.ptr68 = inttoptr i64 %cfg67 to ptr, !dbg !74
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 8, !dbg !74
  %rpo_order70 = load i64, ptr %field69, align 8, !dbg !74
  %idx71 = call i64 @List.__index(i64 %rpo_order70, i64 %sub66), !dbg !74
  %bid72 = alloca i64, align 8, !dbg !74
  store i64 %idx71, ptr %bid72, align 8, !dbg !74
    #dbg_declare(ptr %bid72, !35, !DIExpression(), !75)
  %new_out = alloca i64, align 8, !dbg !76
  store i64 0, ptr %new_out, align 8, !dbg !76, !tbaa !11
    #dbg_declare(ptr %new_out, !36, !DIExpression(), !77)
  %cfg73 = load i64, ptr %cfg, align 8, !dbg !78, !tbaa !11
  %call74 = call i64 @get_succs(i64 %cfg73, i64 %idx71), !dbg !78
  %succs = alloca i64, align 8, !dbg !78
  store i64 %call74, ptr %succs, align 8, !dbg !78
    #dbg_declare(ptr %succs, !37, !DIExpression(), !79)
  %call75 = call i64 @List.len(i64 %call74), !dbg !80
  %si = alloca i64, align 8, !dbg !80
  store i64 0, ptr %si, align 8, !dbg !80
  br label %for.cond76, !dbg !80

for.inc61:                                        ; preds = %merge118
  %i.cur123 = load i64, ptr %ri_plus, align 8, !dbg !81
  %i.next124 = add i64 %i.cur123, 1, !dbg !81
  store i64 %i.next124, ptr %ri_plus, align 8, !dbg !81
  br label %for.cond59, !dbg !81

for.end62:                                        ; preds = %for.cond59
  br label %while.cond, !dbg !81

for.cond76:                                       ; preds = %for.inc78, %for.body60
  %i80 = load i64, ptr %si, align 8, !dbg !80
  %cmp81 = icmp slt i64 %i80, %call75, !dbg !80
  br i1 %cmp81, label %for.body77, label %for.end79, !dbg !80

for.body77:                                       ; preds = %for.cond76
  %si82 = load i64, ptr %si, align 8, !dbg !82, !tbaa !11
  %idx83 = call i64 @List.__index(i64 %call74, i64 %si82), !dbg !82
  %succ = alloca i64, align 8, !dbg !82
  store i64 %idx83, ptr %succ, align 8, !dbg !82
    #dbg_declare(ptr %succ, !38, !DIExpression(), !83)
  %lt = icmp slt i64 %idx83, %num_blocks, !dbg !82
  %lt.i64 = zext i1 %lt to i64, !dbg !82
  %cond84 = trunc i64 %lt.i64 to i1, !dbg !82
  br i1 %cond84, label %then85, label %else86, !dbg !82

for.inc78:                                        ; preds = %merge87
  %i.cur92 = load i64, ptr %si, align 8, !dbg !84
  %i.next93 = add i64 %i.cur92, 1, !dbg !84
  store i64 %i.next93, ptr %si, align 8, !dbg !84
  br label %for.cond76, !dbg !84

for.end79:                                        ; preds = %for.cond76
  %new_out94 = load i64, ptr %new_out, align 8, !dbg !85, !tbaa !11
  %new_out95 = load i64, ptr %new_out, align 8, !dbg !85, !tbaa !11
  %kill96 = load i64, ptr %kill, align 8, !dbg !85, !tbaa !11
  %idx97 = call i64 @List.__index(i64 %kill96, i64 %idx71), !dbg !85
  %and = and i64 %new_out95, %idx97, !dbg !85
  %xor = xor i64 %new_out94, %and, !dbg !85
  %diff = alloca i64, align 8, !dbg !85
  store i64 %xor, ptr %diff, align 8, !dbg !85
    #dbg_declare(ptr %diff, !39, !DIExpression(), !86)
  %gen98 = load i64, ptr %gen, align 8, !dbg !87, !tbaa !11
  %idx99 = call i64 @List.__index(i64 %gen98, i64 %idx71), !dbg !87
  %or100 = or i64 %idx99, %xor, !dbg !87
  %new_in = alloca i64, align 8, !dbg !87
  store i64 %or100, ptr %new_in, align 8, !dbg !87
    #dbg_declare(ptr %new_in, !40, !DIExpression(), !88)
  %live_in101 = load i64, ptr %live_in, align 8, !dbg !87, !tbaa !11
  %idx102 = call i64 @List.__index(i64 %live_in101, i64 %idx71), !dbg !87
  %ne = icmp ne i64 %or100, %idx102, !dbg !87
  %ne.i64 = zext i1 %ne to i64, !dbg !87
  %cond103 = trunc i64 %ne.i64 to i1, !dbg !87
  br i1 %cond103, label %then104, label %else105, !dbg !87

then85:                                           ; preds = %for.body77
  %new_out88 = load i64, ptr %new_out, align 8, !dbg !84, !tbaa !11
  %live_in89 = load i64, ptr %live_in, align 8, !dbg !84, !tbaa !11
  %idx90 = call i64 @List.__index(i64 %live_in89, i64 %idx83), !dbg !84
  %or = or i64 %new_out88, %idx90, !dbg !84
  store i64 %or, ptr %new_out, align 8, !dbg !84, !tbaa !11
  br label %merge87, !dbg !84

else86:                                           ; preds = %for.body77
  br label %merge87, !dbg !84

merge87:                                          ; preds = %else86, %then85
  %ifval91 = phi i64 [ %or, %then85 ], [ 0, %else86 ], !dbg !84
  br label %for.inc78, !dbg !84

then104:                                          ; preds = %for.end79
  %live_in107 = load i64, ptr %live_in, align 8, !dbg !89, !tbaa !11
  %call108 = call i64 @set_u64(i64 %live_in107, i64 %idx71, i64 %or100, i64 %num_blocks), !dbg !89
  store i64 %call108, ptr %live_in, align 8, !dbg !89, !tbaa !11
  store i64 1, ptr %changed, align 8, !dbg !90, !tbaa !11
  br label %merge106, !dbg !90

else105:                                          ; preds = %for.end79
  br label %merge106, !dbg !90

merge106:                                         ; preds = %else105, %then104
  %ifval109 = phi i64 [ 1, %then104 ], [ 0, %else105 ], !dbg !90
  %new_out110 = load i64, ptr %new_out, align 8, !dbg !90, !tbaa !11
  %live_out111 = load i64, ptr %live_out, align 8, !dbg !90, !tbaa !11
  %idx112 = call i64 @List.__index(i64 %live_out111, i64 %idx71), !dbg !90
  %ne113 = icmp ne i64 %new_out110, %idx112, !dbg !90
  %ne.i64114 = zext i1 %ne113 to i64, !dbg !90
  %cond115 = trunc i64 %ne.i64114 to i1, !dbg !90
  br i1 %cond115, label %then116, label %else117, !dbg !90

then116:                                          ; preds = %merge106
  %live_out119 = load i64, ptr %live_out, align 8, !dbg !91, !tbaa !11
  %new_out120 = load i64, ptr %new_out, align 8, !dbg !91, !tbaa !11
  %call121 = call i64 @set_u64(i64 %live_out119, i64 %idx71, i64 %new_out120, i64 %num_blocks), !dbg !91
  store i64 %call121, ptr %live_out, align 8, !dbg !91, !tbaa !11
  store i64 1, ptr %changed, align 8, !dbg !81, !tbaa !11
  br label %merge118, !dbg !81

else117:                                          ; preds = %merge106
  br label %merge118, !dbg !81

merge118:                                         ; preds = %else117, %then116
  %ifval122 = phi i64 [ 1, %then116 ], [ 0, %else117 ], !dbg !81
  br label %for.inc61, !dbg !81
}

declare i64 @List.len(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @List.__index(i64, i64)

define internal i64 @block_gen_kill(i64 %0, i64 %1) !dbg !92 {
entry:
  %blk = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %blk, align 8, !dbg !65
  %num_locals = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %num_locals, align 8, !dbg !65
  %gen = alloca i64, align 8, !dbg !101
  store i64 0, ptr %gen, align 8, !dbg !101, !tbaa !11
    #dbg_declare(ptr %gen, !94, !DIExpression(), !102)
  %kill = alloca i64, align 8, !dbg !103
  store i64 0, ptr %kill, align 8, !dbg !103, !tbaa !11
    #dbg_declare(ptr %kill, !95, !DIExpression(), !104)
  %blk1 = load i64, ptr %blk, align 8, !dbg !105, !tbaa !11
  %call = call i64 @MirBlock.__field_get_stmts(i64 %blk1), !dbg !105
  %blk_stmts = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %blk_stmts, align 8, !dbg !105
    #dbg_declare(ptr %blk_stmts, !96, !DIExpression(), !106)
  %call2 = call i64 @List.len(i64 %call), !dbg !107
  %si = alloca i64, align 8, !dbg !107
  store i64 0, ptr %si, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !107
  %cmp = icmp slt i64 %i, %call2, !dbg !107
  br i1 %cmp, label %for.body, label %for.end, !dbg !107

for.body:                                         ; preds = %for.cond
  %si3 = load i64, ptr %si, align 8, !dbg !108, !tbaa !11
  %idx = call i64 @List.__index(i64 %call, i64 %si3), !dbg !108
  %stmt = alloca i64, align 8, !dbg !108
  store i64 %idx, ptr %stmt, align 8, !dbg !108
    #dbg_declare(ptr %stmt, !97, !DIExpression(), !109)
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !110, !tbaa !11
  %call5 = call i64 @stmt_gen_kill(i64 %idx, i64 %num_locals4), !dbg !110
  %gk = alloca i64, align 8, !dbg !110
  store i64 %call5, ptr %gk, align 8, !dbg !110
    #dbg_declare(ptr %gk, !98, !DIExpression(), !111)
  %gen6 = load i64, ptr %gen, align 8, !dbg !112, !tbaa !11
  %s.ptr = inttoptr i64 %call5 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !112
  %gen7 = load i64, ptr %field, align 8, !dbg !112
  %s.ptr8 = inttoptr i64 %call5 to ptr, !dbg !112
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !112
  %gen10 = load i64, ptr %field9, align 8, !dbg !112
  %kill11 = load i64, ptr %kill, align 8, !dbg !112, !tbaa !11
  %and = and i64 %gen10, %kill11, !dbg !112
  %xor = xor i64 %gen7, %and, !dbg !112
  %or = or i64 %gen6, %xor, !dbg !112
  store i64 %or, ptr %gen, align 8, !dbg !112, !tbaa !11
  %kill12 = load i64, ptr %kill, align 8, !dbg !113, !tbaa !11
  %s.ptr13 = inttoptr i64 %call5 to ptr, !dbg !113
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !113
  %kill15 = load i64, ptr %field14, align 8, !dbg !113
  %or16 = or i64 %kill12, %kill15, !dbg !113
  store i64 %or16, ptr %kill, align 8, !dbg !113, !tbaa !11
  br label %for.inc, !dbg !113

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !113
  %i.next = add i64 %i.cur, 1, !dbg !113
  store i64 %i.next, ptr %si, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.end:                                          ; preds = %for.cond
  %blk17 = load i64, ptr %blk, align 8, !dbg !114, !tbaa !11
  %call18 = call i64 @MirBlock.__field_get_terminator(i64 %blk17), !dbg !114
  %blk_term = alloca i64, align 8, !dbg !114
  store i64 %call18, ptr %blk_term, align 8, !dbg !114
    #dbg_declare(ptr %blk_term, !99, !DIExpression(), !115)
  %num_locals19 = load i64, ptr %num_locals, align 8, !dbg !116, !tbaa !11
  %call20 = call i64 @term_gen_kill(i64 %call18, i64 %num_locals19), !dbg !116
  %tgk = alloca i64, align 8, !dbg !116
  store i64 %call20, ptr %tgk, align 8, !dbg !116
    #dbg_declare(ptr %tgk, !100, !DIExpression(), !117)
  %gen21 = load i64, ptr %gen, align 8, !dbg !118, !tbaa !11
  %s.ptr22 = inttoptr i64 %call20 to ptr, !dbg !118
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !118
  %gen24 = load i64, ptr %field23, align 8, !dbg !118
  %s.ptr25 = inttoptr i64 %call20 to ptr, !dbg !118
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !118
  %gen27 = load i64, ptr %field26, align 8, !dbg !118
  %kill28 = load i64, ptr %kill, align 8, !dbg !118, !tbaa !11
  %and29 = and i64 %gen27, %kill28, !dbg !118
  %xor30 = xor i64 %gen24, %and29, !dbg !118
  %or31 = or i64 %gen21, %xor30, !dbg !118
  store i64 %or31, ptr %gen, align 8, !dbg !118, !tbaa !11
  %kill32 = load i64, ptr %kill, align 8, !dbg !119, !tbaa !11
  %s.ptr33 = inttoptr i64 %call20 to ptr, !dbg !119
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !119
  %kill35 = load i64, ptr %field34, align 8, !dbg !119
  %or36 = or i64 %kill32, %kill35, !dbg !119
  store i64 %or36, ptr %kill, align 8, !dbg !119, !tbaa !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %gen37 = load i64, ptr %gen, align 8, !dbg !120, !tbaa !11
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !120
  store i64 %gen37, ptr %field38, align 8, !dbg !120
  %kill39 = load i64, ptr %kill, align 8, !dbg !120, !tbaa !11
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !120
  store i64 %kill39, ptr %field40, align 8, !dbg !120
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !120
  ret i64 %struct.i64, !dbg !120
}

declare i64 @List.push(i64, i64)

declare i64 @get_succs(i64, i64)

define i64 @set_u64(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !121 {
entry:
  %list = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %list, align 8, !dbg !124
  %idx = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %idx, align 8, !dbg !124
  %val = alloca i64, align 8, !dbg !124
  store i64 %2, ptr %val, align 8, !dbg !124
  %len = alloca i64, align 8, !dbg !124
  store i64 %3, ptr %len, align 8, !dbg !124
  %result = alloca i64, align 8, !dbg !126
  %call = call i64 @List.new(), !dbg !126
  store i64 %call, ptr %result, align 8, !dbg !126, !tbaa !11
    #dbg_declare(ptr %result, !123, !DIExpression(), !127)
  %len1 = load i64, ptr %len, align 8, !dbg !128, !tbaa !11
  %i = alloca i64, align 8, !dbg !128
  store i64 0, ptr %i, align 8, !dbg !128
  br label %for.cond, !dbg !128

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !128
  %cmp = icmp slt i64 %i2, %len1, !dbg !128
  br i1 %cmp, label %for.body, label %for.end, !dbg !128

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !128, !tbaa !11
  %idx4 = load i64, ptr %idx, align 8, !dbg !128, !tbaa !11
  %eq = icmp eq i64 %i3, %idx4, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %cond = trunc i64 %eq.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !128
  %i.next = add i64 %i.cur, 1, !dbg !128
  store i64 %i.next, ptr %i, align 8, !dbg !128
  br label %for.cond, !dbg !128

for.end:                                          ; preds = %for.cond
  %result12 = load i64, ptr %result, align 8, !dbg !129, !tbaa !11
  ret i64 %result12, !dbg !129

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !128, !tbaa !11
  %val6 = load i64, ptr %val, align 8, !dbg !128, !tbaa !11
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !128
  br label %merge, !dbg !128

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !128, !tbaa !11
  %list9 = load i64, ptr %list, align 8, !dbg !128, !tbaa !11
  %i10 = load i64, ptr %i, align 8, !dbg !128, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %list9, i64 %i10), !dbg !128
  %call11 = call i64 @List.push(i64 %result8, i64 %tget), !dbg !128
  br label %merge, !dbg !128

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call11, %else ], !dbg !128
  br label %for.inc, !dbg !128
}

define i64 @GenKill.__field_get_gen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !65
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %gen = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %gen, !dbg !65
}

define i64 @GenKill.__field_set_gen(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !65
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

define i64 @GenKill.__field_get_kill(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !65
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !65
  %kill = load i64, ptr %f.ptr, align 8, !dbg !65
  ret i64 %kill, !dbg !65
}

define i64 @GenKill.__field_set_kill(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !65
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !65
  store i64 %1, ptr %f.ptr, align 8, !dbg !65
  ret i64 0, !dbg !65
}

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @stmt_gen_kill(i64 %0, i64 %1) !dbg !130 {
entry:
  %stmt = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %stmt, align 8, !dbg !120
  %num_locals = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %num_locals, align 8, !dbg !120
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !120, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !120
  %kind = load i64, ptr %field, align 8, !dbg !120
  %match.res = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res, align 8, !dbg !120
  %tag = and i64 %kind, 255, !dbg !120
  %match.cmp = icmp eq i64 %tag, 0, !dbg !120
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !120

match.end:                                        ; preds = %match.next58
  %match.val = load i64, ptr %match.res, align 8, !dbg !140
  ret i64 %match.val, !dbg !140

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !120
  %gen = alloca i64, align 8, !dbg !141
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !141
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !141
  %value = load i64, ptr %field3, align 8, !dbg !141
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !141, !tbaa !11
  %call = call i64 @rval_reads(i64 %value, i64 %num_locals4), !dbg !141
  store i64 %call, ptr %gen, align 8, !dbg !141, !tbaa !11
    #dbg_declare(ptr %gen, !132, !DIExpression(), !142)
  %gen5 = load i64, ptr %gen, align 8, !dbg !143, !tbaa !11
  %s.ptr6 = inttoptr i64 %payload to ptr, !dbg !143
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !143
  %dest = load i64, ptr %field7, align 8, !dbg !143
  %num_locals8 = load i64, ptr %num_locals, align 8, !dbg !143, !tbaa !11
  %call9 = call i64 @proj_reads(i64 %dest, i64 %num_locals8), !dbg !143
  %or = or i64 %gen5, %call9, !dbg !143
  store i64 %or, ptr %gen, align 8, !dbg !143, !tbaa !11
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !144
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !144
  %dest12 = load i64, ptr %field11, align 8, !dbg !144
  %num_locals13 = load i64, ptr %num_locals, align 8, !dbg !144, !tbaa !11
  %call14 = call i64 @place_write(i64 %dest12, i64 %num_locals13), !dbg !144
  %kill = alloca i64, align 8, !dbg !144
  store i64 %call14, ptr %kill, align 8, !dbg !144
    #dbg_declare(ptr %kill, !133, !DIExpression(), !145)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %gen15 = load i64, ptr %gen, align 8, !dbg !146, !tbaa !11
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !146
  store i64 %gen15, ptr %field16, align 8, !dbg !146
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !146
  store i64 %call14, ptr %field17, align 8, !dbg !146
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !146
  ret i64 %struct.i64, !dbg !146

match.next:                                       ; preds = %entry
  %match.cmp19 = icmp eq i64 %tag, 1, !dbg !146
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !146

match.arm18:                                      ; preds = %match.next
  %payload21 = ashr i64 %kind, 8, !dbg !146
  %gen22 = alloca i64, align 8, !dbg !147
  store i64 0, ptr %gen22, align 8, !dbg !147, !tbaa !11
    #dbg_declare(ptr %gen22, !134, !DIExpression(), !148)
  %s.ptr23 = inttoptr i64 %payload21 to ptr, !dbg !149
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !149
  %args = load i64, ptr %field24, align 8, !dbg !149
  %call25 = call i64 @List.len(i64 %args), !dbg !149
  %i = alloca i64, align 8, !dbg !149
  store i64 0, ptr %i, align 8, !dbg !149
  br label %for.cond, !dbg !149

match.next20:                                     ; preds = %match.next
  %match.cmp57 = icmp eq i64 %tag, 2, !dbg !150
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !150

for.cond:                                         ; preds = %for.inc, %match.arm18
  %i26 = load i64, ptr %i, align 8, !dbg !149
  %cmp = icmp slt i64 %i26, %call25, !dbg !149
  br i1 %cmp, label %for.body, label %for.end, !dbg !149

for.body:                                         ; preds = %for.cond
  %gen27 = load i64, ptr %gen22, align 8, !dbg !151, !tbaa !11
  %s.ptr28 = inttoptr i64 %payload21 to ptr, !dbg !151
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !151
  %args30 = load i64, ptr %field29, align 8, !dbg !151
  %i31 = load i64, ptr %i, align 8, !dbg !151, !tbaa !11
  %idx = call i64 @List.__index(i64 %args30, i64 %i31), !dbg !151
  %num_locals32 = load i64, ptr %num_locals, align 8, !dbg !151, !tbaa !11
  %call33 = call i64 @op_reads(i64 %idx, i64 %num_locals32), !dbg !151
  %or34 = or i64 %gen27, %call33, !dbg !151
  store i64 %or34, ptr %gen22, align 8, !dbg !151, !tbaa !11
  br label %for.inc, !dbg !151

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !151
  %i.next = add i64 %i.cur, 1, !dbg !151
  store i64 %i.next, ptr %i, align 8, !dbg !151
  br label %for.cond, !dbg !151

for.end:                                          ; preds = %for.cond
  %kill35 = alloca i64, align 8, !dbg !152
  store i64 0, ptr %kill35, align 8, !dbg !152, !tbaa !11
    #dbg_declare(ptr %kill35, !135, !DIExpression(), !153)
  %s.ptr36 = inttoptr i64 %payload21 to ptr, !dbg !152
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !152
  %has_dest = load i64, ptr %field37, align 8, !dbg !152
  %cond = trunc i64 %has_dest to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %for.end
  %s.ptr38 = inttoptr i64 %payload21 to ptr, !dbg !154
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !154
  %dest40 = load i64, ptr %field39, align 8, !dbg !154
  %num_locals41 = load i64, ptr %num_locals, align 8, !dbg !154, !tbaa !11
  %call42 = call i64 @place_write(i64 %dest40, i64 %num_locals41), !dbg !154
  store i64 %call42, ptr %kill35, align 8, !dbg !154, !tbaa !11
  %gen43 = load i64, ptr %gen22, align 8, !dbg !155, !tbaa !11
  %s.ptr44 = inttoptr i64 %payload21 to ptr, !dbg !155
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !155
  %dest46 = load i64, ptr %field45, align 8, !dbg !155
  %num_locals47 = load i64, ptr %num_locals, align 8, !dbg !155, !tbaa !11
  %call48 = call i64 @proj_reads(i64 %dest46, i64 %num_locals47), !dbg !155
  %or49 = or i64 %gen43, %call48, !dbg !155
  store i64 %or49, ptr %gen22, align 8, !dbg !155, !tbaa !11
  br label %merge, !dbg !155

else:                                             ; preds = %for.end
  br label %merge, !dbg !155

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or49, %then ], [ 0, %else ], !dbg !155
  %struct50 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %gen51 = load i64, ptr %gen22, align 8, !dbg !150, !tbaa !11
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %struct50, i32 0, i32 0, !dbg !150
  store i64 %gen51, ptr %field52, align 8, !dbg !150
  %kill53 = load i64, ptr %kill35, align 8, !dbg !150, !tbaa !11
  %field54 = getelementptr inbounds nuw { i64, i64 }, ptr %struct50, i32 0, i32 1, !dbg !150
  store i64 %kill53, ptr %field54, align 8, !dbg !150
  %struct.i6455 = ptrtoint ptr %struct50 to i64, !dbg !150
  ret i64 %struct.i6455, !dbg !150

match.arm56:                                      ; preds = %match.next20
  %payload59 = ashr i64 %kind, 8, !dbg !150
  %s.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !156
  %field61 = getelementptr inbounds nuw { i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !156
  %place = load i64, ptr %field61, align 8, !dbg !156
  %num_locals62 = load i64, ptr %num_locals, align 8, !dbg !156, !tbaa !11
  %call63 = call i64 @op_reads_place(i64 %place, i64 %num_locals62), !dbg !156
  %gen64 = alloca i64, align 8, !dbg !156
  store i64 %call63, ptr %gen64, align 8, !dbg !156
    #dbg_declare(ptr %gen64, !136, !DIExpression(), !157)
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !158
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !158
  store i64 %call63, ptr %field66, align 8, !dbg !158
  %field67 = getelementptr inbounds nuw { i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !158
  store i64 0, ptr %field67, align 8, !dbg !158
  %struct.i6468 = ptrtoint ptr %struct65 to i64, !dbg !158
  ret i64 %struct.i6468, !dbg !158

match.next58:                                     ; preds = %match.next20
  %match.cmp70 = icmp eq i64 %tag, 3, !dbg !158
  br i1 %match.cmp70, label %match.arm69, label %match.end, !dbg !158

match.arm69:                                      ; preds = %match.next58
  %payload71 = ashr i64 %kind, 8, !dbg !158
  %gen72 = alloca i64, align 8, !dbg !159
  store i64 0, ptr %gen72, align 8, !dbg !159, !tbaa !11
    #dbg_declare(ptr %gen72, !137, !DIExpression(), !160)
  %s.ptr73 = inttoptr i64 %payload71 to ptr, !dbg !161
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 1, !dbg !161
  %sources = load i64, ptr %field74, align 8, !dbg !161
  %call75 = call i64 @List.len(i64 %sources), !dbg !161
  %i76 = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i76, align 8, !dbg !161
  br label %for.cond77, !dbg !161

for.cond77:                                       ; preds = %for.inc79, %match.arm69
  %i81 = load i64, ptr %i76, align 8, !dbg !161
  %cmp82 = icmp slt i64 %i81, %call75, !dbg !161
  br i1 %cmp82, label %for.body78, label %for.end80, !dbg !161

for.body78:                                       ; preds = %for.cond77
  %s.ptr83 = inttoptr i64 %payload71 to ptr, !dbg !162
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !162
  %sources85 = load i64, ptr %field84, align 8, !dbg !162
  %i86 = load i64, ptr %i76, align 8, !dbg !162, !tbaa !11
  %idx87 = call i64 @List.__index(i64 %sources85, i64 %i86), !dbg !162
  %src = alloca i64, align 8, !dbg !162
  store i64 %idx87, ptr %src, align 8, !dbg !162
    #dbg_declare(ptr %src, !138, !DIExpression(), !163)
  %gen88 = load i64, ptr %gen72, align 8, !dbg !164, !tbaa !11
  %call89 = call i64 @PhiSourceMirInstr.__field_get_operand(i64 %idx87), !dbg !164
  %num_locals90 = load i64, ptr %num_locals, align 8, !dbg !164, !tbaa !11
  %call91 = call i64 @op_reads(i64 %call89, i64 %num_locals90), !dbg !164
  %or92 = or i64 %gen88, %call91, !dbg !164
  store i64 %or92, ptr %gen72, align 8, !dbg !164, !tbaa !11
  br label %for.inc79, !dbg !164

for.inc79:                                        ; preds = %for.body78
  %i.cur93 = load i64, ptr %i76, align 8, !dbg !164
  %i.next94 = add i64 %i.cur93, 1, !dbg !164
  store i64 %i.next94, ptr %i76, align 8, !dbg !164
  br label %for.cond77, !dbg !164

for.end80:                                        ; preds = %for.cond77
  %s.ptr95 = inttoptr i64 %payload71 to ptr, !dbg !165
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 0, !dbg !165
  %dest97 = load i64, ptr %field96, align 8, !dbg !165
  %num_locals98 = load i64, ptr %num_locals, align 8, !dbg !165, !tbaa !11
  %call99 = call i64 @place_write(i64 %dest97, i64 %num_locals98), !dbg !165
  %kill100 = alloca i64, align 8, !dbg !165
  store i64 %call99, ptr %kill100, align 8, !dbg !165
    #dbg_declare(ptr %kill100, !139, !DIExpression(), !166)
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %gen102 = load i64, ptr %gen72, align 8, !dbg !140, !tbaa !11
  %field103 = getelementptr inbounds nuw { i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !140
  store i64 %gen102, ptr %field103, align 8, !dbg !140
  %field104 = getelementptr inbounds nuw { i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !140
  store i64 %call99, ptr %field104, align 8, !dbg !140
  %struct.i64105 = ptrtoint ptr %struct101 to i64, !dbg !140
  ret i64 %struct.i64105, !dbg !140
}

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @term_gen_kill(i64 %0, i64 %1) !dbg !167 {
entry:
  %term = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %term, align 8, !dbg !140
  %num_locals = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %num_locals, align 8, !dbg !140
  %term1 = load i64, ptr %term, align 8, !dbg !140, !tbaa !11
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !140
  %kind = load i64, ptr %field, align 8, !dbg !140
  %match.res = alloca i64, align 8, !dbg !140
  store i64 0, ptr %match.res, align 8, !dbg !140
  %tag = and i64 %kind, 255, !dbg !140
  %match.cmp = icmp eq i64 %tag, 2, !dbg !140
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !140

match.end:                                        ; preds = %match.next37
  %match.val = load i64, ptr %match.res, align 8, !dbg !170
  ret i64 %match.val, !dbg !170

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !171
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !171
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !171
  %cond = load i64, ptr %field3, align 8, !dbg !171
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !171, !tbaa !11
  %call = call i64 @op_reads(i64 %cond, i64 %num_locals4), !dbg !171
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !171
  store i64 %call, ptr %field5, align 8, !dbg !171
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !171
  store i64 0, ptr %field6, align 8, !dbg !171
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !171
  ret i64 %struct.i64, !dbg !171

match.next:                                       ; preds = %entry
  %match.cmp8 = icmp eq i64 %tag, 3, !dbg !171
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !171

match.arm7:                                       ; preds = %match.next
  %payload10 = ashr i64 %kind, 8, !dbg !171
  %gen = alloca i64, align 8, !dbg !172
  store i64 0, ptr %gen, align 8, !dbg !172, !tbaa !11
    #dbg_declare(ptr %gen, !169, !DIExpression(), !173)
  %s.ptr11 = inttoptr i64 %payload10 to ptr, !dbg !172
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !172
  %has_value = load i64, ptr %field12, align 8, !dbg !172
  %cond13 = trunc i64 %has_value to i1, !dbg !172
  br i1 %cond13, label %then, label %else, !dbg !172

match.next9:                                      ; preds = %match.next
  %match.cmp24 = icmp eq i64 %tag, 4, !dbg !174
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !174

then:                                             ; preds = %match.arm7
  %s.ptr14 = inttoptr i64 %payload10 to ptr, !dbg !175
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !175
  %value = load i64, ptr %field15, align 8, !dbg !175
  %num_locals16 = load i64, ptr %num_locals, align 8, !dbg !175, !tbaa !11
  %call17 = call i64 @op_reads(i64 %value, i64 %num_locals16), !dbg !175
  store i64 %call17, ptr %gen, align 8, !dbg !175, !tbaa !11
  br label %merge, !dbg !175

else:                                             ; preds = %match.arm7
  br label %merge, !dbg !175

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !175
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !174
  %gen19 = load i64, ptr %gen, align 8, !dbg !174, !tbaa !11
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !174
  store i64 %gen19, ptr %field20, align 8, !dbg !174
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !174
  store i64 0, ptr %field21, align 8, !dbg !174
  %struct.i6422 = ptrtoint ptr %struct18 to i64, !dbg !174
  ret i64 %struct.i6422, !dbg !174

match.arm23:                                      ; preds = %match.next9
  %payload26 = ashr i64 %kind, 8, !dbg !174
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !176
  %s.ptr28 = inttoptr i64 %payload26 to ptr, !dbg !176
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !176
  %discriminant = load i64, ptr %field29, align 8, !dbg !176
  %num_locals30 = load i64, ptr %num_locals, align 8, !dbg !176, !tbaa !11
  %call31 = call i64 @op_reads(i64 %discriminant, i64 %num_locals30), !dbg !176
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !176
  store i64 %call31, ptr %field32, align 8, !dbg !176
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !176
  store i64 0, ptr %field33, align 8, !dbg !176
  %struct.i6434 = ptrtoint ptr %struct27 to i64, !dbg !176
  ret i64 %struct.i6434, !dbg !176

match.next25:                                     ; preds = %match.next9
  %match.cmp36 = icmp eq i64 %tag, 1, !dbg !176
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !176

match.arm35:                                      ; preds = %match.next25
  %payload38 = ashr i64 %kind, 8, !dbg !176
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !177
  store i64 0, ptr %field40, align 8, !dbg !177
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !177
  store i64 0, ptr %field41, align 8, !dbg !177
  %struct.i6442 = ptrtoint ptr %struct39 to i64, !dbg !177
  ret i64 %struct.i6442, !dbg !177

match.next37:                                     ; preds = %match.next25
  %match.cmp44 = icmp eq i64 %tag, 0, !dbg !177
  br i1 %match.cmp44, label %match.arm43, label %match.end, !dbg !177

match.arm43:                                      ; preds = %match.next37
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !170
  %field46 = getelementptr inbounds nuw { i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !170
  store i64 0, ptr %field46, align 8, !dbg !170
  %field47 = getelementptr inbounds nuw { i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !170
  store i64 0, ptr %field47, align 8, !dbg !170
  %struct.i6448 = ptrtoint ptr %struct45 to i64, !dbg !170
  ret i64 %struct.i6448, !dbg !170
}

define internal i64 @rval_reads(i64 %0, i64 %1) !dbg !178 {
entry:
  %rv = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %rv, align 8, !dbg !181
  %n = alloca i64, align 8, !dbg !181
  store i64 %1, ptr %n, align 8, !dbg !181
  %rv1 = load i64, ptr %rv, align 8, !dbg !181, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res, align 8, !dbg !181
  %tag = and i64 %rv1, 255, !dbg !181
  %match.cmp = icmp eq i64 %tag, 0, !dbg !181
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !181

match.end:                                        ; preds = %match.next31
  %match.val = load i64, ptr %match.res, align 8, !dbg !183
  ret i64 %match.val, !dbg !183

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %rv1, 8, !dbg !181
  %n2 = load i64, ptr %n, align 8, !dbg !184, !tbaa !11
  %call = call i64 @op_reads(i64 %payload, i64 %n2), !dbg !184
  ret i64 %call, !dbg !184

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !184
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !184

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %rv1, 8, !dbg !184
  %s.ptr = inttoptr i64 %payload6 to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !185
  %left = load i64, ptr %field, align 8, !dbg !185
  %n7 = load i64, ptr %n, align 8, !dbg !185, !tbaa !11
  %call8 = call i64 @op_reads(i64 %left, i64 %n7), !dbg !185
  %s.ptr9 = inttoptr i64 %payload6 to ptr, !dbg !185
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !185
  %right = load i64, ptr %field10, align 8, !dbg !185
  %n11 = load i64, ptr %n, align 8, !dbg !185, !tbaa !11
  %call12 = call i64 @op_reads(i64 %right, i64 %n11), !dbg !185
  %or = or i64 %call8, %call12, !dbg !185
  ret i64 %or, !dbg !185

match.next5:                                      ; preds = %match.next
  %match.cmp14 = icmp eq i64 %tag, 2, !dbg !185
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !185

match.arm13:                                      ; preds = %match.next5
  %payload16 = ashr i64 %rv1, 8, !dbg !185
  %s.ptr17 = inttoptr i64 %payload16 to ptr, !dbg !186
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !186
  %operand = load i64, ptr %field18, align 8, !dbg !186
  %n19 = load i64, ptr %n, align 8, !dbg !186, !tbaa !11
  %call20 = call i64 @op_reads(i64 %operand, i64 %n19), !dbg !186
  ret i64 %call20, !dbg !186

match.next15:                                     ; preds = %match.next5
  %match.cmp22 = icmp eq i64 %tag, 3, !dbg !186
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !186

match.arm21:                                      ; preds = %match.next15
  %payload24 = ashr i64 %rv1, 8, !dbg !186
  %s.ptr25 = inttoptr i64 %payload24 to ptr, !dbg !187
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !187
  %place = load i64, ptr %field26, align 8, !dbg !187
  %n27 = load i64, ptr %n, align 8, !dbg !187, !tbaa !11
  %call28 = call i64 @op_reads_place(i64 %place, i64 %n27), !dbg !187
  ret i64 %call28, !dbg !187

match.next23:                                     ; preds = %match.next15
  %match.cmp30 = icmp eq i64 %tag, 4, !dbg !187
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !187

match.arm29:                                      ; preds = %match.next23
  %payload32 = ashr i64 %rv1, 8, !dbg !187
  %result = alloca i64, align 8, !dbg !188
  store i64 0, ptr %result, align 8, !dbg !188, !tbaa !11
    #dbg_declare(ptr %result, !180, !DIExpression(), !189)
  %s.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !190
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !190
  %operands = load i64, ptr %field34, align 8, !dbg !190
  %call35 = call i64 @List.len(i64 %operands), !dbg !190
  %i = alloca i64, align 8, !dbg !190
  store i64 0, ptr %i, align 8, !dbg !190
  br label %for.cond, !dbg !190

match.next31:                                     ; preds = %match.next23
  %match.cmp47 = icmp eq i64 %tag, 5, !dbg !191
  br i1 %match.cmp47, label %match.arm46, label %match.end, !dbg !191

for.cond:                                         ; preds = %for.inc, %match.arm29
  %i36 = load i64, ptr %i, align 8, !dbg !190
  %cmp = icmp slt i64 %i36, %call35, !dbg !190
  br i1 %cmp, label %for.body, label %for.end, !dbg !190

for.body:                                         ; preds = %for.cond
  %result37 = load i64, ptr %result, align 8, !dbg !192, !tbaa !11
  %s.ptr38 = inttoptr i64 %payload32 to ptr, !dbg !192
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !192
  %operands40 = load i64, ptr %field39, align 8, !dbg !192
  %i41 = load i64, ptr %i, align 8, !dbg !192, !tbaa !11
  %idx = call i64 @List.__index(i64 %operands40, i64 %i41), !dbg !192
  %n42 = load i64, ptr %n, align 8, !dbg !192, !tbaa !11
  %call43 = call i64 @op_reads(i64 %idx, i64 %n42), !dbg !192
  %or44 = or i64 %result37, %call43, !dbg !192
  store i64 %or44, ptr %result, align 8, !dbg !192, !tbaa !11
  br label %for.inc, !dbg !192

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !192
  %i.next = add i64 %i.cur, 1, !dbg !192
  store i64 %i.next, ptr %i, align 8, !dbg !192
  br label %for.cond, !dbg !192

for.end:                                          ; preds = %for.cond
  %result45 = load i64, ptr %result, align 8, !dbg !191, !tbaa !11
  ret i64 %result45, !dbg !191

match.arm46:                                      ; preds = %match.next31
  %payload48 = ashr i64 %rv1, 8, !dbg !191
  %s.ptr49 = inttoptr i64 %payload48 to ptr, !dbg !183
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !183
  %operand51 = load i64, ptr %field50, align 8, !dbg !183
  %n52 = load i64, ptr %n, align 8, !dbg !183, !tbaa !11
  %call53 = call i64 @op_reads(i64 %operand51, i64 %n52), !dbg !183
  ret i64 %call53, !dbg !183
}

define internal i64 @proj_reads(i64 %0, i64 %1) !dbg !193 {
entry:
  %p = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %p, align 8, !dbg !196
  %n = alloca i64, align 8, !dbg !196
  store i64 %1, ptr %n, align 8, !dbg !196
  %result = alloca i64, align 8, !dbg !200
  store i64 0, ptr %result, align 8, !dbg !200, !tbaa !11
    #dbg_declare(ptr %result, !195, !DIExpression(), !201)
  %p1 = load i64, ptr %p, align 8, !dbg !202, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !202
  %projections = load i64, ptr %field, align 8, !dbg !202
  %call = call i64 @List.len(i64 %projections), !dbg !202
  %i = alloca i64, align 8, !dbg !202
  store i64 0, ptr %i, align 8, !dbg !202
  br label %for.cond, !dbg !202

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !202
  %cmp = icmp slt i64 %i2, %call, !dbg !202
  br i1 %cmp, label %for.body, label %for.end, !dbg !202

for.body:                                         ; preds = %for.cond
  %p3 = load i64, ptr %p, align 8, !dbg !202, !tbaa !11
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !202
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !202
  %projections6 = load i64, ptr %field5, align 8, !dbg !202
  %i7 = load i64, ptr %i, align 8, !dbg !202, !tbaa !11
  %idx = call i64 @List.__index(i64 %projections6, i64 %i7), !dbg !202
  %match.res = alloca i64, align 8, !dbg !202
  store i64 0, ptr %match.res, align 8, !dbg !202
  %tag = and i64 %idx, 255, !dbg !202
  %match.cmp = icmp eq i64 %tag, 2, !dbg !202
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !202

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !203
  %i.next = add i64 %i.cur, 1, !dbg !203
  store i64 %i.next, ptr %i, align 8, !dbg !203
  br label %for.cond, !dbg !203

for.end:                                          ; preds = %for.cond
  %result18 = load i64, ptr %result, align 8, !dbg !204, !tbaa !11
  ret i64 %result18, !dbg !204

match.end:                                        ; preds = %match.arm16, %match.next14, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  br label %for.inc, !dbg !203

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %idx, 8, !dbg !202
  %result8 = load i64, ptr %result, align 8, !dbg !203, !tbaa !11
  %s.ptr9 = inttoptr i64 %payload to ptr, !dbg !203
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !203
  %index_local = load i64, ptr %field10, align 8, !dbg !203
  %call11 = call i64 @add_bit(i64 %result8, i64 %index_local), !dbg !203
  store i64 %call11, ptr %result, align 8, !dbg !203, !tbaa !11
  store i64 %call11, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203

match.next:                                       ; preds = %for.body
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !203
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !203

match.arm12:                                      ; preds = %match.next
  %payload15 = ashr i64 %idx, 8, !dbg !203
  br label %match.end, !dbg !203

match.next14:                                     ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 0, !dbg !203
  br i1 %match.cmp17, label %match.arm16, label %match.end, !dbg !203

match.arm16:                                      ; preds = %match.next14
  br label %match.end, !dbg !203
}

define internal i64 @place_write(i64 %0, i64 %1) !dbg !182 {
entry:
  %p = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %p, align 8, !dbg !204
  %n = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %n, align 8, !dbg !204
  %p1 = load i64, ptr %p, align 8, !dbg !204, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !204
  %projections = load i64, ptr %field, align 8, !dbg !204
  %call = call i64 @List.len(i64 %projections), !dbg !204
  %eq = icmp eq i64 %call, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !205, !tbaa !11
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !205
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !205
  %local_id = load i64, ptr %field4, align 8, !dbg !205
  %call5 = call i64 @add_bit(i64 0, i64 %local_id), !dbg !205
  ret i64 %call5, !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !205

merge:                                            ; preds = %else
  ret i64 0, !dbg !181
}

define internal i64 @op_reads(i64 %0, i64 %1) !dbg !206 {
entry:
  %op = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %op, align 8, !dbg !170
  %n = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %n, align 8, !dbg !170
  %op1 = load i64, ptr %op, align 8, !dbg !170, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !170
  store i64 0, ptr %match.res, align 8, !dbg !170
  %tag = and i64 %op1, 255, !dbg !170
  %match.cmp = icmp eq i64 %tag, 1, !dbg !170
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !170

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !207
  ret i64 %match.val, !dbg !207

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %op1, 8, !dbg !170
  %n2 = load i64, ptr %n, align 8, !dbg !208, !tbaa !11
  %call = call i64 @op_reads_place(i64 %payload, i64 %n2), !dbg !208
  ret i64 %call, !dbg !208

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 0, !dbg !208
  br i1 %match.cmp4, label %match.arm3, label %match.end, !dbg !208

match.arm3:                                       ; preds = %match.next
  %payload5 = ashr i64 %op1, 8, !dbg !208
  ret i64 0, !dbg !207
}

define internal i64 @op_reads_place(i64 %0, i64 %1) !dbg !197 {
entry:
  %p = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %p, align 8, !dbg !207
  %n = alloca i64, align 8, !dbg !207
  store i64 %1, ptr %n, align 8, !dbg !207
  %result = alloca i64, align 8, !dbg !209
  %p1 = load i64, ptr %p, align 8, !dbg !209, !tbaa !11
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !209
  %local_id = load i64, ptr %field, align 8, !dbg !209
  %call = call i64 @add_bit(i64 0, i64 %local_id), !dbg !209
  store i64 %call, ptr %result, align 8, !dbg !209, !tbaa !11
    #dbg_declare(ptr %result, !199, !DIExpression(), !210)
  %result2 = load i64, ptr %result, align 8, !dbg !211, !tbaa !11
  %p3 = load i64, ptr %p, align 8, !dbg !211, !tbaa !11
  %n4 = load i64, ptr %n, align 8, !dbg !211, !tbaa !11
  %call5 = call i64 @proj_reads(i64 %p3, i64 %n4), !dbg !211
  %or = or i64 %result2, %call5, !dbg !211
  store i64 %or, ptr %result, align 8, !dbg !211, !tbaa !11
  %result6 = load i64, ptr %result, align 8, !dbg !196, !tbaa !11
  ret i64 %result6, !dbg !196
}

declare i64 @PhiSourceMirInstr.__field_get_operand(i64)

define i64 @UseDefInfo.__field_get_num_locals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !183
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !183
  ret i64 %num_locals, !dbg !183
}

define i64 @UseDefInfo.__field_set_num_locals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !183
  store i64 %1, ptr %f.ptr, align 8, !dbg !183
  ret i64 0, !dbg !183
}

define i64 @UseDefInfo.__field_get_def_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !183
  %def_block = load i64, ptr %f.ptr, align 8, !dbg !183
  ret i64 %def_block, !dbg !183
}

define i64 @UseDefInfo.__field_set_def_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !183
  store i64 %1, ptr %f.ptr, align 8, !dbg !183
  ret i64 0, !dbg !183
}

define i64 @UseDefInfo.__field_get_def_stmt(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !183
  %def_stmt = load i64, ptr %f.ptr, align 8, !dbg !183
  ret i64 %def_stmt, !dbg !183
}

define i64 @UseDefInfo.__field_set_def_stmt(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !183
  store i64 %1, ptr %f.ptr, align 8, !dbg !183
  ret i64 0, !dbg !183
}

define i64 @UseDefInfo.__field_get_use_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !183
  %use_count = load i64, ptr %f.ptr, align 8, !dbg !183
  ret i64 %use_count, !dbg !183
}

define i64 @UseDefInfo.__field_set_use_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !183
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !183
  store i64 %1, ptr %f.ptr, align 8, !dbg !183
  ret i64 0, !dbg !183
}

define i64 @compute_use_def(i64 %0) !dbg !212 {
entry:
  %body = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %body, align 8, !dbg !183
  %body1 = load i64, ptr %body, align 8, !dbg !226, !tbaa !11
  %s.ptr = inttoptr i64 %body1 to ptr, !dbg !226
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !226
  %locals = load i64, ptr %field, align 8, !dbg !226
  %call = call i64 @List.len(i64 %locals), !dbg !226
  %num_locals = alloca i64, align 8, !dbg !226
  store i64 %call, ptr %num_locals, align 8, !dbg !226
    #dbg_declare(ptr %num_locals, !214, !DIExpression(), !227)
  %body2 = load i64, ptr %body, align 8, !dbg !228, !tbaa !11
  %s.ptr3 = inttoptr i64 %body2 to ptr, !dbg !228
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !228
  %blocks = load i64, ptr %field4, align 8, !dbg !228
  %call5 = call i64 @List.len(i64 %blocks), !dbg !228
  %sentinel = alloca i64, align 8, !dbg !228
  store i64 %call5, ptr %sentinel, align 8, !dbg !228
    #dbg_declare(ptr %sentinel, !215, !DIExpression(), !229)
  %def_block = alloca i64, align 8, !dbg !230
  %call6 = call i64 @List.new(), !dbg !230
  store i64 %call6, ptr %def_block, align 8, !dbg !230, !tbaa !11
    #dbg_declare(ptr %def_block, !216, !DIExpression(), !231)
  %def_stmt = alloca i64, align 8, !dbg !232
  %call7 = call i64 @List.new(), !dbg !232
  store i64 %call7, ptr %def_stmt, align 8, !dbg !232, !tbaa !11
    #dbg_declare(ptr %def_stmt, !217, !DIExpression(), !233)
  %use_count = alloca i64, align 8, !dbg !234
  %call8 = call i64 @List.new(), !dbg !234
  store i64 %call8, ptr %use_count, align 8, !dbg !234, !tbaa !11
    #dbg_declare(ptr %use_count, !218, !DIExpression(), !235)
  %i = alloca i64, align 8, !dbg !236
  store i64 0, ptr %i, align 8, !dbg !236
  br label %for.cond, !dbg !236

for.cond:                                         ; preds = %for.inc, %entry
  %i9 = load i64, ptr %i, align 8, !dbg !236
  %cmp = icmp slt i64 %i9, %call, !dbg !236
  br i1 %cmp, label %for.body, label %for.end, !dbg !236

for.body:                                         ; preds = %for.cond
  %def_block10 = load i64, ptr %def_block, align 8, !dbg !236, !tbaa !11
  %call11 = call i64 @List.push(i64 %def_block10, i64 %call5), !dbg !236
  %def_stmt12 = load i64, ptr %def_stmt, align 8, !dbg !236, !tbaa !11
  %call13 = call i64 @List.push(i64 %def_stmt12, i64 0), !dbg !236
  %use_count14 = load i64, ptr %use_count, align 8, !dbg !236, !tbaa !11
  %call15 = call i64 @List.push(i64 %use_count14, i64 0), !dbg !236
  br label %for.inc, !dbg !236

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !236
  %i.next = add i64 %i.cur, 1, !dbg !236
  store i64 %i.next, ptr %i, align 8, !dbg !236
  br label %for.cond, !dbg !236

for.end:                                          ; preds = %for.cond
  %body16 = load i64, ptr %body, align 8, !dbg !237, !tbaa !11
  %s.ptr17 = inttoptr i64 %body16 to ptr, !dbg !237
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !237
  %blocks19 = load i64, ptr %field18, align 8, !dbg !237
  %call20 = call i64 @List.len(i64 %blocks19), !dbg !237
  %bid = alloca i64, align 8, !dbg !237
  store i64 0, ptr %bid, align 8, !dbg !237
  br label %for.cond21, !dbg !237

for.cond21:                                       ; preds = %for.inc23, %for.end
  %i25 = load i64, ptr %bid, align 8, !dbg !237
  %cmp26 = icmp slt i64 %i25, %call20, !dbg !237
  br i1 %cmp26, label %for.body22, label %for.end24, !dbg !237

for.body22:                                       ; preds = %for.cond21
  %body27 = load i64, ptr %body, align 8, !dbg !238, !tbaa !11
  %s.ptr28 = inttoptr i64 %body27 to ptr, !dbg !238
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !238
  %blocks30 = load i64, ptr %field29, align 8, !dbg !238
  %bid31 = load i64, ptr %bid, align 8, !dbg !238, !tbaa !11
  %idx = call i64 @List.__index(i64 %blocks30, i64 %bid31), !dbg !238
  %blk = alloca i64, align 8, !dbg !238
  store i64 %idx, ptr %blk, align 8, !dbg !238
    #dbg_declare(ptr %blk, !219, !DIExpression(), !239)
  %call32 = call i64 @MirBlock.__field_get_stmts(i64 %idx), !dbg !240
  %blk_stmts = alloca i64, align 8, !dbg !240
  store i64 %call32, ptr %blk_stmts, align 8, !dbg !240
    #dbg_declare(ptr %blk_stmts, !220, !DIExpression(), !241)
  %call33 = call i64 @List.len(i64 %call32), !dbg !242
  %si = alloca i64, align 8, !dbg !242
  store i64 0, ptr %si, align 8, !dbg !242
  br label %for.cond34, !dbg !242

for.inc23:                                        ; preds = %for.end100
  %i.cur119 = load i64, ptr %bid, align 8, !dbg !243
  %i.next120 = add i64 %i.cur119, 1, !dbg !243
  store i64 %i.next120, ptr %bid, align 8, !dbg !243
  br label %for.cond21, !dbg !243

for.end24:                                        ; preds = %for.cond21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !244
  store i64 %call, ptr %field121, align 8, !dbg !244
  %def_block122 = load i64, ptr %def_block, align 8, !dbg !244, !tbaa !11
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !244
  store i64 %def_block122, ptr %field123, align 8, !dbg !244
  %def_stmt124 = load i64, ptr %def_stmt, align 8, !dbg !244, !tbaa !11
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !244
  store i64 %def_stmt124, ptr %field125, align 8, !dbg !244
  %use_count126 = load i64, ptr %use_count, align 8, !dbg !244, !tbaa !11
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !244
  store i64 %use_count126, ptr %field127, align 8, !dbg !244
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !244
  ret i64 %struct.i64, !dbg !244

for.cond34:                                       ; preds = %for.inc36, %for.body22
  %i38 = load i64, ptr %si, align 8, !dbg !242
  %cmp39 = icmp slt i64 %i38, %call33, !dbg !242
  br i1 %cmp39, label %for.body35, label %for.end37, !dbg !242

for.body35:                                       ; preds = %for.cond34
  %si40 = load i64, ptr %si, align 8, !dbg !245, !tbaa !11
  %idx41 = call i64 @List.__index(i64 %call32, i64 %si40), !dbg !245
  %stmt = alloca i64, align 8, !dbg !245
  store i64 %idx41, ptr %stmt, align 8, !dbg !245
    #dbg_declare(ptr %stmt, !221, !DIExpression(), !246)
  %call42 = call i64 @stmt_defs(i64 %idx41), !dbg !247
  %kill = alloca i64, align 8, !dbg !247
  store i64 %call42, ptr %kill, align 8, !dbg !247
    #dbg_declare(ptr %kill, !222, !DIExpression(), !248)
  %lid = alloca i64, align 8, !dbg !249
  store i64 0, ptr %lid, align 8, !dbg !249
  br label %for.cond43, !dbg !249

for.inc36:                                        ; preds = %for.end74
  %i.cur92 = load i64, ptr %si, align 8, !dbg !250
  %i.next93 = add i64 %i.cur92, 1, !dbg !250
  store i64 %i.next93, ptr %si, align 8, !dbg !250
  br label %for.cond34, !dbg !250

for.end37:                                        ; preds = %for.cond34
  %call94 = call i64 @MirBlock.__field_get_terminator(i64 %idx), !dbg !251
  %blk_term = alloca i64, align 8, !dbg !251
  store i64 %call94, ptr %blk_term, align 8, !dbg !251
    #dbg_declare(ptr %blk_term, !224, !DIExpression(), !252)
  %call95 = call i64 @term_uses(i64 %call94, i64 %call), !dbg !253
  %tgen = alloca i64, align 8, !dbg !253
  store i64 %call95, ptr %tgen, align 8, !dbg !253
    #dbg_declare(ptr %tgen, !225, !DIExpression(), !254)
  %lid96 = alloca i64, align 8, !dbg !255
  store i64 0, ptr %lid96, align 8, !dbg !255
  br label %for.cond97, !dbg !255

for.cond43:                                       ; preds = %for.inc45, %for.body35
  %i47 = load i64, ptr %lid, align 8, !dbg !249
  %cmp48 = icmp slt i64 %i47, %call, !dbg !249
  br i1 %cmp48, label %for.body44, label %for.end46, !dbg !249

for.body44:                                       ; preds = %for.cond43
  %lid49 = load i64, ptr %lid, align 8, !dbg !249, !tbaa !11
  %call50 = call i64 @has_bit(i64 %call42, i64 %lid49), !dbg !249
  %cond = trunc i64 %call50 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

for.inc45:                                        ; preds = %merge
  %i.cur67 = load i64, ptr %lid, align 8, !dbg !256
  %i.next68 = add i64 %i.cur67, 1, !dbg !256
  store i64 %i.next68, ptr %lid, align 8, !dbg !256
  br label %for.cond43, !dbg !256

for.end46:                                        ; preds = %for.cond43
  %call69 = call i64 @stmt_uses(i64 %idx41, i64 %call), !dbg !257
  %gen = alloca i64, align 8, !dbg !257
  store i64 %call69, ptr %gen, align 8, !dbg !257
    #dbg_declare(ptr %gen, !223, !DIExpression(), !258)
  %lid70 = alloca i64, align 8, !dbg !259
  store i64 0, ptr %lid70, align 8, !dbg !259
  br label %for.cond71, !dbg !259

then:                                             ; preds = %for.body44
  %def_block51 = load i64, ptr %def_block, align 8, !dbg !249, !tbaa !11
  %lid52 = load i64, ptr %lid, align 8, !dbg !249, !tbaa !11
  %idx53 = call i64 @List.__index(i64 %def_block51, i64 %lid52), !dbg !249
  %eq = icmp eq i64 %idx53, %call5, !dbg !249
  %eq.i64 = zext i1 %eq to i64, !dbg !249
  %cond54 = trunc i64 %eq.i64 to i1, !dbg !249
  br i1 %cond54, label %then55, label %else56, !dbg !249

else:                                             ; preds = %for.body44
  br label %merge, !dbg !256

merge:                                            ; preds = %else, %merge57
  %ifval66 = phi i64 [ %ifval, %merge57 ], [ 0, %else ], !dbg !256
  br label %for.inc45, !dbg !256

then55:                                           ; preds = %then
  %def_block58 = load i64, ptr %def_block, align 8, !dbg !260, !tbaa !11
  %lid59 = load i64, ptr %lid, align 8, !dbg !260, !tbaa !11
  %bid60 = load i64, ptr %bid, align 8, !dbg !260, !tbaa !11
  %call61 = call i64 @set_u64(i64 %def_block58, i64 %lid59, i64 %bid60, i64 %call), !dbg !260
  store i64 %call61, ptr %def_block, align 8, !dbg !260, !tbaa !11
  %def_stmt62 = load i64, ptr %def_stmt, align 8, !dbg !256, !tbaa !11
  %lid63 = load i64, ptr %lid, align 8, !dbg !256, !tbaa !11
  %si64 = load i64, ptr %si, align 8, !dbg !256, !tbaa !11
  %call65 = call i64 @set_u64(i64 %def_stmt62, i64 %lid63, i64 %si64, i64 %call), !dbg !256
  store i64 %call65, ptr %def_stmt, align 8, !dbg !256, !tbaa !11
  br label %merge57, !dbg !256

else56:                                           ; preds = %then
  br label %merge57, !dbg !256

merge57:                                          ; preds = %else56, %then55
  %ifval = phi i64 [ %call65, %then55 ], [ 0, %else56 ], !dbg !256
  br label %merge, !dbg !256

for.cond71:                                       ; preds = %for.inc73, %for.end46
  %i75 = load i64, ptr %lid70, align 8, !dbg !259
  %cmp76 = icmp slt i64 %i75, %call, !dbg !259
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !259

for.body72:                                       ; preds = %for.cond71
  %lid77 = load i64, ptr %lid70, align 8, !dbg !259, !tbaa !11
  %call78 = call i64 @has_bit(i64 %call69, i64 %lid77), !dbg !259
  %cond79 = trunc i64 %call78 to i1, !dbg !259
  br i1 %cond79, label %then80, label %else81, !dbg !259

for.inc73:                                        ; preds = %merge82
  %i.cur90 = load i64, ptr %lid70, align 8, !dbg !250
  %i.next91 = add i64 %i.cur90, 1, !dbg !250
  store i64 %i.next91, ptr %lid70, align 8, !dbg !250
  br label %for.cond71, !dbg !250

for.end74:                                        ; preds = %for.cond71
  br label %for.inc36, !dbg !250

then80:                                           ; preds = %for.body72
  %use_count83 = load i64, ptr %use_count, align 8, !dbg !250, !tbaa !11
  %lid84 = load i64, ptr %lid70, align 8, !dbg !250, !tbaa !11
  %use_count85 = load i64, ptr %use_count, align 8, !dbg !250, !tbaa !11
  %lid86 = load i64, ptr %lid70, align 8, !dbg !250, !tbaa !11
  %idx87 = call i64 @List.__index(i64 %use_count85, i64 %lid86), !dbg !250
  %add = add i64 %idx87, 1, !dbg !250
  %call88 = call i64 @set_u64(i64 %use_count83, i64 %lid84, i64 %add, i64 %call), !dbg !250
  store i64 %call88, ptr %use_count, align 8, !dbg !250, !tbaa !11
  br label %merge82, !dbg !250

else81:                                           ; preds = %for.body72
  br label %merge82, !dbg !250

merge82:                                          ; preds = %else81, %then80
  %ifval89 = phi i64 [ %call88, %then80 ], [ 0, %else81 ], !dbg !250
  br label %for.inc73, !dbg !250

for.cond97:                                       ; preds = %for.inc99, %for.end37
  %i101 = load i64, ptr %lid96, align 8, !dbg !255
  %cmp102 = icmp slt i64 %i101, %call, !dbg !255
  br i1 %cmp102, label %for.body98, label %for.end100, !dbg !255

for.body98:                                       ; preds = %for.cond97
  %lid103 = load i64, ptr %lid96, align 8, !dbg !255, !tbaa !11
  %call104 = call i64 @has_bit(i64 %call95, i64 %lid103), !dbg !255
  %cond105 = trunc i64 %call104 to i1, !dbg !255
  br i1 %cond105, label %then106, label %else107, !dbg !255

for.inc99:                                        ; preds = %merge108
  %i.cur117 = load i64, ptr %lid96, align 8, !dbg !243
  %i.next118 = add i64 %i.cur117, 1, !dbg !243
  store i64 %i.next118, ptr %lid96, align 8, !dbg !243
  br label %for.cond97, !dbg !243

for.end100:                                       ; preds = %for.cond97
  br label %for.inc23, !dbg !243

then106:                                          ; preds = %for.body98
  %use_count109 = load i64, ptr %use_count, align 8, !dbg !243, !tbaa !11
  %lid110 = load i64, ptr %lid96, align 8, !dbg !243, !tbaa !11
  %use_count111 = load i64, ptr %use_count, align 8, !dbg !243, !tbaa !11
  %lid112 = load i64, ptr %lid96, align 8, !dbg !243, !tbaa !11
  %idx113 = call i64 @List.__index(i64 %use_count111, i64 %lid112), !dbg !243
  %add114 = add i64 %idx113, 1, !dbg !243
  %call115 = call i64 @set_u64(i64 %use_count109, i64 %lid110, i64 %add114, i64 %call), !dbg !243
  store i64 %call115, ptr %use_count, align 8, !dbg !243, !tbaa !11
  br label %merge108, !dbg !243

else107:                                          ; preds = %for.body98
  br label %merge108, !dbg !243

merge108:                                         ; preds = %else107, %then106
  %ifval116 = phi i64 [ %call115, %then106 ], [ 0, %else107 ], !dbg !243
  br label %for.inc99, !dbg !243
}

define internal i64 @stmt_defs(i64 %0) !dbg !261 {
entry:
  %stmt = alloca i64, align 8, !dbg !244
  store i64 %0, ptr %stmt, align 8, !dbg !244
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !244, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !244
  %kind = load i64, ptr %field, align 8, !dbg !244
  %match.res = alloca i64, align 8, !dbg !244
  store i64 0, ptr %match.res, align 8, !dbg !244
  %tag = and i64 %kind, 255, !dbg !244
  %match.cmp = icmp eq i64 %tag, 0, !dbg !244
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !244

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !262
  ret i64 %match.val, !dbg !262

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !244
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !263
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !263
  %dest = load i64, ptr %field3, align 8, !dbg !263
  %call = call i64 @place_write(i64 %dest, i64 64), !dbg !263
  ret i64 %call, !dbg !263

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !263
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !263

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %kind, 8, !dbg !263
  %s.ptr8 = inttoptr i64 %payload7 to ptr, !dbg !263
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !263
  %has_dest = load i64, ptr %field9, align 8, !dbg !263
  %cond = trunc i64 %has_dest to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

match.next6:                                      ; preds = %match.next
  %match.cmp15 = icmp eq i64 %tag, 2, !dbg !264
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !264

then:                                             ; preds = %match.arm4
  %s.ptr10 = inttoptr i64 %payload7 to ptr, !dbg !265
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !265
  %dest12 = load i64, ptr %field11, align 8, !dbg !265
  %call13 = call i64 @place_write(i64 %dest12, i64 64), !dbg !265
  ret i64 %call13, !dbg !265

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !265

merge:                                            ; preds = %else
  ret i64 0, !dbg !264

match.arm14:                                      ; preds = %match.next6
  %payload17 = ashr i64 %kind, 8, !dbg !264
  ret i64 0, !dbg !266

match.next16:                                     ; preds = %match.next6
  %match.cmp19 = icmp eq i64 %tag, 3, !dbg !266
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !266

match.arm18:                                      ; preds = %match.next16
  %payload20 = ashr i64 %kind, 8, !dbg !266
  %s.ptr21 = inttoptr i64 %payload20 to ptr, !dbg !262
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !262
  %dest23 = load i64, ptr %field22, align 8, !dbg !262
  %call24 = call i64 @place_write(i64 %dest23, i64 64), !dbg !262
  ret i64 %call24, !dbg !262
}

define i64 @stmt_uses(i64 %0, i64 %1) !dbg !267 {
entry:
  %stmt = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %stmt, align 8, !dbg !262
  %n = alloca i64, align 8, !dbg !262
  store i64 %1, ptr %n, align 8, !dbg !262
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !262, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !262
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !262
  %kind = load i64, ptr %field, align 8, !dbg !262
  %match.res = alloca i64, align 8, !dbg !262
  store i64 0, ptr %match.res, align 8, !dbg !262
  %tag = and i64 %kind, 255, !dbg !262
  %match.cmp = icmp eq i64 %tag, 0, !dbg !262
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !262

match.end:                                        ; preds = %match.next37
  %match.val = load i64, ptr %match.res, align 8, !dbg !272
  ret i64 %match.val, !dbg !272

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !262
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !273
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !273
  %value = load i64, ptr %field3, align 8, !dbg !273
  %n4 = load i64, ptr %n, align 8, !dbg !273, !tbaa !11
  %call = call i64 @rval_reads(i64 %value, i64 %n4), !dbg !273
  %s.ptr5 = inttoptr i64 %payload to ptr, !dbg !273
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !273
  %dest = load i64, ptr %field6, align 8, !dbg !273
  %n7 = load i64, ptr %n, align 8, !dbg !273, !tbaa !11
  %call8 = call i64 @proj_reads(i64 %dest, i64 %n7), !dbg !273
  %or = or i64 %call, %call8, !dbg !273
  ret i64 %or, !dbg !273

match.next:                                       ; preds = %entry
  %match.cmp10 = icmp eq i64 %tag, 1, !dbg !273
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !273

match.arm9:                                       ; preds = %match.next
  %payload12 = ashr i64 %kind, 8, !dbg !273
  %result = alloca i64, align 8, !dbg !274
  store i64 0, ptr %result, align 8, !dbg !274, !tbaa !11
    #dbg_declare(ptr %result, !269, !DIExpression(), !275)
  %s.ptr13 = inttoptr i64 %payload12 to ptr, !dbg !276
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !276
  %args = load i64, ptr %field14, align 8, !dbg !276
  %call15 = call i64 @List.len(i64 %args), !dbg !276
  %i = alloca i64, align 8, !dbg !276
  store i64 0, ptr %i, align 8, !dbg !276
  br label %for.cond, !dbg !276

match.next11:                                     ; preds = %match.next
  %match.cmp36 = icmp eq i64 %tag, 2, !dbg !277
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !277

for.cond:                                         ; preds = %for.inc, %match.arm9
  %i16 = load i64, ptr %i, align 8, !dbg !276
  %cmp = icmp slt i64 %i16, %call15, !dbg !276
  br i1 %cmp, label %for.body, label %for.end, !dbg !276

for.body:                                         ; preds = %for.cond
  %result17 = load i64, ptr %result, align 8, !dbg !278, !tbaa !11
  %s.ptr18 = inttoptr i64 %payload12 to ptr, !dbg !278
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !278
  %args20 = load i64, ptr %field19, align 8, !dbg !278
  %i21 = load i64, ptr %i, align 8, !dbg !278, !tbaa !11
  %idx = call i64 @List.__index(i64 %args20, i64 %i21), !dbg !278
  %n22 = load i64, ptr %n, align 8, !dbg !278, !tbaa !11
  %call23 = call i64 @op_reads(i64 %idx, i64 %n22), !dbg !278
  %or24 = or i64 %result17, %call23, !dbg !278
  store i64 %or24, ptr %result, align 8, !dbg !278, !tbaa !11
  br label %for.inc, !dbg !278

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !278
  %i.next = add i64 %i.cur, 1, !dbg !278
  store i64 %i.next, ptr %i, align 8, !dbg !278
  br label %for.cond, !dbg !278

for.end:                                          ; preds = %for.cond
  %s.ptr25 = inttoptr i64 %payload12 to ptr, !dbg !278
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !278
  %has_dest = load i64, ptr %field26, align 8, !dbg !278
  %cond = trunc i64 %has_dest to i1, !dbg !278
  br i1 %cond, label %then, label %else, !dbg !278

then:                                             ; preds = %for.end
  %result27 = load i64, ptr %result, align 8, !dbg !279, !tbaa !11
  %s.ptr28 = inttoptr i64 %payload12 to ptr, !dbg !279
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !279
  %dest30 = load i64, ptr %field29, align 8, !dbg !279
  %n31 = load i64, ptr %n, align 8, !dbg !279, !tbaa !11
  %call32 = call i64 @proj_reads(i64 %dest30, i64 %n31), !dbg !279
  %or33 = or i64 %result27, %call32, !dbg !279
  store i64 %or33, ptr %result, align 8, !dbg !279, !tbaa !11
  br label %merge, !dbg !279

else:                                             ; preds = %for.end
  br label %merge, !dbg !279

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or33, %then ], [ 0, %else ], !dbg !279
  %result34 = load i64, ptr %result, align 8, !dbg !277, !tbaa !11
  ret i64 %result34, !dbg !277

match.arm35:                                      ; preds = %match.next11
  %payload38 = ashr i64 %kind, 8, !dbg !277
  %s.ptr39 = inttoptr i64 %payload38 to ptr, !dbg !280
  %field40 = getelementptr inbounds nuw { i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !280
  %place = load i64, ptr %field40, align 8, !dbg !280
  %n41 = load i64, ptr %n, align 8, !dbg !280, !tbaa !11
  %call42 = call i64 @op_reads_place(i64 %place, i64 %n41), !dbg !280
  ret i64 %call42, !dbg !280

match.next37:                                     ; preds = %match.next11
  %match.cmp44 = icmp eq i64 %tag, 3, !dbg !280
  br i1 %match.cmp44, label %match.arm43, label %match.end, !dbg !280

match.arm43:                                      ; preds = %match.next37
  %payload45 = ashr i64 %kind, 8, !dbg !280
  %result46 = alloca i64, align 8, !dbg !281
  store i64 0, ptr %result46, align 8, !dbg !281, !tbaa !11
    #dbg_declare(ptr %result46, !270, !DIExpression(), !282)
  %s.ptr47 = inttoptr i64 %payload45 to ptr, !dbg !283
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !283
  %sources = load i64, ptr %field48, align 8, !dbg !283
  %call49 = call i64 @List.len(i64 %sources), !dbg !283
  %i50 = alloca i64, align 8, !dbg !283
  store i64 0, ptr %i50, align 8, !dbg !283
  br label %for.cond51, !dbg !283

for.cond51:                                       ; preds = %for.inc53, %match.arm43
  %i55 = load i64, ptr %i50, align 8, !dbg !283
  %cmp56 = icmp slt i64 %i55, %call49, !dbg !283
  br i1 %cmp56, label %for.body52, label %for.end54, !dbg !283

for.body52:                                       ; preds = %for.cond51
  %s.ptr57 = inttoptr i64 %payload45 to ptr, !dbg !284
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !284
  %sources59 = load i64, ptr %field58, align 8, !dbg !284
  %i60 = load i64, ptr %i50, align 8, !dbg !284, !tbaa !11
  %idx61 = call i64 @List.__index(i64 %sources59, i64 %i60), !dbg !284
  %src = alloca i64, align 8, !dbg !284
  store i64 %idx61, ptr %src, align 8, !dbg !284
    #dbg_declare(ptr %src, !271, !DIExpression(), !285)
  %result62 = load i64, ptr %result46, align 8, !dbg !286, !tbaa !11
  %call63 = call i64 @PhiSourceMirInstr.__field_get_operand(i64 %idx61), !dbg !286
  %n64 = load i64, ptr %n, align 8, !dbg !286, !tbaa !11
  %call65 = call i64 @op_reads(i64 %call63, i64 %n64), !dbg !286
  %or66 = or i64 %result62, %call65, !dbg !286
  store i64 %or66, ptr %result46, align 8, !dbg !286, !tbaa !11
  br label %for.inc53, !dbg !286

for.inc53:                                        ; preds = %for.body52
  %i.cur67 = load i64, ptr %i50, align 8, !dbg !286
  %i.next68 = add i64 %i.cur67, 1, !dbg !286
  store i64 %i.next68, ptr %i50, align 8, !dbg !286
  br label %for.cond51, !dbg !286

for.end54:                                        ; preds = %for.cond51
  %result69 = load i64, ptr %result46, align 8, !dbg !272, !tbaa !11
  ret i64 %result69, !dbg !272
}

define i64 @term_uses(i64 %0, i64 %1) !dbg !287 {
entry:
  %term = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %term, align 8, !dbg !272
  %n = alloca i64, align 8, !dbg !272
  store i64 %1, ptr %n, align 8, !dbg !272
  %term1 = load i64, ptr %term, align 8, !dbg !272, !tbaa !11
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !272
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !272
  %kind = load i64, ptr %field, align 8, !dbg !272
  %match.res = alloca i64, align 8, !dbg !272
  store i64 0, ptr %match.res, align 8, !dbg !272
  %tag = and i64 %kind, 255, !dbg !272
  %match.cmp = icmp eq i64 %tag, 2, !dbg !272
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !272

match.end:                                        ; preds = %match.next26
  %match.val = load i64, ptr %match.res, align 8, !dbg !288
  ret i64 %match.val, !dbg !288

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !272
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !289
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !289
  %cond = load i64, ptr %field3, align 8, !dbg !289
  %n4 = load i64, ptr %n, align 8, !dbg !289, !tbaa !11
  %call = call i64 @op_reads(i64 %cond, i64 %n4), !dbg !289
  ret i64 %call, !dbg !289

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !289
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !289

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %kind, 8, !dbg !289
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !289
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !289
  %has_value = load i64, ptr %field10, align 8, !dbg !289
  %cond11 = trunc i64 %has_value to i1, !dbg !289
  br i1 %cond11, label %then, label %else, !dbg !289

match.next7:                                      ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 4, !dbg !290
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !290

then:                                             ; preds = %match.arm5
  %s.ptr12 = inttoptr i64 %payload8 to ptr, !dbg !291
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !291
  %value = load i64, ptr %field13, align 8, !dbg !291
  %n14 = load i64, ptr %n, align 8, !dbg !291, !tbaa !11
  %call15 = call i64 @op_reads(i64 %value, i64 %n14), !dbg !291
  ret i64 %call15, !dbg !291

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !291

merge:                                            ; preds = %else
  ret i64 0, !dbg !290

match.arm16:                                      ; preds = %match.next7
  %payload19 = ashr i64 %kind, 8, !dbg !290
  %s.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !292
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !292
  %discriminant = load i64, ptr %field21, align 8, !dbg !292
  %n22 = load i64, ptr %n, align 8, !dbg !292, !tbaa !11
  %call23 = call i64 @op_reads(i64 %discriminant, i64 %n22), !dbg !292
  ret i64 %call23, !dbg !292

match.next18:                                     ; preds = %match.next7
  %match.cmp25 = icmp eq i64 %tag, 1, !dbg !292
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !292

match.arm24:                                      ; preds = %match.next18
  %payload27 = ashr i64 %kind, 8, !dbg !292
  ret i64 0, !dbg !293

match.next26:                                     ; preds = %match.next18
  %match.cmp29 = icmp eq i64 %tag, 0, !dbg !293
  br i1 %match.cmp29, label %match.arm28, label %match.end, !dbg !293

match.arm28:                                      ; preds = %match.next26
  ret i64 0, !dbg !288
}

define i64 @is_live_at_exit(i64 %0, i64 %1, i64 %2) !dbg !294 {
entry:
  %info = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %info, align 8, !dbg !288
  %block_id = alloca i64, align 8, !dbg !288
  store i64 %1, ptr %block_id, align 8, !dbg !288
  %local_id = alloca i64, align 8, !dbg !288
  store i64 %2, ptr %local_id, align 8, !dbg !288
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !288, !tbaa !11
  %info2 = load i64, ptr %info, align 8, !dbg !288, !tbaa !11
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !288
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !288
  %num_blocks = load i64, ptr %field, align 8, !dbg !288
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !288
  %ge.i64 = zext i1 %ge to i64, !dbg !288
  %cond = trunc i64 %ge.i64 to i1, !dbg !288
  br i1 %cond, label %then, label %else, !dbg !288

then:                                             ; preds = %entry
  ret i64 0, !dbg !295

else:                                             ; preds = %entry
  br label %merge, !dbg !295

merge:                                            ; preds = %else
  %info3 = load i64, ptr %info, align 8, !dbg !296, !tbaa !11
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !296
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !296
  %live_out = load i64, ptr %field5, align 8, !dbg !296
  %block_id6 = load i64, ptr %block_id, align 8, !dbg !296, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %live_out, i64 %block_id6), !dbg !296
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !296, !tbaa !11
  %call = call i64 @has_bit(i64 %tget, i64 %local_id7), !dbg !296
  ret i64 %call, !dbg !296
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @is_live_at_entry(i64 %0, i64 %1, i64 %2) !dbg !297 {
entry:
  %info = alloca i64, align 8, !dbg !296
  store i64 %0, ptr %info, align 8, !dbg !296
  %block_id = alloca i64, align 8, !dbg !296
  store i64 %1, ptr %block_id, align 8, !dbg !296
  %local_id = alloca i64, align 8, !dbg !296
  store i64 %2, ptr %local_id, align 8, !dbg !296
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !296, !tbaa !11
  %info2 = load i64, ptr %info, align 8, !dbg !296, !tbaa !11
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !296
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !296
  %num_blocks = load i64, ptr %field, align 8, !dbg !296
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !296
  %ge.i64 = zext i1 %ge to i64, !dbg !296
  %cond = trunc i64 %ge.i64 to i1, !dbg !296
  br i1 %cond, label %then, label %else, !dbg !296

then:                                             ; preds = %entry
  ret i64 0, !dbg !298

else:                                             ; preds = %entry
  br label %merge, !dbg !298

merge:                                            ; preds = %else
  %info3 = load i64, ptr %info, align 8, !dbg !299, !tbaa !11
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !299
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !299
  %live_in = load i64, ptr %field5, align 8, !dbg !299
  %block_id6 = load i64, ptr %block_id, align 8, !dbg !299, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %live_in, i64 %block_id6), !dbg !299
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !299, !tbaa !11
  %call = call i64 @has_bit(i64 %tget, i64 %local_id7), !dbg !299
  ret i64 %call, !dbg !299
}

define i64 @is_generated(i64 %0, i64 %1, i64 %2) !dbg !300 {
entry:
  %info = alloca i64, align 8, !dbg !299
  store i64 %0, ptr %info, align 8, !dbg !299
  %block_id = alloca i64, align 8, !dbg !299
  store i64 %1, ptr %block_id, align 8, !dbg !299
  %local_id = alloca i64, align 8, !dbg !299
  store i64 %2, ptr %local_id, align 8, !dbg !299
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !299, !tbaa !11
  %info2 = load i64, ptr %info, align 8, !dbg !299, !tbaa !11
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !299
  %num_blocks = load i64, ptr %field, align 8, !dbg !299
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !299
  %ge.i64 = zext i1 %ge to i64, !dbg !299
  %cond = trunc i64 %ge.i64 to i1, !dbg !299
  br i1 %cond, label %then, label %else, !dbg !299

then:                                             ; preds = %entry
  ret i64 0, !dbg !301

else:                                             ; preds = %entry
  br label %merge, !dbg !301

merge:                                            ; preds = %else
  %info3 = load i64, ptr %info, align 8, !dbg !302, !tbaa !11
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !302
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !302
  %gen = load i64, ptr %field5, align 8, !dbg !302
  %block_id6 = load i64, ptr %block_id, align 8, !dbg !302, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %gen, i64 %block_id6), !dbg !302
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !302, !tbaa !11
  %call = call i64 @has_bit(i64 %tget, i64 %local_id7), !dbg !302
  ret i64 %call, !dbg !302
}

define i64 @is_killed(i64 %0, i64 %1, i64 %2) !dbg !303 {
entry:
  %info = alloca i64, align 8, !dbg !302
  store i64 %0, ptr %info, align 8, !dbg !302
  %block_id = alloca i64, align 8, !dbg !302
  store i64 %1, ptr %block_id, align 8, !dbg !302
  %local_id = alloca i64, align 8, !dbg !302
  store i64 %2, ptr %local_id, align 8, !dbg !302
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !302, !tbaa !11
  %info2 = load i64, ptr %info, align 8, !dbg !302, !tbaa !11
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !302
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !302
  %num_blocks = load i64, ptr %field, align 8, !dbg !302
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !302
  %ge.i64 = zext i1 %ge to i64, !dbg !302
  %cond = trunc i64 %ge.i64 to i1, !dbg !302
  br i1 %cond, label %then, label %else, !dbg !302

then:                                             ; preds = %entry
  ret i64 0, !dbg !304

else:                                             ; preds = %entry
  br label %merge, !dbg !304

merge:                                            ; preds = %else
  %info3 = load i64, ptr %info, align 8, !dbg !305, !tbaa !11
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !305
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !305
  %kill = load i64, ptr %field5, align 8, !dbg !305
  %block_id6 = load i64, ptr %block_id, align 8, !dbg !305, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %kill, i64 %block_id6), !dbg !305
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !305, !tbaa !11
  %call = call i64 @has_bit(i64 %tget, i64 %local_id7), !dbg !305
  ret i64 %call, !dbg !305
}

define i64 @has_uses(i64 %0, i64 %1) !dbg !306 {
entry:
  %info = alloca i64, align 8, !dbg !305
  store i64 %0, ptr %info, align 8, !dbg !305
  %local_id = alloca i64, align 8, !dbg !305
  store i64 %1, ptr %local_id, align 8, !dbg !305
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !305, !tbaa !11
  %info2 = load i64, ptr %info, align 8, !dbg !305, !tbaa !11
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !305
  %num_locals = load i64, ptr %field, align 8, !dbg !305
  %ge = icmp sge i64 %local_id1, %num_locals, !dbg !305
  %ge.i64 = zext i1 %ge to i64, !dbg !305
  %cond = trunc i64 %ge.i64 to i1, !dbg !305
  br i1 %cond, label %then, label %else, !dbg !305

then:                                             ; preds = %entry
  ret i64 0, !dbg !307

else:                                             ; preds = %entry
  br label %merge, !dbg !307

merge:                                            ; preds = %else
  %info3 = load i64, ptr %info, align 8, !dbg !308, !tbaa !11
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !308
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !308
  %use_count = load i64, ptr %field5, align 8, !dbg !308
  %local_id6 = load i64, ptr %local_id, align 8, !dbg !308, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %use_count, i64 %local_id6), !dbg !308
  %gt = icmp sgt i64 %tget, 0, !dbg !308
  %gt.i64 = zext i1 %gt to i64, !dbg !308
  ret i64 %gt.i64, !dbg !308
}

define i64 @get_use_count(i64 %0, i64 %1) !dbg !309 {
entry:
  %info = alloca i64, align 8, !dbg !308
  store i64 %0, ptr %info, align 8, !dbg !308
  %local_id = alloca i64, align 8, !dbg !308
  store i64 %1, ptr %local_id, align 8, !dbg !308
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !308, !tbaa !11
  %info2 = load i64, ptr %info, align 8, !dbg !308, !tbaa !11
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !308
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !308
  %num_locals = load i64, ptr %field, align 8, !dbg !308
  %ge = icmp sge i64 %local_id1, %num_locals, !dbg !308
  %ge.i64 = zext i1 %ge to i64, !dbg !308
  %cond = trunc i64 %ge.i64 to i1, !dbg !308
  br i1 %cond, label %then, label %else, !dbg !308

then:                                             ; preds = %entry
  ret i64 0, !dbg !310

else:                                             ; preds = %entry
  br label %merge, !dbg !310

merge:                                            ; preds = %else
  %info3 = load i64, ptr %info, align 8, !dbg !311, !tbaa !11
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !311
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !311
  %use_count = load i64, ptr %field5, align 8, !dbg !311
  %local_id6 = load i64, ptr %local_id, align 8, !dbg !311, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %use_count, i64 %local_id6), !dbg !311
  ret i64 %tget, !dbg !311
}

define i64 @is_pure_assign(i64 %0) !dbg !125 {
entry:
  %stmt = alloca i64, align 8, !dbg !311
  store i64 %0, ptr %stmt, align 8, !dbg !311
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !311, !tbaa !11
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !311
  %kind = load i64, ptr %field, align 8, !dbg !311
  %match.res = alloca i64, align 8, !dbg !311
  store i64 0, ptr %match.res, align 8, !dbg !311
  %tag = and i64 %kind, 255, !dbg !311
  %match.cmp = icmp eq i64 %tag, 0, !dbg !311
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !311

match.end:                                        ; preds = %match.next8
  %match.val = load i64, ptr %match.res, align 8, !dbg !124
  ret i64 %match.val, !dbg !124

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !311
  ret i64 1, !dbg !312

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !312
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !312

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %kind, 8, !dbg !312
  ret i64 0, !dbg !313

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !313
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !313

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %kind, 8, !dbg !313
  ret i64 0, !dbg !314

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 3, !dbg !314
  br i1 %match.cmp11, label %match.arm10, label %match.end, !dbg !314

match.arm10:                                      ; preds = %match.next8
  %payload12 = ashr i64 %kind, 8, !dbg !314
  ret i64 1, !dbg !124
}

define i64 @set_bool(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !315 {
entry:
  %list = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %list, align 8, !dbg !129
  %idx = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %idx, align 8, !dbg !129
  %val = alloca i64, align 8, !dbg !129
  store i64 %2, ptr %val, align 8, !dbg !129
  %len = alloca i64, align 8, !dbg !129
  store i64 %3, ptr %len, align 8, !dbg !129
  %result = alloca i64, align 8, !dbg !318
  %call = call i64 @List.new(), !dbg !318
  store i64 %call, ptr %result, align 8, !dbg !318, !tbaa !11
    #dbg_declare(ptr %result, !317, !DIExpression(), !319)
  %len1 = load i64, ptr %len, align 8, !dbg !320, !tbaa !11
  %i = alloca i64, align 8, !dbg !320
  store i64 0, ptr %i, align 8, !dbg !320
  br label %for.cond, !dbg !320

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !320
  %cmp = icmp slt i64 %i2, %len1, !dbg !320
  br i1 %cmp, label %for.body, label %for.end, !dbg !320

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !320, !tbaa !11
  %idx4 = load i64, ptr %idx, align 8, !dbg !320, !tbaa !11
  %eq = icmp eq i64 %i3, %idx4, !dbg !320
  %eq.i64 = zext i1 %eq to i64, !dbg !320
  %cond = trunc i64 %eq.i64 to i1, !dbg !320
  br i1 %cond, label %then, label %else, !dbg !320

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !320
  %i.next = add i64 %i.cur, 1, !dbg !320
  store i64 %i.next, ptr %i, align 8, !dbg !320
  br label %for.cond, !dbg !320

for.end:                                          ; preds = %for.cond
  %result12 = load i64, ptr %result, align 8, !dbg !321, !tbaa !11
  ret i64 %result12, !dbg !321

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !320, !tbaa !11
  %val6 = load i64, ptr %val, align 8, !dbg !320, !tbaa !11
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !320
  br label %merge, !dbg !320

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !320, !tbaa !11
  %list9 = load i64, ptr %list, align 8, !dbg !320, !tbaa !11
  %i10 = load i64, ptr %i, align 8, !dbg !320, !tbaa !11
  %tget = call i64 @__typed_list_get_1(i64 %list9, i64 %i10), !dbg !320
  %call11 = call i64 @List.push(i64 %result8, i64 %tget), !dbg !320
  br label %merge, !dbg !320

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call11, %else ], !dbg !320
  br label %for.inc, !dbg !320
}

declare i64 @__typed_list_get_1(i64, i64)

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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = distinct !DISubprogram(name: "has_bit", linkageName: "has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 33, column: 9, scope: !15)
!17 = !DILocation(line: 35, column: 5, scope: !15)
!18 = distinct !DISubprogram(name: "add_bit", linkageName: "add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 40, column: 9, scope: !18)
!20 = !DILocation(line: 42, column: 5, scope: !18)
!21 = distinct !DISubprogram(name: "compute_liveness", linkageName: "compute_liveness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40}
!23 = !DILocalVariable(name: "n", scope: !21, file: !1, line: 59, type: !7)
!24 = !DILocalVariable(name: "num_locals", scope: !21, file: !1, line: 60, type: !7)
!25 = !DILocalVariable(name: "gen", scope: !21, file: !1, line: 69, type: !7)
!26 = !DILocalVariable(name: "kill", scope: !21, file: !1, line: 70, type: !7)
!27 = !DILocalVariable(name: "blk", scope: !21, file: !1, line: 72, type: !7)
!28 = !DILocalVariable(name: "gk", scope: !21, file: !1, line: 73, type: !7)
!29 = !DILocalVariable(name: "live_in", scope: !21, file: !1, line: 78, type: !7)
!30 = !DILocalVariable(name: "live_out", scope: !21, file: !1, line: 79, type: !7)
!31 = !DILocalVariable(name: "changed", scope: !21, file: !1, line: 85, type: !7)
!32 = !DILocalVariable(name: "iters", scope: !21, file: !1, line: 86, type: !7)
!33 = !DILocalVariable(name: "rpo_len", scope: !21, file: !1, line: 94, type: !7)
!34 = !DILocalVariable(name: "ri", scope: !21, file: !1, line: 96, type: !7)
!35 = !DILocalVariable(name: "bid", scope: !21, file: !1, line: 97, type: !7)
!36 = !DILocalVariable(name: "new_out", scope: !21, file: !1, line: 99, type: !7)
!37 = !DILocalVariable(name: "succs", scope: !21, file: !1, line: 100, type: !7)
!38 = !DILocalVariable(name: "succ", scope: !21, file: !1, line: 102, type: !7)
!39 = !DILocalVariable(name: "diff", scope: !21, file: !1, line: 109, type: !7)
!40 = !DILocalVariable(name: "new_in", scope: !21, file: !1, line: 110, type: !7)
!41 = !DILocation(line: 59, column: 5, scope: !21)
!42 = !DILocation(line: 59, scope: !21)
!43 = !DILocation(line: 60, column: 5, scope: !21)
!44 = !DILocation(line: 60, scope: !21)
!45 = !DILocation(line: 62, column: 9, scope: !21)
!46 = !DILocation(line: 69, column: 5, scope: !21)
!47 = !DILocation(line: 69, scope: !21)
!48 = !DILocation(line: 70, column: 5, scope: !21)
!49 = !DILocation(line: 70, scope: !21)
!50 = !DILocation(line: 71, column: 5, scope: !21)
!51 = !DILocation(line: 72, column: 9, scope: !21)
!52 = !DILocation(line: 72, scope: !21)
!53 = !DILocation(line: 73, column: 9, scope: !21)
!54 = !DILocation(line: 73, scope: !21)
!55 = !DILocation(line: 78, column: 5, scope: !21)
!56 = !DILocation(line: 78, scope: !21)
!57 = !DILocation(line: 79, column: 5, scope: !21)
!58 = !DILocation(line: 79, scope: !21)
!59 = !DILocation(line: 80, column: 5, scope: !21)
!60 = !DILocation(line: 85, column: 5, scope: !21)
!61 = !DILocation(line: 85, scope: !21)
!62 = !DILocation(line: 86, column: 5, scope: !21)
!63 = !DILocation(line: 86, scope: !21)
!64 = !DILocation(line: 87, column: 5, scope: !21)
!65 = !DILocation(line: 121, column: 5, scope: !21)
!66 = !DILocation(line: 89, column: 13, scope: !21)
!67 = !DILocation(line: 91, column: 15, scope: !21)
!68 = !DILocation(line: 92, column: 17, scope: !21)
!69 = !DILocation(line: 94, column: 9, scope: !21)
!70 = !DILocation(line: 94, scope: !21)
!71 = !DILocation(line: 95, column: 9, scope: !21)
!72 = !DILocation(line: 96, column: 13, scope: !21)
!73 = !DILocation(line: 96, scope: !21)
!74 = !DILocation(line: 97, column: 13, scope: !21)
!75 = !DILocation(line: 97, scope: !21)
!76 = !DILocation(line: 99, column: 13, scope: !21)
!77 = !DILocation(line: 99, scope: !21)
!78 = !DILocation(line: 100, column: 13, scope: !21)
!79 = !DILocation(line: 100, scope: !21)
!80 = !DILocation(line: 101, column: 13, scope: !21)
!81 = !DILocation(line: 117, column: 25, scope: !21)
!82 = !DILocation(line: 102, column: 17, scope: !21)
!83 = !DILocation(line: 102, scope: !21)
!84 = !DILocation(line: 104, column: 29, scope: !21)
!85 = !DILocation(line: 109, column: 13, scope: !21)
!86 = !DILocation(line: 109, scope: !21)
!87 = !DILocation(line: 110, column: 13, scope: !21)
!88 = !DILocation(line: 110, scope: !21)
!89 = !DILocation(line: 112, column: 25, scope: !21)
!90 = !DILocation(line: 113, column: 25, scope: !21)
!91 = !DILocation(line: 116, column: 26, scope: !21)
!92 = distinct !DISubprogram(name: "block_gen_kill", linkageName: "block_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100}
!94 = !DILocalVariable(name: "gen", scope: !92, file: !1, line: 141, type: !7)
!95 = !DILocalVariable(name: "kill", scope: !92, file: !1, line: 142, type: !7)
!96 = !DILocalVariable(name: "blk_stmts", scope: !92, file: !1, line: 145, type: !7)
!97 = !DILocalVariable(name: "stmt", scope: !92, file: !1, line: 147, type: !7)
!98 = !DILocalVariable(name: "gk", scope: !92, file: !1, line: 148, type: !7)
!99 = !DILocalVariable(name: "blk_term", scope: !92, file: !1, line: 154, type: !7)
!100 = !DILocalVariable(name: "tgk", scope: !92, file: !1, line: 155, type: !7)
!101 = !DILocation(line: 141, column: 5, scope: !92)
!102 = !DILocation(line: 141, scope: !92)
!103 = !DILocation(line: 142, column: 5, scope: !92)
!104 = !DILocation(line: 142, scope: !92)
!105 = !DILocation(line: 145, column: 5, scope: !92)
!106 = !DILocation(line: 145, scope: !92)
!107 = !DILocation(line: 146, column: 5, scope: !92)
!108 = !DILocation(line: 147, column: 9, scope: !92)
!109 = !DILocation(line: 147, scope: !92)
!110 = !DILocation(line: 148, column: 9, scope: !92)
!111 = !DILocation(line: 148, scope: !92)
!112 = !DILocation(line: 150, column: 13, scope: !92)
!113 = !DILocation(line: 151, column: 14, scope: !92)
!114 = !DILocation(line: 154, column: 5, scope: !92)
!115 = !DILocation(line: 154, scope: !92)
!116 = !DILocation(line: 155, column: 5, scope: !92)
!117 = !DILocation(line: 155, scope: !92)
!118 = !DILocation(line: 156, column: 9, scope: !92)
!119 = !DILocation(line: 157, column: 10, scope: !92)
!120 = !DILocation(line: 158, column: 5, scope: !92)
!121 = distinct !DISubprogram(name: "set_u64", linkageName: "set_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123}
!123 = !DILocalVariable(name: "result", scope: !121, file: !1, line: 490, type: !7)
!124 = !DILocation(line: 481, column: 30, scope: !125)
!125 = distinct !DISubprogram(name: "is_pure_assign", linkageName: "is_pure_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 490, column: 5, scope: !121)
!127 = !DILocation(line: 490, scope: !121)
!128 = !DILocation(line: 491, column: 5, scope: !121)
!129 = !DILocation(line: 498, column: 5, scope: !121)
!130 = distinct !DISubprogram(name: "stmt_gen_kill", linkageName: "stmt_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135, !136, !137, !138, !139}
!132 = !DILocalVariable(name: "gen", scope: !130, file: !1, line: 164, type: !7)
!133 = !DILocalVariable(name: "kill", scope: !130, file: !1, line: 167, type: !7)
!134 = !DILocalVariable(name: "gen", scope: !130, file: !1, line: 171, type: !7)
!135 = !DILocalVariable(name: "kill", scope: !130, file: !1, line: 175, type: !7)
!136 = !DILocalVariable(name: "gen", scope: !130, file: !1, line: 183, type: !7)
!137 = !DILocalVariable(name: "gen", scope: !130, file: !1, line: 187, type: !7)
!138 = !DILocalVariable(name: "src", scope: !130, file: !1, line: 190, type: !7)
!139 = !DILocalVariable(name: "kill", scope: !130, file: !1, line: 193, type: !7)
!140 = !DILocation(line: 194, column: 13, scope: !130)
!141 = !DILocation(line: 164, column: 13, scope: !130)
!142 = !DILocation(line: 164, scope: !130)
!143 = !DILocation(line: 166, column: 17, scope: !130)
!144 = !DILocation(line: 167, column: 13, scope: !130)
!145 = !DILocation(line: 167, scope: !130)
!146 = !DILocation(line: 168, column: 13, scope: !130)
!147 = !DILocation(line: 171, column: 13, scope: !130)
!148 = !DILocation(line: 171, scope: !130)
!149 = !DILocation(line: 172, column: 13, scope: !130)
!150 = !DILocation(line: 180, column: 13, scope: !130)
!151 = !DILocation(line: 173, column: 21, scope: !130)
!152 = !DILocation(line: 175, column: 13, scope: !130)
!153 = !DILocation(line: 175, scope: !130)
!154 = !DILocation(line: 177, column: 22, scope: !130)
!155 = !DILocation(line: 178, column: 21, scope: !130)
!156 = !DILocation(line: 183, column: 13, scope: !130)
!157 = !DILocation(line: 183, scope: !130)
!158 = !DILocation(line: 184, column: 13, scope: !130)
!159 = !DILocation(line: 187, column: 13, scope: !130)
!160 = !DILocation(line: 187, scope: !130)
!161 = !DILocation(line: 188, column: 13, scope: !130)
!162 = !DILocation(line: 190, column: 17, scope: !130)
!163 = !DILocation(line: 190, scope: !130)
!164 = !DILocation(line: 191, column: 21, scope: !130)
!165 = !DILocation(line: 193, column: 13, scope: !130)
!166 = !DILocation(line: 193, scope: !130)
!167 = distinct !DISubprogram(name: "term_gen_kill", linkageName: "term_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169}
!169 = !DILocalVariable(name: "gen", scope: !167, file: !1, line: 205, type: !7)
!170 = !DILocation(line: 218, column: 13, scope: !167)
!171 = !DILocation(line: 202, column: 13, scope: !167)
!172 = !DILocation(line: 205, column: 13, scope: !167)
!173 = !DILocation(line: 205, scope: !167)
!174 = !DILocation(line: 209, column: 13, scope: !167)
!175 = !DILocation(line: 207, column: 21, scope: !167)
!176 = !DILocation(line: 212, column: 13, scope: !167)
!177 = !DILocation(line: 215, column: 13, scope: !167)
!178 = distinct !DISubprogram(name: "rval_reads", linkageName: "rval_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180}
!180 = !DILocalVariable(name: "result", scope: !178, file: !1, line: 282, type: !7)
!181 = !DILocation(line: 264, column: 5, scope: !182)
!182 = distinct !DISubprogram(name: "place_write", linkageName: "place_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!183 = !DILocation(line: 289, column: 13, scope: !178)
!184 = !DILocation(line: 270, column: 13, scope: !178)
!185 = !DILocation(line: 273, column: 13, scope: !178)
!186 = !DILocation(line: 276, column: 13, scope: !178)
!187 = !DILocation(line: 279, column: 13, scope: !178)
!188 = !DILocation(line: 282, column: 13, scope: !178)
!189 = !DILocation(line: 282, scope: !178)
!190 = !DILocation(line: 283, column: 13, scope: !178)
!191 = !DILocation(line: 286, column: 13, scope: !178)
!192 = !DILocation(line: 284, column: 24, scope: !178)
!193 = distinct !DISubprogram(name: "proj_reads", linkageName: "proj_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "result", scope: !193, file: !1, line: 245, type: !7)
!196 = !DILocation(line: 241, column: 5, scope: !197)
!197 = distinct !DISubprogram(name: "op_reads_place", linkageName: "op_reads_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !198)
!198 = !{!199}
!199 = !DILocalVariable(name: "result", scope: !197, file: !1, line: 239, type: !7)
!200 = !DILocation(line: 245, column: 5, scope: !193)
!201 = !DILocation(line: 245, scope: !193)
!202 = !DILocation(line: 246, column: 5, scope: !193)
!203 = !DILocation(line: 249, column: 24, scope: !193)
!204 = !DILocation(line: 255, column: 5, scope: !193)
!205 = !DILocation(line: 262, column: 9, scope: !182)
!206 = distinct !DISubprogram(name: "op_reads", linkageName: "op_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = !DILocation(line: 233, column: 13, scope: !206)
!208 = !DILocation(line: 230, column: 13, scope: !206)
!209 = !DILocation(line: 239, column: 5, scope: !197)
!210 = !DILocation(line: 239, scope: !197)
!211 = !DILocation(line: 240, column: 12, scope: !197)
!212 = distinct !DISubprogram(name: "compute_use_def", linkageName: "compute_use_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225}
!214 = !DILocalVariable(name: "num_locals", scope: !212, file: !1, line: 308, type: !7)
!215 = !DILocalVariable(name: "sentinel", scope: !212, file: !1, line: 309, type: !7)
!216 = !DILocalVariable(name: "def_block", scope: !212, file: !1, line: 310, type: !7)
!217 = !DILocalVariable(name: "def_stmt", scope: !212, file: !1, line: 311, type: !7)
!218 = !DILocalVariable(name: "use_count", scope: !212, file: !1, line: 312, type: !7)
!219 = !DILocalVariable(name: "blk", scope: !212, file: !1, line: 319, type: !7)
!220 = !DILocalVariable(name: "blk_stmts", scope: !212, file: !1, line: 321, type: !7)
!221 = !DILocalVariable(name: "stmt", scope: !212, file: !1, line: 323, type: !7)
!222 = !DILocalVariable(name: "kill", scope: !212, file: !1, line: 325, type: !7)
!223 = !DILocalVariable(name: "gen", scope: !212, file: !1, line: 335, type: !7)
!224 = !DILocalVariable(name: "blk_term", scope: !212, file: !1, line: 344, type: !7)
!225 = !DILocalVariable(name: "tgen", scope: !212, file: !1, line: 345, type: !7)
!226 = !DILocation(line: 308, column: 5, scope: !212)
!227 = !DILocation(line: 308, scope: !212)
!228 = !DILocation(line: 309, column: 5, scope: !212)
!229 = !DILocation(line: 309, scope: !212)
!230 = !DILocation(line: 310, column: 5, scope: !212)
!231 = !DILocation(line: 310, scope: !212)
!232 = !DILocation(line: 311, column: 5, scope: !212)
!233 = !DILocation(line: 311, scope: !212)
!234 = !DILocation(line: 312, column: 5, scope: !212)
!235 = !DILocation(line: 312, scope: !212)
!236 = !DILocation(line: 313, column: 5, scope: !212)
!237 = !DILocation(line: 318, column: 5, scope: !212)
!238 = !DILocation(line: 319, column: 9, scope: !212)
!239 = !DILocation(line: 319, scope: !212)
!240 = !DILocation(line: 321, column: 9, scope: !212)
!241 = !DILocation(line: 321, scope: !212)
!242 = !DILocation(line: 322, column: 9, scope: !212)
!243 = !DILocation(line: 348, column: 27, scope: !212)
!244 = !DILocation(line: 353, column: 5, scope: !212)
!245 = !DILocation(line: 323, column: 13, scope: !212)
!246 = !DILocation(line: 323, scope: !212)
!247 = !DILocation(line: 325, column: 13, scope: !212)
!248 = !DILocation(line: 325, scope: !212)
!249 = !DILocation(line: 326, column: 13, scope: !212)
!250 = !DILocation(line: 338, column: 31, scope: !212)
!251 = !DILocation(line: 344, column: 9, scope: !212)
!252 = !DILocation(line: 344, scope: !212)
!253 = !DILocation(line: 345, column: 9, scope: !212)
!254 = !DILocation(line: 345, scope: !212)
!255 = !DILocation(line: 346, column: 9, scope: !212)
!256 = !DILocation(line: 330, column: 34, scope: !212)
!257 = !DILocation(line: 335, column: 13, scope: !212)
!258 = !DILocation(line: 335, scope: !212)
!259 = !DILocation(line: 336, column: 13, scope: !212)
!260 = !DILocation(line: 329, column: 35, scope: !212)
!261 = distinct !DISubprogram(name: "stmt_defs", linkageName: "stmt_defs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!262 = !DILocation(line: 376, column: 13, scope: !261)
!263 = !DILocation(line: 364, column: 13, scope: !261)
!264 = !DILocation(line: 370, column: 13, scope: !261)
!265 = !DILocation(line: 368, column: 17, scope: !261)
!266 = !DILocation(line: 373, column: 13, scope: !261)
!267 = distinct !DISubprogram(name: "stmt_uses", linkageName: "stmt_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !268)
!268 = !{!269, !270, !271}
!269 = !DILocalVariable(name: "result", scope: !267, file: !1, line: 387, type: !7)
!270 = !DILocalVariable(name: "result", scope: !267, file: !1, line: 400, type: !7)
!271 = !DILocalVariable(name: "src", scope: !267, file: !1, line: 402, type: !7)
!272 = !DILocation(line: 405, column: 13, scope: !267)
!273 = !DILocation(line: 384, column: 13, scope: !267)
!274 = !DILocation(line: 387, column: 13, scope: !267)
!275 = !DILocation(line: 387, scope: !267)
!276 = !DILocation(line: 388, column: 13, scope: !267)
!277 = !DILocation(line: 394, column: 13, scope: !267)
!278 = !DILocation(line: 389, column: 24, scope: !267)
!279 = !DILocation(line: 392, column: 24, scope: !267)
!280 = !DILocation(line: 397, column: 13, scope: !267)
!281 = !DILocation(line: 400, column: 13, scope: !267)
!282 = !DILocation(line: 400, scope: !267)
!283 = !DILocation(line: 401, column: 13, scope: !267)
!284 = !DILocation(line: 402, column: 17, scope: !267)
!285 = !DILocation(line: 402, scope: !267)
!286 = !DILocation(line: 403, column: 24, scope: !267)
!287 = distinct !DISubprogram(name: "term_uses", linkageName: "term_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!288 = !DILocation(line: 425, column: 38, scope: !287)
!289 = !DILocation(line: 413, column: 13, scope: !287)
!290 = !DILocation(line: 419, column: 13, scope: !287)
!291 = !DILocation(line: 417, column: 17, scope: !287)
!292 = !DILocation(line: 422, column: 13, scope: !287)
!293 = !DILocation(line: 424, column: 34, scope: !287)
!294 = distinct !DISubprogram(name: "is_live_at_exit", linkageName: "is_live_at_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!295 = !DILocation(line: 435, column: 9, scope: !294)
!296 = !DILocation(line: 437, column: 5, scope: !294)
!297 = distinct !DISubprogram(name: "is_live_at_entry", linkageName: "is_live_at_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!298 = !DILocation(line: 442, column: 9, scope: !297)
!299 = !DILocation(line: 444, column: 5, scope: !297)
!300 = distinct !DISubprogram(name: "is_generated", linkageName: "is_generated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!301 = !DILocation(line: 449, column: 9, scope: !300)
!302 = !DILocation(line: 451, column: 5, scope: !300)
!303 = distinct !DISubprogram(name: "is_killed", linkageName: "is_killed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = !DILocation(line: 456, column: 9, scope: !303)
!305 = !DILocation(line: 458, column: 5, scope: !303)
!306 = distinct !DISubprogram(name: "has_uses", linkageName: "has_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!307 = !DILocation(line: 463, column: 9, scope: !306)
!308 = !DILocation(line: 465, column: 5, scope: !306)
!309 = distinct !DISubprogram(name: "get_use_count", linkageName: "get_use_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!310 = !DILocation(line: 470, column: 9, scope: !309)
!311 = !DILocation(line: 472, column: 5, scope: !309)
!312 = !DILocation(line: 478, column: 33, scope: !125)
!313 = !DILocation(line: 479, column: 31, scope: !125)
!314 = !DILocation(line: 480, column: 31, scope: !125)
!315 = distinct !DISubprogram(name: "set_bool", linkageName: "set_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !316)
!316 = !{!317}
!317 = !DILocalVariable(name: "result", scope: !315, file: !1, line: 502, type: !7)
!318 = !DILocation(line: 502, column: 5, scope: !315)
!319 = !DILocation(line: 502, scope: !315)
!320 = !DILocation(line: 503, column: 5, scope: !315)
!321 = !DILocation(line: 510, column: 5, scope: !315)

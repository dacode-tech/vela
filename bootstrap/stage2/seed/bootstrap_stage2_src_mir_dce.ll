; ModuleID = 'bootstrap/stage2/src/mir/dce.vl'
source_filename = "bootstrap/stage2/src/mir/dce.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define i64 @DceResult.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @DceResult.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DceResult.__field_get_blocks_removed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %blocks_removed = load i64, ptr %f.ptr, align 8
  ret i64 %blocks_removed
}

define i64 @DceResult.__field_set_blocks_removed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DceResult.__field_get_stmts_removed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %stmts_removed = load i64, ptr %f.ptr, align 8
  ret i64 %stmts_removed
}

define i64 @DceResult.__field_set_stmts_removed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @eliminate_dead_code(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %body = alloca i64, align 8
  store i64 %0, ptr %body, align 8
  %cfg = alloca i64, align 8
  store i64 %1, ptr %cfg, align 8
  %liveness = alloca i64, align 8
  store i64 %2, ptr %liveness, align 8
  %blocks_removed = alloca i64, align 8, !dbg !28
  store i64 0, ptr %blocks_removed, align 8, !dbg !28, !tbaa !29
    #dbg_declare(ptr %blocks_removed, !6, !DIExpression(), !33)
  %stmts_removed = alloca i64, align 8, !dbg !34
  store i64 0, ptr %stmts_removed, align 8, !dbg !34, !tbaa !29
    #dbg_declare(ptr %stmts_removed, !8, !DIExpression(), !35)
  %new_blocks = alloca i64, align 8, !dbg !36
  %call = call i64 @List.new(), !dbg !36
  store i64 %call, ptr %new_blocks, align 8, !dbg !36, !tbaa !29
    #dbg_declare(ptr %new_blocks, !9, !DIExpression(), !37)
  %body1 = load i64, ptr %body, align 8, !dbg !38, !tbaa !29
  %call2 = call i64 @MirBody.__field_get_blocks(i64 %body1), !dbg !38
  %body_blocks = alloca i64, align 8, !dbg !38
  store i64 %call2, ptr %body_blocks, align 8, !dbg !38
    #dbg_declare(ptr %body_blocks, !10, !DIExpression(), !39)
  %call3 = call i64 @List.len(i64 %call2), !dbg !40
  %bid = alloca i64, align 8, !dbg !40
  store i64 0, ptr %bid, align 8, !dbg !40
  br label %for.cond, !dbg !40

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !40
  %cmp = icmp slt i64 %i, %call3, !dbg !40
  br i1 %cmp, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !40, !tbaa !29
  %bid5 = load i64, ptr %bid, align 8, !dbg !40, !tbaa !29
  %call6 = call i64 @is_reachable(i64 %cfg4, i64 %bid5), !dbg !40
  %not.cmp = icmp eq i64 %call6, 0, !dbg !40
  %not = zext i1 %not.cmp to i64, !dbg !40
  %cond = trunc i64 %not to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

for.inc:                                          ; preds = %for.end48
  %i.cur62 = load i64, ptr %bid, align 8, !dbg !41
  %i.next63 = add i64 %i.cur62, 1, !dbg !41
  store i64 %i.next63, ptr %bid, align 8, !dbg !41
  br label %for.cond, !dbg !41

for.end:                                          ; preds = %for.cond
  %body64 = load i64, ptr %body, align 8, !dbg !42, !tbaa !29
  %call65 = call i64 @MirBody.__field_get_name(i64 %body64), !dbg !42
  %body_name = alloca i64, align 8, !dbg !42
  store i64 %call65, ptr %body_name, align 8, !dbg !42
    #dbg_declare(ptr %body_name, !20, !DIExpression(), !43)
  %body66 = load i64, ptr %body, align 8, !dbg !44, !tbaa !29
  %call67 = call i64 @MirBody.__field_get_ret_type(i64 %body66), !dbg !44
  %body_ret = alloca i64, align 8, !dbg !44
  store i64 %call67, ptr %body_ret, align 8, !dbg !44
    #dbg_declare(ptr %body_ret, !21, !DIExpression(), !45)
  %result = alloca i64, align 8, !dbg !46
  %call68 = call i64 @new_body(i64 %call65, i64 %call67), !dbg !46
  store i64 %call68, ptr %result, align 8, !dbg !46, !tbaa !29
    #dbg_declare(ptr %result, !22, !DIExpression(), !47)
  %body69 = load i64, ptr %body, align 8, !dbg !48, !tbaa !29
  %call70 = call i64 @MirBody.__field_get_params(i64 %body69), !dbg !48
  %body_params = alloca i64, align 8, !dbg !48
  store i64 %call70, ptr %body_params, align 8, !dbg !48
    #dbg_declare(ptr %body_params, !23, !DIExpression(), !49)
  %body71 = load i64, ptr %body, align 8, !dbg !50, !tbaa !29
  %call72 = call i64 @MirBody.__field_get_locals(i64 %body71), !dbg !50
  %body_locals = alloca i64, align 8, !dbg !50
  store i64 %call72, ptr %body_locals, align 8, !dbg !50
    #dbg_declare(ptr %body_locals, !24, !DIExpression(), !51)
  %result73 = load i64, ptr %result, align 8, !dbg !52, !tbaa !29
  %call74 = call i64 @MirBody.__field_get_params(i64 %result73), !dbg !52
  %result_params = alloca i64, align 8, !dbg !52
  store i64 %call74, ptr %result_params, align 8, !dbg !52
    #dbg_declare(ptr %result_params, !25, !DIExpression(), !53)
  %result75 = load i64, ptr %result, align 8, !dbg !54, !tbaa !29
  %call76 = call i64 @MirBody.__field_get_locals(i64 %result75), !dbg !54
  %result_locals = alloca i64, align 8, !dbg !54
  store i64 %call76, ptr %result_locals, align 8, !dbg !54
    #dbg_declare(ptr %result_locals, !26, !DIExpression(), !55)
  %result77 = load i64, ptr %result, align 8, !dbg !56, !tbaa !29
  %call78 = call i64 @MirBody.__field_get_blocks(i64 %result77), !dbg !56
  %result_blocks = alloca i64, align 8, !dbg !56
  store i64 %call78, ptr %result_blocks, align 8, !dbg !56
    #dbg_declare(ptr %result_blocks, !27, !DIExpression(), !57)
  %call79 = call i64 @List.len(i64 %call70), !dbg !58
  %pi = alloca i64, align 8, !dbg !58
  store i64 0, ptr %pi, align 8, !dbg !58
  br label %for.cond80, !dbg !58

then:                                             ; preds = %for.body
  %blocks_removed7 = load i64, ptr %blocks_removed, align 8, !dbg !59, !tbaa !29
  %add = add i64 %blocks_removed7, 1, !dbg !59
  store i64 %add, ptr %blocks_removed, align 8, !dbg !59, !tbaa !29
  br label %merge, !dbg !60

else:                                             ; preds = %for.body
  br label %merge, !dbg !60

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !60
  %bid8 = load i64, ptr %bid, align 8, !dbg !61, !tbaa !29
  %call9 = call i64 @List.__index(i64 %call2, i64 %bid8), !dbg !61
  %blk = alloca i64, align 8, !dbg !61
  store i64 %call9, ptr %blk, align 8, !dbg !61
    #dbg_declare(ptr %blk, !11, !DIExpression(), !62)
  %call10 = call i64 @MirBlock.__field_get_stmts(i64 %call9), !dbg !63
  %blk_stmts = alloca i64, align 8, !dbg !63
  store i64 %call10, ptr %blk_stmts, align 8, !dbg !63
    #dbg_declare(ptr %blk_stmts, !12, !DIExpression(), !64)
  %call11 = call i64 @MirBlock.__field_get_label(i64 %call9), !dbg !65
  %blk_label = alloca i64, align 8, !dbg !65
  store i64 %call11, ptr %blk_label, align 8, !dbg !65
    #dbg_declare(ptr %blk_label, !13, !DIExpression(), !66)
  %call12 = call i64 @MirBlock.__field_get_terminator(i64 %call9), !dbg !67
  %blk_term = alloca i64, align 8, !dbg !67
  store i64 %call12, ptr %blk_term, align 8, !dbg !67
    #dbg_declare(ptr %blk_term, !14, !DIExpression(), !68)
  %new_stmts = alloca i64, align 8, !dbg !69
  %call13 = call i64 @List.new(), !dbg !69
  store i64 %call13, ptr %new_stmts, align 8, !dbg !69, !tbaa !29
    #dbg_declare(ptr %new_stmts, !15, !DIExpression(), !70)
  %body14 = load i64, ptr %body, align 8, !dbg !71, !tbaa !29
  %call15 = call i64 @MirBody.__field_get_locals(i64 %body14), !dbg !71
  %call16 = call i64 @List.len(i64 %call15), !dbg !71
  %num_locals = alloca i64, align 8, !dbg !71
  store i64 %call16, ptr %num_locals, align 8, !dbg !71
    #dbg_declare(ptr %num_locals, !16, !DIExpression(), !72)
  %call17 = call i64 @List.len(i64 %call10), !dbg !73
  %si = alloca i64, align 8, !dbg !73
  store i64 0, ptr %si, align 8, !dbg !73
  br label %for.cond18, !dbg !73

for.cond18:                                       ; preds = %for.inc20, %merge
  %i22 = load i64, ptr %si, align 8, !dbg !73
  %cmp23 = icmp slt i64 %i22, %call17, !dbg !73
  br i1 %cmp23, label %for.body19, label %for.end21, !dbg !73

for.body19:                                       ; preds = %for.cond18
  %si24 = load i64, ptr %si, align 8, !dbg !74, !tbaa !29
  %call25 = call i64 @List.__index(i64 %call10, i64 %si24), !dbg !74
  %stmt = alloca i64, align 8, !dbg !74
  store i64 %call25, ptr %stmt, align 8, !dbg !74
    #dbg_declare(ptr %stmt, !17, !DIExpression(), !75)
  %bid26 = load i64, ptr %bid, align 8, !dbg !74, !tbaa !29
  %si27 = load i64, ptr %si, align 8, !dbg !74, !tbaa !29
  %liveness28 = load i64, ptr %liveness, align 8, !dbg !74, !tbaa !29
  %call29 = call i64 @is_dead_stmt(i64 %call25, i64 %bid26, i64 %si27, i64 %call10, i64 %call12, i64 %liveness28, i64 %call16), !dbg !74
  %cond30 = trunc i64 %call29 to i1, !dbg !74
  br i1 %cond30, label %then31, label %else32, !dbg !74

for.inc20:                                        ; preds = %merge33
  %i.cur = load i64, ptr %si, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %si, align 8, !dbg !76
  br label %for.cond18, !dbg !76

for.end21:                                        ; preds = %for.cond18
  %new_blk = alloca i64, align 8, !dbg !77
  %bid39 = load i64, ptr %bid, align 8, !dbg !77, !tbaa !29
  %call40 = call i64 @new_block(i64 %bid39, i64 %call11), !dbg !77
  store i64 %call40, ptr %new_blk, align 8, !dbg !77, !tbaa !29
    #dbg_declare(ptr %new_blk, !18, !DIExpression(), !78)
  %new_blk41 = load i64, ptr %new_blk, align 8, !dbg !79, !tbaa !29
  %call42 = call i64 @MirBlock.__field_get_stmts(i64 %new_blk41), !dbg !79
  %new_blk_stmts = alloca i64, align 8, !dbg !79
  store i64 %call42, ptr %new_blk_stmts, align 8, !dbg !79
    #dbg_declare(ptr %new_blk_stmts, !19, !DIExpression(), !80)
  %new_stmts43 = load i64, ptr %new_stmts, align 8, !dbg !41, !tbaa !29
  %call44 = call i64 @List.len(i64 %new_stmts43), !dbg !41
  %nsi = alloca i64, align 8, !dbg !41
  store i64 0, ptr %nsi, align 8, !dbg !41
  br label %for.cond45, !dbg !41

then31:                                           ; preds = %for.body19
  %stmts_removed34 = load i64, ptr %stmts_removed, align 8, !dbg !76, !tbaa !29
  %add35 = add i64 %stmts_removed34, 1, !dbg !76
  store i64 %add35, ptr %stmts_removed, align 8, !dbg !76, !tbaa !29
  br label %merge33, !dbg !76

else32:                                           ; preds = %for.body19
  %new_stmts36 = load i64, ptr %new_stmts, align 8, !dbg !76, !tbaa !29
  %call37 = call i64 @List.push(i64 %new_stmts36, i64 %call25), !dbg !76
  br label %merge33, !dbg !76

merge33:                                          ; preds = %else32, %then31
  %ifval38 = phi i64 [ %add35, %then31 ], [ %call37, %else32 ], !dbg !76
  br label %for.inc20, !dbg !76

for.cond45:                                       ; preds = %for.inc47, %for.end21
  %i49 = load i64, ptr %nsi, align 8, !dbg !41
  %cmp50 = icmp slt i64 %i49, %call44, !dbg !41
  br i1 %cmp50, label %for.body46, label %for.end48, !dbg !41

for.body46:                                       ; preds = %for.cond45
  %new_stmts51 = load i64, ptr %new_stmts, align 8, !dbg !41, !tbaa !29
  %nsi52 = load i64, ptr %nsi, align 8, !dbg !41, !tbaa !29
  %call53 = call i64 @List.__index(i64 %new_stmts51, i64 %nsi52), !dbg !41
  %call54 = call i64 @List.push(i64 %call42, i64 %call53), !dbg !41
  br label %for.inc47, !dbg !41

for.inc47:                                        ; preds = %for.body46
  %i.cur55 = load i64, ptr %nsi, align 8, !dbg !41
  %i.next56 = add i64 %i.cur55, 1, !dbg !41
  store i64 %i.next56, ptr %nsi, align 8, !dbg !41
  br label %for.cond45, !dbg !41

for.end48:                                        ; preds = %for.cond45
  %new_blk57 = load i64, ptr %new_blk, align 8, !dbg !41, !tbaa !29
  %call58 = call i64 @MirBlock.__field_set_terminator(i64 %new_blk57, i64 %call12), !dbg !41
  %new_blocks59 = load i64, ptr %new_blocks, align 8, !dbg !41, !tbaa !29
  %new_blk60 = load i64, ptr %new_blk, align 8, !dbg !41, !tbaa !29
  %call61 = call i64 @List.push(i64 %new_blocks59, i64 %new_blk60), !dbg !41
  br label %for.inc, !dbg !41

for.cond80:                                       ; preds = %for.inc82, %for.end
  %i84 = load i64, ptr %pi, align 8, !dbg !58
  %cmp85 = icmp slt i64 %i84, %call79, !dbg !58
  br i1 %cmp85, label %for.body81, label %for.end83, !dbg !58

for.body81:                                       ; preds = %for.cond80
  %pi86 = load i64, ptr %pi, align 8, !dbg !58, !tbaa !29
  %call87 = call i64 @List.__index(i64 %call70, i64 %pi86), !dbg !58
  %call88 = call i64 @List.push(i64 %call74, i64 %call87), !dbg !58
  br label %for.inc82, !dbg !58

for.inc82:                                        ; preds = %for.body81
  %i.cur89 = load i64, ptr %pi, align 8, !dbg !58
  %i.next90 = add i64 %i.cur89, 1, !dbg !58
  store i64 %i.next90, ptr %pi, align 8, !dbg !58
  br label %for.cond80, !dbg !58

for.end83:                                        ; preds = %for.cond80
  %call91 = call i64 @List.len(i64 %call72), !dbg !81
  %li = alloca i64, align 8, !dbg !81
  store i64 0, ptr %li, align 8, !dbg !81
  br label %for.cond92, !dbg !81

for.cond92:                                       ; preds = %for.inc94, %for.end83
  %i96 = load i64, ptr %li, align 8, !dbg !81
  %cmp97 = icmp slt i64 %i96, %call91, !dbg !81
  br i1 %cmp97, label %for.body93, label %for.end95, !dbg !81

for.body93:                                       ; preds = %for.cond92
  %li98 = load i64, ptr %li, align 8, !dbg !81, !tbaa !29
  %call99 = call i64 @List.__index(i64 %call72, i64 %li98), !dbg !81
  %call100 = call i64 @List.push(i64 %call76, i64 %call99), !dbg !81
  br label %for.inc94, !dbg !81

for.inc94:                                        ; preds = %for.body93
  %i.cur101 = load i64, ptr %li, align 8, !dbg !81
  %i.next102 = add i64 %i.cur101, 1, !dbg !81
  store i64 %i.next102, ptr %li, align 8, !dbg !81
  br label %for.cond92, !dbg !81

for.end95:                                        ; preds = %for.cond92
  %new_blocks103 = load i64, ptr %new_blocks, align 8, !dbg !82, !tbaa !29
  %call104 = call i64 @List.len(i64 %new_blocks103), !dbg !82
  %bi = alloca i64, align 8, !dbg !82
  store i64 0, ptr %bi, align 8, !dbg !82
  br label %for.cond105, !dbg !82

for.cond105:                                      ; preds = %for.inc107, %for.end95
  %i109 = load i64, ptr %bi, align 8, !dbg !82
  %cmp110 = icmp slt i64 %i109, %call104, !dbg !82
  br i1 %cmp110, label %for.body106, label %for.end108, !dbg !82

for.body106:                                      ; preds = %for.cond105
  %new_blocks111 = load i64, ptr %new_blocks, align 8, !dbg !82, !tbaa !29
  %bi112 = load i64, ptr %bi, align 8, !dbg !82, !tbaa !29
  %call113 = call i64 @List.__index(i64 %new_blocks111, i64 %bi112), !dbg !82
  %call114 = call i64 @List.push(i64 %call78, i64 %call113), !dbg !82
  br label %for.inc107, !dbg !82

for.inc107:                                       ; preds = %for.body106
  %i.cur115 = load i64, ptr %bi, align 8, !dbg !82
  %i.next116 = add i64 %i.cur115, 1, !dbg !82
  store i64 %i.next116, ptr %bi, align 8, !dbg !82
  br label %for.cond105, !dbg !82

for.end108:                                       ; preds = %for.cond105
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %result117 = load i64, ptr %result, align 8, !dbg !83, !tbaa !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 %result117, ptr %field, align 8, !dbg !83
  %blocks_removed118 = load i64, ptr %blocks_removed, align 8, !dbg !83, !tbaa !29
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 %blocks_removed118, ptr %field119, align 8, !dbg !83
  %stmts_removed120 = load i64, ptr %stmts_removed, align 8, !dbg !83, !tbaa !29
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 %stmts_removed120, ptr %field121, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !83
  ret i64 %struct.i64, !dbg !83
}

declare i64 @List.new()

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @List.len(i64)

declare i64 @is_reachable(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

declare i64 @MirBlock.__field_get_label(i64)

declare i64 @MirBlock.__field_get_terminator(i64)

declare i64 @MirBody.__field_get_locals(i64)

define internal i64 @is_dead_stmt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !84 {
entry:
  %stmt = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %stmt, align 8, !dbg !83
  %block_id = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %block_id, align 8, !dbg !83
  %si = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %si, align 8, !dbg !83
  %blk_stmts = alloca i64, align 8, !dbg !83
  store i64 %3, ptr %blk_stmts, align 8, !dbg !83
  %term = alloca i64, align 8, !dbg !83
  store i64 %4, ptr %term, align 8, !dbg !83
  %liveness = alloca i64, align 8, !dbg !83
  store i64 %5, ptr %liveness, align 8, !dbg !83
  %num_locals = alloca i64, align 8, !dbg !83
  store i64 %6, ptr %num_locals, align 8, !dbg !83
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !83, !tbaa !29
  %call = call i64 @is_pure_assign(i64 %stmt1), !dbg !83
  %not.cmp = icmp eq i64 %call, 0, !dbg !83
  %not = zext i1 %not.cmp to i64, !dbg !83
  %cond = trunc i64 %not to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  ret i64 0, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %stmt2 = load i64, ptr %stmt, align 8, !dbg !88, !tbaa !29
  %call3 = call i64 @stmt_dest_local(i64 %stmt2), !dbg !88
  %dest = alloca i64, align 8, !dbg !88
  store i64 %call3, ptr %dest, align 8, !dbg !88
    #dbg_declare(ptr %dest, !86, !DIExpression(), !89)
  %ge = icmp sge i64 %call3, 64, !dbg !88
  %ge.i64 = zext i1 %ge to i64, !dbg !88
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !88
  br i1 %cond4, label %then5, label %else6, !dbg !88

then5:                                            ; preds = %merge
  ret i64 0, !dbg !90

else6:                                            ; preds = %merge
  br label %merge7, !dbg !90

merge7:                                           ; preds = %else6
  %liveness8 = load i64, ptr %liveness, align 8, !dbg !90, !tbaa !29
  %block_id9 = load i64, ptr %block_id, align 8, !dbg !90, !tbaa !29
  %call10 = call i64 @is_live_at_exit(i64 %liveness8, i64 %block_id9, i64 %call3), !dbg !90
  %cond11 = trunc i64 %call10 to i1, !dbg !90
  br i1 %cond11, label %then12, label %else13, !dbg !90

then12:                                           ; preds = %merge7
  ret i64 0, !dbg !91

else13:                                           ; preds = %merge7
  br label %merge14, !dbg !91

merge14:                                          ; preds = %else13
  %blk_stmts15 = load i64, ptr %blk_stmts, align 8, !dbg !91, !tbaa !29
  %si16 = load i64, ptr %si, align 8, !dbg !91, !tbaa !29
  %term17 = load i64, ptr %term, align 8, !dbg !91, !tbaa !29
  %num_locals18 = load i64, ptr %num_locals, align 8, !dbg !91, !tbaa !29
  %call19 = call i64 @is_used_after(i64 %blk_stmts15, i64 %si16, i64 %call3, i64 %term17, i64 %num_locals18), !dbg !91
  %cond20 = trunc i64 %call19 to i1, !dbg !91
  br i1 %cond20, label %then21, label %else22, !dbg !91

then21:                                           ; preds = %merge14
  ret i64 0, !dbg !92

else22:                                           ; preds = %merge14
  br label %merge23, !dbg !92

merge23:                                          ; preds = %else22
  ret i64 1, !dbg !93
}

declare i64 @List.push(i64, i64)

declare i64 @new_block(i64, i64)

declare i64 @MirBlock.__field_set_terminator(i64, i64)

declare i64 @MirBody.__field_get_name(i64)

declare i64 @MirBody.__field_get_ret_type(i64)

declare i64 @new_body(i64, i64)

declare i64 @MirBody.__field_get_params(i64)

declare noalias ptr @malloc(i32)

declare i64 @is_pure_assign(i64)

define internal i64 @stmt_dest_local(i64 %0) !dbg !94 {
entry:
  %stmt = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %stmt, align 8, !dbg !98
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !98, !tbaa !29
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !98
  %kind = load i64, ptr %field, align 8, !dbg !98
  %match.res = alloca i64, align 8, !dbg !98
  store i64 0, ptr %match.res, align 8, !dbg !98
  %tag = and i64 %kind, 255, !dbg !98
  %match.cmp = icmp eq i64 %tag, 0, !dbg !98
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !98

match.end:                                        ; preds = %match.next11
  %match.val = load i64, ptr %match.res, align 8, !dbg !104
  ret i64 %match.val, !dbg !104

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !98
  %call = call i64 @AssignMirInstr.__field_get_dest(i64 %payload), !dbg !105
  %a_dest = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %a_dest, align 8, !dbg !105
    #dbg_declare(ptr %a_dest, !96, !DIExpression(), !106)
  %call2 = call i64 @PlaceMirOp.__field_get_projections(i64 %call), !dbg !105
  %call3 = call i64 @List.len(i64 %call2), !dbg !105
  %eq = icmp eq i64 %call3, 0, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !107
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !107

then:                                             ; preds = %match.arm
  %call4 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !108
  ret i64 %call4, !dbg !108

else:                                             ; preds = %match.arm
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  ret i64 64, !dbg !107

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %kind, 8, !dbg !107
  ret i64 64, !dbg !109

match.next7:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !109
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !109

match.arm9:                                       ; preds = %match.next7
  %payload12 = ashr i64 %kind, 8, !dbg !109
  ret i64 64, !dbg !110

match.next11:                                     ; preds = %match.next7
  %match.cmp14 = icmp eq i64 %tag, 3, !dbg !110
  br i1 %match.cmp14, label %match.arm13, label %match.end, !dbg !110

match.arm13:                                      ; preds = %match.next11
  %payload15 = ashr i64 %kind, 8, !dbg !110
  %call16 = call i64 @PhiMirInstr.__field_get_dest(i64 %payload15), !dbg !111
  %p_dest = alloca i64, align 8, !dbg !111
  store i64 %call16, ptr %p_dest, align 8, !dbg !111
    #dbg_declare(ptr %p_dest, !97, !DIExpression(), !112)
  %call17 = call i64 @PlaceMirOp.__field_get_projections(i64 %call16), !dbg !111
  %call18 = call i64 @List.len(i64 %call17), !dbg !111
  %eq19 = icmp eq i64 %call18, 0, !dbg !111
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !111
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !111
  br i1 %cond21, label %then22, label %else23, !dbg !111

then22:                                           ; preds = %match.arm13
  %call25 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call16), !dbg !113
  ret i64 %call25, !dbg !113

else23:                                           ; preds = %match.arm13
  br label %merge24, !dbg !113

merge24:                                          ; preds = %else23
  ret i64 64, !dbg !104
}

declare i64 @is_live_at_exit(i64, i64, i64)

define internal i64 @is_used_after(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !99 {
entry:
  %stmts = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %stmts, align 8, !dbg !93
  %si = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %si, align 8, !dbg !93
  %local = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %local, align 8, !dbg !93
  %term = alloca i64, align 8, !dbg !93
  store i64 %3, ptr %term, align 8, !dbg !93
  %num_locals = alloca i64, align 8, !dbg !93
  store i64 %4, ptr %num_locals, align 8, !dbg !93
  %si1 = load i64, ptr %si, align 8, !dbg !114, !tbaa !29
  %add = add i64 %si1, 1, !dbg !114
  %stmts2 = load i64, ptr %stmts, align 8, !dbg !114, !tbaa !29
  %call = call i64 @List.len(i64 %stmts2), !dbg !114
  %j = alloca i64, align 8, !dbg !114
  store i64 %add, ptr %j, align 8, !dbg !114
  br label %for.cond, !dbg !114

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %j, align 8, !dbg !114
  %cmp = icmp slt i64 %i, %call, !dbg !114
  br i1 %cmp, label %for.body, label %for.end, !dbg !114

for.body:                                         ; preds = %for.cond
  %stmts3 = load i64, ptr %stmts, align 8, !dbg !115, !tbaa !29
  %j4 = load i64, ptr %j, align 8, !dbg !115, !tbaa !29
  %call5 = call i64 @List.__index(i64 %stmts3, i64 %j4), !dbg !115
  %later = alloca i64, align 8, !dbg !115
  store i64 %call5, ptr %later, align 8, !dbg !115
    #dbg_declare(ptr %later, !101, !DIExpression(), !116)
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !117, !tbaa !29
  %call7 = call i64 @stmt_uses(i64 %call5, i64 %num_locals6), !dbg !117
  %reads = alloca i64, align 8, !dbg !117
  store i64 %call7, ptr %reads, align 8, !dbg !117
    #dbg_declare(ptr %reads, !102, !DIExpression(), !118)
  %local8 = load i64, ptr %local, align 8, !dbg !117, !tbaa !29
  %call9 = call i64 @has_bit(i64 %call7, i64 %local8), !dbg !117
  %cond = trunc i64 %call9 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !119
  %i.next = add i64 %i.cur, 1, !dbg !119
  store i64 %i.next, ptr %j, align 8, !dbg !119
  br label %for.cond, !dbg !119

for.end:                                          ; preds = %for.cond
  %term10 = load i64, ptr %term, align 8, !dbg !120, !tbaa !29
  %num_locals11 = load i64, ptr %num_locals, align 8, !dbg !120, !tbaa !29
  %call12 = call i64 @term_uses(i64 %term10, i64 %num_locals11), !dbg !120
  %term_reads = alloca i64, align 8, !dbg !120
  store i64 %call12, ptr %term_reads, align 8, !dbg !120
    #dbg_declare(ptr %term_reads, !103, !DIExpression(), !121)
  %local13 = load i64, ptr %local, align 8, !dbg !120, !tbaa !29
  %call14 = call i64 @has_bit(i64 %call12, i64 %local13), !dbg !120
  %cond15 = trunc i64 %call14 to i1, !dbg !120
  br i1 %cond15, label %then16, label %else17, !dbg !120

then:                                             ; preds = %for.body
  ret i64 1, !dbg !119

else:                                             ; preds = %for.body
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  br label %for.inc, !dbg !119

then16:                                           ; preds = %for.end
  ret i64 1, !dbg !122

else17:                                           ; preds = %for.end
  br label %merge18, !dbg !122

merge18:                                          ; preds = %else17
  ret i64 0, !dbg !98
}

declare i64 @stmt_uses(i64, i64)

declare i64 @has_bit(i64, i64)

declare i64 @term_uses(i64, i64)

declare i64 @AssignMirInstr.__field_get_dest(i64)

declare i64 @PlaceMirOp.__field_get_projections(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @PhiMirInstr.__field_get_dest(i64)

define i64 @run_dce(i64 %0, i64 %1) !dbg !123 {
entry:
  %body = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %body, align 8, !dbg !104
  %cfg = alloca i64, align 8, !dbg !104
  store i64 %1, ptr %cfg, align 8, !dbg !104
  %body1 = load i64, ptr %body, align 8, !dbg !126, !tbaa !29
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !126, !tbaa !29
  %call = call i64 @compute_liveness(i64 %body1, i64 %cfg2), !dbg !126
  %liveness = alloca i64, align 8, !dbg !126
  store i64 %call, ptr %liveness, align 8, !dbg !126
    #dbg_declare(ptr %liveness, !125, !DIExpression(), !127)
  %body3 = load i64, ptr %body, align 8, !dbg !128, !tbaa !29
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !128, !tbaa !29
  %call5 = call i64 @eliminate_dead_code(i64 %body3, i64 %cfg4, i64 %call), !dbg !128
  ret i64 %call5, !dbg !128
}

declare i64 @compute_liveness(i64, i64)

define i64 @had_changes(i64 %0) !dbg !129 {
entry:
  %result = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %result, align 8, !dbg !128
  %result1 = load i64, ptr %result, align 8, !dbg !130, !tbaa !29
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !130
  %blocks_removed = load i64, ptr %field, align 8, !dbg !130
  %gt = icmp sgt i64 %blocks_removed, 0, !dbg !130
  %gt.i64 = zext i1 %gt to i64, !dbg !130
  %or.l = trunc i64 %gt.i64 to i1, !dbg !130
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !130

or.rhs:                                           ; preds = %entry
  %result2 = load i64, ptr %result, align 8, !dbg !130, !tbaa !29
  %s.ptr3 = inttoptr i64 %result2 to ptr, !dbg !130
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !130
  %stmts_removed = load i64, ptr %field4, align 8, !dbg !130
  %gt5 = icmp sgt i64 %stmts_removed, 0, !dbg !130
  %gt.i646 = zext i1 %gt5 to i64, !dbg !130
  br label %or.merge, !dbg !130

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %gt.i646, %or.rhs ], !dbg !130
  ret i64 %or, !dbg !130
}

define i64 @dce_blocks_removed(i64 %0) !dbg !131 {
entry:
  %result = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %result, align 8, !dbg !130
  %result1 = load i64, ptr %result, align 8, !dbg !132, !tbaa !29
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !132
  %blocks_removed = load i64, ptr %field, align 8, !dbg !132
  ret i64 %blocks_removed, !dbg !132
}

define i64 @dce_stmts_removed(i64 %0) !dbg !133 {
entry:
  %result = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %result, align 8, !dbg !132
  %result1 = load i64, ptr %result, align 8, !dbg !134, !tbaa !29
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !134
  %stmts_removed = load i64, ptr %field, align 8, !dbg !134
  ret i64 %stmts_removed, !dbg !134
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/dce.vl", directory: ".")
!2 = distinct !DISubprogram(name: "eliminate_dead_code", linkageName: "eliminate_dead_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27}
!6 = !DILocalVariable(name: "blocks_removed", scope: !2, file: !1, line: 35, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "stmts_removed", scope: !2, file: !1, line: 36, type: !7)
!9 = !DILocalVariable(name: "new_blocks", scope: !2, file: !1, line: 37, type: !7)
!10 = !DILocalVariable(name: "body_blocks", scope: !2, file: !1, line: 38, type: !7)
!11 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 44, type: !7)
!12 = !DILocalVariable(name: "blk_stmts", scope: !2, file: !1, line: 45, type: !7)
!13 = !DILocalVariable(name: "blk_label", scope: !2, file: !1, line: 46, type: !7)
!14 = !DILocalVariable(name: "blk_term", scope: !2, file: !1, line: 47, type: !7)
!15 = !DILocalVariable(name: "new_stmts", scope: !2, file: !1, line: 49, type: !7)
!16 = !DILocalVariable(name: "num_locals", scope: !2, file: !1, line: 50, type: !7)
!17 = !DILocalVariable(name: "stmt", scope: !2, file: !1, line: 52, type: !7)
!18 = !DILocalVariable(name: "new_blk", scope: !2, file: !1, line: 60, type: !7)
!19 = !DILocalVariable(name: "new_blk_stmts", scope: !2, file: !1, line: 61, type: !7)
!20 = !DILocalVariable(name: "body_name", scope: !2, file: !1, line: 69, type: !7)
!21 = !DILocalVariable(name: "body_ret", scope: !2, file: !1, line: 70, type: !7)
!22 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 71, type: !7)
!23 = !DILocalVariable(name: "body_params", scope: !2, file: !1, line: 72, type: !7)
!24 = !DILocalVariable(name: "body_locals", scope: !2, file: !1, line: 73, type: !7)
!25 = !DILocalVariable(name: "result_params", scope: !2, file: !1, line: 74, type: !7)
!26 = !DILocalVariable(name: "result_locals", scope: !2, file: !1, line: 75, type: !7)
!27 = !DILocalVariable(name: "result_blocks", scope: !2, file: !1, line: 76, type: !7)
!28 = !DILocation(line: 35, column: 5, scope: !2)
!29 = !{!30, !30, i64 0}
!30 = !{!"vela_i64", !31, i64 0}
!31 = !{!"omnipotent_char", !32, i64 0}
!32 = !{!"Vela TBAA"}
!33 = !DILocation(line: 35, scope: !2)
!34 = !DILocation(line: 36, column: 5, scope: !2)
!35 = !DILocation(line: 36, scope: !2)
!36 = !DILocation(line: 37, column: 5, scope: !2)
!37 = !DILocation(line: 37, scope: !2)
!38 = !DILocation(line: 38, column: 5, scope: !2)
!39 = !DILocation(line: 38, scope: !2)
!40 = !DILocation(line: 39, column: 5, scope: !2)
!41 = !DILocation(line: 62, column: 9, scope: !2)
!42 = !DILocation(line: 69, column: 5, scope: !2)
!43 = !DILocation(line: 69, scope: !2)
!44 = !DILocation(line: 70, column: 5, scope: !2)
!45 = !DILocation(line: 70, scope: !2)
!46 = !DILocation(line: 71, column: 5, scope: !2)
!47 = !DILocation(line: 71, scope: !2)
!48 = !DILocation(line: 72, column: 5, scope: !2)
!49 = !DILocation(line: 72, scope: !2)
!50 = !DILocation(line: 73, column: 5, scope: !2)
!51 = !DILocation(line: 73, scope: !2)
!52 = !DILocation(line: 74, column: 5, scope: !2)
!53 = !DILocation(line: 74, scope: !2)
!54 = !DILocation(line: 75, column: 5, scope: !2)
!55 = !DILocation(line: 75, scope: !2)
!56 = !DILocation(line: 76, column: 5, scope: !2)
!57 = !DILocation(line: 76, scope: !2)
!58 = !DILocation(line: 77, column: 5, scope: !2)
!59 = !DILocation(line: 41, column: 28, scope: !2)
!60 = !DILocation(line: 42, column: 13, scope: !2)
!61 = !DILocation(line: 44, column: 9, scope: !2)
!62 = !DILocation(line: 44, scope: !2)
!63 = !DILocation(line: 45, column: 9, scope: !2)
!64 = !DILocation(line: 45, scope: !2)
!65 = !DILocation(line: 46, column: 9, scope: !2)
!66 = !DILocation(line: 46, scope: !2)
!67 = !DILocation(line: 47, column: 9, scope: !2)
!68 = !DILocation(line: 47, scope: !2)
!69 = !DILocation(line: 49, column: 9, scope: !2)
!70 = !DILocation(line: 49, scope: !2)
!71 = !DILocation(line: 50, column: 9, scope: !2)
!72 = !DILocation(line: 50, scope: !2)
!73 = !DILocation(line: 51, column: 9, scope: !2)
!74 = !DILocation(line: 52, column: 13, scope: !2)
!75 = !DILocation(line: 52, scope: !2)
!76 = !DILocation(line: 55, column: 31, scope: !2)
!77 = !DILocation(line: 60, column: 9, scope: !2)
!78 = !DILocation(line: 60, scope: !2)
!79 = !DILocation(line: 61, column: 9, scope: !2)
!80 = !DILocation(line: 61, scope: !2)
!81 = !DILocation(line: 80, column: 5, scope: !2)
!82 = !DILocation(line: 83, column: 5, scope: !2)
!83 = !DILocation(line: 86, column: 5, scope: !2)
!84 = distinct !DISubprogram(name: "is_dead_stmt", linkageName: "is_dead_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86}
!86 = !DILocalVariable(name: "dest", scope: !84, file: !1, line: 107, type: !7)
!87 = !DILocation(line: 105, column: 9, scope: !84)
!88 = !DILocation(line: 107, column: 5, scope: !84)
!89 = !DILocation(line: 107, scope: !84)
!90 = !DILocation(line: 109, column: 9, scope: !84)
!91 = !DILocation(line: 112, column: 9, scope: !84)
!92 = !DILocation(line: 116, column: 9, scope: !84)
!93 = !DILocation(line: 118, column: 5, scope: !84)
!94 = distinct !DISubprogram(name: "stmt_dest_local", linkageName: "stmt_dest_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97}
!96 = !DILocalVariable(name: "a_dest", scope: !94, file: !1, line: 142, type: !7)
!97 = !DILocalVariable(name: "p_dest", scope: !94, file: !1, line: 155, type: !7)
!98 = !DILocation(line: 135, column: 5, scope: !99)
!99 = distinct !DISubprogram(name: "is_used_after", linkageName: "is_used_after", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103}
!101 = !DILocalVariable(name: "later", scope: !99, file: !1, line: 125, type: !7)
!102 = !DILocalVariable(name: "reads", scope: !99, file: !1, line: 126, type: !7)
!103 = !DILocalVariable(name: "term_reads", scope: !99, file: !1, line: 131, type: !7)
!104 = !DILocation(line: 159, column: 13, scope: !94)
!105 = !DILocation(line: 142, column: 13, scope: !94)
!106 = !DILocation(line: 142, scope: !94)
!107 = !DILocation(line: 146, column: 13, scope: !94)
!108 = !DILocation(line: 144, column: 17, scope: !94)
!109 = !DILocation(line: 149, column: 13, scope: !94)
!110 = !DILocation(line: 152, column: 13, scope: !94)
!111 = !DILocation(line: 155, column: 13, scope: !94)
!112 = !DILocation(line: 155, scope: !94)
!113 = !DILocation(line: 157, column: 17, scope: !94)
!114 = !DILocation(line: 124, column: 5, scope: !99)
!115 = !DILocation(line: 125, column: 9, scope: !99)
!116 = !DILocation(line: 125, scope: !99)
!117 = !DILocation(line: 126, column: 9, scope: !99)
!118 = !DILocation(line: 126, scope: !99)
!119 = !DILocation(line: 128, column: 13, scope: !99)
!120 = !DILocation(line: 131, column: 5, scope: !99)
!121 = !DILocation(line: 131, scope: !99)
!122 = !DILocation(line: 133, column: 9, scope: !99)
!123 = distinct !DISubprogram(name: "run_dce", linkageName: "run_dce", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "liveness", scope: !123, file: !1, line: 169, type: !7)
!126 = !DILocation(line: 169, column: 5, scope: !123)
!127 = !DILocation(line: 169, scope: !123)
!128 = !DILocation(line: 170, column: 5, scope: !123)
!129 = distinct !DISubprogram(name: "had_changes", linkageName: "had_changes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 178, column: 5, scope: !129)
!131 = distinct !DISubprogram(name: "dce_blocks_removed", linkageName: "dce_blocks_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 182, column: 5, scope: !131)
!133 = distinct !DISubprogram(name: "dce_stmts_removed", linkageName: "dce_stmts_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 186, column: 5, scope: !133)

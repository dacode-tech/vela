; ModuleID = 'bootstrap/stage2/src/mir/dce.vl'
source_filename = "bootstrap/stage2/src/mir/dce.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }

define i64 @DceResult.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @DceResult.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DceResult.__field_get_blocks_removed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %blocks_removed = load i64, ptr %f.ptr, align 8
  ret i64 %blocks_removed
}

define i64 @DceResult.__field_set_blocks_removed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DceResult.__field_get_stmts_removed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %stmts_removed = load i64, ptr %f.ptr, align 8
  ret i64 %stmts_removed
}

define i64 @DceResult.__field_set_stmts_removed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @eliminate_dead_code(ptr %0, ptr %1, ptr %2) !dbg !2 {
entry:
  %body = alloca ptr, align 8
  store ptr %0, ptr %body, align 8
  %cfg = alloca ptr, align 8
  store ptr %1, ptr %cfg, align 8
  %liveness = alloca ptr, align 8
  store ptr %2, ptr %liveness, align 8
  %blocks_removed = alloca i64, align 8, !dbg !28
  store i64 0, ptr %blocks_removed, align 8, !dbg !28
    #dbg_declare(ptr %blocks_removed, !6, !DIExpression(), !29)
  %stmts_removed = alloca i64, align 8, !dbg !30
  store i64 0, ptr %stmts_removed, align 8, !dbg !30
    #dbg_declare(ptr %stmts_removed, !8, !DIExpression(), !31)
  %new_blocks = alloca i64, align 8, !dbg !32
  %call = call i64 @List.new(), !dbg !32
  store i64 %call, ptr %new_blocks, align 8, !dbg !32
    #dbg_declare(ptr %new_blocks, !9, !DIExpression(), !33)
  %body1 = load i64, ptr %body, align 8, !dbg !34
  %call2 = call i64 @MirBody.__field_get_blocks(i64 %body1), !dbg !34
  %body_blocks = alloca i64, align 8, !dbg !34
  store i64 %call2, ptr %body_blocks, align 8, !dbg !34
    #dbg_declare(ptr %body_blocks, !10, !DIExpression(), !35)
  %call3 = call i64 @List.len(i64 %call2), !dbg !36
  %bid = alloca i64, align 8, !dbg !36
  store i64 0, ptr %bid, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !36
  %cmp = icmp slt i64 %i, %call3, !dbg !36
  br i1 %cmp, label %for.body, label %for.end, !dbg !36

for.body:                                         ; preds = %for.cond
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !36
  %bid5 = load i64, ptr %bid, align 8, !dbg !36
  %call6 = call i64 @is_reachable(i64 %cfg4, i64 %bid5), !dbg !36
  %not.cmp = icmp eq i64 %call6, 0, !dbg !36
  %not = zext i1 %not.cmp to i64, !dbg !36
  %cond = trunc i64 %not to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

for.inc:                                          ; preds = %for.end51
  %i.cur65 = load i64, ptr %bid, align 8, !dbg !37
  %i.next66 = add i64 %i.cur65, 1, !dbg !37
  store i64 %i.next66, ptr %bid, align 8, !dbg !37
  br label %for.cond, !dbg !37

for.end:                                          ; preds = %for.cond
  %body67 = load i64, ptr %body, align 8, !dbg !38
  %call68 = call i64 @MirBody.__field_get_name(i64 %body67), !dbg !38
  %body_name = alloca i64, align 8, !dbg !38
  store i64 %call68, ptr %body_name, align 8, !dbg !38
    #dbg_declare(ptr %body_name, !20, !DIExpression(), !39)
  %body69 = load i64, ptr %body, align 8, !dbg !40
  %call70 = call i64 @MirBody.__field_get_ret_type(i64 %body69), !dbg !40
  %body_ret = alloca i64, align 8, !dbg !40
  store i64 %call70, ptr %body_ret, align 8, !dbg !40
    #dbg_declare(ptr %body_ret, !21, !DIExpression(), !41)
  %result = alloca i64, align 8, !dbg !42
  %call71 = call i64 @new_body(i64 %call68, i64 %call70), !dbg !42
  store i64 %call71, ptr %result, align 8, !dbg !42
    #dbg_declare(ptr %result, !22, !DIExpression(), !43)
  %body72 = load i64, ptr %body, align 8, !dbg !44
  %call73 = call i64 @MirBody.__field_get_params(i64 %body72), !dbg !44
  %body_params = alloca i64, align 8, !dbg !44
  store i64 %call73, ptr %body_params, align 8, !dbg !44
    #dbg_declare(ptr %body_params, !23, !DIExpression(), !45)
  %body74 = load i64, ptr %body, align 8, !dbg !46
  %call75 = call i64 @MirBody.__field_get_locals(i64 %body74), !dbg !46
  %body_locals = alloca i64, align 8, !dbg !46
  store i64 %call75, ptr %body_locals, align 8, !dbg !46
    #dbg_declare(ptr %body_locals, !24, !DIExpression(), !47)
  %result76 = load i64, ptr %result, align 8, !dbg !48
  %call77 = call i64 @MirBody.__field_get_params(i64 %result76), !dbg !48
  %result_params = alloca i64, align 8, !dbg !48
  store i64 %call77, ptr %result_params, align 8, !dbg !48
    #dbg_declare(ptr %result_params, !25, !DIExpression(), !49)
  %result78 = load i64, ptr %result, align 8, !dbg !50
  %call79 = call i64 @MirBody.__field_get_locals(i64 %result78), !dbg !50
  %result_locals = alloca i64, align 8, !dbg !50
  store i64 %call79, ptr %result_locals, align 8, !dbg !50
    #dbg_declare(ptr %result_locals, !26, !DIExpression(), !51)
  %result80 = load i64, ptr %result, align 8, !dbg !52
  %call81 = call i64 @MirBody.__field_get_blocks(i64 %result80), !dbg !52
  %result_blocks = alloca i64, align 8, !dbg !52
  store i64 %call81, ptr %result_blocks, align 8, !dbg !52
    #dbg_declare(ptr %result_blocks, !27, !DIExpression(), !53)
  %call82 = call i64 @List.len(i64 %call73), !dbg !54
  %pi = alloca i64, align 8, !dbg !54
  store i64 0, ptr %pi, align 8, !dbg !54
  br label %for.cond83, !dbg !54

then:                                             ; preds = %for.body
  %blocks_removed7 = load i64, ptr %blocks_removed, align 8, !dbg !55
  %add = add i64 %blocks_removed7, 1, !dbg !55
  store i64 %add, ptr %blocks_removed, align 8, !dbg !55
  br label %merge, !dbg !56

else:                                             ; preds = %for.body
  br label %merge, !dbg !56

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !56
  %bid8 = load i64, ptr %bid, align 8, !dbg !57
  %call9 = call i64 @List.__index(i64 %call2, i64 %bid8), !dbg !57
  %blk = alloca i64, align 8, !dbg !57
  store i64 %call9, ptr %blk, align 8, !dbg !57
    #dbg_declare(ptr %blk, !11, !DIExpression(), !58)
  %call10 = call i64 @MirBlock.__field_get_stmts(i64 %call9), !dbg !59
  %blk_stmts = alloca i64, align 8, !dbg !59
  store i64 %call10, ptr %blk_stmts, align 8, !dbg !59
    #dbg_declare(ptr %blk_stmts, !12, !DIExpression(), !60)
  %call11 = call i64 @MirBlock.__field_get_label(i64 %call9), !dbg !61
  %blk_label = alloca i64, align 8, !dbg !61
  store i64 %call11, ptr %blk_label, align 8, !dbg !61
    #dbg_declare(ptr %blk_label, !13, !DIExpression(), !62)
  %call12 = call i64 @MirBlock.__field_get_terminator(i64 %call9), !dbg !63
  %blk_term = alloca i64, align 8, !dbg !63
  store i64 %call12, ptr %blk_term, align 8, !dbg !63
    #dbg_declare(ptr %blk_term, !14, !DIExpression(), !64)
  %new_stmts = alloca i64, align 8, !dbg !65
  %call13 = call i64 @List.new(), !dbg !65
  store i64 %call13, ptr %new_stmts, align 8, !dbg !65
    #dbg_declare(ptr %new_stmts, !15, !DIExpression(), !66)
  %body14 = load i64, ptr %body, align 8, !dbg !67
  %call15 = call i64 @MirBody.__field_get_locals(i64 %body14), !dbg !67
  %call16 = call i64 @List.len(i64 %call15), !dbg !67
  %num_locals = alloca i64, align 8, !dbg !67
  store i64 %call16, ptr %num_locals, align 8, !dbg !67
    #dbg_declare(ptr %num_locals, !16, !DIExpression(), !68)
  %call17 = call i64 @List.len(i64 %call10), !dbg !69
  %si = alloca i64, align 8, !dbg !69
  store i64 0, ptr %si, align 8, !dbg !69
  br label %for.cond18, !dbg !69

for.cond18:                                       ; preds = %for.inc20, %merge
  %i22 = load i64, ptr %si, align 8, !dbg !69
  %cmp23 = icmp slt i64 %i22, %call17, !dbg !69
  br i1 %cmp23, label %for.body19, label %for.end21, !dbg !69

for.body19:                                       ; preds = %for.cond18
  %si24 = load i64, ptr %si, align 8, !dbg !70
  %call25 = call i64 @List.__index(i64 %call10, i64 %si24), !dbg !70
  %stmt = alloca i64, align 8, !dbg !70
  store i64 %call25, ptr %stmt, align 8, !dbg !70
    #dbg_declare(ptr %stmt, !17, !DIExpression(), !71)
  %bid26 = load i64, ptr %bid, align 8, !dbg !70
  %si27 = load i64, ptr %si, align 8, !dbg !70
  %liveness28 = load i64, ptr %liveness, align 8, !dbg !70
  %a.ptr = inttoptr i64 %call25 to ptr, !dbg !70
  %a.ptr29 = inttoptr i64 %call10 to ptr, !dbg !70
  %a.ptr30 = inttoptr i64 %call12 to ptr, !dbg !70
  %a.ptr31 = inttoptr i64 %liveness28 to ptr, !dbg !70
  %call32 = call i1 @is_dead_stmt(ptr %a.ptr, i64 %bid26, i64 %si27, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, i64 %call16), !dbg !70
  %p.nat = zext i1 %call32 to i64, !dbg !70
  %cond33 = trunc i64 %p.nat to i1, !dbg !70
  br i1 %cond33, label %then34, label %else35, !dbg !70

for.inc20:                                        ; preds = %merge36
  %i.cur = load i64, ptr %si, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %si, align 8, !dbg !72
  br label %for.cond18, !dbg !72

for.end21:                                        ; preds = %for.cond18
  %new_blk = alloca i64, align 8, !dbg !73
  %bid42 = load i64, ptr %bid, align 8, !dbg !73
  %call43 = call i64 @new_block(i64 %bid42, i64 %call11), !dbg !73
  store i64 %call43, ptr %new_blk, align 8, !dbg !73
    #dbg_declare(ptr %new_blk, !18, !DIExpression(), !74)
  %new_blk44 = load i64, ptr %new_blk, align 8, !dbg !75
  %call45 = call i64 @MirBlock.__field_get_stmts(i64 %new_blk44), !dbg !75
  %new_blk_stmts = alloca i64, align 8, !dbg !75
  store i64 %call45, ptr %new_blk_stmts, align 8, !dbg !75
    #dbg_declare(ptr %new_blk_stmts, !19, !DIExpression(), !76)
  %new_stmts46 = load i64, ptr %new_stmts, align 8, !dbg !37
  %call47 = call i64 @List.len(i64 %new_stmts46), !dbg !37
  %nsi = alloca i64, align 8, !dbg !37
  store i64 0, ptr %nsi, align 8, !dbg !37
  br label %for.cond48, !dbg !37

then34:                                           ; preds = %for.body19
  %stmts_removed37 = load i64, ptr %stmts_removed, align 8, !dbg !72
  %add38 = add i64 %stmts_removed37, 1, !dbg !72
  store i64 %add38, ptr %stmts_removed, align 8, !dbg !72
  br label %merge36, !dbg !72

else35:                                           ; preds = %for.body19
  %new_stmts39 = load i64, ptr %new_stmts, align 8, !dbg !72
  %call40 = call i64 @List.push(i64 %new_stmts39, i64 %call25), !dbg !72
  br label %merge36, !dbg !72

merge36:                                          ; preds = %else35, %then34
  %ifval41 = phi i64 [ %add38, %then34 ], [ %call40, %else35 ], !dbg !72
  br label %for.inc20, !dbg !72

for.cond48:                                       ; preds = %for.inc50, %for.end21
  %i52 = load i64, ptr %nsi, align 8, !dbg !37
  %cmp53 = icmp slt i64 %i52, %call47, !dbg !37
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !37

for.body49:                                       ; preds = %for.cond48
  %new_stmts54 = load i64, ptr %new_stmts, align 8, !dbg !37
  %nsi55 = load i64, ptr %nsi, align 8, !dbg !37
  %call56 = call i64 @List.__index(i64 %new_stmts54, i64 %nsi55), !dbg !37
  %call57 = call i64 @List.push(i64 %call45, i64 %call56), !dbg !37
  br label %for.inc50, !dbg !37

for.inc50:                                        ; preds = %for.body49
  %i.cur58 = load i64, ptr %nsi, align 8, !dbg !37
  %i.next59 = add i64 %i.cur58, 1, !dbg !37
  store i64 %i.next59, ptr %nsi, align 8, !dbg !37
  br label %for.cond48, !dbg !37

for.end51:                                        ; preds = %for.cond48
  %new_blk60 = load i64, ptr %new_blk, align 8, !dbg !37
  %call61 = call i64 @MirBlock.__field_set_terminator(i64 %new_blk60, i64 %call12), !dbg !37
  %new_blocks62 = load i64, ptr %new_blocks, align 8, !dbg !37
  %new_blk63 = load i64, ptr %new_blk, align 8, !dbg !37
  %call64 = call i64 @List.push(i64 %new_blocks62, i64 %new_blk63), !dbg !37
  br label %for.inc, !dbg !37

for.cond83:                                       ; preds = %for.inc85, %for.end
  %i87 = load i64, ptr %pi, align 8, !dbg !54
  %cmp88 = icmp slt i64 %i87, %call82, !dbg !54
  br i1 %cmp88, label %for.body84, label %for.end86, !dbg !54

for.body84:                                       ; preds = %for.cond83
  %pi89 = load i64, ptr %pi, align 8, !dbg !54
  %call90 = call i64 @List.__index(i64 %call73, i64 %pi89), !dbg !54
  %call91 = call i64 @List.push(i64 %call77, i64 %call90), !dbg !54
  br label %for.inc85, !dbg !54

for.inc85:                                        ; preds = %for.body84
  %i.cur92 = load i64, ptr %pi, align 8, !dbg !54
  %i.next93 = add i64 %i.cur92, 1, !dbg !54
  store i64 %i.next93, ptr %pi, align 8, !dbg !54
  br label %for.cond83, !dbg !54

for.end86:                                        ; preds = %for.cond83
  %call94 = call i64 @List.len(i64 %call75), !dbg !77
  %li = alloca i64, align 8, !dbg !77
  store i64 0, ptr %li, align 8, !dbg !77
  br label %for.cond95, !dbg !77

for.cond95:                                       ; preds = %for.inc97, %for.end86
  %i99 = load i64, ptr %li, align 8, !dbg !77
  %cmp100 = icmp slt i64 %i99, %call94, !dbg !77
  br i1 %cmp100, label %for.body96, label %for.end98, !dbg !77

for.body96:                                       ; preds = %for.cond95
  %li101 = load i64, ptr %li, align 8, !dbg !77
  %call102 = call i64 @List.__index(i64 %call75, i64 %li101), !dbg !77
  %call103 = call i64 @List.push(i64 %call79, i64 %call102), !dbg !77
  br label %for.inc97, !dbg !77

for.inc97:                                        ; preds = %for.body96
  %i.cur104 = load i64, ptr %li, align 8, !dbg !77
  %i.next105 = add i64 %i.cur104, 1, !dbg !77
  store i64 %i.next105, ptr %li, align 8, !dbg !77
  br label %for.cond95, !dbg !77

for.end98:                                        ; preds = %for.cond95
  %new_blocks106 = load i64, ptr %new_blocks, align 8, !dbg !78
  %call107 = call i64 @List.len(i64 %new_blocks106), !dbg !78
  %bi = alloca i64, align 8, !dbg !78
  store i64 0, ptr %bi, align 8, !dbg !78
  br label %for.cond108, !dbg !78

for.cond108:                                      ; preds = %for.inc110, %for.end98
  %i112 = load i64, ptr %bi, align 8, !dbg !78
  %cmp113 = icmp slt i64 %i112, %call107, !dbg !78
  br i1 %cmp113, label %for.body109, label %for.end111, !dbg !78

for.body109:                                      ; preds = %for.cond108
  %new_blocks114 = load i64, ptr %new_blocks, align 8, !dbg !78
  %bi115 = load i64, ptr %bi, align 8, !dbg !78
  %call116 = call i64 @List.__index(i64 %new_blocks114, i64 %bi115), !dbg !78
  %call117 = call i64 @List.push(i64 %call81, i64 %call116), !dbg !78
  br label %for.inc110, !dbg !78

for.inc110:                                       ; preds = %for.body109
  %i.cur118 = load i64, ptr %bi, align 8, !dbg !78
  %i.next119 = add i64 %i.cur118, 1, !dbg !78
  store i64 %i.next119, ptr %bi, align 8, !dbg !78
  br label %for.cond108, !dbg !78

for.end111:                                       ; preds = %for.cond108
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %result120 = load i64, ptr %result, align 8, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 %result120, ptr %field, align 8, !dbg !79
  %blocks_removed121 = load i64, ptr %blocks_removed, align 8, !dbg !79
  %field122 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 %blocks_removed121, ptr %field122, align 8, !dbg !79
  %stmts_removed123 = load i64, ptr %stmts_removed, align 8, !dbg !79
  %field124 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 %stmts_removed123, ptr %field124, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !79
  ret ptr %ret.ptr, !dbg !79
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

define internal i1 @is_dead_stmt(ptr %0, i64 %1, i64 %2, ptr %3, ptr %4, ptr %5, i64 %6) !dbg !80 {
entry:
  %stmt = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %stmt, align 8, !dbg !79
  %block_id = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %block_id, align 8, !dbg !79
  %si = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %si, align 8, !dbg !79
  %blk_stmts = alloca ptr, align 8, !dbg !79
  store ptr %3, ptr %blk_stmts, align 8, !dbg !79
  %term = alloca ptr, align 8, !dbg !79
  store ptr %4, ptr %term, align 8, !dbg !79
  %liveness = alloca ptr, align 8, !dbg !79
  store ptr %5, ptr %liveness, align 8, !dbg !79
  %num_locals = alloca i64, align 8, !dbg !79
  store i64 %6, ptr %num_locals, align 8, !dbg !79
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !79
  %call = call i64 @is_pure_assign(i64 %stmt1), !dbg !79
  %not.cmp = icmp eq i64 %call, 0, !dbg !79
  %not = zext i1 %not.cmp to i64, !dbg !79
  %cond = trunc i64 %not to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i1 false, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %stmt2 = load i64, ptr %stmt, align 8, !dbg !84
  %a.ptr = inttoptr i64 %stmt2 to ptr, !dbg !84
  %call3 = call i64 @stmt_dest_local(ptr %a.ptr), !dbg !84
  %dest = alloca i64, align 8, !dbg !84
  store i64 %call3, ptr %dest, align 8, !dbg !84
    #dbg_declare(ptr %dest, !82, !DIExpression(), !85)
  %ge = icmp sge i64 %call3, 64, !dbg !84
  %ge.i64 = zext i1 %ge to i64, !dbg !84
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !84
  br i1 %cond4, label %then5, label %else6, !dbg !84

then5:                                            ; preds = %merge
  ret i1 false, !dbg !86

else6:                                            ; preds = %merge
  br label %merge7, !dbg !86

merge7:                                           ; preds = %else6
  %liveness8 = load i64, ptr %liveness, align 8, !dbg !86
  %block_id9 = load i64, ptr %block_id, align 8, !dbg !86
  %call10 = call i64 @is_live_at_exit(i64 %liveness8, i64 %block_id9, i64 %call3), !dbg !86
  %cond11 = trunc i64 %call10 to i1, !dbg !86
  br i1 %cond11, label %then12, label %else13, !dbg !86

then12:                                           ; preds = %merge7
  ret i1 false, !dbg !87

else13:                                           ; preds = %merge7
  br label %merge14, !dbg !87

merge14:                                          ; preds = %else13
  %blk_stmts15 = load i64, ptr %blk_stmts, align 8, !dbg !87
  %si16 = load i64, ptr %si, align 8, !dbg !87
  %term17 = load i64, ptr %term, align 8, !dbg !87
  %num_locals18 = load i64, ptr %num_locals, align 8, !dbg !87
  %a.ptr19 = inttoptr i64 %blk_stmts15 to ptr, !dbg !87
  %a.ptr20 = inttoptr i64 %term17 to ptr, !dbg !87
  %call21 = call i1 @is_used_after(ptr %a.ptr19, i64 %si16, i64 %call3, ptr %a.ptr20, i64 %num_locals18), !dbg !87
  %p.nat = zext i1 %call21 to i64, !dbg !87
  %cond22 = trunc i64 %p.nat to i1, !dbg !87
  br i1 %cond22, label %then23, label %else24, !dbg !87

then23:                                           ; preds = %merge14
  ret i1 false, !dbg !88

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !88

merge25:                                          ; preds = %else24
  ret i1 true, !dbg !89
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

define internal i64 @stmt_dest_local(ptr %0) !dbg !90 {
entry:
  %stmt = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %stmt, align 8, !dbg !91
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !91
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !91
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !91
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %is.null = icmp eq i64 %fget, 0, !dbg !91
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !91

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !91
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !91
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !91
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !91
  br label %tag.done, !dbg !91

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !91
  br label %tag.done, !dbg !91

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !91
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !91
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !91
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !91
  %ctag = zext i8 %ctag.i8 to i64, !dbg !91
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !97
  ret i64 %match.val, !dbg !97

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !91
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !91
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !91
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !91
  %fget3 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr2), !dbg !91
  %call = call i64 @List.len(i64 %fget3), !dbg !91
  %eq = icmp eq i64 %call, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @MirInstr.Call(), !dbg !98
  %ctag.ptr8 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr7, i32 0, i32 0, !dbg !98
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !98
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !98
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !98
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !98

then:                                             ; preds = %match.arm
  %xm.ptr4 = inttoptr i64 %payload to ptr, !dbg !99
  %fget5 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr4), !dbg !99
  ret i64 %fget5, !dbg !99

else:                                             ; preds = %match.arm
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  ret i64 64, !dbg !98

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %fget to ptr, !dbg !98
  %pay.ptr14 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr213, i32 0, i32 1, !dbg !98
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !98
  ret i64 64, !dbg !100

match.next12:                                     ; preds = %match.next
  %ctor.ptr17 = call ptr @MirInstr.Drop(), !dbg !100
  %ctag.ptr18 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !100
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !100
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !100
  %match.cmp21 = icmp eq i64 %tag, %ctag20, !dbg !100
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !100

match.arm16:                                      ; preds = %match.next12
  %subj.ptr223 = inttoptr i64 %fget to ptr, !dbg !100
  %pay.ptr24 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr223, i32 0, i32 1, !dbg !100
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !100
  ret i64 64, !dbg !101

match.next22:                                     ; preds = %match.next12
  %ctor.ptr27 = call ptr @MirInstr.Phi(), !dbg !101
  %ctag.ptr28 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr27, i32 0, i32 0, !dbg !101
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !101
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !101
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !101
  br i1 %match.cmp31, label %match.arm26, label %match.end, !dbg !101

match.arm26:                                      ; preds = %match.next22
  %subj.ptr232 = inttoptr i64 %fget to ptr, !dbg !101
  %pay.ptr33 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr232, i32 0, i32 1, !dbg !101
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !101
  %xm.ptr35 = inttoptr i64 %payload34 to ptr, !dbg !101
  %fget36 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr35), !dbg !101
  %call37 = call i64 @List.len(i64 %fget36), !dbg !101
  %eq38 = icmp eq i64 %call37, 0, !dbg !101
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !101
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !101
  br i1 %cond40, label %then41, label %else42, !dbg !101

then41:                                           ; preds = %match.arm26
  %xm.ptr44 = inttoptr i64 %payload34 to ptr, !dbg !102
  %fget45 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr44), !dbg !102
  ret i64 %fget45, !dbg !102

else42:                                           ; preds = %match.arm26
  br label %merge43, !dbg !102

merge43:                                          ; preds = %else42
  ret i64 64, !dbg !97
}

declare i64 @is_live_at_exit(i64, i64, i64)

define internal i1 @is_used_after(ptr %0, i64 %1, i64 %2, ptr %3, i64 %4) !dbg !92 {
entry:
  %stmts = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %stmts, align 8, !dbg !89
  %si = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %si, align 8, !dbg !89
  %local = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %local, align 8, !dbg !89
  %term = alloca ptr, align 8, !dbg !89
  store ptr %3, ptr %term, align 8, !dbg !89
  %num_locals = alloca i64, align 8, !dbg !89
  store i64 %4, ptr %num_locals, align 8, !dbg !89
  %si1 = load i64, ptr %si, align 8, !dbg !103
  %add = add i64 %si1, 1, !dbg !103
  %stmts2 = load i64, ptr %stmts, align 8, !dbg !103
  %call = call i64 @List.len(i64 %stmts2), !dbg !103
  %j = alloca i64, align 8, !dbg !103
  store i64 %add, ptr %j, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %j, align 8, !dbg !103
  %cmp = icmp slt i64 %i, %call, !dbg !103
  br i1 %cmp, label %for.body, label %for.end, !dbg !103

for.body:                                         ; preds = %for.cond
  %stmts3 = load i64, ptr %stmts, align 8, !dbg !104
  %j4 = load i64, ptr %j, align 8, !dbg !104
  %call5 = call i64 @List.__index(i64 %stmts3, i64 %j4), !dbg !104
  %later = alloca i64, align 8, !dbg !104
  store i64 %call5, ptr %later, align 8, !dbg !104
    #dbg_declare(ptr %later, !94, !DIExpression(), !105)
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !106
  %call7 = call i64 @stmt_uses(i64 %call5, i64 %num_locals6), !dbg !106
  %reads = alloca i64, align 8, !dbg !106
  store i64 %call7, ptr %reads, align 8, !dbg !106
    #dbg_declare(ptr %reads, !95, !DIExpression(), !107)
  %local8 = load i64, ptr %local, align 8, !dbg !106
  %call9 = call i64 @has_bit(i64 %call7, i64 %local8), !dbg !106
  %cond = trunc i64 %call9 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !108
  %i.next = add i64 %i.cur, 1, !dbg !108
  store i64 %i.next, ptr %j, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.end:                                          ; preds = %for.cond
  %term10 = load i64, ptr %term, align 8, !dbg !109
  %num_locals11 = load i64, ptr %num_locals, align 8, !dbg !109
  %call12 = call i64 @term_uses(i64 %term10, i64 %num_locals11), !dbg !109
  %term_reads = alloca i64, align 8, !dbg !109
  store i64 %call12, ptr %term_reads, align 8, !dbg !109
    #dbg_declare(ptr %term_reads, !96, !DIExpression(), !110)
  %local13 = load i64, ptr %local, align 8, !dbg !109
  %call14 = call i64 @has_bit(i64 %call12, i64 %local13), !dbg !109
  %cond15 = trunc i64 %call14 to i1, !dbg !109
  br i1 %cond15, label %then16, label %else17, !dbg !109

then:                                             ; preds = %for.body
  ret i1 true, !dbg !108

else:                                             ; preds = %for.body
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  br label %for.inc, !dbg !108

then16:                                           ; preds = %for.end
  ret i1 true, !dbg !111

else17:                                           ; preds = %for.end
  br label %merge18, !dbg !111

merge18:                                          ; preds = %else17
  ret i1 false, !dbg !91
}

declare i64 @stmt_uses(i64, i64)

declare i64 @has_bit(i64, i64)

declare i64 @term_uses(i64, i64)

declare i64 @MirStmt.__field_get_kind(i64)

declare i64 @MirInstr.Assign()

declare i64 @AssignMirInstr.__field_get_dest(i64)

declare i64 @MirInstr.Call()

declare i64 @MirInstr.Drop()

declare i64 @MirInstr.Phi()

declare i64 @PhiMirInstr.__field_get_dest(i64)

define ptr @run_dce(ptr %0, ptr %1) !dbg !112 {
entry:
  %body = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %body, align 8, !dbg !97
  %cfg = alloca ptr, align 8, !dbg !97
  store ptr %1, ptr %cfg, align 8, !dbg !97
  %body1 = load i64, ptr %body, align 8, !dbg !115
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !115
  %call = call i64 @compute_liveness(i64 %body1, i64 %cfg2), !dbg !115
  %liveness = alloca i64, align 8, !dbg !115
  store i64 %call, ptr %liveness, align 8, !dbg !115
    #dbg_declare(ptr %liveness, !114, !DIExpression(), !116)
  %body3 = load i64, ptr %body, align 8, !dbg !117
  %cfg4 = load i64, ptr %cfg, align 8, !dbg !117
  %a.ptr = inttoptr i64 %body3 to ptr, !dbg !117
  %a.ptr5 = inttoptr i64 %cfg4 to ptr, !dbg !117
  %a.ptr6 = inttoptr i64 %call to ptr, !dbg !117
  %call7 = call ptr @eliminate_dead_code(ptr %a.ptr, ptr %a.ptr5, ptr %a.ptr6), !dbg !117
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !117
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !117
  ret ptr %ret.ptr, !dbg !117
}

declare i64 @compute_liveness(i64, i64)

define i1 @had_changes(ptr %0) !dbg !118 {
entry:
  %result = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %result, align 8, !dbg !117
  %result1 = load ptr, ptr %result, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !119
  %blocks_removed = load i64, ptr %field, align 8, !dbg !119
  %gt = icmp sgt i64 %blocks_removed, 0, !dbg !119
  %gt.i64 = zext i1 %gt to i64, !dbg !119
  %or.l = trunc i64 %gt.i64 to i1, !dbg !119
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !119

or.rhs:                                           ; preds = %entry
  %result2 = load ptr, ptr %result, align 8, !dbg !119
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !119
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !119
  %stmts_removed = load i64, ptr %field5, align 8, !dbg !119
  %gt6 = icmp sgt i64 %stmts_removed, 0, !dbg !119
  %gt.i647 = zext i1 %gt6 to i64, !dbg !119
  br label %or.merge, !dbg !119

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %gt.i647, %or.rhs ], !dbg !119
  %r.i1 = trunc i64 %or to i1, !dbg !119
  ret i1 %r.i1, !dbg !119
}

define i64 @dce_blocks_removed(ptr %0) !dbg !120 {
entry:
  %result = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %result, align 8, !dbg !119
  %result1 = load ptr, ptr %result, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !121
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !121
  %blocks_removed = load i64, ptr %field, align 8, !dbg !121
  ret i64 %blocks_removed, !dbg !121
}

define i64 @dce_stmts_removed(ptr %0) !dbg !122 {
entry:
  %result = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %result, align 8, !dbg !121
  %result1 = load ptr, ptr %result, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !123
  %stmts_removed = load i64, ptr %field, align 8, !dbg !123
  ret i64 %stmts_removed, !dbg !123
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
!29 = !DILocation(line: 35, scope: !2)
!30 = !DILocation(line: 36, column: 5, scope: !2)
!31 = !DILocation(line: 36, scope: !2)
!32 = !DILocation(line: 37, column: 5, scope: !2)
!33 = !DILocation(line: 37, scope: !2)
!34 = !DILocation(line: 38, column: 5, scope: !2)
!35 = !DILocation(line: 38, scope: !2)
!36 = !DILocation(line: 39, column: 5, scope: !2)
!37 = !DILocation(line: 62, column: 9, scope: !2)
!38 = !DILocation(line: 69, column: 5, scope: !2)
!39 = !DILocation(line: 69, scope: !2)
!40 = !DILocation(line: 70, column: 5, scope: !2)
!41 = !DILocation(line: 70, scope: !2)
!42 = !DILocation(line: 71, column: 5, scope: !2)
!43 = !DILocation(line: 71, scope: !2)
!44 = !DILocation(line: 72, column: 5, scope: !2)
!45 = !DILocation(line: 72, scope: !2)
!46 = !DILocation(line: 73, column: 5, scope: !2)
!47 = !DILocation(line: 73, scope: !2)
!48 = !DILocation(line: 74, column: 5, scope: !2)
!49 = !DILocation(line: 74, scope: !2)
!50 = !DILocation(line: 75, column: 5, scope: !2)
!51 = !DILocation(line: 75, scope: !2)
!52 = !DILocation(line: 76, column: 5, scope: !2)
!53 = !DILocation(line: 76, scope: !2)
!54 = !DILocation(line: 77, column: 5, scope: !2)
!55 = !DILocation(line: 41, column: 28, scope: !2)
!56 = !DILocation(line: 42, column: 13, scope: !2)
!57 = !DILocation(line: 44, column: 9, scope: !2)
!58 = !DILocation(line: 44, scope: !2)
!59 = !DILocation(line: 45, column: 9, scope: !2)
!60 = !DILocation(line: 45, scope: !2)
!61 = !DILocation(line: 46, column: 9, scope: !2)
!62 = !DILocation(line: 46, scope: !2)
!63 = !DILocation(line: 47, column: 9, scope: !2)
!64 = !DILocation(line: 47, scope: !2)
!65 = !DILocation(line: 49, column: 9, scope: !2)
!66 = !DILocation(line: 49, scope: !2)
!67 = !DILocation(line: 50, column: 9, scope: !2)
!68 = !DILocation(line: 50, scope: !2)
!69 = !DILocation(line: 51, column: 9, scope: !2)
!70 = !DILocation(line: 52, column: 13, scope: !2)
!71 = !DILocation(line: 52, scope: !2)
!72 = !DILocation(line: 55, column: 31, scope: !2)
!73 = !DILocation(line: 60, column: 9, scope: !2)
!74 = !DILocation(line: 60, scope: !2)
!75 = !DILocation(line: 61, column: 9, scope: !2)
!76 = !DILocation(line: 61, scope: !2)
!77 = !DILocation(line: 80, column: 5, scope: !2)
!78 = !DILocation(line: 83, column: 5, scope: !2)
!79 = !DILocation(line: 86, column: 5, scope: !2)
!80 = distinct !DISubprogram(name: "is_dead_stmt", linkageName: "is_dead_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82}
!82 = !DILocalVariable(name: "dest", scope: !80, file: !1, line: 107, type: !7)
!83 = !DILocation(line: 105, column: 9, scope: !80)
!84 = !DILocation(line: 107, column: 5, scope: !80)
!85 = !DILocation(line: 107, scope: !80)
!86 = !DILocation(line: 109, column: 9, scope: !80)
!87 = !DILocation(line: 112, column: 9, scope: !80)
!88 = !DILocation(line: 116, column: 9, scope: !80)
!89 = !DILocation(line: 118, column: 5, scope: !80)
!90 = distinct !DISubprogram(name: "stmt_dest_local", linkageName: "stmt_dest_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 135, column: 5, scope: !92)
!92 = distinct !DISubprogram(name: "is_used_after", linkageName: "is_used_after", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96}
!94 = !DILocalVariable(name: "later", scope: !92, file: !1, line: 125, type: !7)
!95 = !DILocalVariable(name: "reads", scope: !92, file: !1, line: 126, type: !7)
!96 = !DILocalVariable(name: "term_reads", scope: !92, file: !1, line: 131, type: !7)
!97 = !DILocation(line: 156, column: 13, scope: !90)
!98 = !DILocation(line: 144, column: 13, scope: !90)
!99 = !DILocation(line: 142, column: 17, scope: !90)
!100 = !DILocation(line: 147, column: 13, scope: !90)
!101 = !DILocation(line: 150, column: 13, scope: !90)
!102 = !DILocation(line: 154, column: 17, scope: !90)
!103 = !DILocation(line: 124, column: 5, scope: !92)
!104 = !DILocation(line: 125, column: 9, scope: !92)
!105 = !DILocation(line: 125, scope: !92)
!106 = !DILocation(line: 126, column: 9, scope: !92)
!107 = !DILocation(line: 126, scope: !92)
!108 = !DILocation(line: 128, column: 13, scope: !92)
!109 = !DILocation(line: 131, column: 5, scope: !92)
!110 = !DILocation(line: 131, scope: !92)
!111 = !DILocation(line: 133, column: 9, scope: !92)
!112 = distinct !DISubprogram(name: "run_dce", linkageName: "run_dce", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114}
!114 = !DILocalVariable(name: "liveness", scope: !112, file: !1, line: 166, type: !7)
!115 = !DILocation(line: 166, column: 5, scope: !112)
!116 = !DILocation(line: 166, scope: !112)
!117 = !DILocation(line: 167, column: 5, scope: !112)
!118 = distinct !DISubprogram(name: "had_changes", linkageName: "had_changes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 175, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "dce_blocks_removed", linkageName: "dce_blocks_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 179, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "dce_stmts_removed", linkageName: "dce_stmts_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 183, column: 5, scope: !122)

; ModuleID = 'bootstrap/stage2/src/mir/passes.vl'
source_filename = "bootstrap/stage2/src/mir/passes.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirTermKind = type { i8, i64 }

@_pass_borrow_errors = global i64 0
@_pass_lifetime_errors = global i64 0
@_pass_escape_promotable = global i64 0
@_pass_dce_blocks_removed = global i64 0
@_pass_dce_stmts_removed = global i64 0
@_pass_liveness_iters = global i64 0
@_pass_ran = global i64 0
@_pass_total_locals = global i64 0
@_pass_total_blocks = global i64 0
@_pass_scope_violations = global i64 0
@_pass_num_arenas = global i64 0
@_verbose = global i64 0
@.vstr = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"  borrow: conflicting borrows on `\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"` in fn `\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"`\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  escape: `\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.6 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"` escapes in fn `\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"`\00" }>
@.vstr.8 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"  lifetime: arena value stored into non-arena in fn `\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"`\00" }>
@.vstr.10 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"  lifetime: arena-scoped value may outlive scope in fn `\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"`\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arena\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"scratch\00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"temp_arena\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare i1 @str_eq(ptr, ptr)

define void @mir_set_verbose(i1 %0) !dbg !2 {
entry:
  %v = alloca i64, align 8
  %p.nat = zext i1 %0 to i64
  store i64 %p.nat, ptr %v, align 8
  %v1 = load i64, ptr %v, align 8, !dbg !5
  store i64 %v1, ptr @_verbose, align 8, !dbg !5
  ret void, !dbg !5
}

define void @mir_run_passes_with_data(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4, ptr %5, ptr %6, ptr %7, ptr %8, ptr %9, ptr %10, ptr %11) !dbg !6 {
entry:
  %all_stmts = alloca i64, align 8, !dbg !5
  store ptr %0, ptr %all_stmts, align 8, !dbg !5
  %stmt_block_ids = alloca i64, align 8, !dbg !5
  store ptr %1, ptr %stmt_block_ids, align 8, !dbg !5
  %block_terminators = alloca i64, align 8, !dbg !5
  store ptr %2, ptr %block_terminators, align 8, !dbg !5
  %num_blocks = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %num_blocks, align 8, !dbg !5
  %num_locals = alloca i64, align 8, !dbg !5
  store i64 %4, ptr %num_locals, align 8, !dbg !5
  %succ_offsets = alloca i64, align 8, !dbg !5
  store ptr %5, ptr %succ_offsets, align 8, !dbg !5
  %succ_counts = alloca i64, align 8, !dbg !5
  store ptr %6, ptr %succ_counts, align 8, !dbg !5
  %succ_ids = alloca i64, align 8, !dbg !5
  store ptr %7, ptr %succ_ids, align 8, !dbg !5
  %reachable = alloca i64, align 8, !dbg !5
  store ptr %8, ptr %reachable, align 8, !dbg !5
  %rpo_order = alloca i64, align 8, !dbg !5
  store ptr %9, ptr %rpo_order, align 8, !dbg !5
  %fn_name = alloca ptr, align 8, !dbg !5
  store ptr %10, ptr %fn_name, align 8, !dbg !5
  %local_names = alloca i64, align 8, !dbg !5
  store ptr %11, ptr %local_names, align 8, !dbg !5
  store i64 0, ptr @_pass_borrow_errors, align 8, !dbg !64
  store i64 0, ptr @_pass_lifetime_errors, align 8, !dbg !65
  store i64 0, ptr @_pass_escape_promotable, align 8, !dbg !66
  store i64 0, ptr @_pass_dce_blocks_removed, align 8, !dbg !67
  store i64 0, ptr @_pass_dce_stmts_removed, align 8, !dbg !68
  store i64 0, ptr @_pass_liveness_iters, align 8, !dbg !69
  %num_locals1 = load i64, ptr %num_locals, align 8, !dbg !70
  store i64 %num_locals1, ptr @_pass_total_locals, align 8, !dbg !70
  %num_blocks2 = load i64, ptr %num_blocks, align 8, !dbg !71
  store i64 %num_blocks2, ptr @_pass_total_blocks, align 8, !dbg !71
  store i64 0, ptr @_pass_scope_violations, align 8, !dbg !72
  store i64 0, ptr @_pass_num_arenas, align 8, !dbg !73
  %num_blocks3 = load i64, ptr %num_blocks, align 8, !dbg !73
  %eq = icmp eq i64 %num_blocks3, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  store i64 1, ptr @_pass_ran, align 8, !dbg !74
  ret void, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %gen = alloca i64, align 8, !dbg !76
  %call = call i64 @List.new(), !dbg !76
  store i64 %call, ptr %gen, align 8, !dbg !76
    #dbg_declare(ptr %gen, !8, !DIExpression(), !77)
  %kill = alloca i64, align 8, !dbg !78
  %call4 = call i64 @List.new(), !dbg !78
  store i64 %call4, ptr %kill, align 8, !dbg !78
    #dbg_declare(ptr %kill, !10, !DIExpression(), !79)
  %num_blocks5 = load i64, ptr %num_blocks, align 8, !dbg !80
  %bid = alloca i64, align 8, !dbg !80
  store i64 0, ptr %bid, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !80
  %cmp = icmp slt i64 %i, %num_blocks5, !dbg !80
  br i1 %cmp, label %for.body, label %for.end, !dbg !80

for.body:                                         ; preds = %for.cond
  %gen6 = load i64, ptr %gen, align 8, !dbg !80
  %call7 = call i64 @List.push(i64 %gen6, i64 0), !dbg !80
  %kill8 = load i64, ptr %kill, align 8, !dbg !80
  %call9 = call i64 @List.push(i64 %kill8, i64 0), !dbg !80
  br label %for.inc, !dbg !80

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !80
  %i.next = add i64 %i.cur, 1, !dbg !80
  store i64 %i.next, ptr %bid, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.end:                                          ; preds = %for.cond
  %all_stmts10 = load i64, ptr %all_stmts, align 8, !dbg !81
  %call11 = call i64 @List.len(i64 %all_stmts10), !dbg !81
  %si = alloca i64, align 8, !dbg !81
  store i64 0, ptr %si, align 8, !dbg !81
  br label %for.cond12, !dbg !81

for.cond12:                                       ; preds = %for.inc14, %for.end
  %i16 = load i64, ptr %si, align 8, !dbg !81
  %cmp17 = icmp slt i64 %i16, %call11, !dbg !81
  br i1 %cmp17, label %for.body13, label %for.end15, !dbg !81

for.body13:                                       ; preds = %for.cond12
  %stmt_block_ids18 = load i64, ptr %stmt_block_ids, align 8, !dbg !82
  %si19 = load i64, ptr %si, align 8, !dbg !82
  %idx = call i64 @List.__index(i64 %stmt_block_ids18, i64 %si19), !dbg !82
  %bid20 = alloca i64, align 8, !dbg !82
  store i64 %idx, ptr %bid20, align 8, !dbg !82
    #dbg_declare(ptr %bid20, !11, !DIExpression(), !83)
  %num_blocks21 = load i64, ptr %num_blocks, align 8, !dbg !82
  %ge = icmp sge i64 %idx, %num_blocks21, !dbg !82
  %ge.i64 = zext i1 %ge to i64, !dbg !82
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !82
  br i1 %cond22, label %then23, label %else24, !dbg !82

for.inc14:                                        ; preds = %merge25
  %i.cur47 = load i64, ptr %si, align 8, !dbg !84
  %i.next48 = add i64 %i.cur47, 1, !dbg !84
  store i64 %i.next48, ptr %si, align 8, !dbg !84
  br label %for.cond12, !dbg !84

for.end15:                                        ; preds = %for.cond12
  %num_blocks49 = load i64, ptr %num_blocks, align 8, !dbg !85
  %bid50 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %bid50, align 8, !dbg !85
  br label %for.cond51, !dbg !85

then23:                                           ; preds = %for.body13
  br label %merge25, !dbg !86

else24:                                           ; preds = %for.body13
  br label %merge25, !dbg !86

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ 0, %then23 ], [ 0, %else24 ], !dbg !86
  %all_stmts26 = load i64, ptr %all_stmts, align 8, !dbg !87
  %si27 = load i64, ptr %si, align 8, !dbg !87
  %idx28 = call i64 @List.__index(i64 %all_stmts26, i64 %si27), !dbg !87
  %num_locals29 = load i64, ptr %num_locals, align 8, !dbg !87
  %call30 = call i64 @flat_stmt_reads(i64 %idx28, i64 %num_locals29), !dbg !87
  %r = alloca i64, align 8, !dbg !87
  store i64 %call30, ptr %r, align 8, !dbg !87
    #dbg_declare(ptr %r, !12, !DIExpression(), !88)
  %all_stmts31 = load i64, ptr %all_stmts, align 8, !dbg !89
  %si32 = load i64, ptr %si, align 8, !dbg !89
  %idx33 = call i64 @List.__index(i64 %all_stmts31, i64 %si32), !dbg !89
  %num_locals34 = load i64, ptr %num_locals, align 8, !dbg !89
  %call35 = call i64 @flat_stmt_writes(i64 %idx33, i64 %num_locals34), !dbg !89
  %w = alloca i64, align 8, !dbg !89
  store i64 %call35, ptr %w, align 8, !dbg !89
    #dbg_declare(ptr %w, !13, !DIExpression(), !90)
  %kill36 = load i64, ptr %kill, align 8, !dbg !91
  %idx37 = call i64 @List.__index(i64 %kill36, i64 %idx), !dbg !91
  %cur_kill = alloca i64, align 8, !dbg !91
  store i64 %idx37, ptr %cur_kill, align 8, !dbg !91
    #dbg_declare(ptr %cur_kill, !14, !DIExpression(), !92)
  %gen38 = load i64, ptr %gen, align 8, !dbg !93
  %gen39 = load i64, ptr %gen, align 8, !dbg !93
  %idx40 = call i64 @List.__index(i64 %gen39, i64 %idx), !dbg !93
  %and = and i64 %call30, %idx37, !dbg !93
  %xor = xor i64 %call30, %and, !dbg !93
  %or = or i64 %idx40, %xor, !dbg !93
  %num_blocks41 = load i64, ptr %num_blocks, align 8, !dbg !93
  %call42 = call i64 @set_u64(i64 %gen38, i64 %idx, i64 %or, i64 %num_blocks41), !dbg !93
  store i64 %call42, ptr %gen, align 8, !dbg !93
  %kill43 = load i64, ptr %kill, align 8, !dbg !84
  %or44 = or i64 %idx37, %call35, !dbg !84
  %num_blocks45 = load i64, ptr %num_blocks, align 8, !dbg !84
  %call46 = call i64 @set_u64(i64 %kill43, i64 %idx, i64 %or44, i64 %num_blocks45), !dbg !84
  store i64 %call46, ptr %kill, align 8, !dbg !84
  br label %for.inc14, !dbg !84

for.cond51:                                       ; preds = %for.inc53, %for.end15
  %i55 = load i64, ptr %bid50, align 8, !dbg !85
  %cmp56 = icmp slt i64 %i55, %num_blocks49, !dbg !85
  br i1 %cmp56, label %for.body52, label %for.end54, !dbg !85

for.body52:                                       ; preds = %for.cond51
  %block_terminators57 = load i64, ptr %block_terminators, align 8, !dbg !94
  %bid58 = load i64, ptr %bid50, align 8, !dbg !94
  %idx59 = call i64 @List.__index(i64 %block_terminators57, i64 %bid58), !dbg !94
  %num_locals60 = load i64, ptr %num_locals, align 8, !dbg !94
  %call61 = call i64 @flat_term_reads(i64 %idx59, i64 %num_locals60), !dbg !94
  %tr = alloca i64, align 8, !dbg !94
  store i64 %call61, ptr %tr, align 8, !dbg !94
    #dbg_declare(ptr %tr, !15, !DIExpression(), !95)
  %kill62 = load i64, ptr %kill, align 8, !dbg !96
  %bid63 = load i64, ptr %bid50, align 8, !dbg !96
  %idx64 = call i64 @List.__index(i64 %kill62, i64 %bid63), !dbg !96
  %cur_kill65 = alloca i64, align 8, !dbg !96
  store i64 %idx64, ptr %cur_kill65, align 8, !dbg !96
    #dbg_declare(ptr %cur_kill65, !16, !DIExpression(), !97)
  %gen66 = load i64, ptr %gen, align 8, !dbg !98
  %bid67 = load i64, ptr %bid50, align 8, !dbg !98
  %gen68 = load i64, ptr %gen, align 8, !dbg !98
  %bid69 = load i64, ptr %bid50, align 8, !dbg !98
  %idx70 = call i64 @List.__index(i64 %gen68, i64 %bid69), !dbg !98
  %and71 = and i64 %call61, %idx64, !dbg !98
  %xor72 = xor i64 %call61, %and71, !dbg !98
  %or73 = or i64 %idx70, %xor72, !dbg !98
  %num_blocks74 = load i64, ptr %num_blocks, align 8, !dbg !98
  %call75 = call i64 @set_u64(i64 %gen66, i64 %bid67, i64 %or73, i64 %num_blocks74), !dbg !98
  store i64 %call75, ptr %gen, align 8, !dbg !98
  br label %for.inc53, !dbg !98

for.inc53:                                        ; preds = %for.body52
  %i.cur76 = load i64, ptr %bid50, align 8, !dbg !98
  %i.next77 = add i64 %i.cur76, 1, !dbg !98
  store i64 %i.next77, ptr %bid50, align 8, !dbg !98
  br label %for.cond51, !dbg !98

for.end54:                                        ; preds = %for.cond51
  %live_in = alloca i64, align 8, !dbg !99
  %call78 = call i64 @List.new(), !dbg !99
  store i64 %call78, ptr %live_in, align 8, !dbg !99
    #dbg_declare(ptr %live_in, !17, !DIExpression(), !100)
  %live_out = alloca i64, align 8, !dbg !101
  %call79 = call i64 @List.new(), !dbg !101
  store i64 %call79, ptr %live_out, align 8, !dbg !101
    #dbg_declare(ptr %live_out, !18, !DIExpression(), !102)
  %num_blocks80 = load i64, ptr %num_blocks, align 8, !dbg !103
  %bid81 = alloca i64, align 8, !dbg !103
  store i64 0, ptr %bid81, align 8, !dbg !103
  br label %for.cond82, !dbg !103

for.cond82:                                       ; preds = %for.inc84, %for.end54
  %i86 = load i64, ptr %bid81, align 8, !dbg !103
  %cmp87 = icmp slt i64 %i86, %num_blocks80, !dbg !103
  br i1 %cmp87, label %for.body83, label %for.end85, !dbg !103

for.body83:                                       ; preds = %for.cond82
  %live_in88 = load i64, ptr %live_in, align 8, !dbg !103
  %call89 = call i64 @List.push(i64 %live_in88, i64 0), !dbg !103
  %live_out90 = load i64, ptr %live_out, align 8, !dbg !103
  %call91 = call i64 @List.push(i64 %live_out90, i64 0), !dbg !103
  br label %for.inc84, !dbg !103

for.inc84:                                        ; preds = %for.body83
  %i.cur92 = load i64, ptr %bid81, align 8, !dbg !103
  %i.next93 = add i64 %i.cur92, 1, !dbg !103
  store i64 %i.next93, ptr %bid81, align 8, !dbg !103
  br label %for.cond82, !dbg !103

for.end85:                                        ; preds = %for.cond82
  %changed = alloca i64, align 8, !dbg !104
  store i64 1, ptr %changed, align 8, !dbg !104
    #dbg_declare(ptr %changed, !19, !DIExpression(), !105)
  %iters = alloca i64, align 8, !dbg !106
  store i64 0, ptr %iters, align 8, !dbg !106
    #dbg_declare(ptr %iters, !20, !DIExpression(), !107)
  %rpo_order94 = load i64, ptr %rpo_order, align 8, !dbg !108
  %call95 = call i64 @List.len(i64 %rpo_order94), !dbg !108
  %rpo_len = alloca i64, align 8, !dbg !108
  store i64 %call95, ptr %rpo_len, align 8, !dbg !108
    #dbg_declare(ptr %rpo_len, !21, !DIExpression(), !109)
  br label %while.cond, !dbg !110

while.cond:                                       ; preds = %for.end108, %for.end85
  %changed96 = load i64, ptr %changed, align 8, !dbg !110
  %cond97 = trunc i64 %changed96 to i1, !dbg !110
  br i1 %cond97, label %while.body, label %while.end, !dbg !110

while.body:                                       ; preds = %while.cond
  %iters98 = load i64, ptr %iters, align 8, !dbg !110
  %gt = icmp sgt i64 %iters98, 1000, !dbg !110
  %gt.i64 = zext i1 %gt to i64, !dbg !110
  %cond99 = trunc i64 %gt.i64 to i1, !dbg !110
  br i1 %cond99, label %then100, label %else101, !dbg !110

while.end:                                        ; preds = %then100, %while.cond
  %iters178 = load i64, ptr %iters, align 8, !dbg !111
  store i64 %iters178, ptr @_pass_liveness_iters, align 8, !dbg !111
  %dead_blocks = alloca i64, align 8, !dbg !112
  store i64 0, ptr %dead_blocks, align 8, !dbg !112
    #dbg_declare(ptr %dead_blocks, !31, !DIExpression(), !113)
  %num_blocks179 = load i64, ptr %num_blocks, align 8, !dbg !114
  %bid180 = alloca i64, align 8, !dbg !114
  store i64 0, ptr %bid180, align 8, !dbg !114
  br label %for.cond181, !dbg !114

then100:                                          ; preds = %while.body
  br label %while.end, !dbg !115

else101:                                          ; preds = %while.body
  br label %merge102, !dbg !115

merge102:                                         ; preds = %else101, %post.break
  %ifval103 = phi i64 [ 0, %post.break ], [ 0, %else101 ], !dbg !115
  %iters104 = load i64, ptr %iters, align 8, !dbg !116
  %add = add i64 %iters104, 1, !dbg !116
  store i64 %add, ptr %iters, align 8, !dbg !116
  store i64 0, ptr %changed, align 8, !dbg !117
  %ri_plus = alloca i64, align 8, !dbg !118
  store i64 0, ptr %ri_plus, align 8, !dbg !118
  br label %for.cond105, !dbg !118

post.break:                                       ; No predecessors!
  br label %merge102, !dbg !115

for.cond105:                                      ; preds = %for.inc107, %merge102
  %i109 = load i64, ptr %ri_plus, align 8, !dbg !118
  %cmp110 = icmp slt i64 %i109, %call95, !dbg !118
  br i1 %cmp110, label %for.body106, label %for.end108, !dbg !118

for.body106:                                      ; preds = %for.cond105
  %sub = sub i64 %call95, 1, !dbg !119
  %ri_plus111 = load i64, ptr %ri_plus, align 8, !dbg !119
  %sub112 = sub i64 %sub, %ri_plus111, !dbg !119
  %ri = alloca i64, align 8, !dbg !119
  store i64 %sub112, ptr %ri, align 8, !dbg !119
    #dbg_declare(ptr %ri, !22, !DIExpression(), !120)
  %rpo_order113 = load i64, ptr %rpo_order, align 8, !dbg !121
  %idx114 = call i64 @List.__index(i64 %rpo_order113, i64 %sub112), !dbg !121
  %bid115 = alloca i64, align 8, !dbg !121
  store i64 %idx114, ptr %bid115, align 8, !dbg !121
    #dbg_declare(ptr %bid115, !23, !DIExpression(), !122)
  %new_out = alloca i64, align 8, !dbg !123
  store i64 0, ptr %new_out, align 8, !dbg !123
    #dbg_declare(ptr %new_out, !24, !DIExpression(), !124)
  %succ_counts116 = load i64, ptr %succ_counts, align 8, !dbg !125
  %idx117 = call i64 @List.__index(i64 %succ_counts116, i64 %idx114), !dbg !125
  %sc = alloca i64, align 8, !dbg !125
  store i64 %idx117, ptr %sc, align 8, !dbg !125
    #dbg_declare(ptr %sc, !25, !DIExpression(), !126)
  %succ_offsets118 = load i64, ptr %succ_offsets, align 8, !dbg !127
  %idx119 = call i64 @List.__index(i64 %succ_offsets118, i64 %idx114), !dbg !127
  %s_off = alloca i64, align 8, !dbg !127
  store i64 %idx119, ptr %s_off, align 8, !dbg !127
    #dbg_declare(ptr %s_off, !26, !DIExpression(), !128)
  %si120 = alloca i64, align 8, !dbg !129
  store i64 0, ptr %si120, align 8, !dbg !129
  br label %for.cond121, !dbg !129

for.inc107:                                       ; preds = %merge170
  %i.cur176 = load i64, ptr %ri_plus, align 8, !dbg !130
  %i.next177 = add i64 %i.cur176, 1, !dbg !130
  store i64 %i.next177, ptr %ri_plus, align 8, !dbg !130
  br label %for.cond105, !dbg !130

for.end108:                                       ; preds = %for.cond105
  br label %while.cond, !dbg !130

for.cond121:                                      ; preds = %for.inc123, %for.body106
  %i125 = load i64, ptr %si120, align 8, !dbg !129
  %cmp126 = icmp slt i64 %i125, %idx117, !dbg !129
  br i1 %cmp126, label %for.body122, label %for.end124, !dbg !129

for.body122:                                      ; preds = %for.cond121
  %succ_ids127 = load i64, ptr %succ_ids, align 8, !dbg !131
  %si128 = load i64, ptr %si120, align 8, !dbg !131
  %add129 = add i64 %idx119, %si128, !dbg !131
  %idx130 = call i64 @List.__index(i64 %succ_ids127, i64 %add129), !dbg !131
  %succ = alloca i64, align 8, !dbg !131
  store i64 %idx130, ptr %succ, align 8, !dbg !131
    #dbg_declare(ptr %succ, !27, !DIExpression(), !132)
  %num_blocks131 = load i64, ptr %num_blocks, align 8, !dbg !131
  %lt = icmp slt i64 %idx130, %num_blocks131, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond132 = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond132, label %then133, label %else134, !dbg !131

for.inc123:                                       ; preds = %merge135
  %i.cur141 = load i64, ptr %si120, align 8, !dbg !133
  %i.next142 = add i64 %i.cur141, 1, !dbg !133
  store i64 %i.next142, ptr %si120, align 8, !dbg !133
  br label %for.cond121, !dbg !133

for.end124:                                       ; preds = %for.cond121
  %kill143 = load i64, ptr %kill, align 8, !dbg !134
  %idx144 = call i64 @List.__index(i64 %kill143, i64 %idx114), !dbg !134
  %k = alloca i64, align 8, !dbg !134
  store i64 %idx144, ptr %k, align 8, !dbg !134
    #dbg_declare(ptr %k, !28, !DIExpression(), !135)
  %new_out145 = load i64, ptr %new_out, align 8, !dbg !136
  %new_out146 = load i64, ptr %new_out, align 8, !dbg !136
  %and147 = and i64 %new_out146, %idx144, !dbg !136
  %xor148 = xor i64 %new_out145, %and147, !dbg !136
  %diff = alloca i64, align 8, !dbg !136
  store i64 %xor148, ptr %diff, align 8, !dbg !136
    #dbg_declare(ptr %diff, !29, !DIExpression(), !137)
  %gen149 = load i64, ptr %gen, align 8, !dbg !138
  %idx150 = call i64 @List.__index(i64 %gen149, i64 %idx114), !dbg !138
  %or151 = or i64 %idx150, %xor148, !dbg !138
  %new_in = alloca i64, align 8, !dbg !138
  store i64 %or151, ptr %new_in, align 8, !dbg !138
    #dbg_declare(ptr %new_in, !30, !DIExpression(), !139)
  %live_in152 = load i64, ptr %live_in, align 8, !dbg !138
  %idx153 = call i64 @List.__index(i64 %live_in152, i64 %idx114), !dbg !138
  %ne = icmp ne i64 %or151, %idx153, !dbg !138
  %ne.i64 = zext i1 %ne to i64, !dbg !138
  %cond154 = trunc i64 %ne.i64 to i1, !dbg !138
  br i1 %cond154, label %then155, label %else156, !dbg !138

then133:                                          ; preds = %for.body122
  %new_out136 = load i64, ptr %new_out, align 8, !dbg !133
  %live_in137 = load i64, ptr %live_in, align 8, !dbg !133
  %idx138 = call i64 @List.__index(i64 %live_in137, i64 %idx130), !dbg !133
  %or139 = or i64 %new_out136, %idx138, !dbg !133
  store i64 %or139, ptr %new_out, align 8, !dbg !133
  br label %merge135, !dbg !133

else134:                                          ; preds = %for.body122
  br label %merge135, !dbg !133

merge135:                                         ; preds = %else134, %then133
  %ifval140 = phi i64 [ %or139, %then133 ], [ 0, %else134 ], !dbg !133
  br label %for.inc123, !dbg !133

then155:                                          ; preds = %for.end124
  %live_in158 = load i64, ptr %live_in, align 8, !dbg !140
  %num_blocks159 = load i64, ptr %num_blocks, align 8, !dbg !140
  %call160 = call i64 @set_u64(i64 %live_in158, i64 %idx114, i64 %or151, i64 %num_blocks159), !dbg !140
  store i64 %call160, ptr %live_in, align 8, !dbg !140
  store i64 1, ptr %changed, align 8, !dbg !141
  br label %merge157, !dbg !141

else156:                                          ; preds = %for.end124
  br label %merge157, !dbg !141

merge157:                                         ; preds = %else156, %then155
  %ifval161 = phi i64 [ 1, %then155 ], [ 0, %else156 ], !dbg !141
  %new_out162 = load i64, ptr %new_out, align 8, !dbg !141
  %live_out163 = load i64, ptr %live_out, align 8, !dbg !141
  %idx164 = call i64 @List.__index(i64 %live_out163, i64 %idx114), !dbg !141
  %ne165 = icmp ne i64 %new_out162, %idx164, !dbg !141
  %ne.i64166 = zext i1 %ne165 to i64, !dbg !141
  %cond167 = trunc i64 %ne.i64166 to i1, !dbg !141
  br i1 %cond167, label %then168, label %else169, !dbg !141

then168:                                          ; preds = %merge157
  %live_out171 = load i64, ptr %live_out, align 8, !dbg !142
  %new_out172 = load i64, ptr %new_out, align 8, !dbg !142
  %num_blocks173 = load i64, ptr %num_blocks, align 8, !dbg !142
  %call174 = call i64 @set_u64(i64 %live_out171, i64 %idx114, i64 %new_out172, i64 %num_blocks173), !dbg !142
  store i64 %call174, ptr %live_out, align 8, !dbg !142
  store i64 1, ptr %changed, align 8, !dbg !130
  br label %merge170, !dbg !130

else169:                                          ; preds = %merge157
  br label %merge170, !dbg !130

merge170:                                         ; preds = %else169, %then168
  %ifval175 = phi i64 [ 1, %then168 ], [ 0, %else169 ], !dbg !130
  br label %for.inc107, !dbg !130

for.cond181:                                      ; preds = %for.inc183, %while.end
  %i185 = load i64, ptr %bid180, align 8, !dbg !114
  %cmp186 = icmp slt i64 %i185, %num_blocks179, !dbg !114
  br i1 %cmp186, label %for.body182, label %for.end184, !dbg !114

for.body182:                                      ; preds = %for.cond181
  %reachable187 = load i64, ptr %reachable, align 8, !dbg !114
  %bid188 = load i64, ptr %bid180, align 8, !dbg !114
  %idx189 = call i64 @List.__index(i64 %reachable187, i64 %bid188), !dbg !114
  %not.cmp = icmp eq i64 %idx189, 0, !dbg !114
  %not = zext i1 %not.cmp to i64, !dbg !114
  %cond190 = trunc i64 %not to i1, !dbg !114
  br i1 %cond190, label %then191, label %else192, !dbg !114

for.inc183:                                       ; preds = %merge193
  %i.cur197 = load i64, ptr %bid180, align 8, !dbg !143
  %i.next198 = add i64 %i.cur197, 1, !dbg !143
  store i64 %i.next198, ptr %bid180, align 8, !dbg !143
  br label %for.cond181, !dbg !143

for.end184:                                       ; preds = %for.cond181
  %dead_blocks199 = load i64, ptr %dead_blocks, align 8, !dbg !144
  store i64 %dead_blocks199, ptr @_pass_dce_blocks_removed, align 8, !dbg !144
  %total_borrows = alloca i64, align 8, !dbg !145
  store i64 0, ptr %total_borrows, align 8, !dbg !145
    #dbg_declare(ptr %total_borrows, !32, !DIExpression(), !146)
  %total_mut_borrows = alloca i64, align 8, !dbg !147
  store i64 0, ptr %total_mut_borrows, align 8, !dbg !147
    #dbg_declare(ptr %total_mut_borrows, !33, !DIExpression(), !148)
  %borrow_conflicts = alloca i64, align 8, !dbg !149
  store i64 0, ptr %borrow_conflicts, align 8, !dbg !149
    #dbg_declare(ptr %borrow_conflicts, !34, !DIExpression(), !150)
  %shared_mask = alloca i64, align 8, !dbg !151
  store i64 0, ptr %shared_mask, align 8, !dbg !151
    #dbg_declare(ptr %shared_mask, !35, !DIExpression(), !152)
  %mut_mask = alloca i64, align 8, !dbg !153
  store i64 0, ptr %mut_mask, align 8, !dbg !153
    #dbg_declare(ptr %mut_mask, !36, !DIExpression(), !154)
  %num_locals200 = load i64, ptr %num_locals, align 8, !dbg !153
  %le = icmp sle i64 %num_locals200, 64, !dbg !153
  %le.i64 = zext i1 %le to i64, !dbg !153
  %cond201 = trunc i64 %le.i64 to i1, !dbg !153
  br i1 %cond201, label %then202, label %else203, !dbg !153

then191:                                          ; preds = %for.body182
  %dead_blocks194 = load i64, ptr %dead_blocks, align 8, !dbg !143
  %add195 = add i64 %dead_blocks194, 1, !dbg !143
  store i64 %add195, ptr %dead_blocks, align 8, !dbg !143
  br label %merge193, !dbg !143

else192:                                          ; preds = %for.body182
  br label %merge193, !dbg !143

merge193:                                         ; preds = %else192, %then191
  %ifval196 = phi i64 [ %add195, %then191 ], [ 0, %else192 ], !dbg !143
  br label %for.inc183, !dbg !143

then202:                                          ; preds = %for.end184
  %all_stmts205 = load i64, ptr %all_stmts, align 8, !dbg !155
  %call206 = call i64 @List.len(i64 %all_stmts205), !dbg !155
  %si207 = alloca i64, align 8, !dbg !155
  store i64 0, ptr %si207, align 8, !dbg !155
  br label %for.cond208, !dbg !155

else203:                                          ; preds = %for.end184
  br label %merge204, !dbg !156

merge204:                                         ; preds = %else203, %for.end211
  %ifval317 = phi i64 [ 0, %for.end211 ], [ 0, %else203 ], !dbg !156
  %total_mut_borrows318 = load i64, ptr %total_mut_borrows, align 8, !dbg !157
  %shl = shl i64 %total_mut_borrows318, 32, !dbg !157
  %total_borrows319 = load i64, ptr %total_borrows, align 8, !dbg !157
  %and320 = and i64 %total_borrows319, 4294967295, !dbg !157
  %or321 = or i64 %shl, %and320, !dbg !157
  store i64 %or321, ptr @_pass_lifetime_errors, align 8, !dbg !157
  %borrow_conflicts322 = load i64, ptr %borrow_conflicts, align 8, !dbg !157
  %gt323 = icmp sgt i64 %borrow_conflicts322, 0, !dbg !157
  %gt.i64324 = zext i1 %gt323 to i64, !dbg !157
  %and.l = trunc i64 %gt.i64324 to i1, !dbg !157
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !157

for.cond208:                                      ; preds = %for.inc210, %then202
  %i212 = load i64, ptr %si207, align 8, !dbg !155
  %cmp213 = icmp slt i64 %i212, %call206, !dbg !155
  br i1 %cmp213, label %for.body209, label %for.end211, !dbg !155

for.body209:                                      ; preds = %for.cond208
  %stmt_block_ids214 = load i64, ptr %stmt_block_ids, align 8, !dbg !158
  %si215 = load i64, ptr %si207, align 8, !dbg !158
  %idx216 = call i64 @List.__index(i64 %stmt_block_ids214, i64 %si215), !dbg !158
  %sid = alloca i64, align 8, !dbg !158
  store i64 %idx216, ptr %sid, align 8, !dbg !158
    #dbg_declare(ptr %sid, !37, !DIExpression(), !159)
  %num_blocks217 = load i64, ptr %num_blocks, align 8, !dbg !158
  %ge218 = icmp sge i64 %idx216, %num_blocks217, !dbg !158
  %ge.i64219 = zext i1 %ge218 to i64, !dbg !158
  %cond220 = trunc i64 %ge.i64219 to i1, !dbg !158
  br i1 %cond220, label %then221, label %else222, !dbg !158

for.inc210:                                       ; preds = %merge287
  %i.cur315 = load i64, ptr %si207, align 8, !dbg !156
  %i.next316 = add i64 %i.cur315, 1, !dbg !156
  store i64 %i.next316, ptr %si207, align 8, !dbg !156
  br label %for.cond208, !dbg !156

for.end211:                                       ; preds = %for.cond208
  br label %merge204, !dbg !156

then221:                                          ; preds = %for.body209
  br label %merge223, !dbg !160

else222:                                          ; preds = %for.body209
  br label %merge223, !dbg !160

merge223:                                         ; preds = %else222, %then221
  %ifval224 = phi i64 [ 0, %then221 ], [ 0, %else222 ], !dbg !160
  %reachable225 = load i64, ptr %reachable, align 8, !dbg !160
  %idx226 = call i64 @List.__index(i64 %reachable225, i64 %idx216), !dbg !160
  %not.cmp227 = icmp eq i64 %idx226, 0, !dbg !160
  %not228 = zext i1 %not.cmp227 to i64, !dbg !160
  %cond229 = trunc i64 %not228 to i1, !dbg !160
  br i1 %cond229, label %then230, label %else231, !dbg !160

then230:                                          ; preds = %merge223
  br label %merge232, !dbg !161

else231:                                          ; preds = %merge223
  br label %merge232, !dbg !161

merge232:                                         ; preds = %else231, %then230
  %ifval233 = phi i64 [ 0, %then230 ], [ 0, %else231 ], !dbg !161
  %all_stmts234 = load i64, ptr %all_stmts, align 8, !dbg !162
  %si235 = load i64, ptr %si207, align 8, !dbg !162
  %idx236 = call i64 @List.__index(i64 %all_stmts234, i64 %si235), !dbg !162
  %call237 = call i64 @flat_stmt_borrow_count(i64 %idx236), !dbg !162
  %bc = alloca i64, align 8, !dbg !162
  store i64 %call237, ptr %bc, align 8, !dbg !162
    #dbg_declare(ptr %bc, !38, !DIExpression(), !163)
  %all_stmts238 = load i64, ptr %all_stmts, align 8, !dbg !164
  %si239 = load i64, ptr %si207, align 8, !dbg !164
  %idx240 = call i64 @List.__index(i64 %all_stmts238, i64 %si239), !dbg !164
  %call241 = call i64 @flat_stmt_mut_borrow_count(i64 %idx240), !dbg !164
  %mc = alloca i64, align 8, !dbg !164
  store i64 %call241, ptr %mc, align 8, !dbg !164
    #dbg_declare(ptr %mc, !39, !DIExpression(), !165)
  %total_borrows242 = load i64, ptr %total_borrows, align 8, !dbg !166
  %add243 = add i64 %total_borrows242, %call237, !dbg !166
  store i64 %add243, ptr %total_borrows, align 8, !dbg !166
  %total_mut_borrows244 = load i64, ptr %total_mut_borrows, align 8, !dbg !167
  %add245 = add i64 %total_mut_borrows244, %call241, !dbg !167
  store i64 %add245, ptr %total_mut_borrows, align 8, !dbg !167
  %gt246 = icmp sgt i64 %call241, 0, !dbg !167
  %gt.i64247 = zext i1 %gt246 to i64, !dbg !167
  %cond248 = trunc i64 %gt.i64247 to i1, !dbg !167
  br i1 %cond248, label %then249, label %else250, !dbg !167

then249:                                          ; preds = %merge232
  %all_stmts252 = load i64, ptr %all_stmts, align 8, !dbg !168
  %si253 = load i64, ptr %si207, align 8, !dbg !168
  %idx254 = call i64 @List.__index(i64 %all_stmts252, i64 %si253), !dbg !168
  %num_locals255 = load i64, ptr %num_locals, align 8, !dbg !168
  %call256 = call i64 @flat_stmt_writes(i64 %idx254, i64 %num_locals255), !dbg !168
  %writes = alloca i64, align 8, !dbg !168
  store i64 %call256, ptr %writes, align 8, !dbg !168
    #dbg_declare(ptr %writes, !40, !DIExpression(), !169)
  %shared_mask257 = load i64, ptr %shared_mask, align 8, !dbg !168
  %and258 = and i64 %call256, %shared_mask257, !dbg !168
  %ne259 = icmp ne i64 %and258, 0, !dbg !168
  %ne.i64260 = zext i1 %ne259 to i64, !dbg !168
  %cond261 = trunc i64 %ne.i64260 to i1, !dbg !168
  br i1 %cond261, label %then262, label %else263, !dbg !168

else250:                                          ; preds = %merge232
  br label %merge251, !dbg !170

merge251:                                         ; preds = %else250, %merge275
  %ifval281 = phi i64 [ %or280, %merge275 ], [ 0, %else250 ], !dbg !170
  %gt282 = icmp sgt i64 %call237, 0, !dbg !170
  %gt.i64283 = zext i1 %gt282 to i64, !dbg !170
  %cond284 = trunc i64 %gt.i64283 to i1, !dbg !170
  br i1 %cond284, label %then285, label %else286, !dbg !170

then262:                                          ; preds = %then249
  %borrow_conflicts265 = load i64, ptr %borrow_conflicts, align 8, !dbg !171
  %add266 = add i64 %borrow_conflicts265, 1, !dbg !171
  store i64 %add266, ptr %borrow_conflicts, align 8, !dbg !171
  br label %merge264, !dbg !171

else263:                                          ; preds = %then249
  br label %merge264, !dbg !171

merge264:                                         ; preds = %else263, %then262
  %ifval267 = phi i64 [ %add266, %then262 ], [ 0, %else263 ], !dbg !171
  %mut_mask268 = load i64, ptr %mut_mask, align 8, !dbg !171
  %and269 = and i64 %call256, %mut_mask268, !dbg !171
  %ne270 = icmp ne i64 %and269, 0, !dbg !171
  %ne.i64271 = zext i1 %ne270 to i64, !dbg !171
  %cond272 = trunc i64 %ne.i64271 to i1, !dbg !171
  br i1 %cond272, label %then273, label %else274, !dbg !171

then273:                                          ; preds = %merge264
  %borrow_conflicts276 = load i64, ptr %borrow_conflicts, align 8, !dbg !172
  %add277 = add i64 %borrow_conflicts276, 1, !dbg !172
  store i64 %add277, ptr %borrow_conflicts, align 8, !dbg !172
  br label %merge275, !dbg !172

else274:                                          ; preds = %merge264
  br label %merge275, !dbg !172

merge275:                                         ; preds = %else274, %then273
  %ifval278 = phi i64 [ %add277, %then273 ], [ 0, %else274 ], !dbg !172
  %mut_mask279 = load i64, ptr %mut_mask, align 8, !dbg !170
  %or280 = or i64 %mut_mask279, %call256, !dbg !170
  store i64 %or280, ptr %mut_mask, align 8, !dbg !170
  br label %merge251, !dbg !170

then285:                                          ; preds = %merge251
  %eq288 = icmp eq i64 %call241, 0, !dbg !170
  %eq.i64289 = zext i1 %eq288 to i64, !dbg !170
  %cond290 = trunc i64 %eq.i64289 to i1, !dbg !170
  br i1 %cond290, label %then291, label %else292, !dbg !170

else286:                                          ; preds = %merge251
  br label %merge287, !dbg !156

merge287:                                         ; preds = %else286, %merge293
  %ifval314 = phi i64 [ %ifval313, %merge293 ], [ 0, %else286 ], !dbg !156
  br label %for.inc210, !dbg !156

then291:                                          ; preds = %then285
  %all_stmts294 = load i64, ptr %all_stmts, align 8, !dbg !173
  %si295 = load i64, ptr %si207, align 8, !dbg !173
  %idx296 = call i64 @List.__index(i64 %all_stmts294, i64 %si295), !dbg !173
  %num_locals297 = load i64, ptr %num_locals, align 8, !dbg !173
  %call298 = call i64 @flat_stmt_writes(i64 %idx296, i64 %num_locals297), !dbg !173
  %writes299 = alloca i64, align 8, !dbg !173
  store i64 %call298, ptr %writes299, align 8, !dbg !173
    #dbg_declare(ptr %writes299, !41, !DIExpression(), !174)
  %mut_mask300 = load i64, ptr %mut_mask, align 8, !dbg !173
  %and301 = and i64 %call298, %mut_mask300, !dbg !173
  %ne302 = icmp ne i64 %and301, 0, !dbg !173
  %ne.i64303 = zext i1 %ne302 to i64, !dbg !173
  %cond304 = trunc i64 %ne.i64303 to i1, !dbg !173
  br i1 %cond304, label %then305, label %else306, !dbg !173

else292:                                          ; preds = %then285
  br label %merge293, !dbg !156

merge293:                                         ; preds = %else292, %merge307
  %ifval313 = phi i64 [ %or312, %merge307 ], [ 0, %else292 ], !dbg !156
  br label %merge287, !dbg !156

then305:                                          ; preds = %then291
  %borrow_conflicts308 = load i64, ptr %borrow_conflicts, align 8, !dbg !175
  %add309 = add i64 %borrow_conflicts308, 1, !dbg !175
  store i64 %add309, ptr %borrow_conflicts, align 8, !dbg !175
  br label %merge307, !dbg !175

else306:                                          ; preds = %then291
  br label %merge307, !dbg !175

merge307:                                         ; preds = %else306, %then305
  %ifval310 = phi i64 [ %add309, %then305 ], [ 0, %else306 ], !dbg !175
  %shared_mask311 = load i64, ptr %shared_mask, align 8, !dbg !156
  %or312 = or i64 %shared_mask311, %call298, !dbg !156
  store i64 %or312, ptr %shared_mask, align 8, !dbg !156
  br label %merge293, !dbg !156

and.rhs:                                          ; preds = %merge204
  %_verbose = load i64, ptr @_verbose, align 8, !dbg !157
  %and.r = trunc i64 %_verbose to i1, !dbg !157
  br label %and.merge, !dbg !157

and.merge:                                        ; preds = %and.rhs, %merge204
  %and325 = phi i64 [ 0, %merge204 ], [ %_verbose, %and.rhs ], !dbg !157
  %cond326 = trunc i64 %and325 to i1, !dbg !157
  br i1 %cond326, label %then327, label %else328, !dbg !157

then327:                                          ; preds = %and.merge
  %num_locals330 = load i64, ptr %num_locals, align 8, !dbg !176
  %lid = alloca i64, align 8, !dbg !176
  store i64 0, ptr %lid, align 8, !dbg !176
  br label %for.cond331, !dbg !176

else328:                                          ; preds = %and.merge
  br label %merge329, !dbg !177

merge329:                                         ; preds = %else328, %for.end334
  %ifval382 = phi i64 [ 0, %for.end334 ], [ 0, %else328 ], !dbg !177
  %escape_mask = alloca i64, align 8, !dbg !178
  store i64 0, ptr %escape_mask, align 8, !dbg !178
    #dbg_declare(ptr %escape_mask, !46, !DIExpression(), !179)
  %num_locals383 = load i64, ptr %num_locals, align 8, !dbg !178
  %le384 = icmp sle i64 %num_locals383, 64, !dbg !178
  %le.i64385 = zext i1 %le384 to i64, !dbg !178
  %cond386 = trunc i64 %le.i64385 to i1, !dbg !178
  br i1 %cond386, label %then387, label %else388, !dbg !178

for.cond331:                                      ; preds = %for.inc333, %then327
  %i335 = load i64, ptr %lid, align 8, !dbg !176
  %cmp336 = icmp slt i64 %i335, %num_locals330, !dbg !176
  br i1 %cmp336, label %for.body332, label %for.end334, !dbg !176

for.body332:                                      ; preds = %for.cond331
  %lid337 = load i64, ptr %lid, align 8, !dbg !176
  %ge338 = icmp sge i64 %lid337, 64, !dbg !176
  %ge.i64339 = zext i1 %ge338 to i64, !dbg !176
  %cond340 = trunc i64 %ge.i64339 to i1, !dbg !176
  br i1 %cond340, label %then341, label %else342, !dbg !176

for.inc333:                                       ; preds = %merge363
  %i.cur380 = load i64, ptr %lid, align 8, !dbg !177
  %i.next381 = add i64 %i.cur380, 1, !dbg !177
  store i64 %i.next381, ptr %lid, align 8, !dbg !177
  br label %for.cond331, !dbg !177

for.end334:                                       ; preds = %for.cond331
  br label %merge329, !dbg !177

then341:                                          ; preds = %for.body332
  br label %merge343, !dbg !180

else342:                                          ; preds = %for.body332
  br label %merge343, !dbg !180

merge343:                                         ; preds = %else342, %then341
  %ifval344 = phi i64 [ 0, %then341 ], [ 0, %else342 ], !dbg !180
  %one = alloca i64, align 8, !dbg !181
  store i64 1, ptr %one, align 8, !dbg !181
    #dbg_declare(ptr %one, !42, !DIExpression(), !182)
  %lid345 = load i64, ptr %lid, align 8, !dbg !183
  %shl346 = shl i64 1, %lid345, !dbg !183
  %lbit = alloca i64, align 8, !dbg !183
  store i64 %shl346, ptr %lbit, align 8, !dbg !183
    #dbg_declare(ptr %lbit, !43, !DIExpression(), !184)
  %shared_mask347 = load i64, ptr %shared_mask, align 8, !dbg !185
  %and348 = and i64 %shared_mask347, %shl346, !dbg !185
  %ne349 = icmp ne i64 %and348, 0, !dbg !185
  %ne.i64350 = zext i1 %ne349 to i64, !dbg !185
  %has_shared = alloca i64, align 8, !dbg !185
  store i64 %ne.i64350, ptr %has_shared, align 8, !dbg !185
    #dbg_declare(ptr %has_shared, !44, !DIExpression(), !186)
  %mut_mask351 = load i64, ptr %mut_mask, align 8, !dbg !177
  %and352 = and i64 %mut_mask351, %shl346, !dbg !177
  %ne353 = icmp ne i64 %and352, 0, !dbg !177
  %ne.i64354 = zext i1 %ne353 to i64, !dbg !177
  %has_mut = alloca i64, align 8, !dbg !177
  store i64 %ne.i64354, ptr %has_mut, align 8, !dbg !177
    #dbg_declare(ptr %has_mut, !45, !DIExpression(), !187)
  %and.l355 = trunc i64 %ne.i64350 to i1, !dbg !177
  br i1 %and.l355, label %and.rhs356, label %and.merge357, !dbg !177

and.rhs356:                                       ; preds = %merge343
  %and.r358 = trunc i64 %ne.i64354 to i1, !dbg !177
  br label %and.merge357, !dbg !177

and.merge357:                                     ; preds = %and.rhs356, %merge343
  %and359 = phi i64 [ 0, %merge343 ], [ %ne.i64354, %and.rhs356 ], !dbg !177
  %cond360 = trunc i64 %and359 to i1, !dbg !177
  br i1 %cond360, label %then361, label %else362, !dbg !177

then361:                                          ; preds = %and.merge357
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !177
  %lid364 = load i64, ptr %lid, align 8, !dbg !177
  %local_names365 = load i64, ptr %local_names, align 8, !dbg !177
  %call366 = call i64 @List.len(i64 %local_names365), !dbg !177
  %lt367 = icmp slt i64 %lid364, %call366, !dbg !177
  %lt.i64368 = zext i1 %lt367 to i64, !dbg !177
  %cond369 = trunc i64 %lt.i64368 to i1, !dbg !177
  br i1 %cond369, label %then370, label %else371, !dbg !177

else362:                                          ; preds = %and.merge357
  br label %merge363, !dbg !177

merge363:                                         ; preds = %else362, %merge372
  %ifval379 = phi i64 [ 0, %merge372 ], [ 0, %else362 ], !dbg !177
  br label %for.inc333, !dbg !177

then370:                                          ; preds = %then361
  %local_names373 = load i64, ptr %local_names, align 8, !dbg !177
  %lid374 = load i64, ptr %lid, align 8, !dbg !177
  %idx375 = call i64 @List.__index(i64 %local_names373, i64 %lid374), !dbg !177
  %a.ptr = inttoptr i64 %idx375 to ptr, !dbg !177
  call void @eprint(ptr %a.ptr), !dbg !177
  br label %merge372, !dbg !177

else371:                                          ; preds = %then361
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !177
  br label %merge372, !dbg !177

merge372:                                         ; preds = %else371, %then370
  %ifval376 = phi i64 [ 0, %then370 ], [ 0, %else371 ], !dbg !177
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !177
  %fn_name377 = load ptr, ptr %fn_name, align 8, !dbg !177
  %v.i64 = ptrtoint ptr %fn_name377 to i64, !dbg !177
  %a.ptr378 = inttoptr i64 %v.i64 to ptr, !dbg !177
  call void @eprint(ptr %a.ptr378), !dbg !177
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !177
  br label %merge363, !dbg !177

then387:                                          ; preds = %merge329
  %all_stmts390 = load i64, ptr %all_stmts, align 8, !dbg !188
  %call391 = call i64 @List.len(i64 %all_stmts390), !dbg !188
  %si392 = alloca i64, align 8, !dbg !188
  store i64 0, ptr %si392, align 8, !dbg !188
  br label %for.cond393, !dbg !188

else388:                                          ; preds = %merge329
  br label %merge389, !dbg !189

merge389:                                         ; preds = %else388, %for.end434
  %ifval456 = phi i64 [ 0, %for.end434 ], [ 0, %else388 ], !dbg !189
  %escape_count = alloca i64, align 8, !dbg !190
  store i64 0, ptr %escape_count, align 8, !dbg !190
    #dbg_declare(ptr %escape_count, !48, !DIExpression(), !191)
  %local_mask = alloca i64, align 8, !dbg !192
  %escape_mask457 = load i64, ptr %escape_mask, align 8, !dbg !192
  store i64 %escape_mask457, ptr %local_mask, align 8, !dbg !192
    #dbg_declare(ptr %local_mask, !49, !DIExpression(), !193)
  br label %while.cond458, !dbg !194

for.cond393:                                      ; preds = %for.inc395, %then387
  %i397 = load i64, ptr %si392, align 8, !dbg !188
  %cmp398 = icmp slt i64 %i397, %call391, !dbg !188
  br i1 %cmp398, label %for.body394, label %for.end396, !dbg !188

for.body394:                                      ; preds = %for.cond393
  %stmt_block_ids399 = load i64, ptr %stmt_block_ids, align 8, !dbg !195
  %si400 = load i64, ptr %si392, align 8, !dbg !195
  %idx401 = call i64 @List.__index(i64 %stmt_block_ids399, i64 %si400), !dbg !195
  %sid402 = alloca i64, align 8, !dbg !195
  store i64 %idx401, ptr %sid402, align 8, !dbg !195
    #dbg_declare(ptr %sid402, !47, !DIExpression(), !196)
  %num_blocks403 = load i64, ptr %num_blocks, align 8, !dbg !195
  %ge404 = icmp sge i64 %idx401, %num_blocks403, !dbg !195
  %ge.i64405 = zext i1 %ge404 to i64, !dbg !195
  %cond406 = trunc i64 %ge.i64405 to i1, !dbg !195
  br i1 %cond406, label %then407, label %else408, !dbg !195

for.inc395:                                       ; preds = %merge418
  %i.cur427 = load i64, ptr %si392, align 8, !dbg !197
  %i.next428 = add i64 %i.cur427, 1, !dbg !197
  store i64 %i.next428, ptr %si392, align 8, !dbg !197
  br label %for.cond393, !dbg !197

for.end396:                                       ; preds = %for.cond393
  %num_blocks429 = load i64, ptr %num_blocks, align 8, !dbg !198
  %bid430 = alloca i64, align 8, !dbg !198
  store i64 0, ptr %bid430, align 8, !dbg !198
  br label %for.cond431, !dbg !198

then407:                                          ; preds = %for.body394
  br label %merge409, !dbg !199

else408:                                          ; preds = %for.body394
  br label %merge409, !dbg !199

merge409:                                         ; preds = %else408, %then407
  %ifval410 = phi i64 [ 0, %then407 ], [ 0, %else408 ], !dbg !199
  %reachable411 = load i64, ptr %reachable, align 8, !dbg !199
  %idx412 = call i64 @List.__index(i64 %reachable411, i64 %idx401), !dbg !199
  %not.cmp413 = icmp eq i64 %idx412, 0, !dbg !199
  %not414 = zext i1 %not.cmp413 to i64, !dbg !199
  %cond415 = trunc i64 %not414 to i1, !dbg !199
  br i1 %cond415, label %then416, label %else417, !dbg !199

then416:                                          ; preds = %merge409
  br label %merge418, !dbg !200

else417:                                          ; preds = %merge409
  br label %merge418, !dbg !200

merge418:                                         ; preds = %else417, %then416
  %ifval419 = phi i64 [ 0, %then416 ], [ 0, %else417 ], !dbg !200
  %escape_mask420 = load i64, ptr %escape_mask, align 8, !dbg !197
  %all_stmts421 = load i64, ptr %all_stmts, align 8, !dbg !197
  %si422 = load i64, ptr %si392, align 8, !dbg !197
  %idx423 = call i64 @List.__index(i64 %all_stmts421, i64 %si422), !dbg !197
  %num_locals424 = load i64, ptr %num_locals, align 8, !dbg !197
  %call425 = call i64 @flat_stmt_arg_escapes(i64 %idx423, i64 %num_locals424), !dbg !197
  %or426 = or i64 %escape_mask420, %call425, !dbg !197
  store i64 %or426, ptr %escape_mask, align 8, !dbg !197
  br label %for.inc395, !dbg !197

for.cond431:                                      ; preds = %for.inc433, %for.end396
  %i435 = load i64, ptr %bid430, align 8, !dbg !198
  %cmp436 = icmp slt i64 %i435, %num_blocks429, !dbg !198
  br i1 %cmp436, label %for.body432, label %for.end434, !dbg !198

for.body432:                                      ; preds = %for.cond431
  %reachable437 = load i64, ptr %reachable, align 8, !dbg !198
  %bid438 = load i64, ptr %bid430, align 8, !dbg !198
  %idx439 = call i64 @List.__index(i64 %reachable437, i64 %bid438), !dbg !198
  %not.cmp440 = icmp eq i64 %idx439, 0, !dbg !198
  %not441 = zext i1 %not.cmp440 to i64, !dbg !198
  %cond442 = trunc i64 %not441 to i1, !dbg !198
  br i1 %cond442, label %then443, label %else444, !dbg !198

for.inc433:                                       ; preds = %merge445
  %i.cur454 = load i64, ptr %bid430, align 8, !dbg !189
  %i.next455 = add i64 %i.cur454, 1, !dbg !189
  store i64 %i.next455, ptr %bid430, align 8, !dbg !189
  br label %for.cond431, !dbg !189

for.end434:                                       ; preds = %for.cond431
  br label %merge389, !dbg !189

then443:                                          ; preds = %for.body432
  br label %merge445, !dbg !201

else444:                                          ; preds = %for.body432
  br label %merge445, !dbg !201

merge445:                                         ; preds = %else444, %then443
  %ifval446 = phi i64 [ 0, %then443 ], [ 0, %else444 ], !dbg !201
  %escape_mask447 = load i64, ptr %escape_mask, align 8, !dbg !189
  %block_terminators448 = load i64, ptr %block_terminators, align 8, !dbg !189
  %bid449 = load i64, ptr %bid430, align 8, !dbg !189
  %idx450 = call i64 @List.__index(i64 %block_terminators448, i64 %bid449), !dbg !189
  %num_locals451 = load i64, ptr %num_locals, align 8, !dbg !189
  %call452 = call i64 @flat_term_return_escapes(i64 %idx450, i64 %num_locals451), !dbg !189
  %or453 = or i64 %escape_mask447, %call452, !dbg !189
  store i64 %or453, ptr %escape_mask, align 8, !dbg !189
  br label %for.inc433, !dbg !189

while.cond458:                                    ; preds = %while.body459, %merge389
  %local_mask461 = load i64, ptr %local_mask, align 8, !dbg !194
  %ne462 = icmp ne i64 %local_mask461, 0, !dbg !194
  %ne.i64463 = zext i1 %ne462 to i64, !dbg !194
  %cond464 = trunc i64 %ne.i64463 to i1, !dbg !194
  br i1 %cond464, label %while.body459, label %while.end460, !dbg !194

while.body459:                                    ; preds = %while.cond458
  %escape_count465 = load i64, ptr %escape_count, align 8, !dbg !202
  %add466 = add i64 %escape_count465, 1, !dbg !202
  store i64 %add466, ptr %escape_count, align 8, !dbg !202
  %local_mask467 = load i64, ptr %local_mask, align 8, !dbg !203
  %local_mask468 = load i64, ptr %local_mask, align 8, !dbg !203
  %sub469 = sub i64 %local_mask468, 1, !dbg !203
  %and470 = and i64 %local_mask467, %sub469, !dbg !203
  store i64 %and470, ptr %local_mask, align 8, !dbg !203
  br label %while.cond458, !dbg !203

while.end460:                                     ; preds = %while.cond458
  %num_locals471 = load i64, ptr %num_locals, align 8, !dbg !204
  %escape_count472 = load i64, ptr %escape_count, align 8, !dbg !204
  %sub473 = sub i64 %num_locals471, %escape_count472, !dbg !204
  %promotable = alloca i64, align 8, !dbg !204
  store i64 %sub473, ptr %promotable, align 8, !dbg !204
    #dbg_declare(ptr %promotable, !50, !DIExpression(), !205)
  %escape_count474 = load i64, ptr %escape_count, align 8, !dbg !206
  %shl475 = shl i64 %escape_count474, 32, !dbg !206
  %and476 = and i64 %sub473, 4294967295, !dbg !206
  %or477 = or i64 %shl475, %and476, !dbg !206
  store i64 %or477, ptr @_pass_escape_promotable, align 8, !dbg !206
  %escape_count478 = load i64, ptr %escape_count, align 8, !dbg !206
  %gt479 = icmp sgt i64 %escape_count478, 0, !dbg !206
  %gt.i64480 = zext i1 %gt479 to i64, !dbg !206
  %and.l481 = trunc i64 %gt.i64480 to i1, !dbg !206
  br i1 %and.l481, label %and.rhs482, label %and.merge483, !dbg !206

and.rhs482:                                       ; preds = %while.end460
  %_verbose484 = load i64, ptr @_verbose, align 8, !dbg !206
  %and.r485 = trunc i64 %_verbose484 to i1, !dbg !206
  br label %and.merge483, !dbg !206

and.merge483:                                     ; preds = %and.rhs482, %while.end460
  %and486 = phi i64 [ 0, %while.end460 ], [ %_verbose484, %and.rhs482 ], !dbg !206
  %cond487 = trunc i64 %and486 to i1, !dbg !206
  br i1 %cond487, label %then488, label %else489, !dbg !206

then488:                                          ; preds = %and.merge483
  %num_locals491 = load i64, ptr %num_locals, align 8, !dbg !207
  %lid492 = alloca i64, align 8, !dbg !207
  store i64 0, ptr %lid492, align 8, !dbg !207
  br label %for.cond493, !dbg !207

else489:                                          ; preds = %and.merge483
  br label %merge490, !dbg !208

merge490:                                         ; preds = %else489, %for.end496
  %ifval539 = phi i64 [ 0, %for.end496 ], [ 0, %else489 ], !dbg !208
  %arena_mask = alloca i64, align 8, !dbg !209
  store i64 0, ptr %arena_mask, align 8, !dbg !209
    #dbg_declare(ptr %arena_mask, !53, !DIExpression(), !210)
  %num_arenas = alloca i64, align 8, !dbg !211
  store i64 0, ptr %num_arenas, align 8, !dbg !211
    #dbg_declare(ptr %num_arenas, !54, !DIExpression(), !212)
  %lifetime_violations = alloca i64, align 8, !dbg !213
  store i64 0, ptr %lifetime_violations, align 8, !dbg !213
    #dbg_declare(ptr %lifetime_violations, !55, !DIExpression(), !214)
  %scope_violations = alloca i64, align 8, !dbg !215
  store i64 0, ptr %scope_violations, align 8, !dbg !215
    #dbg_declare(ptr %scope_violations, !56, !DIExpression(), !216)
  %num_locals540 = load i64, ptr %num_locals, align 8, !dbg !215
  %le541 = icmp sle i64 %num_locals540, 64, !dbg !215
  %le.i64542 = zext i1 %le541 to i64, !dbg !215
  %cond543 = trunc i64 %le.i64542 to i1, !dbg !215
  br i1 %cond543, label %then544, label %else545, !dbg !215

for.cond493:                                      ; preds = %for.inc495, %then488
  %i497 = load i64, ptr %lid492, align 8, !dbg !207
  %cmp498 = icmp slt i64 %i497, %num_locals491, !dbg !207
  br i1 %cmp498, label %for.body494, label %for.end496, !dbg !207

for.body494:                                      ; preds = %for.cond493
  %lid499 = load i64, ptr %lid492, align 8, !dbg !207
  %ge500 = icmp sge i64 %lid499, 64, !dbg !207
  %ge.i64501 = zext i1 %ge500 to i64, !dbg !207
  %cond502 = trunc i64 %ge.i64501 to i1, !dbg !207
  br i1 %cond502, label %then503, label %else504, !dbg !207

for.inc495:                                       ; preds = %merge518
  %i.cur537 = load i64, ptr %lid492, align 8, !dbg !208
  %i.next538 = add i64 %i.cur537, 1, !dbg !208
  store i64 %i.next538, ptr %lid492, align 8, !dbg !208
  br label %for.cond493, !dbg !208

for.end496:                                       ; preds = %for.cond493
  br label %merge490, !dbg !208

then503:                                          ; preds = %for.body494
  br label %merge505, !dbg !217

else504:                                          ; preds = %for.body494
  br label %merge505, !dbg !217

merge505:                                         ; preds = %else504, %then503
  %ifval506 = phi i64 [ 0, %then503 ], [ 0, %else504 ], !dbg !217
  %one507 = alloca i64, align 8, !dbg !218
  store i64 1, ptr %one507, align 8, !dbg !218
    #dbg_declare(ptr %one507, !51, !DIExpression(), !219)
  %lid508 = load i64, ptr %lid492, align 8, !dbg !208
  %shl509 = shl i64 1, %lid508, !dbg !208
  %lbit510 = alloca i64, align 8, !dbg !208
  store i64 %shl509, ptr %lbit510, align 8, !dbg !208
    #dbg_declare(ptr %lbit510, !52, !DIExpression(), !220)
  %escape_mask511 = load i64, ptr %escape_mask, align 8, !dbg !208
  %and512 = and i64 %escape_mask511, %shl509, !dbg !208
  %ne513 = icmp ne i64 %and512, 0, !dbg !208
  %ne.i64514 = zext i1 %ne513 to i64, !dbg !208
  %cond515 = trunc i64 %ne.i64514 to i1, !dbg !208
  br i1 %cond515, label %then516, label %else517, !dbg !208

then516:                                          ; preds = %merge505
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %lid519 = load i64, ptr %lid492, align 8, !dbg !208
  %local_names520 = load i64, ptr %local_names, align 8, !dbg !208
  %call521 = call i64 @List.len(i64 %local_names520), !dbg !208
  %lt522 = icmp slt i64 %lid519, %call521, !dbg !208
  %lt.i64523 = zext i1 %lt522 to i64, !dbg !208
  %cond524 = trunc i64 %lt.i64523 to i1, !dbg !208
  br i1 %cond524, label %then525, label %else526, !dbg !208

else517:                                          ; preds = %merge505
  br label %merge518, !dbg !208

merge518:                                         ; preds = %else517, %merge527
  %ifval536 = phi i64 [ 0, %merge527 ], [ 0, %else517 ], !dbg !208
  br label %for.inc495, !dbg !208

then525:                                          ; preds = %then516
  %local_names528 = load i64, ptr %local_names, align 8, !dbg !208
  %lid529 = load i64, ptr %lid492, align 8, !dbg !208
  %idx530 = call i64 @List.__index(i64 %local_names528, i64 %lid529), !dbg !208
  %a.ptr531 = inttoptr i64 %idx530 to ptr, !dbg !208
  call void @eprint(ptr %a.ptr531), !dbg !208
  br label %merge527, !dbg !208

else526:                                          ; preds = %then516
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !208
  br label %merge527, !dbg !208

merge527:                                         ; preds = %else526, %then525
  %ifval532 = phi i64 [ 0, %then525 ], [ 0, %else526 ], !dbg !208
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %fn_name533 = load ptr, ptr %fn_name, align 8, !dbg !208
  %v.i64534 = ptrtoint ptr %fn_name533 to i64, !dbg !208
  %a.ptr535 = inttoptr i64 %v.i64534 to ptr, !dbg !208
  call void @eprint(ptr %a.ptr535), !dbg !208
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !208
  br label %merge518, !dbg !208

then544:                                          ; preds = %merge490
  %num_locals547 = load i64, ptr %num_locals, align 8, !dbg !221
  %lid548 = alloca i64, align 8, !dbg !221
  store i64 0, ptr %lid548, align 8, !dbg !221
  br label %for.cond549, !dbg !221

else545:                                          ; preds = %merge490
  br label %merge546, !dbg !222

merge546:                                         ; preds = %else545, %for.end552
  %ifval592 = phi i64 [ 0, %for.end552 ], [ 0, %else545 ], !dbg !222
  %arena_mask593 = load i64, ptr %arena_mask, align 8, !dbg !222
  %ne594 = icmp ne i64 %arena_mask593, 0, !dbg !222
  %ne.i64595 = zext i1 %ne594 to i64, !dbg !222
  %cond596 = trunc i64 %ne.i64595 to i1, !dbg !222
  br i1 %cond596, label %then597, label %else598, !dbg !222

for.cond549:                                      ; preds = %for.inc551, %then544
  %i553 = load i64, ptr %lid548, align 8, !dbg !221
  %cmp554 = icmp slt i64 %i553, %num_locals547, !dbg !221
  br i1 %cmp554, label %for.body550, label %for.end552, !dbg !221

for.body550:                                      ; preds = %for.cond549
  %lid555 = load i64, ptr %lid548, align 8, !dbg !221
  %local_names556 = load i64, ptr %local_names, align 8, !dbg !221
  %call557 = call i64 @List.len(i64 %local_names556), !dbg !221
  %ge558 = icmp sge i64 %lid555, %call557, !dbg !221
  %ge.i64559 = zext i1 %ge558 to i64, !dbg !221
  %cond560 = trunc i64 %ge.i64559 to i1, !dbg !221
  br i1 %cond560, label %then561, label %else562, !dbg !221

for.inc551:                                       ; preds = %merge581
  %i.cur590 = load i64, ptr %lid548, align 8, !dbg !222
  %i.next591 = add i64 %i.cur590, 1, !dbg !222
  store i64 %i.next591, ptr %lid548, align 8, !dbg !222
  br label %for.cond549, !dbg !222

for.end552:                                       ; preds = %for.cond549
  br label %merge546, !dbg !222

then561:                                          ; preds = %for.body550
  br label %merge563, !dbg !223

else562:                                          ; preds = %for.body550
  br label %merge563, !dbg !223

merge563:                                         ; preds = %else562, %then561
  %ifval564 = phi i64 [ 0, %then561 ], [ 0, %else562 ], !dbg !223
  %lid565 = load i64, ptr %lid548, align 8, !dbg !223
  %ge566 = icmp sge i64 %lid565, 64, !dbg !223
  %ge.i64567 = zext i1 %ge566 to i64, !dbg !223
  %cond568 = trunc i64 %ge.i64567 to i1, !dbg !223
  br i1 %cond568, label %then569, label %else570, !dbg !223

then569:                                          ; preds = %merge563
  br label %merge571, !dbg !224

else570:                                          ; preds = %merge563
  br label %merge571, !dbg !224

merge571:                                         ; preds = %else570, %then569
  %ifval572 = phi i64 [ 0, %then569 ], [ 0, %else570 ], !dbg !224
  %local_names573 = load i64, ptr %local_names, align 8, !dbg !224
  %lid574 = load i64, ptr %lid548, align 8, !dbg !224
  %idx575 = call i64 @List.__index(i64 %local_names573, i64 %lid574), !dbg !224
  %a.ptr576 = inttoptr i64 %idx575 to ptr, !dbg !224
  %call577 = call i1 @is_arena_name(ptr %a.ptr576), !dbg !224
  %p.nat = zext i1 %call577 to i64, !dbg !224
  %cond578 = trunc i64 %p.nat to i1, !dbg !224
  br i1 %cond578, label %then579, label %else580, !dbg !224

then579:                                          ; preds = %merge571
  %one582 = alloca i64, align 8, !dbg !225
  store i64 1, ptr %one582, align 8, !dbg !225
    #dbg_declare(ptr %one582, !57, !DIExpression(), !226)
  %arena_mask583 = load i64, ptr %arena_mask, align 8, !dbg !227
  %lid584 = load i64, ptr %lid548, align 8, !dbg !227
  %shl585 = shl i64 1, %lid584, !dbg !227
  %or586 = or i64 %arena_mask583, %shl585, !dbg !227
  store i64 %or586, ptr %arena_mask, align 8, !dbg !227
  %num_arenas587 = load i64, ptr %num_arenas, align 8, !dbg !222
  %add588 = add i64 %num_arenas587, 1, !dbg !222
  store i64 %add588, ptr %num_arenas, align 8, !dbg !222
  br label %merge581, !dbg !222

else580:                                          ; preds = %merge571
  br label %merge581, !dbg !222

merge581:                                         ; preds = %else580, %then579
  %ifval589 = phi i64 [ %add588, %then579 ], [ 0, %else580 ], !dbg !222
  br label %for.inc551, !dbg !222

then597:                                          ; preds = %merge546
  %all_stmts600 = load i64, ptr %all_stmts, align 8, !dbg !228
  %call601 = call i64 @List.len(i64 %all_stmts600), !dbg !228
  %si602 = alloca i64, align 8, !dbg !228
  store i64 0, ptr %si602, align 8, !dbg !228
  br label %for.cond603, !dbg !228

else598:                                          ; preds = %merge546
  br label %merge599, !dbg !229

merge599:                                         ; preds = %else598, %merge716
  %ifval729 = phi i64 [ %ifval728, %merge716 ], [ 0, %else598 ], !dbg !229
  %lifetime_violations730 = load i64, ptr %lifetime_violations, align 8, !dbg !230
  %shl731 = shl i64 %lifetime_violations730, 32, !dbg !230
  %borrow_conflicts732 = load i64, ptr %borrow_conflicts, align 8, !dbg !230
  %and733 = and i64 %borrow_conflicts732, 4294967295, !dbg !230
  %or734 = or i64 %shl731, %and733, !dbg !230
  store i64 %or734, ptr @_pass_borrow_errors, align 8, !dbg !230
  %scope_violations735 = load i64, ptr %scope_violations, align 8, !dbg !231
  store i64 %scope_violations735, ptr @_pass_scope_violations, align 8, !dbg !231
  %num_arenas736 = load i64, ptr %num_arenas, align 8, !dbg !232
  store i64 %num_arenas736, ptr @_pass_num_arenas, align 8, !dbg !232
  store i64 1, ptr @_pass_ran, align 8, !dbg !233
  ret void, !dbg !233

for.cond603:                                      ; preds = %for.inc605, %then597
  %i607 = load i64, ptr %si602, align 8, !dbg !228
  %cmp608 = icmp slt i64 %i607, %call601, !dbg !228
  br i1 %cmp608, label %for.body604, label %for.end606, !dbg !228

for.body604:                                      ; preds = %for.cond603
  %stmt_block_ids609 = load i64, ptr %stmt_block_ids, align 8, !dbg !234
  %si610 = load i64, ptr %si602, align 8, !dbg !234
  %idx611 = call i64 @List.__index(i64 %stmt_block_ids609, i64 %si610), !dbg !234
  %bid612 = alloca i64, align 8, !dbg !234
  store i64 %idx611, ptr %bid612, align 8, !dbg !234
    #dbg_declare(ptr %bid612, !58, !DIExpression(), !235)
  %num_blocks613 = load i64, ptr %num_blocks, align 8, !dbg !234
  %ge614 = icmp sge i64 %idx611, %num_blocks613, !dbg !234
  %ge.i64615 = zext i1 %ge614 to i64, !dbg !234
  %cond616 = trunc i64 %ge.i64615 to i1, !dbg !234
  br i1 %cond616, label %then617, label %else618, !dbg !234

for.inc605:                                       ; preds = %merge666
  %i.cur679 = load i64, ptr %si602, align 8, !dbg !236
  %i.next680 = add i64 %i.cur679, 1, !dbg !236
  store i64 %i.next680, ptr %si602, align 8, !dbg !236
  br label %for.cond603, !dbg !236

for.end606:                                       ; preds = %for.cond603
  %has_value_return = alloca i64, align 8, !dbg !237
  store i64 0, ptr %has_value_return, align 8, !dbg !237
    #dbg_declare(ptr %has_value_return, !63, !DIExpression(), !238)
  %num_blocks681 = load i64, ptr %num_blocks, align 8, !dbg !239
  %bid682 = alloca i64, align 8, !dbg !239
  store i64 0, ptr %bid682, align 8, !dbg !239
  br label %for.cond683, !dbg !239

then617:                                          ; preds = %for.body604
  br label %merge619, !dbg !240

else618:                                          ; preds = %for.body604
  br label %merge619, !dbg !240

merge619:                                         ; preds = %else618, %then617
  %ifval620 = phi i64 [ 0, %then617 ], [ 0, %else618 ], !dbg !240
  %reachable621 = load i64, ptr %reachable, align 8, !dbg !240
  %idx622 = call i64 @List.__index(i64 %reachable621, i64 %idx611), !dbg !240
  %not.cmp623 = icmp eq i64 %idx622, 0, !dbg !240
  %not624 = zext i1 %not.cmp623 to i64, !dbg !240
  %cond625 = trunc i64 %not624 to i1, !dbg !240
  br i1 %cond625, label %then626, label %else627, !dbg !240

then626:                                          ; preds = %merge619
  br label %merge628, !dbg !241

else627:                                          ; preds = %merge619
  br label %merge628, !dbg !241

merge628:                                         ; preds = %else627, %then626
  %ifval629 = phi i64 [ 0, %then626 ], [ 0, %else627 ], !dbg !241
  %all_stmts630 = load i64, ptr %all_stmts, align 8, !dbg !242
  %si631 = load i64, ptr %si602, align 8, !dbg !242
  %idx632 = call i64 @List.__index(i64 %all_stmts630, i64 %si631), !dbg !242
  %num_locals633 = load i64, ptr %num_locals, align 8, !dbg !242
  %call634 = call i64 @flat_stmt_writes(i64 %idx632, i64 %num_locals633), !dbg !242
  %write_mask = alloca i64, align 8, !dbg !242
  store i64 %call634, ptr %write_mask, align 8, !dbg !242
    #dbg_declare(ptr %write_mask, !59, !DIExpression(), !243)
  %all_stmts635 = load i64, ptr %all_stmts, align 8, !dbg !244
  %si636 = load i64, ptr %si602, align 8, !dbg !244
  %idx637 = call i64 @List.__index(i64 %all_stmts635, i64 %si636), !dbg !244
  %num_locals638 = load i64, ptr %num_locals, align 8, !dbg !244
  %call639 = call i64 @flat_stmt_reads(i64 %idx637, i64 %num_locals638), !dbg !244
  %read_mask = alloca i64, align 8, !dbg !244
  store i64 %call639, ptr %read_mask, align 8, !dbg !244
    #dbg_declare(ptr %read_mask, !60, !DIExpression(), !245)
  %eq640 = icmp eq i64 %call634, 0, !dbg !244
  %eq.i64641 = zext i1 %eq640 to i64, !dbg !244
  %or.l = trunc i64 %eq.i64641 to i1, !dbg !244
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !244

or.rhs:                                           ; preds = %merge628
  %eq642 = icmp eq i64 %call639, 0, !dbg !244
  %eq.i64643 = zext i1 %eq642 to i64, !dbg !244
  br label %or.merge, !dbg !244

or.merge:                                         ; preds = %or.rhs, %merge628
  %or644 = phi i64 [ 1, %merge628 ], [ %eq.i64643, %or.rhs ], !dbg !244
  %cond645 = trunc i64 %or644 to i1, !dbg !244
  br i1 %cond645, label %then646, label %else647, !dbg !244

then646:                                          ; preds = %or.merge
  br label %merge648, !dbg !246

else647:                                          ; preds = %or.merge
  br label %merge648, !dbg !246

merge648:                                         ; preds = %else647, %then646
  %ifval649 = phi i64 [ 0, %then646 ], [ 0, %else647 ], !dbg !246
  %arena_mask650 = load i64, ptr %arena_mask, align 8, !dbg !247
  %and651 = and i64 %call639, %arena_mask650, !dbg !247
  %arena_reads = alloca i64, align 8, !dbg !247
  store i64 %and651, ptr %arena_reads, align 8, !dbg !247
    #dbg_declare(ptr %arena_reads, !61, !DIExpression(), !248)
  %arena_mask652 = load i64, ptr %arena_mask, align 8, !dbg !249
  %bitnot = xor i64 %arena_mask652, -1, !dbg !249
  %and653 = and i64 %call634, %bitnot, !dbg !249
  %nonarena_writes = alloca i64, align 8, !dbg !249
  store i64 %and653, ptr %nonarena_writes, align 8, !dbg !249
    #dbg_declare(ptr %nonarena_writes, !62, !DIExpression(), !250)
  %ne654 = icmp ne i64 %and651, 0, !dbg !249
  %ne.i64655 = zext i1 %ne654 to i64, !dbg !249
  %and.l656 = trunc i64 %ne.i64655 to i1, !dbg !249
  br i1 %and.l656, label %and.rhs657, label %and.merge658, !dbg !249

and.rhs657:                                       ; preds = %merge648
  %ne659 = icmp ne i64 %and653, 0, !dbg !249
  %ne.i64660 = zext i1 %ne659 to i64, !dbg !249
  %and.r661 = trunc i64 %ne.i64660 to i1, !dbg !249
  br label %and.merge658, !dbg !249

and.merge658:                                     ; preds = %and.rhs657, %merge648
  %and662 = phi i64 [ 0, %merge648 ], [ %ne.i64660, %and.rhs657 ], !dbg !249
  %cond663 = trunc i64 %and662 to i1, !dbg !249
  br i1 %cond663, label %then664, label %else665, !dbg !249

then664:                                          ; preds = %and.merge658
  %scope_violations667 = load i64, ptr %scope_violations, align 8, !dbg !236
  %add668 = add i64 %scope_violations667, 1, !dbg !236
  store i64 %add668, ptr %scope_violations, align 8, !dbg !236
  %_verbose669 = load i64, ptr @_verbose, align 8, !dbg !236
  %cond670 = trunc i64 %_verbose669 to i1, !dbg !236
  br i1 %cond670, label %then671, label %else672, !dbg !236

else665:                                          ; preds = %and.merge658
  br label %merge666, !dbg !236

merge666:                                         ; preds = %else665, %merge673
  %ifval678 = phi i64 [ %ifval677, %merge673 ], [ 0, %else665 ], !dbg !236
  br label %for.inc605, !dbg !236

then671:                                          ; preds = %then664
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %fn_name674 = load ptr, ptr %fn_name, align 8, !dbg !236
  %v.i64675 = ptrtoint ptr %fn_name674 to i64, !dbg !236
  %a.ptr676 = inttoptr i64 %v.i64675 to ptr, !dbg !236
  call void @eprint(ptr %a.ptr676), !dbg !236
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !236
  br label %merge673, !dbg !236

else672:                                          ; preds = %then664
  br label %merge673, !dbg !236

merge673:                                         ; preds = %else672, %then671
  %ifval677 = phi i64 [ 0, %then671 ], [ 0, %else672 ], !dbg !236
  br label %merge666, !dbg !236

for.cond683:                                      ; preds = %for.inc685, %for.end606
  %i687 = load i64, ptr %bid682, align 8, !dbg !239
  %cmp688 = icmp slt i64 %i687, %num_blocks681, !dbg !239
  br i1 %cmp688, label %for.body684, label %for.end686, !dbg !239

for.body684:                                      ; preds = %for.cond683
  %reachable689 = load i64, ptr %reachable, align 8, !dbg !239
  %bid690 = load i64, ptr %bid682, align 8, !dbg !239
  %idx691 = call i64 @List.__index(i64 %reachable689, i64 %bid690), !dbg !239
  %not.cmp692 = icmp eq i64 %idx691, 0, !dbg !239
  %not693 = zext i1 %not.cmp692 to i64, !dbg !239
  %cond694 = trunc i64 %not693 to i1, !dbg !239
  br i1 %cond694, label %then695, label %else696, !dbg !239

for.inc685:                                       ; preds = %merge708
  %i.cur710 = load i64, ptr %bid682, align 8, !dbg !251
  %i.next711 = add i64 %i.cur710, 1, !dbg !251
  store i64 %i.next711, ptr %bid682, align 8, !dbg !251
  br label %for.cond683, !dbg !251

for.end686:                                       ; preds = %for.cond683
  %has_value_return712 = load i64, ptr %has_value_return, align 8, !dbg !251
  %cond713 = trunc i64 %has_value_return712 to i1, !dbg !251
  br i1 %cond713, label %then714, label %else715, !dbg !251

then695:                                          ; preds = %for.body684
  br label %merge697, !dbg !252

else696:                                          ; preds = %for.body684
  br label %merge697, !dbg !252

merge697:                                         ; preds = %else696, %then695
  %ifval698 = phi i64 [ 0, %then695 ], [ 0, %else696 ], !dbg !252
  %block_terminators699 = load i64, ptr %block_terminators, align 8, !dbg !252
  %bid700 = load i64, ptr %bid682, align 8, !dbg !252
  %idx701 = call i64 @List.__index(i64 %block_terminators699, i64 %bid700), !dbg !252
  %a.ptr702 = inttoptr i64 %idx701 to ptr, !dbg !252
  %call703 = call i1 @is_value_return(ptr %a.ptr702), !dbg !252
  %p.nat704 = zext i1 %call703 to i64, !dbg !252
  %cond705 = trunc i64 %p.nat704 to i1, !dbg !252
  br i1 %cond705, label %then706, label %else707, !dbg !252

then706:                                          ; preds = %merge697
  store i64 1, ptr %has_value_return, align 8, !dbg !253
  br label %merge708, !dbg !251

else707:                                          ; preds = %merge697
  br label %merge708, !dbg !251

merge708:                                         ; preds = %else707, %then706
  %ifval709 = phi i64 [ 0, %then706 ], [ 0, %else707 ], !dbg !251
  br label %for.inc685, !dbg !251

then714:                                          ; preds = %for.end686
  %lifetime_violations717 = load i64, ptr %lifetime_violations, align 8, !dbg !229
  %add718 = add i64 %lifetime_violations717, 1, !dbg !229
  store i64 %add718, ptr %lifetime_violations, align 8, !dbg !229
  %_verbose719 = load i64, ptr @_verbose, align 8, !dbg !229
  %cond720 = trunc i64 %_verbose719 to i1, !dbg !229
  br i1 %cond720, label %then721, label %else722, !dbg !229

else715:                                          ; preds = %for.end686
  br label %merge716, !dbg !229

merge716:                                         ; preds = %else715, %merge723
  %ifval728 = phi i64 [ %ifval727, %merge723 ], [ 0, %else715 ], !dbg !229
  br label %merge599, !dbg !229

then721:                                          ; preds = %then714
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !229
  %fn_name724 = load ptr, ptr %fn_name, align 8, !dbg !229
  %v.i64725 = ptrtoint ptr %fn_name724 to i64, !dbg !229
  %a.ptr726 = inttoptr i64 %v.i64725 to ptr, !dbg !229
  call void @eprint(ptr %a.ptr726), !dbg !229
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !229
  br label %merge723, !dbg !229

else722:                                          ; preds = %then714
  br label %merge723, !dbg !229

merge723:                                         ; preds = %else722, %then721
  %ifval727 = phi i64 [ 0, %then721 ], [ 0, %else722 ], !dbg !229
  br label %merge716, !dbg !229
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @flat_stmt_reads(i64, i64)

declare i64 @flat_stmt_writes(i64, i64)

declare i64 @set_u64(i64, i64, i64, i64)

declare i64 @flat_term_reads(i64, i64)

declare i64 @flat_stmt_borrow_count(i64)

declare i64 @flat_stmt_mut_borrow_count(i64)

declare i64 @flat_stmt_arg_escapes(i64, i64)

declare i64 @flat_term_return_escapes(i64, i64)

define internal i1 @is_arena_name(ptr %0) !dbg !254 {
entry:
  %name = alloca ptr, align 8, !dbg !255
  store ptr %0, ptr %name, align 8, !dbg !255
  %name1 = load ptr, ptr %name, align 8, !dbg !255
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !255
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !255
  %call = call i1 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %p.nat = zext i1 %call to i64, !dbg !255
  %cond = trunc i64 %p.nat to i1, !dbg !255
  br i1 %cond, label %then, label %else, !dbg !255

then:                                             ; preds = %entry
  ret i1 true, !dbg !257

else:                                             ; preds = %entry
  br label %merge, !dbg !257

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !257
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !257
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !257
  %call5 = call i1 @str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !257
  %p.nat6 = zext i1 %call5 to i64, !dbg !257
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !257
  br i1 %cond7, label %then8, label %else9, !dbg !257

then8:                                            ; preds = %merge
  ret i1 true, !dbg !258

else9:                                            ; preds = %merge
  br label %merge10, !dbg !258

merge10:                                          ; preds = %else9
  %name11 = load ptr, ptr %name, align 8, !dbg !258
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !258
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !258
  %call14 = call i1 @str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !258
  %p.nat15 = zext i1 %call14 to i64, !dbg !258
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !258
  br i1 %cond16, label %then17, label %else18, !dbg !258

then17:                                           ; preds = %merge10
  ret i1 true, !dbg !259

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !259

merge19:                                          ; preds = %else18
  %name20 = load ptr, ptr %name, align 8, !dbg !259
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !259
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !259
  %call23 = call i1 @str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %p.nat24 = zext i1 %call23 to i64, !dbg !259
  %cond25 = trunc i64 %p.nat24 to i1, !dbg !259
  br i1 %cond25, label %then26, label %else27, !dbg !259

then26:                                           ; preds = %merge19
  ret i1 true, !dbg !260

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !260

merge28:                                          ; preds = %else27
  ret i1 false, !dbg !261
}

define internal i1 @is_value_return(i64 %0) !dbg !262 {
entry:
  %term = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %term, align 8, !dbg !261
  %term1 = load i64, ptr %term, align 8, !dbg !261
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !261
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !261
  %match.res = alloca i64, align 8, !dbg !261
  store i64 0, ptr %match.res, align 8, !dbg !261
  %is.null = icmp eq i64 %fget, 0, !dbg !261
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !261

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !261
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !261
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !261
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !261
  br label %tag.done, !dbg !261

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !261
  br label %tag.done, !dbg !261

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !261
  %ctor.ptr = call ptr @MirTermKind.Return(), !dbg !261
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !261
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !261
  %ctag = zext i8 %ctag.i8 to i64, !dbg !261
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !261
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !261

match.end:                                        ; preds = %match.next30
  %match.val = load i64, ptr %match.res, align 8, !dbg !263
  %r.i140 = trunc i64 %match.val to i1, !dbg !263
  ret i1 %r.i140, !dbg !263

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !261
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !261
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !261
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !264
  %fget3 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr2), !dbg !264
  %r.i1 = trunc i64 %fget3 to i1, !dbg !264
  ret i1 %r.i1, !dbg !264

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @MirTermKind.Goto(), !dbg !264
  %ctag.ptr6 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr5, i32 0, i32 0, !dbg !264
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !264
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !264
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !264
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !264

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %fget to ptr, !dbg !264
  %pay.ptr12 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr211, i32 0, i32 1, !dbg !264
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !264
  ret i1 false, !dbg !265

match.next10:                                     ; preds = %match.next
  %ctor.ptr15 = call ptr @MirTermKind.Branch(), !dbg !265
  %ctag.ptr16 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr15, i32 0, i32 0, !dbg !265
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !265
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !265
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !265
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !265

match.arm14:                                      ; preds = %match.next10
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !265
  %pay.ptr22 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr221, i32 0, i32 1, !dbg !265
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !265
  ret i1 false, !dbg !266

match.next20:                                     ; preds = %match.next10
  %ctor.ptr25 = call ptr @MirTermKind.Switch(), !dbg !266
  %ctag.ptr26 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr25, i32 0, i32 0, !dbg !266
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !266
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !266
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !266
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !266

match.arm24:                                      ; preds = %match.next20
  %subj.ptr231 = inttoptr i64 %fget to ptr, !dbg !266
  %pay.ptr32 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr231, i32 0, i32 1, !dbg !266
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !266
  ret i1 false, !dbg !267

match.next30:                                     ; preds = %match.next20
  %ctor.ptr35 = call ptr @MirTermKind.Unreachable(), !dbg !267
  %ctag.ptr36 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr35, i32 0, i32 0, !dbg !267
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !267
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !267
  %match.cmp39 = icmp eq i64 %tag, %ctag38, !dbg !267
  br i1 %match.cmp39, label %match.arm34, label %match.end, !dbg !267

match.arm34:                                      ; preds = %match.next30
  ret i1 false, !dbg !263
}

define void @mir_run_passes() !dbg !268 {
entry:
  ret void, !dbg !233
}

define i1 @pass_ran() !dbg !269 {
entry:
  %_pass_ran = load i64, ptr @_pass_ran, align 8, !dbg !270
  %r.i1 = trunc i64 %_pass_ran to i1, !dbg !270
  ret i1 %r.i1, !dbg !270
}

define i64 @pass_borrow_errors() !dbg !271 {
entry:
  %_pass_borrow_errors = load i64, ptr @_pass_borrow_errors, align 8, !dbg !272
  ret i64 %_pass_borrow_errors, !dbg !272
}

define i64 @pass_lifetime_errors() !dbg !273 {
entry:
  %_pass_lifetime_errors = load i64, ptr @_pass_lifetime_errors, align 8, !dbg !274
  ret i64 %_pass_lifetime_errors, !dbg !274
}

define i64 @pass_escape_promotable() !dbg !275 {
entry:
  %_pass_escape_promotable = load i64, ptr @_pass_escape_promotable, align 8, !dbg !276
  ret i64 %_pass_escape_promotable, !dbg !276
}

define i64 @pass_dce_blocks_removed() !dbg !277 {
entry:
  %_pass_dce_blocks_removed = load i64, ptr @_pass_dce_blocks_removed, align 8, !dbg !278
  ret i64 %_pass_dce_blocks_removed, !dbg !278
}

define i64 @pass_dce_stmts_removed() !dbg !279 {
entry:
  %_pass_dce_stmts_removed = load i64, ptr @_pass_dce_stmts_removed, align 8, !dbg !280
  ret i64 %_pass_dce_stmts_removed, !dbg !280
}

define i64 @pass_liveness_iters() !dbg !281 {
entry:
  %_pass_liveness_iters = load i64, ptr @_pass_liveness_iters, align 8, !dbg !282
  ret i64 %_pass_liveness_iters, !dbg !282
}

define i64 @pass_total_locals() !dbg !283 {
entry:
  %_pass_total_locals = load i64, ptr @_pass_total_locals, align 8, !dbg !284
  ret i64 %_pass_total_locals, !dbg !284
}

define i64 @pass_total_blocks() !dbg !285 {
entry:
  %_pass_total_blocks = load i64, ptr @_pass_total_blocks, align 8, !dbg !286
  ret i64 %_pass_total_blocks, !dbg !286
}

define i64 @pass_scope_violations() !dbg !287 {
entry:
  %_pass_scope_violations = load i64, ptr @_pass_scope_violations, align 8, !dbg !288
  ret i64 %_pass_scope_violations, !dbg !288
}

define i64 @pass_num_arenas() !dbg !256 {
entry:
  %_pass_num_arenas = load i64, ptr @_pass_num_arenas, align 8, !dbg !255
  ret i64 %_pass_num_arenas, !dbg !255
}

declare i64 @MirTerminator.__field_get_kind(i64)

declare ptr @MirTermKind.Return(i64)

declare i64 @ReturnMirTermKind.__field_get_has_value(i64)

declare ptr @MirTermKind.Goto(i64)

declare ptr @MirTermKind.Branch(i64)

declare ptr @MirTermKind.Switch(i64)

declare i64 @MirTermKind.Unreachable()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/passes.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mir_set_verbose", linkageName: "mir_set_verbose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 55, column: 14, scope: !2)
!6 = distinct !DISubprogram(name: "mir_run_passes_with_data", linkageName: "mir_run_passes_with_data", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63}
!8 = !DILocalVariable(name: "gen", scope: !6, file: !1, line: 97, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "kill", scope: !6, file: !1, line: 98, type: !9)
!11 = !DILocalVariable(name: "bid", scope: !6, file: !1, line: 104, type: !9)
!12 = !DILocalVariable(name: "r", scope: !6, file: !1, line: 106, type: !9)
!13 = !DILocalVariable(name: "w", scope: !6, file: !1, line: 107, type: !9)
!14 = !DILocalVariable(name: "cur_kill", scope: !6, file: !1, line: 108, type: !9)
!15 = !DILocalVariable(name: "tr", scope: !6, file: !1, line: 114, type: !9)
!16 = !DILocalVariable(name: "cur_kill", scope: !6, file: !1, line: 115, type: !9)
!17 = !DILocalVariable(name: "live_in", scope: !6, file: !1, line: 120, type: !9)
!18 = !DILocalVariable(name: "live_out", scope: !6, file: !1, line: 121, type: !9)
!19 = !DILocalVariable(name: "changed", scope: !6, file: !1, line: 127, type: !9)
!20 = !DILocalVariable(name: "iters", scope: !6, file: !1, line: 128, type: !9)
!21 = !DILocalVariable(name: "rpo_len", scope: !6, file: !1, line: 129, type: !9)
!22 = !DILocalVariable(name: "ri", scope: !6, file: !1, line: 138, type: !9)
!23 = !DILocalVariable(name: "bid", scope: !6, file: !1, line: 139, type: !9)
!24 = !DILocalVariable(name: "new_out", scope: !6, file: !1, line: 142, type: !9)
!25 = !DILocalVariable(name: "sc", scope: !6, file: !1, line: 143, type: !9)
!26 = !DILocalVariable(name: "s_off", scope: !6, file: !1, line: 144, type: !9)
!27 = !DILocalVariable(name: "succ", scope: !6, file: !1, line: 146, type: !9)
!28 = !DILocalVariable(name: "k", scope: !6, file: !1, line: 153, type: !9)
!29 = !DILocalVariable(name: "diff", scope: !6, file: !1, line: 154, type: !9)
!30 = !DILocalVariable(name: "new_in", scope: !6, file: !1, line: 155, type: !9)
!31 = !DILocalVariable(name: "dead_blocks", scope: !6, file: !1, line: 170, type: !9)
!32 = !DILocalVariable(name: "total_borrows", scope: !6, file: !1, line: 182, type: !9)
!33 = !DILocalVariable(name: "total_mut_borrows", scope: !6, file: !1, line: 183, type: !9)
!34 = !DILocalVariable(name: "borrow_conflicts", scope: !6, file: !1, line: 184, type: !9)
!35 = !DILocalVariable(name: "shared_mask", scope: !6, file: !1, line: 185, type: !9)
!36 = !DILocalVariable(name: "mut_mask", scope: !6, file: !1, line: 186, type: !9)
!37 = !DILocalVariable(name: "sid", scope: !6, file: !1, line: 189, type: !9)
!38 = !DILocalVariable(name: "bc", scope: !6, file: !1, line: 192, type: !9)
!39 = !DILocalVariable(name: "mc", scope: !6, file: !1, line: 193, type: !9)
!40 = !DILocalVariable(name: "writes", scope: !6, file: !1, line: 197, type: !9)
!41 = !DILocalVariable(name: "writes", scope: !6, file: !1, line: 208, type: !9)
!42 = !DILocalVariable(name: "one", scope: !6, file: !1, line: 223, type: !9)
!43 = !DILocalVariable(name: "lbit", scope: !6, file: !1, line: 224, type: !9)
!44 = !DILocalVariable(name: "has_shared", scope: !6, file: !1, line: 225, type: !9)
!45 = !DILocalVariable(name: "has_mut", scope: !6, file: !1, line: 226, type: !9)
!46 = !DILocalVariable(name: "escape_mask", scope: !6, file: !1, line: 244, type: !9)
!47 = !DILocalVariable(name: "sid", scope: !6, file: !1, line: 247, type: !9)
!48 = !DILocalVariable(name: "escape_count", scope: !6, file: !1, line: 257, type: !9)
!49 = !DILocalVariable(name: "local_mask", scope: !6, file: !1, line: 258, type: !9)
!50 = !DILocalVariable(name: "promotable", scope: !6, file: !1, line: 263, type: !9)
!51 = !DILocalVariable(name: "one", scope: !6, file: !1, line: 270, type: !9)
!52 = !DILocalVariable(name: "lbit", scope: !6, file: !1, line: 271, type: !9)
!53 = !DILocalVariable(name: "arena_mask", scope: !6, file: !1, line: 290, type: !9)
!54 = !DILocalVariable(name: "num_arenas", scope: !6, file: !1, line: 291, type: !9)
!55 = !DILocalVariable(name: "lifetime_violations", scope: !6, file: !1, line: 292, type: !9)
!56 = !DILocalVariable(name: "scope_violations", scope: !6, file: !1, line: 293, type: !9)
!57 = !DILocalVariable(name: "one", scope: !6, file: !1, line: 299, type: !9)
!58 = !DILocalVariable(name: "bid", scope: !6, file: !1, line: 311, type: !9)
!59 = !DILocalVariable(name: "write_mask", scope: !6, file: !1, line: 314, type: !9)
!60 = !DILocalVariable(name: "read_mask", scope: !6, file: !1, line: 315, type: !9)
!61 = !DILocalVariable(name: "arena_reads", scope: !6, file: !1, line: 317, type: !9)
!62 = !DILocalVariable(name: "nonarena_writes", scope: !6, file: !1, line: 318, type: !9)
!63 = !DILocalVariable(name: "has_value_return", scope: !6, file: !1, line: 331, type: !9)
!64 = !DILocation(line: 78, column: 25, scope: !6)
!65 = !DILocation(line: 79, column: 27, scope: !6)
!66 = !DILocation(line: 80, column: 29, scope: !6)
!67 = !DILocation(line: 81, column: 30, scope: !6)
!68 = !DILocation(line: 82, column: 29, scope: !6)
!69 = !DILocation(line: 83, column: 26, scope: !6)
!70 = !DILocation(line: 84, column: 24, scope: !6)
!71 = !DILocation(line: 85, column: 24, scope: !6)
!72 = !DILocation(line: 86, column: 28, scope: !6)
!73 = !DILocation(line: 87, column: 22, scope: !6)
!74 = !DILocation(line: 90, column: 19, scope: !6)
!75 = !DILocation(line: 91, column: 9, scope: !6)
!76 = !DILocation(line: 97, column: 5, scope: !6)
!77 = !DILocation(line: 97, scope: !6)
!78 = !DILocation(line: 98, column: 5, scope: !6)
!79 = !DILocation(line: 98, scope: !6)
!80 = !DILocation(line: 99, column: 5, scope: !6)
!81 = !DILocation(line: 103, column: 5, scope: !6)
!82 = !DILocation(line: 104, column: 9, scope: !6)
!83 = !DILocation(line: 104, scope: !6)
!84 = !DILocation(line: 110, column: 14, scope: !6)
!85 = !DILocation(line: 113, column: 5, scope: !6)
!86 = !DILocation(line: 105, column: 32, scope: !6)
!87 = !DILocation(line: 106, column: 9, scope: !6)
!88 = !DILocation(line: 106, scope: !6)
!89 = !DILocation(line: 107, column: 9, scope: !6)
!90 = !DILocation(line: 107, scope: !6)
!91 = !DILocation(line: 108, column: 9, scope: !6)
!92 = !DILocation(line: 108, scope: !6)
!93 = !DILocation(line: 109, column: 13, scope: !6)
!94 = !DILocation(line: 114, column: 9, scope: !6)
!95 = !DILocation(line: 114, scope: !6)
!96 = !DILocation(line: 115, column: 9, scope: !6)
!97 = !DILocation(line: 115, scope: !6)
!98 = !DILocation(line: 116, column: 13, scope: !6)
!99 = !DILocation(line: 120, column: 5, scope: !6)
!100 = !DILocation(line: 120, scope: !6)
!101 = !DILocation(line: 121, column: 5, scope: !6)
!102 = !DILocation(line: 121, scope: !6)
!103 = !DILocation(line: 122, column: 5, scope: !6)
!104 = !DILocation(line: 127, column: 5, scope: !6)
!105 = !DILocation(line: 127, scope: !6)
!106 = !DILocation(line: 128, column: 5, scope: !6)
!107 = !DILocation(line: 128, scope: !6)
!108 = !DILocation(line: 129, column: 5, scope: !6)
!109 = !DILocation(line: 129, scope: !6)
!110 = !DILocation(line: 130, column: 5, scope: !6)
!111 = !DILocation(line: 167, column: 26, scope: !6)
!112 = !DILocation(line: 170, column: 5, scope: !6)
!113 = !DILocation(line: 170, scope: !6)
!114 = !DILocation(line: 171, column: 5, scope: !6)
!115 = !DILocation(line: 132, column: 13, scope: !6)
!116 = !DILocation(line: 134, column: 15, scope: !6)
!117 = !DILocation(line: 135, column: 17, scope: !6)
!118 = !DILocation(line: 137, column: 9, scope: !6)
!119 = !DILocation(line: 138, column: 13, scope: !6)
!120 = !DILocation(line: 138, scope: !6)
!121 = !DILocation(line: 139, column: 13, scope: !6)
!122 = !DILocation(line: 139, scope: !6)
!123 = !DILocation(line: 142, column: 13, scope: !6)
!124 = !DILocation(line: 142, scope: !6)
!125 = !DILocation(line: 143, column: 13, scope: !6)
!126 = !DILocation(line: 143, scope: !6)
!127 = !DILocation(line: 144, column: 13, scope: !6)
!128 = !DILocation(line: 144, scope: !6)
!129 = !DILocation(line: 145, column: 13, scope: !6)
!130 = !DILocation(line: 163, column: 25, scope: !6)
!131 = !DILocation(line: 146, column: 17, scope: !6)
!132 = !DILocation(line: 146, scope: !6)
!133 = !DILocation(line: 148, column: 29, scope: !6)
!134 = !DILocation(line: 153, column: 13, scope: !6)
!135 = !DILocation(line: 153, scope: !6)
!136 = !DILocation(line: 154, column: 13, scope: !6)
!137 = !DILocation(line: 154, scope: !6)
!138 = !DILocation(line: 155, column: 13, scope: !6)
!139 = !DILocation(line: 155, scope: !6)
!140 = !DILocation(line: 158, column: 25, scope: !6)
!141 = !DILocation(line: 159, column: 25, scope: !6)
!142 = !DILocation(line: 162, column: 26, scope: !6)
!143 = !DILocation(line: 173, column: 25, scope: !6)
!144 = !DILocation(line: 176, column: 30, scope: !6)
!145 = !DILocation(line: 182, column: 5, scope: !6)
!146 = !DILocation(line: 182, scope: !6)
!147 = !DILocation(line: 183, column: 5, scope: !6)
!148 = !DILocation(line: 183, scope: !6)
!149 = !DILocation(line: 184, column: 5, scope: !6)
!150 = !DILocation(line: 184, scope: !6)
!151 = !DILocation(line: 185, column: 5, scope: !6)
!152 = !DILocation(line: 185, scope: !6)
!153 = !DILocation(line: 186, column: 5, scope: !6)
!154 = !DILocation(line: 186, scope: !6)
!155 = !DILocation(line: 188, column: 9, scope: !6)
!156 = !DILocation(line: 212, column: 33, scope: !6)
!157 = !DILocation(line: 218, column: 27, scope: !6)
!158 = !DILocation(line: 189, column: 13, scope: !6)
!159 = !DILocation(line: 189, scope: !6)
!160 = !DILocation(line: 190, column: 36, scope: !6)
!161 = !DILocation(line: 191, column: 37, scope: !6)
!162 = !DILocation(line: 192, column: 13, scope: !6)
!163 = !DILocation(line: 192, scope: !6)
!164 = !DILocation(line: 193, column: 13, scope: !6)
!165 = !DILocation(line: 193, scope: !6)
!166 = !DILocation(line: 194, column: 27, scope: !6)
!167 = !DILocation(line: 195, column: 31, scope: !6)
!168 = !DILocation(line: 197, column: 17, scope: !6)
!169 = !DILocation(line: 197, scope: !6)
!170 = !DILocation(line: 204, column: 26, scope: !6)
!171 = !DILocation(line: 199, column: 38, scope: !6)
!172 = !DILocation(line: 202, column: 38, scope: !6)
!173 = !DILocation(line: 208, column: 21, scope: !6)
!174 = !DILocation(line: 208, scope: !6)
!175 = !DILocation(line: 210, column: 42, scope: !6)
!176 = !DILocation(line: 221, column: 9, scope: !6)
!177 = !DILocation(line: 226, column: 13, scope: !6)
!178 = !DILocation(line: 244, column: 5, scope: !6)
!179 = !DILocation(line: 244, scope: !6)
!180 = !DILocation(line: 222, column: 28, scope: !6)
!181 = !DILocation(line: 223, column: 13, scope: !6)
!182 = !DILocation(line: 223, scope: !6)
!183 = !DILocation(line: 224, column: 13, scope: !6)
!184 = !DILocation(line: 224, scope: !6)
!185 = !DILocation(line: 225, column: 13, scope: !6)
!186 = !DILocation(line: 225, scope: !6)
!187 = !DILocation(line: 226, scope: !6)
!188 = !DILocation(line: 246, column: 9, scope: !6)
!189 = !DILocation(line: 254, column: 25, scope: !6)
!190 = !DILocation(line: 257, column: 5, scope: !6)
!191 = !DILocation(line: 257, scope: !6)
!192 = !DILocation(line: 258, column: 5, scope: !6)
!193 = !DILocation(line: 258, scope: !6)
!194 = !DILocation(line: 259, column: 5, scope: !6)
!195 = !DILocation(line: 247, column: 13, scope: !6)
!196 = !DILocation(line: 247, scope: !6)
!197 = !DILocation(line: 250, column: 25, scope: !6)
!198 = !DILocation(line: 252, column: 9, scope: !6)
!199 = !DILocation(line: 248, column: 36, scope: !6)
!200 = !DILocation(line: 249, column: 37, scope: !6)
!201 = !DILocation(line: 253, column: 37, scope: !6)
!202 = !DILocation(line: 260, column: 22, scope: !6)
!203 = !DILocation(line: 261, column: 20, scope: !6)
!204 = !DILocation(line: 263, column: 5, scope: !6)
!205 = !DILocation(line: 263, scope: !6)
!206 = !DILocation(line: 265, column: 29, scope: !6)
!207 = !DILocation(line: 268, column: 9, scope: !6)
!208 = !DILocation(line: 271, column: 13, scope: !6)
!209 = !DILocation(line: 290, column: 5, scope: !6)
!210 = !DILocation(line: 290, scope: !6)
!211 = !DILocation(line: 291, column: 5, scope: !6)
!212 = !DILocation(line: 291, scope: !6)
!213 = !DILocation(line: 292, column: 5, scope: !6)
!214 = !DILocation(line: 292, scope: !6)
!215 = !DILocation(line: 293, column: 5, scope: !6)
!216 = !DILocation(line: 293, scope: !6)
!217 = !DILocation(line: 269, column: 28, scope: !6)
!218 = !DILocation(line: 270, column: 13, scope: !6)
!219 = !DILocation(line: 270, scope: !6)
!220 = !DILocation(line: 271, scope: !6)
!221 = !DILocation(line: 295, column: 9, scope: !6)
!222 = !DILocation(line: 301, column: 28, scope: !6)
!223 = !DILocation(line: 296, column: 43, scope: !6)
!224 = !DILocation(line: 297, column: 28, scope: !6)
!225 = !DILocation(line: 299, column: 17, scope: !6)
!226 = !DILocation(line: 299, scope: !6)
!227 = !DILocation(line: 300, column: 28, scope: !6)
!228 = !DILocation(line: 310, column: 9, scope: !6)
!229 = !DILocation(line: 340, column: 33, scope: !6)
!230 = !DILocation(line: 348, column: 25, scope: !6)
!231 = !DILocation(line: 349, column: 28, scope: !6)
!232 = !DILocation(line: 350, column: 22, scope: !6)
!233 = !DILocation(line: 352, column: 15, scope: !6)
!234 = !DILocation(line: 311, column: 13, scope: !6)
!235 = !DILocation(line: 311, scope: !6)
!236 = !DILocation(line: 320, column: 34, scope: !6)
!237 = !DILocation(line: 331, column: 9, scope: !6)
!238 = !DILocation(line: 331, scope: !6)
!239 = !DILocation(line: 332, column: 9, scope: !6)
!240 = !DILocation(line: 312, column: 36, scope: !6)
!241 = !DILocation(line: 313, column: 37, scope: !6)
!242 = !DILocation(line: 314, column: 13, scope: !6)
!243 = !DILocation(line: 314, scope: !6)
!244 = !DILocation(line: 315, column: 13, scope: !6)
!245 = !DILocation(line: 315, scope: !6)
!246 = !DILocation(line: 316, column: 52, scope: !6)
!247 = !DILocation(line: 317, column: 13, scope: !6)
!248 = !DILocation(line: 317, scope: !6)
!249 = !DILocation(line: 318, column: 13, scope: !6)
!250 = !DILocation(line: 318, scope: !6)
!251 = !DILocation(line: 336, column: 17, scope: !6)
!252 = !DILocation(line: 333, column: 37, scope: !6)
!253 = !DILocation(line: 335, column: 34, scope: !6)
!254 = distinct !DISubprogram(name: "is_arena_name", linkageName: "is_arena_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 378, column: 32, scope: !256)
!256 = distinct !DISubprogram(name: "pass_num_arenas", linkageName: "pass_num_arenas", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = !DILocation(line: 385, column: 32, scope: !254)
!258 = !DILocation(line: 386, column: 34, scope: !254)
!259 = !DILocation(line: 387, column: 37, scope: !254)
!260 = !DILocation(line: 388, column: 32, scope: !254)
!261 = !DILocation(line: 389, column: 5, scope: !254)
!262 = distinct !DISubprogram(name: "is_value_return", linkageName: "is_value_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!263 = !DILocation(line: 398, column: 38, scope: !262)
!264 = !DILocation(line: 394, column: 36, scope: !262)
!265 = !DILocation(line: 395, column: 34, scope: !262)
!266 = !DILocation(line: 396, column: 36, scope: !262)
!267 = !DILocation(line: 397, column: 36, scope: !262)
!268 = distinct !DISubprogram(name: "mir_run_passes", linkageName: "mir_run_passes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = distinct !DISubprogram(name: "pass_ran", linkageName: "pass_ran", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = !DILocation(line: 365, column: 26, scope: !269)
!271 = distinct !DISubprogram(name: "pass_borrow_errors", linkageName: "pass_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!272 = !DILocation(line: 366, column: 35, scope: !271)
!273 = distinct !DISubprogram(name: "pass_lifetime_errors", linkageName: "pass_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!274 = !DILocation(line: 367, column: 37, scope: !273)
!275 = distinct !DISubprogram(name: "pass_escape_promotable", linkageName: "pass_escape_promotable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 368, column: 39, scope: !275)
!277 = distinct !DISubprogram(name: "pass_dce_blocks_removed", linkageName: "pass_dce_blocks_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!278 = !DILocation(line: 369, column: 40, scope: !277)
!279 = distinct !DISubprogram(name: "pass_dce_stmts_removed", linkageName: "pass_dce_stmts_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!280 = !DILocation(line: 370, column: 39, scope: !279)
!281 = distinct !DISubprogram(name: "pass_liveness_iters", linkageName: "pass_liveness_iters", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!282 = !DILocation(line: 371, column: 36, scope: !281)
!283 = distinct !DISubprogram(name: "pass_total_locals", linkageName: "pass_total_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!284 = !DILocation(line: 375, column: 34, scope: !283)
!285 = distinct !DISubprogram(name: "pass_total_blocks", linkageName: "pass_total_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!286 = !DILocation(line: 376, column: 34, scope: !285)
!287 = distinct !DISubprogram(name: "pass_scope_violations", linkageName: "pass_scope_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!288 = !DILocation(line: 377, column: 38, scope: !287)

; ModuleID = 'bootstrap/stage2/src/mir/passes.vl'
source_filename = "bootstrap/stage2/src/mir/passes.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @str_eq(i64, i64)

define i64 @mir_set_verbose(i64 %0) !dbg !2 {
entry:
  %v = alloca i64, align 8
  store i64 %0, ptr %v, align 8
  %v1 = load i64, ptr %v, align 8, !dbg !5, !tbaa !6
  store i64 %v1, ptr @_verbose, align 8, !dbg !5, !tbaa !6
  ret i64 %v1, !dbg !5
}

define i64 @mir_run_passes_with_data(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10, i64 %11) !dbg !10 {
entry:
  %all_stmts = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %all_stmts, align 8, !dbg !5
  %stmt_block_ids = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %stmt_block_ids, align 8, !dbg !5
  %block_terminators = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %block_terminators, align 8, !dbg !5
  %num_blocks = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %num_blocks, align 8, !dbg !5
  %num_locals = alloca i64, align 8, !dbg !5
  store i64 %4, ptr %num_locals, align 8, !dbg !5
  %succ_offsets = alloca i64, align 8, !dbg !5
  store i64 %5, ptr %succ_offsets, align 8, !dbg !5
  %succ_counts = alloca i64, align 8, !dbg !5
  store i64 %6, ptr %succ_counts, align 8, !dbg !5
  %succ_ids = alloca i64, align 8, !dbg !5
  store i64 %7, ptr %succ_ids, align 8, !dbg !5
  %reachable = alloca i64, align 8, !dbg !5
  store i64 %8, ptr %reachable, align 8, !dbg !5
  %rpo_order = alloca i64, align 8, !dbg !5
  store i64 %9, ptr %rpo_order, align 8, !dbg !5
  %fn_name = alloca i64, align 8, !dbg !5
  store i64 %10, ptr %fn_name, align 8, !dbg !5
  %local_names = alloca i64, align 8, !dbg !5
  store i64 %11, ptr %local_names, align 8, !dbg !5
  store i64 0, ptr @_pass_borrow_errors, align 8, !dbg !68, !tbaa !6
  store i64 0, ptr @_pass_lifetime_errors, align 8, !dbg !69, !tbaa !6
  store i64 0, ptr @_pass_escape_promotable, align 8, !dbg !70, !tbaa !6
  store i64 0, ptr @_pass_dce_blocks_removed, align 8, !dbg !71, !tbaa !6
  store i64 0, ptr @_pass_dce_stmts_removed, align 8, !dbg !72, !tbaa !6
  store i64 0, ptr @_pass_liveness_iters, align 8, !dbg !73, !tbaa !6
  %num_locals1 = load i64, ptr %num_locals, align 8, !dbg !74, !tbaa !6
  store i64 %num_locals1, ptr @_pass_total_locals, align 8, !dbg !74, !tbaa !6
  %num_blocks2 = load i64, ptr %num_blocks, align 8, !dbg !75, !tbaa !6
  store i64 %num_blocks2, ptr @_pass_total_blocks, align 8, !dbg !75, !tbaa !6
  store i64 0, ptr @_pass_scope_violations, align 8, !dbg !76, !tbaa !6
  store i64 0, ptr @_pass_num_arenas, align 8, !dbg !77, !tbaa !6
  %num_blocks3 = load i64, ptr %num_blocks, align 8, !dbg !77, !tbaa !6
  %eq = icmp eq i64 %num_blocks3, 0, !dbg !77
  %eq.i64 = zext i1 %eq to i64, !dbg !77
  %cond = trunc i64 %eq.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  store i64 1, ptr @_pass_ran, align 8, !dbg !78, !tbaa !6
  ret i64 0, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %gen = alloca i64, align 8, !dbg !80
  %call = call i64 @List.new(), !dbg !80
  store i64 %call, ptr %gen, align 8, !dbg !80, !tbaa !6
    #dbg_declare(ptr %gen, !12, !DIExpression(), !81)
  %kill = alloca i64, align 8, !dbg !82
  %call4 = call i64 @List.new(), !dbg !82
  store i64 %call4, ptr %kill, align 8, !dbg !82, !tbaa !6
    #dbg_declare(ptr %kill, !14, !DIExpression(), !83)
  %num_blocks5 = load i64, ptr %num_blocks, align 8, !dbg !84, !tbaa !6
  %bid = alloca i64, align 8, !dbg !84
  store i64 0, ptr %bid, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !84
  %cmp = icmp slt i64 %i, %num_blocks5, !dbg !84
  br i1 %cmp, label %for.body, label %for.end, !dbg !84

for.body:                                         ; preds = %for.cond
  %gen6 = load i64, ptr %gen, align 8, !dbg !84, !tbaa !6
  %call7 = call i64 @List.push(i64 %gen6, i64 0), !dbg !84
  %kill8 = load i64, ptr %kill, align 8, !dbg !84, !tbaa !6
  %call9 = call i64 @List.push(i64 %kill8, i64 0), !dbg !84
  br label %for.inc, !dbg !84

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !84
  %i.next = add i64 %i.cur, 1, !dbg !84
  store i64 %i.next, ptr %bid, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.end:                                          ; preds = %for.cond
  %all_stmts10 = load i64, ptr %all_stmts, align 8, !dbg !85, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %all_stmts10), !dbg !85
  %si = alloca i64, align 8, !dbg !85
  store i64 0, ptr %si, align 8, !dbg !85
  br label %for.cond11, !dbg !85

for.cond11:                                       ; preds = %for.inc13, %for.end
  %i15 = load i64, ptr %si, align 8, !dbg !85
  %cmp16 = icmp slt i64 %i15, %tlen, !dbg !85
  br i1 %cmp16, label %for.body12, label %for.end14, !dbg !85

for.body12:                                       ; preds = %for.cond11
  %stmt_block_ids17 = load i64, ptr %stmt_block_ids, align 8, !dbg !86, !tbaa !6
  %si18 = load i64, ptr %si, align 8, !dbg !86, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %stmt_block_ids17, i64 %si18), !dbg !86
  %bid19 = alloca i64, align 8, !dbg !86
  store i64 %tget, ptr %bid19, align 8, !dbg !86
    #dbg_declare(ptr %bid19, !15, !DIExpression(), !87)
  %num_blocks20 = load i64, ptr %num_blocks, align 8, !dbg !86, !tbaa !6
  %ge = icmp sge i64 %tget, %num_blocks20, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  %cond21 = trunc i64 %ge.i64 to i1, !dbg !86
  br i1 %cond21, label %then22, label %else23, !dbg !86

for.inc13:                                        ; preds = %merge24
  %i.cur45 = load i64, ptr %si, align 8, !dbg !88
  %i.next46 = add i64 %i.cur45, 1, !dbg !88
  store i64 %i.next46, ptr %si, align 8, !dbg !88
  br label %for.cond11, !dbg !88

for.end14:                                        ; preds = %for.cond11
  %num_blocks47 = load i64, ptr %num_blocks, align 8, !dbg !89, !tbaa !6
  %bid48 = alloca i64, align 8, !dbg !89
  store i64 0, ptr %bid48, align 8, !dbg !89
  br label %for.cond49, !dbg !89

then22:                                           ; preds = %for.body12
  br label %merge24, !dbg !90

else23:                                           ; preds = %for.body12
  br label %merge24, !dbg !90

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ 0, %then22 ], [ 0, %else23 ], !dbg !90
  %all_stmts25 = load i64, ptr %all_stmts, align 8, !dbg !91, !tbaa !6
  %si26 = load i64, ptr %si, align 8, !dbg !91, !tbaa !6
  %tget27 = call i64 @__typed_list_get_8(i64 %all_stmts25, i64 %si26), !dbg !91
  %num_locals28 = load i64, ptr %num_locals, align 8, !dbg !91, !tbaa !6
  %call29 = call i64 @flat_stmt_reads(i64 %tget27, i64 %num_locals28), !dbg !91
  %r = alloca i64, align 8, !dbg !91
  store i64 %call29, ptr %r, align 8, !dbg !91
    #dbg_declare(ptr %r, !16, !DIExpression(), !92)
  %all_stmts30 = load i64, ptr %all_stmts, align 8, !dbg !93, !tbaa !6
  %si31 = load i64, ptr %si, align 8, !dbg !93, !tbaa !6
  %tget32 = call i64 @__typed_list_get_8(i64 %all_stmts30, i64 %si31), !dbg !93
  %num_locals33 = load i64, ptr %num_locals, align 8, !dbg !93, !tbaa !6
  %call34 = call i64 @flat_stmt_writes(i64 %tget32, i64 %num_locals33), !dbg !93
  %w = alloca i64, align 8, !dbg !93
  store i64 %call34, ptr %w, align 8, !dbg !93
    #dbg_declare(ptr %w, !17, !DIExpression(), !94)
  %kill35 = load i64, ptr %kill, align 8, !dbg !95, !tbaa !6
  %idx = call i64 @List.__index(i64 %kill35, i64 %tget), !dbg !95
  %cur_kill = alloca i64, align 8, !dbg !95
  store i64 %idx, ptr %cur_kill, align 8, !dbg !95
    #dbg_declare(ptr %cur_kill, !18, !DIExpression(), !96)
  %gen36 = load i64, ptr %gen, align 8, !dbg !97, !tbaa !6
  %gen37 = load i64, ptr %gen, align 8, !dbg !97, !tbaa !6
  %idx38 = call i64 @List.__index(i64 %gen37, i64 %tget), !dbg !97
  %and = and i64 %call29, %idx, !dbg !97
  %xor = xor i64 %call29, %and, !dbg !97
  %or = or i64 %idx38, %xor, !dbg !97
  %num_blocks39 = load i64, ptr %num_blocks, align 8, !dbg !97, !tbaa !6
  %call40 = call i64 @set_u64(i64 %gen36, i64 %tget, i64 %or, i64 %num_blocks39), !dbg !97
  store i64 %call40, ptr %gen, align 8, !dbg !97, !tbaa !6
  %kill41 = load i64, ptr %kill, align 8, !dbg !88, !tbaa !6
  %or42 = or i64 %idx, %call34, !dbg !88
  %num_blocks43 = load i64, ptr %num_blocks, align 8, !dbg !88, !tbaa !6
  %call44 = call i64 @set_u64(i64 %kill41, i64 %tget, i64 %or42, i64 %num_blocks43), !dbg !88
  store i64 %call44, ptr %kill, align 8, !dbg !88, !tbaa !6
  br label %for.inc13, !dbg !88

for.cond49:                                       ; preds = %for.inc51, %for.end14
  %i53 = load i64, ptr %bid48, align 8, !dbg !89
  %cmp54 = icmp slt i64 %i53, %num_blocks47, !dbg !89
  br i1 %cmp54, label %for.body50, label %for.end52, !dbg !89

for.body50:                                       ; preds = %for.cond49
  %block_terminators55 = load i64, ptr %block_terminators, align 8, !dbg !98, !tbaa !6
  %bid56 = load i64, ptr %bid48, align 8, !dbg !98, !tbaa !6
  %tget57 = call i64 @__typed_list_get_8(i64 %block_terminators55, i64 %bid56), !dbg !98
  %num_locals58 = load i64, ptr %num_locals, align 8, !dbg !98, !tbaa !6
  %call59 = call i64 @flat_term_reads(i64 %tget57, i64 %num_locals58), !dbg !98
  %tr = alloca i64, align 8, !dbg !98
  store i64 %call59, ptr %tr, align 8, !dbg !98
    #dbg_declare(ptr %tr, !19, !DIExpression(), !99)
  %kill60 = load i64, ptr %kill, align 8, !dbg !100, !tbaa !6
  %bid61 = load i64, ptr %bid48, align 8, !dbg !100, !tbaa !6
  %idx62 = call i64 @List.__index(i64 %kill60, i64 %bid61), !dbg !100
  %cur_kill63 = alloca i64, align 8, !dbg !100
  store i64 %idx62, ptr %cur_kill63, align 8, !dbg !100
    #dbg_declare(ptr %cur_kill63, !20, !DIExpression(), !101)
  %gen64 = load i64, ptr %gen, align 8, !dbg !102, !tbaa !6
  %bid65 = load i64, ptr %bid48, align 8, !dbg !102, !tbaa !6
  %gen66 = load i64, ptr %gen, align 8, !dbg !102, !tbaa !6
  %bid67 = load i64, ptr %bid48, align 8, !dbg !102, !tbaa !6
  %idx68 = call i64 @List.__index(i64 %gen66, i64 %bid67), !dbg !102
  %and69 = and i64 %call59, %idx62, !dbg !102
  %xor70 = xor i64 %call59, %and69, !dbg !102
  %or71 = or i64 %idx68, %xor70, !dbg !102
  %num_blocks72 = load i64, ptr %num_blocks, align 8, !dbg !102, !tbaa !6
  %call73 = call i64 @set_u64(i64 %gen64, i64 %bid65, i64 %or71, i64 %num_blocks72), !dbg !102
  store i64 %call73, ptr %gen, align 8, !dbg !102, !tbaa !6
  br label %for.inc51, !dbg !102

for.inc51:                                        ; preds = %for.body50
  %i.cur74 = load i64, ptr %bid48, align 8, !dbg !102
  %i.next75 = add i64 %i.cur74, 1, !dbg !102
  store i64 %i.next75, ptr %bid48, align 8, !dbg !102
  br label %for.cond49, !dbg !102

for.end52:                                        ; preds = %for.cond49
  %live_in = alloca i64, align 8, !dbg !103
  %call76 = call i64 @List.new(), !dbg !103
  store i64 %call76, ptr %live_in, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %live_in, !21, !DIExpression(), !104)
  %live_out = alloca i64, align 8, !dbg !105
  %call77 = call i64 @List.new(), !dbg !105
  store i64 %call77, ptr %live_out, align 8, !dbg !105, !tbaa !6
    #dbg_declare(ptr %live_out, !22, !DIExpression(), !106)
  %num_blocks78 = load i64, ptr %num_blocks, align 8, !dbg !107, !tbaa !6
  %bid79 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %bid79, align 8, !dbg !107
  br label %for.cond80, !dbg !107

for.cond80:                                       ; preds = %for.inc82, %for.end52
  %i84 = load i64, ptr %bid79, align 8, !dbg !107
  %cmp85 = icmp slt i64 %i84, %num_blocks78, !dbg !107
  br i1 %cmp85, label %for.body81, label %for.end83, !dbg !107

for.body81:                                       ; preds = %for.cond80
  %live_in86 = load i64, ptr %live_in, align 8, !dbg !107, !tbaa !6
  %call87 = call i64 @List.push(i64 %live_in86, i64 0), !dbg !107
  %live_out88 = load i64, ptr %live_out, align 8, !dbg !107, !tbaa !6
  %call89 = call i64 @List.push(i64 %live_out88, i64 0), !dbg !107
  br label %for.inc82, !dbg !107

for.inc82:                                        ; preds = %for.body81
  %i.cur90 = load i64, ptr %bid79, align 8, !dbg !107
  %i.next91 = add i64 %i.cur90, 1, !dbg !107
  store i64 %i.next91, ptr %bid79, align 8, !dbg !107
  br label %for.cond80, !dbg !107

for.end83:                                        ; preds = %for.cond80
  %changed = alloca i64, align 8, !dbg !108
  store i64 1, ptr %changed, align 8, !dbg !108, !tbaa !6
    #dbg_declare(ptr %changed, !23, !DIExpression(), !109)
  %iters = alloca i64, align 8, !dbg !110
  store i64 0, ptr %iters, align 8, !dbg !110, !tbaa !6
    #dbg_declare(ptr %iters, !24, !DIExpression(), !111)
  %rpo_order92 = load i64, ptr %rpo_order, align 8, !dbg !112, !tbaa !6
  %tlen93 = call i64 @__typed_list_len(i64 %rpo_order92), !dbg !112
  %rpo_len = alloca i64, align 8, !dbg !112
  store i64 %tlen93, ptr %rpo_len, align 8, !dbg !112
    #dbg_declare(ptr %rpo_len, !25, !DIExpression(), !113)
  br label %while.cond, !dbg !114

while.cond:                                       ; preds = %for.end106, %for.end83
  %changed94 = load i64, ptr %changed, align 8, !dbg !114, !tbaa !6
  %cond95 = trunc i64 %changed94 to i1, !dbg !114
  br i1 %cond95, label %while.body, label %while.end, !dbg !114

while.body:                                       ; preds = %while.cond
  %iters96 = load i64, ptr %iters, align 8, !dbg !114, !tbaa !6
  %gt = icmp sgt i64 %iters96, 1000, !dbg !114
  %gt.i64 = zext i1 %gt to i64, !dbg !114
  %cond97 = trunc i64 %gt.i64 to i1, !dbg !114
  br i1 %cond97, label %then98, label %else99, !dbg !114

while.end:                                        ; preds = %then98, %while.cond
  %iters176 = load i64, ptr %iters, align 8, !dbg !115, !tbaa !6
  store i64 %iters176, ptr @_pass_liveness_iters, align 8, !dbg !115, !tbaa !6
  %dead_blocks = alloca i64, align 8, !dbg !116
  store i64 0, ptr %dead_blocks, align 8, !dbg !116, !tbaa !6
    #dbg_declare(ptr %dead_blocks, !35, !DIExpression(), !117)
  %num_blocks177 = load i64, ptr %num_blocks, align 8, !dbg !118, !tbaa !6
  %bid178 = alloca i64, align 8, !dbg !118
  store i64 0, ptr %bid178, align 8, !dbg !118
  br label %for.cond179, !dbg !118

then98:                                           ; preds = %while.body
  br label %while.end, !dbg !119

else99:                                           ; preds = %while.body
  br label %merge100, !dbg !119

merge100:                                         ; preds = %else99, %post.break
  %ifval101 = phi i64 [ 0, %post.break ], [ 0, %else99 ], !dbg !119
  %iters102 = load i64, ptr %iters, align 8, !dbg !120, !tbaa !6
  %add = add i64 %iters102, 1, !dbg !120
  store i64 %add, ptr %iters, align 8, !dbg !120, !tbaa !6
  store i64 0, ptr %changed, align 8, !dbg !121, !tbaa !6
  %ri_plus = alloca i64, align 8, !dbg !122
  store i64 0, ptr %ri_plus, align 8, !dbg !122
  br label %for.cond103, !dbg !122

post.break:                                       ; No predecessors!
  br label %merge100, !dbg !119

for.cond103:                                      ; preds = %for.inc105, %merge100
  %i107 = load i64, ptr %ri_plus, align 8, !dbg !122
  %cmp108 = icmp slt i64 %i107, %tlen93, !dbg !122
  br i1 %cmp108, label %for.body104, label %for.end106, !dbg !122

for.body104:                                      ; preds = %for.cond103
  %sub = sub i64 %tlen93, 1, !dbg !123
  %ri_plus109 = load i64, ptr %ri_plus, align 8, !dbg !123, !tbaa !6
  %sub110 = sub i64 %sub, %ri_plus109, !dbg !123
  %ri = alloca i64, align 8, !dbg !123
  store i64 %sub110, ptr %ri, align 8, !dbg !123
    #dbg_declare(ptr %ri, !26, !DIExpression(), !124)
  %rpo_order111 = load i64, ptr %rpo_order, align 8, !dbg !125, !tbaa !6
  %tget112 = call i64 @__typed_list_get_8(i64 %rpo_order111, i64 %sub110), !dbg !125
  %bid113 = alloca i64, align 8, !dbg !125
  store i64 %tget112, ptr %bid113, align 8, !dbg !125
    #dbg_declare(ptr %bid113, !27, !DIExpression(), !126)
  %new_out = alloca i64, align 8, !dbg !127
  store i64 0, ptr %new_out, align 8, !dbg !127, !tbaa !6
    #dbg_declare(ptr %new_out, !28, !DIExpression(), !128)
  %succ_counts114 = load i64, ptr %succ_counts, align 8, !dbg !129, !tbaa !6
  %tget115 = call i64 @__typed_list_get_8(i64 %succ_counts114, i64 %tget112), !dbg !129
  %sc = alloca i64, align 8, !dbg !129
  store i64 %tget115, ptr %sc, align 8, !dbg !129
    #dbg_declare(ptr %sc, !29, !DIExpression(), !130)
  %succ_offsets116 = load i64, ptr %succ_offsets, align 8, !dbg !131, !tbaa !6
  %tget117 = call i64 @__typed_list_get_8(i64 %succ_offsets116, i64 %tget112), !dbg !131
  %s_off = alloca i64, align 8, !dbg !131
  store i64 %tget117, ptr %s_off, align 8, !dbg !131
    #dbg_declare(ptr %s_off, !30, !DIExpression(), !132)
  %si118 = alloca i64, align 8, !dbg !133
  store i64 0, ptr %si118, align 8, !dbg !133
  br label %for.cond119, !dbg !133

for.inc105:                                       ; preds = %merge168
  %i.cur174 = load i64, ptr %ri_plus, align 8, !dbg !134
  %i.next175 = add i64 %i.cur174, 1, !dbg !134
  store i64 %i.next175, ptr %ri_plus, align 8, !dbg !134
  br label %for.cond103, !dbg !134

for.end106:                                       ; preds = %for.cond103
  br label %while.cond, !dbg !134

for.cond119:                                      ; preds = %for.inc121, %for.body104
  %i123 = load i64, ptr %si118, align 8, !dbg !133
  %cmp124 = icmp slt i64 %i123, %tget115, !dbg !133
  br i1 %cmp124, label %for.body120, label %for.end122, !dbg !133

for.body120:                                      ; preds = %for.cond119
  %succ_ids125 = load i64, ptr %succ_ids, align 8, !dbg !135, !tbaa !6
  %si126 = load i64, ptr %si118, align 8, !dbg !135, !tbaa !6
  %add127 = add i64 %tget117, %si126, !dbg !135
  %tget128 = call i64 @__typed_list_get_8(i64 %succ_ids125, i64 %add127), !dbg !135
  %succ = alloca i64, align 8, !dbg !135
  store i64 %tget128, ptr %succ, align 8, !dbg !135
    #dbg_declare(ptr %succ, !31, !DIExpression(), !136)
  %num_blocks129 = load i64, ptr %num_blocks, align 8, !dbg !135, !tbaa !6
  %lt = icmp slt i64 %tget128, %num_blocks129, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond130 = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond130, label %then131, label %else132, !dbg !135

for.inc121:                                       ; preds = %merge133
  %i.cur139 = load i64, ptr %si118, align 8, !dbg !137
  %i.next140 = add i64 %i.cur139, 1, !dbg !137
  store i64 %i.next140, ptr %si118, align 8, !dbg !137
  br label %for.cond119, !dbg !137

for.end122:                                       ; preds = %for.cond119
  %kill141 = load i64, ptr %kill, align 8, !dbg !138, !tbaa !6
  %idx142 = call i64 @List.__index(i64 %kill141, i64 %tget112), !dbg !138
  %k = alloca i64, align 8, !dbg !138
  store i64 %idx142, ptr %k, align 8, !dbg !138
    #dbg_declare(ptr %k, !32, !DIExpression(), !139)
  %new_out143 = load i64, ptr %new_out, align 8, !dbg !140, !tbaa !6
  %new_out144 = load i64, ptr %new_out, align 8, !dbg !140, !tbaa !6
  %and145 = and i64 %new_out144, %idx142, !dbg !140
  %xor146 = xor i64 %new_out143, %and145, !dbg !140
  %diff = alloca i64, align 8, !dbg !140
  store i64 %xor146, ptr %diff, align 8, !dbg !140
    #dbg_declare(ptr %diff, !33, !DIExpression(), !141)
  %gen147 = load i64, ptr %gen, align 8, !dbg !142, !tbaa !6
  %idx148 = call i64 @List.__index(i64 %gen147, i64 %tget112), !dbg !142
  %or149 = or i64 %idx148, %xor146, !dbg !142
  %new_in = alloca i64, align 8, !dbg !142
  store i64 %or149, ptr %new_in, align 8, !dbg !142
    #dbg_declare(ptr %new_in, !34, !DIExpression(), !143)
  %live_in150 = load i64, ptr %live_in, align 8, !dbg !142, !tbaa !6
  %idx151 = call i64 @List.__index(i64 %live_in150, i64 %tget112), !dbg !142
  %ne = icmp ne i64 %or149, %idx151, !dbg !142
  %ne.i64 = zext i1 %ne to i64, !dbg !142
  %cond152 = trunc i64 %ne.i64 to i1, !dbg !142
  br i1 %cond152, label %then153, label %else154, !dbg !142

then131:                                          ; preds = %for.body120
  %new_out134 = load i64, ptr %new_out, align 8, !dbg !137, !tbaa !6
  %live_in135 = load i64, ptr %live_in, align 8, !dbg !137, !tbaa !6
  %idx136 = call i64 @List.__index(i64 %live_in135, i64 %tget128), !dbg !137
  %or137 = or i64 %new_out134, %idx136, !dbg !137
  store i64 %or137, ptr %new_out, align 8, !dbg !137, !tbaa !6
  br label %merge133, !dbg !137

else132:                                          ; preds = %for.body120
  br label %merge133, !dbg !137

merge133:                                         ; preds = %else132, %then131
  %ifval138 = phi i64 [ %or137, %then131 ], [ 0, %else132 ], !dbg !137
  br label %for.inc121, !dbg !137

then153:                                          ; preds = %for.end122
  %live_in156 = load i64, ptr %live_in, align 8, !dbg !144, !tbaa !6
  %num_blocks157 = load i64, ptr %num_blocks, align 8, !dbg !144, !tbaa !6
  %call158 = call i64 @set_u64(i64 %live_in156, i64 %tget112, i64 %or149, i64 %num_blocks157), !dbg !144
  store i64 %call158, ptr %live_in, align 8, !dbg !144, !tbaa !6
  store i64 1, ptr %changed, align 8, !dbg !145, !tbaa !6
  br label %merge155, !dbg !145

else154:                                          ; preds = %for.end122
  br label %merge155, !dbg !145

merge155:                                         ; preds = %else154, %then153
  %ifval159 = phi i64 [ 1, %then153 ], [ 0, %else154 ], !dbg !145
  %new_out160 = load i64, ptr %new_out, align 8, !dbg !145, !tbaa !6
  %live_out161 = load i64, ptr %live_out, align 8, !dbg !145, !tbaa !6
  %idx162 = call i64 @List.__index(i64 %live_out161, i64 %tget112), !dbg !145
  %ne163 = icmp ne i64 %new_out160, %idx162, !dbg !145
  %ne.i64164 = zext i1 %ne163 to i64, !dbg !145
  %cond165 = trunc i64 %ne.i64164 to i1, !dbg !145
  br i1 %cond165, label %then166, label %else167, !dbg !145

then166:                                          ; preds = %merge155
  %live_out169 = load i64, ptr %live_out, align 8, !dbg !146, !tbaa !6
  %new_out170 = load i64, ptr %new_out, align 8, !dbg !146, !tbaa !6
  %num_blocks171 = load i64, ptr %num_blocks, align 8, !dbg !146, !tbaa !6
  %call172 = call i64 @set_u64(i64 %live_out169, i64 %tget112, i64 %new_out170, i64 %num_blocks171), !dbg !146
  store i64 %call172, ptr %live_out, align 8, !dbg !146, !tbaa !6
  store i64 1, ptr %changed, align 8, !dbg !134, !tbaa !6
  br label %merge168, !dbg !134

else167:                                          ; preds = %merge155
  br label %merge168, !dbg !134

merge168:                                         ; preds = %else167, %then166
  %ifval173 = phi i64 [ 1, %then166 ], [ 0, %else167 ], !dbg !134
  br label %for.inc105, !dbg !134

for.cond179:                                      ; preds = %for.inc181, %while.end
  %i183 = load i64, ptr %bid178, align 8, !dbg !118
  %cmp184 = icmp slt i64 %i183, %num_blocks177, !dbg !118
  br i1 %cmp184, label %for.body180, label %for.end182, !dbg !118

for.body180:                                      ; preds = %for.cond179
  %reachable185 = load i64, ptr %reachable, align 8, !dbg !118, !tbaa !6
  %bid186 = load i64, ptr %bid178, align 8, !dbg !118, !tbaa !6
  %tget187 = call i64 @__typed_list_get_8(i64 %reachable185, i64 %bid186), !dbg !118
  %eq188 = icmp eq i64 %tget187, 0, !dbg !118
  %eq.i64189 = zext i1 %eq188 to i64, !dbg !118
  %cond190 = trunc i64 %eq.i64189 to i1, !dbg !118
  br i1 %cond190, label %then191, label %else192, !dbg !118

for.inc181:                                       ; preds = %merge193
  %i.cur197 = load i64, ptr %bid178, align 8, !dbg !147
  %i.next198 = add i64 %i.cur197, 1, !dbg !147
  store i64 %i.next198, ptr %bid178, align 8, !dbg !147
  br label %for.cond179, !dbg !147

for.end182:                                       ; preds = %for.cond179
  %dead_blocks199 = load i64, ptr %dead_blocks, align 8, !dbg !148, !tbaa !6
  store i64 %dead_blocks199, ptr @_pass_dce_blocks_removed, align 8, !dbg !148, !tbaa !6
  %total_borrows = alloca i64, align 8, !dbg !149
  store i64 0, ptr %total_borrows, align 8, !dbg !149, !tbaa !6
    #dbg_declare(ptr %total_borrows, !36, !DIExpression(), !150)
  %total_mut_borrows = alloca i64, align 8, !dbg !151
  store i64 0, ptr %total_mut_borrows, align 8, !dbg !151, !tbaa !6
    #dbg_declare(ptr %total_mut_borrows, !37, !DIExpression(), !152)
  %borrow_conflicts = alloca i64, align 8, !dbg !153
  store i64 0, ptr %borrow_conflicts, align 8, !dbg !153, !tbaa !6
    #dbg_declare(ptr %borrow_conflicts, !38, !DIExpression(), !154)
  %shared_mask = alloca i64, align 8, !dbg !155
  store i64 0, ptr %shared_mask, align 8, !dbg !155, !tbaa !6
    #dbg_declare(ptr %shared_mask, !39, !DIExpression(), !156)
  %mut_mask = alloca i64, align 8, !dbg !157
  store i64 0, ptr %mut_mask, align 8, !dbg !157, !tbaa !6
    #dbg_declare(ptr %mut_mask, !40, !DIExpression(), !158)
  %num_locals200 = load i64, ptr %num_locals, align 8, !dbg !157, !tbaa !6
  %le = icmp sle i64 %num_locals200, 64, !dbg !157
  %le.i64 = zext i1 %le to i64, !dbg !157
  %cond201 = trunc i64 %le.i64 to i1, !dbg !157
  br i1 %cond201, label %then202, label %else203, !dbg !157

then191:                                          ; preds = %for.body180
  %dead_blocks194 = load i64, ptr %dead_blocks, align 8, !dbg !147, !tbaa !6
  %add195 = add i64 %dead_blocks194, 1, !dbg !147
  store i64 %add195, ptr %dead_blocks, align 8, !dbg !147, !tbaa !6
  br label %merge193, !dbg !147

else192:                                          ; preds = %for.body180
  br label %merge193, !dbg !147

merge193:                                         ; preds = %else192, %then191
  %ifval196 = phi i64 [ %add195, %then191 ], [ 0, %else192 ], !dbg !147
  br label %for.inc181, !dbg !147

then202:                                          ; preds = %for.end182
  %all_stmts205 = load i64, ptr %all_stmts, align 8, !dbg !159, !tbaa !6
  %tlen206 = call i64 @__typed_list_len(i64 %all_stmts205), !dbg !159
  %si207 = alloca i64, align 8, !dbg !159
  store i64 0, ptr %si207, align 8, !dbg !159
  br label %for.cond208, !dbg !159

else203:                                          ; preds = %for.end182
  br label %merge204, !dbg !160

merge204:                                         ; preds = %else203, %for.end211
  %ifval317 = phi i64 [ 0, %for.end211 ], [ 0, %else203 ], !dbg !160
  %total_mut_borrows318 = load i64, ptr %total_mut_borrows, align 8, !dbg !161, !tbaa !6
  %shl = shl i64 %total_mut_borrows318, 32, !dbg !161
  %total_borrows319 = load i64, ptr %total_borrows, align 8, !dbg !161, !tbaa !6
  %and320 = and i64 %total_borrows319, 4294967295, !dbg !161
  %or321 = or i64 %shl, %and320, !dbg !161
  store i64 %or321, ptr @_pass_lifetime_errors, align 8, !dbg !161, !tbaa !6
  %borrow_conflicts322 = load i64, ptr %borrow_conflicts, align 8, !dbg !161, !tbaa !6
  %gt323 = icmp sgt i64 %borrow_conflicts322, 0, !dbg !161
  %gt.i64324 = zext i1 %gt323 to i64, !dbg !161
  %and.l = trunc i64 %gt.i64324 to i1, !dbg !161
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !161

for.cond208:                                      ; preds = %for.inc210, %then202
  %i212 = load i64, ptr %si207, align 8, !dbg !159
  %cmp213 = icmp slt i64 %i212, %tlen206, !dbg !159
  br i1 %cmp213, label %for.body209, label %for.end211, !dbg !159

for.body209:                                      ; preds = %for.cond208
  %stmt_block_ids214 = load i64, ptr %stmt_block_ids, align 8, !dbg !162, !tbaa !6
  %si215 = load i64, ptr %si207, align 8, !dbg !162, !tbaa !6
  %tget216 = call i64 @__typed_list_get_8(i64 %stmt_block_ids214, i64 %si215), !dbg !162
  %sid = alloca i64, align 8, !dbg !162
  store i64 %tget216, ptr %sid, align 8, !dbg !162
    #dbg_declare(ptr %sid, !41, !DIExpression(), !163)
  %num_blocks217 = load i64, ptr %num_blocks, align 8, !dbg !162, !tbaa !6
  %ge218 = icmp sge i64 %tget216, %num_blocks217, !dbg !162
  %ge.i64219 = zext i1 %ge218 to i64, !dbg !162
  %cond220 = trunc i64 %ge.i64219 to i1, !dbg !162
  br i1 %cond220, label %then221, label %else222, !dbg !162

for.inc210:                                       ; preds = %merge287
  %i.cur315 = load i64, ptr %si207, align 8, !dbg !160
  %i.next316 = add i64 %i.cur315, 1, !dbg !160
  store i64 %i.next316, ptr %si207, align 8, !dbg !160
  br label %for.cond208, !dbg !160

for.end211:                                       ; preds = %for.cond208
  br label %merge204, !dbg !160

then221:                                          ; preds = %for.body209
  br label %merge223, !dbg !164

else222:                                          ; preds = %for.body209
  br label %merge223, !dbg !164

merge223:                                         ; preds = %else222, %then221
  %ifval224 = phi i64 [ 0, %then221 ], [ 0, %else222 ], !dbg !164
  %reachable225 = load i64, ptr %reachable, align 8, !dbg !164, !tbaa !6
  %tget226 = call i64 @__typed_list_get_8(i64 %reachable225, i64 %tget216), !dbg !164
  %eq227 = icmp eq i64 %tget226, 0, !dbg !164
  %eq.i64228 = zext i1 %eq227 to i64, !dbg !164
  %cond229 = trunc i64 %eq.i64228 to i1, !dbg !164
  br i1 %cond229, label %then230, label %else231, !dbg !164

then230:                                          ; preds = %merge223
  br label %merge232, !dbg !165

else231:                                          ; preds = %merge223
  br label %merge232, !dbg !165

merge232:                                         ; preds = %else231, %then230
  %ifval233 = phi i64 [ 0, %then230 ], [ 0, %else231 ], !dbg !165
  %all_stmts234 = load i64, ptr %all_stmts, align 8, !dbg !166, !tbaa !6
  %si235 = load i64, ptr %si207, align 8, !dbg !166, !tbaa !6
  %tget236 = call i64 @__typed_list_get_8(i64 %all_stmts234, i64 %si235), !dbg !166
  %call237 = call i64 @flat_stmt_borrow_count(i64 %tget236), !dbg !166
  %bc = alloca i64, align 8, !dbg !166
  store i64 %call237, ptr %bc, align 8, !dbg !166
    #dbg_declare(ptr %bc, !42, !DIExpression(), !167)
  %all_stmts238 = load i64, ptr %all_stmts, align 8, !dbg !168, !tbaa !6
  %si239 = load i64, ptr %si207, align 8, !dbg !168, !tbaa !6
  %tget240 = call i64 @__typed_list_get_8(i64 %all_stmts238, i64 %si239), !dbg !168
  %call241 = call i64 @flat_stmt_mut_borrow_count(i64 %tget240), !dbg !168
  %mc = alloca i64, align 8, !dbg !168
  store i64 %call241, ptr %mc, align 8, !dbg !168
    #dbg_declare(ptr %mc, !43, !DIExpression(), !169)
  %total_borrows242 = load i64, ptr %total_borrows, align 8, !dbg !170, !tbaa !6
  %add243 = add i64 %total_borrows242, %call237, !dbg !170
  store i64 %add243, ptr %total_borrows, align 8, !dbg !170, !tbaa !6
  %total_mut_borrows244 = load i64, ptr %total_mut_borrows, align 8, !dbg !171, !tbaa !6
  %add245 = add i64 %total_mut_borrows244, %call241, !dbg !171
  store i64 %add245, ptr %total_mut_borrows, align 8, !dbg !171, !tbaa !6
  %gt246 = icmp sgt i64 %call241, 0, !dbg !171
  %gt.i64247 = zext i1 %gt246 to i64, !dbg !171
  %cond248 = trunc i64 %gt.i64247 to i1, !dbg !171
  br i1 %cond248, label %then249, label %else250, !dbg !171

then249:                                          ; preds = %merge232
  %all_stmts252 = load i64, ptr %all_stmts, align 8, !dbg !172, !tbaa !6
  %si253 = load i64, ptr %si207, align 8, !dbg !172, !tbaa !6
  %tget254 = call i64 @__typed_list_get_8(i64 %all_stmts252, i64 %si253), !dbg !172
  %num_locals255 = load i64, ptr %num_locals, align 8, !dbg !172, !tbaa !6
  %call256 = call i64 @flat_stmt_writes(i64 %tget254, i64 %num_locals255), !dbg !172
  %writes = alloca i64, align 8, !dbg !172
  store i64 %call256, ptr %writes, align 8, !dbg !172
    #dbg_declare(ptr %writes, !44, !DIExpression(), !173)
  %shared_mask257 = load i64, ptr %shared_mask, align 8, !dbg !172, !tbaa !6
  %and258 = and i64 %call256, %shared_mask257, !dbg !172
  %ne259 = icmp ne i64 %and258, 0, !dbg !172
  %ne.i64260 = zext i1 %ne259 to i64, !dbg !172
  %cond261 = trunc i64 %ne.i64260 to i1, !dbg !172
  br i1 %cond261, label %then262, label %else263, !dbg !172

else250:                                          ; preds = %merge232
  br label %merge251, !dbg !174

merge251:                                         ; preds = %else250, %merge275
  %ifval281 = phi i64 [ %or280, %merge275 ], [ 0, %else250 ], !dbg !174
  %gt282 = icmp sgt i64 %call237, 0, !dbg !174
  %gt.i64283 = zext i1 %gt282 to i64, !dbg !174
  %cond284 = trunc i64 %gt.i64283 to i1, !dbg !174
  br i1 %cond284, label %then285, label %else286, !dbg !174

then262:                                          ; preds = %then249
  %borrow_conflicts265 = load i64, ptr %borrow_conflicts, align 8, !dbg !175, !tbaa !6
  %add266 = add i64 %borrow_conflicts265, 1, !dbg !175
  store i64 %add266, ptr %borrow_conflicts, align 8, !dbg !175, !tbaa !6
  br label %merge264, !dbg !175

else263:                                          ; preds = %then249
  br label %merge264, !dbg !175

merge264:                                         ; preds = %else263, %then262
  %ifval267 = phi i64 [ %add266, %then262 ], [ 0, %else263 ], !dbg !175
  %mut_mask268 = load i64, ptr %mut_mask, align 8, !dbg !175, !tbaa !6
  %and269 = and i64 %call256, %mut_mask268, !dbg !175
  %ne270 = icmp ne i64 %and269, 0, !dbg !175
  %ne.i64271 = zext i1 %ne270 to i64, !dbg !175
  %cond272 = trunc i64 %ne.i64271 to i1, !dbg !175
  br i1 %cond272, label %then273, label %else274, !dbg !175

then273:                                          ; preds = %merge264
  %borrow_conflicts276 = load i64, ptr %borrow_conflicts, align 8, !dbg !176, !tbaa !6
  %add277 = add i64 %borrow_conflicts276, 1, !dbg !176
  store i64 %add277, ptr %borrow_conflicts, align 8, !dbg !176, !tbaa !6
  br label %merge275, !dbg !176

else274:                                          ; preds = %merge264
  br label %merge275, !dbg !176

merge275:                                         ; preds = %else274, %then273
  %ifval278 = phi i64 [ %add277, %then273 ], [ 0, %else274 ], !dbg !176
  %mut_mask279 = load i64, ptr %mut_mask, align 8, !dbg !174, !tbaa !6
  %or280 = or i64 %mut_mask279, %call256, !dbg !174
  store i64 %or280, ptr %mut_mask, align 8, !dbg !174, !tbaa !6
  br label %merge251, !dbg !174

then285:                                          ; preds = %merge251
  %eq288 = icmp eq i64 %call241, 0, !dbg !174
  %eq.i64289 = zext i1 %eq288 to i64, !dbg !174
  %cond290 = trunc i64 %eq.i64289 to i1, !dbg !174
  br i1 %cond290, label %then291, label %else292, !dbg !174

else286:                                          ; preds = %merge251
  br label %merge287, !dbg !160

merge287:                                         ; preds = %else286, %merge293
  %ifval314 = phi i64 [ %ifval313, %merge293 ], [ 0, %else286 ], !dbg !160
  br label %for.inc210, !dbg !160

then291:                                          ; preds = %then285
  %all_stmts294 = load i64, ptr %all_stmts, align 8, !dbg !177, !tbaa !6
  %si295 = load i64, ptr %si207, align 8, !dbg !177, !tbaa !6
  %tget296 = call i64 @__typed_list_get_8(i64 %all_stmts294, i64 %si295), !dbg !177
  %num_locals297 = load i64, ptr %num_locals, align 8, !dbg !177, !tbaa !6
  %call298 = call i64 @flat_stmt_writes(i64 %tget296, i64 %num_locals297), !dbg !177
  %writes299 = alloca i64, align 8, !dbg !177
  store i64 %call298, ptr %writes299, align 8, !dbg !177
    #dbg_declare(ptr %writes299, !45, !DIExpression(), !178)
  %mut_mask300 = load i64, ptr %mut_mask, align 8, !dbg !177, !tbaa !6
  %and301 = and i64 %call298, %mut_mask300, !dbg !177
  %ne302 = icmp ne i64 %and301, 0, !dbg !177
  %ne.i64303 = zext i1 %ne302 to i64, !dbg !177
  %cond304 = trunc i64 %ne.i64303 to i1, !dbg !177
  br i1 %cond304, label %then305, label %else306, !dbg !177

else292:                                          ; preds = %then285
  br label %merge293, !dbg !160

merge293:                                         ; preds = %else292, %merge307
  %ifval313 = phi i64 [ %or312, %merge307 ], [ 0, %else292 ], !dbg !160
  br label %merge287, !dbg !160

then305:                                          ; preds = %then291
  %borrow_conflicts308 = load i64, ptr %borrow_conflicts, align 8, !dbg !179, !tbaa !6
  %add309 = add i64 %borrow_conflicts308, 1, !dbg !179
  store i64 %add309, ptr %borrow_conflicts, align 8, !dbg !179, !tbaa !6
  br label %merge307, !dbg !179

else306:                                          ; preds = %then291
  br label %merge307, !dbg !179

merge307:                                         ; preds = %else306, %then305
  %ifval310 = phi i64 [ %add309, %then305 ], [ 0, %else306 ], !dbg !179
  %shared_mask311 = load i64, ptr %shared_mask, align 8, !dbg !160, !tbaa !6
  %or312 = or i64 %shared_mask311, %call298, !dbg !160
  store i64 %or312, ptr %shared_mask, align 8, !dbg !160, !tbaa !6
  br label %merge293, !dbg !160

and.rhs:                                          ; preds = %merge204
  %_verbose = load i64, ptr @_verbose, align 8, !dbg !161, !tbaa !6
  %and.r = trunc i64 %_verbose to i1, !dbg !161
  br label %and.merge, !dbg !161

and.merge:                                        ; preds = %and.rhs, %merge204
  %and325 = phi i64 [ 0, %merge204 ], [ %_verbose, %and.rhs ], !dbg !161
  %cond326 = trunc i64 %and325 to i1, !dbg !161
  br i1 %cond326, label %then327, label %else328, !dbg !161

then327:                                          ; preds = %and.merge
  %num_locals330 = load i64, ptr %num_locals, align 8, !dbg !180, !tbaa !6
  %lid = alloca i64, align 8, !dbg !180
  store i64 0, ptr %lid, align 8, !dbg !180
  br label %for.cond331, !dbg !180

else328:                                          ; preds = %and.merge
  br label %merge329, !dbg !181

merge329:                                         ; preds = %else328, %for.end334
  %ifval387 = phi i64 [ 0, %for.end334 ], [ 0, %else328 ], !dbg !181
  %escape_mask = alloca i64, align 8, !dbg !182
  store i64 0, ptr %escape_mask, align 8, !dbg !182, !tbaa !6
    #dbg_declare(ptr %escape_mask, !50, !DIExpression(), !183)
  %num_locals388 = load i64, ptr %num_locals, align 8, !dbg !182, !tbaa !6
  %le389 = icmp sle i64 %num_locals388, 64, !dbg !182
  %le.i64390 = zext i1 %le389 to i64, !dbg !182
  %cond391 = trunc i64 %le.i64390 to i1, !dbg !182
  br i1 %cond391, label %then392, label %else393, !dbg !182

for.cond331:                                      ; preds = %for.inc333, %then327
  %i335 = load i64, ptr %lid, align 8, !dbg !180
  %cmp336 = icmp slt i64 %i335, %num_locals330, !dbg !180
  br i1 %cmp336, label %for.body332, label %for.end334, !dbg !180

for.body332:                                      ; preds = %for.cond331
  %lid337 = load i64, ptr %lid, align 8, !dbg !180, !tbaa !6
  %ge338 = icmp sge i64 %lid337, 64, !dbg !180
  %ge.i64339 = zext i1 %ge338 to i64, !dbg !180
  %cond340 = trunc i64 %ge.i64339 to i1, !dbg !180
  br i1 %cond340, label %then341, label %else342, !dbg !180

for.inc333:                                       ; preds = %merge363
  %i.cur385 = load i64, ptr %lid, align 8, !dbg !181
  %i.next386 = add i64 %i.cur385, 1, !dbg !181
  store i64 %i.next386, ptr %lid, align 8, !dbg !181
  br label %for.cond331, !dbg !181

for.end334:                                       ; preds = %for.cond331
  br label %merge329, !dbg !181

then341:                                          ; preds = %for.body332
  br label %merge343, !dbg !184

else342:                                          ; preds = %for.body332
  br label %merge343, !dbg !184

merge343:                                         ; preds = %else342, %then341
  %ifval344 = phi i64 [ 0, %then341 ], [ 0, %else342 ], !dbg !184
  %one = alloca i64, align 8, !dbg !185
  store i64 1, ptr %one, align 8, !dbg !185
    #dbg_declare(ptr %one, !46, !DIExpression(), !186)
  %lid345 = load i64, ptr %lid, align 8, !dbg !187, !tbaa !6
  %shl346 = shl i64 1, %lid345, !dbg !187
  %lbit = alloca i64, align 8, !dbg !187
  store i64 %shl346, ptr %lbit, align 8, !dbg !187
    #dbg_declare(ptr %lbit, !47, !DIExpression(), !188)
  %shared_mask347 = load i64, ptr %shared_mask, align 8, !dbg !189, !tbaa !6
  %and348 = and i64 %shared_mask347, %shl346, !dbg !189
  %ne349 = icmp ne i64 %and348, 0, !dbg !189
  %ne.i64350 = zext i1 %ne349 to i64, !dbg !189
  %has_shared = alloca i64, align 8, !dbg !189
  store i64 %ne.i64350, ptr %has_shared, align 8, !dbg !189
    #dbg_declare(ptr %has_shared, !48, !DIExpression(), !190)
  %mut_mask351 = load i64, ptr %mut_mask, align 8, !dbg !181, !tbaa !6
  %and352 = and i64 %mut_mask351, %shl346, !dbg !181
  %ne353 = icmp ne i64 %and352, 0, !dbg !181
  %ne.i64354 = zext i1 %ne353 to i64, !dbg !181
  %has_mut = alloca i64, align 8, !dbg !181
  store i64 %ne.i64354, ptr %has_mut, align 8, !dbg !181
    #dbg_declare(ptr %has_mut, !49, !DIExpression(), !191)
  %and.l355 = trunc i64 %ne.i64350 to i1, !dbg !181
  br i1 %and.l355, label %and.rhs356, label %and.merge357, !dbg !181

and.rhs356:                                       ; preds = %merge343
  %and.r358 = trunc i64 %ne.i64354 to i1, !dbg !181
  br label %and.merge357, !dbg !181

and.merge357:                                     ; preds = %and.rhs356, %merge343
  %and359 = phi i64 [ 0, %merge343 ], [ %ne.i64354, %and.rhs356 ], !dbg !181
  %cond360 = trunc i64 %and359 to i1, !dbg !181
  br i1 %cond360, label %then361, label %else362, !dbg !181

then361:                                          ; preds = %and.merge357
  %call364 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !181
  %lid365 = load i64, ptr %lid, align 8, !dbg !181, !tbaa !6
  %local_names366 = load i64, ptr %local_names, align 8, !dbg !181, !tbaa !6
  %tlen367 = call i64 @__typed_list_len(i64 %local_names366), !dbg !181
  %lt368 = icmp slt i64 %lid365, %tlen367, !dbg !181
  %lt.i64369 = zext i1 %lt368 to i64, !dbg !181
  %cond370 = trunc i64 %lt.i64369 to i1, !dbg !181
  br i1 %cond370, label %then371, label %else372, !dbg !181

else362:                                          ; preds = %and.merge357
  br label %merge363, !dbg !181

merge363:                                         ; preds = %else362, %merge373
  %ifval384 = phi i64 [ %call383, %merge373 ], [ 0, %else362 ], !dbg !181
  br label %for.inc333, !dbg !181

then371:                                          ; preds = %then361
  %local_names374 = load i64, ptr %local_names, align 8, !dbg !181, !tbaa !6
  %lid375 = load i64, ptr %lid, align 8, !dbg !181, !tbaa !6
  %tget376 = call i64 @__typed_list_get_8(i64 %local_names374, i64 %lid375), !dbg !181
  %call377 = call i64 @eprint(i64 %tget376), !dbg !181
  br label %merge373, !dbg !181

else372:                                          ; preds = %then361
  %call378 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !181
  br label %merge373, !dbg !181

merge373:                                         ; preds = %else372, %then371
  %ifval379 = phi i64 [ %call377, %then371 ], [ %call378, %else372 ], !dbg !181
  %call380 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !181
  %fn_name381 = load i64, ptr %fn_name, align 8, !dbg !181, !tbaa !6
  %call382 = call i64 @eprint(i64 %fn_name381), !dbg !181
  %call383 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !181
  br label %merge363, !dbg !181

then392:                                          ; preds = %merge329
  %all_stmts395 = load i64, ptr %all_stmts, align 8, !dbg !192, !tbaa !6
  %tlen396 = call i64 @__typed_list_len(i64 %all_stmts395), !dbg !192
  %si397 = alloca i64, align 8, !dbg !192
  store i64 0, ptr %si397, align 8, !dbg !192
  br label %for.cond398, !dbg !192

else393:                                          ; preds = %merge329
  br label %merge394, !dbg !193

merge394:                                         ; preds = %else393, %for.end439
  %ifval461 = phi i64 [ 0, %for.end439 ], [ 0, %else393 ], !dbg !193
  %escape_count = alloca i64, align 8, !dbg !194
  store i64 0, ptr %escape_count, align 8, !dbg !194, !tbaa !6
    #dbg_declare(ptr %escape_count, !52, !DIExpression(), !195)
  %local_mask = alloca i64, align 8, !dbg !196
  %escape_mask462 = load i64, ptr %escape_mask, align 8, !dbg !196, !tbaa !6
  store i64 %escape_mask462, ptr %local_mask, align 8, !dbg !196, !tbaa !6
    #dbg_declare(ptr %local_mask, !53, !DIExpression(), !197)
  br label %while.cond463, !dbg !198

for.cond398:                                      ; preds = %for.inc400, %then392
  %i402 = load i64, ptr %si397, align 8, !dbg !192
  %cmp403 = icmp slt i64 %i402, %tlen396, !dbg !192
  br i1 %cmp403, label %for.body399, label %for.end401, !dbg !192

for.body399:                                      ; preds = %for.cond398
  %stmt_block_ids404 = load i64, ptr %stmt_block_ids, align 8, !dbg !199, !tbaa !6
  %si405 = load i64, ptr %si397, align 8, !dbg !199, !tbaa !6
  %tget406 = call i64 @__typed_list_get_8(i64 %stmt_block_ids404, i64 %si405), !dbg !199
  %sid407 = alloca i64, align 8, !dbg !199
  store i64 %tget406, ptr %sid407, align 8, !dbg !199
    #dbg_declare(ptr %sid407, !51, !DIExpression(), !200)
  %num_blocks408 = load i64, ptr %num_blocks, align 8, !dbg !199, !tbaa !6
  %ge409 = icmp sge i64 %tget406, %num_blocks408, !dbg !199
  %ge.i64410 = zext i1 %ge409 to i64, !dbg !199
  %cond411 = trunc i64 %ge.i64410 to i1, !dbg !199
  br i1 %cond411, label %then412, label %else413, !dbg !199

for.inc400:                                       ; preds = %merge423
  %i.cur432 = load i64, ptr %si397, align 8, !dbg !201
  %i.next433 = add i64 %i.cur432, 1, !dbg !201
  store i64 %i.next433, ptr %si397, align 8, !dbg !201
  br label %for.cond398, !dbg !201

for.end401:                                       ; preds = %for.cond398
  %num_blocks434 = load i64, ptr %num_blocks, align 8, !dbg !202, !tbaa !6
  %bid435 = alloca i64, align 8, !dbg !202
  store i64 0, ptr %bid435, align 8, !dbg !202
  br label %for.cond436, !dbg !202

then412:                                          ; preds = %for.body399
  br label %merge414, !dbg !203

else413:                                          ; preds = %for.body399
  br label %merge414, !dbg !203

merge414:                                         ; preds = %else413, %then412
  %ifval415 = phi i64 [ 0, %then412 ], [ 0, %else413 ], !dbg !203
  %reachable416 = load i64, ptr %reachable, align 8, !dbg !203, !tbaa !6
  %tget417 = call i64 @__typed_list_get_8(i64 %reachable416, i64 %tget406), !dbg !203
  %eq418 = icmp eq i64 %tget417, 0, !dbg !203
  %eq.i64419 = zext i1 %eq418 to i64, !dbg !203
  %cond420 = trunc i64 %eq.i64419 to i1, !dbg !203
  br i1 %cond420, label %then421, label %else422, !dbg !203

then421:                                          ; preds = %merge414
  br label %merge423, !dbg !204

else422:                                          ; preds = %merge414
  br label %merge423, !dbg !204

merge423:                                         ; preds = %else422, %then421
  %ifval424 = phi i64 [ 0, %then421 ], [ 0, %else422 ], !dbg !204
  %escape_mask425 = load i64, ptr %escape_mask, align 8, !dbg !201, !tbaa !6
  %all_stmts426 = load i64, ptr %all_stmts, align 8, !dbg !201, !tbaa !6
  %si427 = load i64, ptr %si397, align 8, !dbg !201, !tbaa !6
  %tget428 = call i64 @__typed_list_get_8(i64 %all_stmts426, i64 %si427), !dbg !201
  %num_locals429 = load i64, ptr %num_locals, align 8, !dbg !201, !tbaa !6
  %call430 = call i64 @flat_stmt_arg_escapes(i64 %tget428, i64 %num_locals429), !dbg !201
  %or431 = or i64 %escape_mask425, %call430, !dbg !201
  store i64 %or431, ptr %escape_mask, align 8, !dbg !201, !tbaa !6
  br label %for.inc400, !dbg !201

for.cond436:                                      ; preds = %for.inc438, %for.end401
  %i440 = load i64, ptr %bid435, align 8, !dbg !202
  %cmp441 = icmp slt i64 %i440, %num_blocks434, !dbg !202
  br i1 %cmp441, label %for.body437, label %for.end439, !dbg !202

for.body437:                                      ; preds = %for.cond436
  %reachable442 = load i64, ptr %reachable, align 8, !dbg !202, !tbaa !6
  %bid443 = load i64, ptr %bid435, align 8, !dbg !202, !tbaa !6
  %tget444 = call i64 @__typed_list_get_8(i64 %reachable442, i64 %bid443), !dbg !202
  %eq445 = icmp eq i64 %tget444, 0, !dbg !202
  %eq.i64446 = zext i1 %eq445 to i64, !dbg !202
  %cond447 = trunc i64 %eq.i64446 to i1, !dbg !202
  br i1 %cond447, label %then448, label %else449, !dbg !202

for.inc438:                                       ; preds = %merge450
  %i.cur459 = load i64, ptr %bid435, align 8, !dbg !193
  %i.next460 = add i64 %i.cur459, 1, !dbg !193
  store i64 %i.next460, ptr %bid435, align 8, !dbg !193
  br label %for.cond436, !dbg !193

for.end439:                                       ; preds = %for.cond436
  br label %merge394, !dbg !193

then448:                                          ; preds = %for.body437
  br label %merge450, !dbg !205

else449:                                          ; preds = %for.body437
  br label %merge450, !dbg !205

merge450:                                         ; preds = %else449, %then448
  %ifval451 = phi i64 [ 0, %then448 ], [ 0, %else449 ], !dbg !205
  %escape_mask452 = load i64, ptr %escape_mask, align 8, !dbg !193, !tbaa !6
  %block_terminators453 = load i64, ptr %block_terminators, align 8, !dbg !193, !tbaa !6
  %bid454 = load i64, ptr %bid435, align 8, !dbg !193, !tbaa !6
  %tget455 = call i64 @__typed_list_get_8(i64 %block_terminators453, i64 %bid454), !dbg !193
  %num_locals456 = load i64, ptr %num_locals, align 8, !dbg !193, !tbaa !6
  %call457 = call i64 @flat_term_return_escapes(i64 %tget455, i64 %num_locals456), !dbg !193
  %or458 = or i64 %escape_mask452, %call457, !dbg !193
  store i64 %or458, ptr %escape_mask, align 8, !dbg !193, !tbaa !6
  br label %for.inc438, !dbg !193

while.cond463:                                    ; preds = %while.body464, %merge394
  %local_mask466 = load i64, ptr %local_mask, align 8, !dbg !198, !tbaa !6
  %ne467 = icmp ne i64 %local_mask466, 0, !dbg !198
  %ne.i64468 = zext i1 %ne467 to i64, !dbg !198
  %cond469 = trunc i64 %ne.i64468 to i1, !dbg !198
  br i1 %cond469, label %while.body464, label %while.end465, !dbg !198

while.body464:                                    ; preds = %while.cond463
  %escape_count470 = load i64, ptr %escape_count, align 8, !dbg !206, !tbaa !6
  %add471 = add i64 %escape_count470, 1, !dbg !206
  store i64 %add471, ptr %escape_count, align 8, !dbg !206, !tbaa !6
  %local_mask472 = load i64, ptr %local_mask, align 8, !dbg !207, !tbaa !6
  %local_mask473 = load i64, ptr %local_mask, align 8, !dbg !207, !tbaa !6
  %sub474 = sub i64 %local_mask473, 1, !dbg !207
  %and475 = and i64 %local_mask472, %sub474, !dbg !207
  store i64 %and475, ptr %local_mask, align 8, !dbg !207, !tbaa !6
  br label %while.cond463, !dbg !207

while.end465:                                     ; preds = %while.cond463
  %num_locals476 = load i64, ptr %num_locals, align 8, !dbg !208, !tbaa !6
  %escape_count477 = load i64, ptr %escape_count, align 8, !dbg !208, !tbaa !6
  %sub478 = sub i64 %num_locals476, %escape_count477, !dbg !208
  %promotable = alloca i64, align 8, !dbg !208
  store i64 %sub478, ptr %promotable, align 8, !dbg !208
    #dbg_declare(ptr %promotable, !54, !DIExpression(), !209)
  %escape_count479 = load i64, ptr %escape_count, align 8, !dbg !210, !tbaa !6
  %shl480 = shl i64 %escape_count479, 32, !dbg !210
  %and481 = and i64 %sub478, 4294967295, !dbg !210
  %or482 = or i64 %shl480, %and481, !dbg !210
  store i64 %or482, ptr @_pass_escape_promotable, align 8, !dbg !210, !tbaa !6
  %escape_count483 = load i64, ptr %escape_count, align 8, !dbg !210, !tbaa !6
  %gt484 = icmp sgt i64 %escape_count483, 0, !dbg !210
  %gt.i64485 = zext i1 %gt484 to i64, !dbg !210
  %and.l486 = trunc i64 %gt.i64485 to i1, !dbg !210
  br i1 %and.l486, label %and.rhs487, label %and.merge488, !dbg !210

and.rhs487:                                       ; preds = %while.end465
  %_verbose489 = load i64, ptr @_verbose, align 8, !dbg !210, !tbaa !6
  %and.r490 = trunc i64 %_verbose489 to i1, !dbg !210
  br label %and.merge488, !dbg !210

and.merge488:                                     ; preds = %and.rhs487, %while.end465
  %and491 = phi i64 [ 0, %while.end465 ], [ %_verbose489, %and.rhs487 ], !dbg !210
  %cond492 = trunc i64 %and491 to i1, !dbg !210
  br i1 %cond492, label %then493, label %else494, !dbg !210

then493:                                          ; preds = %and.merge488
  %num_locals496 = load i64, ptr %num_locals, align 8, !dbg !211, !tbaa !6
  %lid497 = alloca i64, align 8, !dbg !211
  store i64 0, ptr %lid497, align 8, !dbg !211
  br label %for.cond498, !dbg !211

else494:                                          ; preds = %and.merge488
  br label %merge495, !dbg !212

merge495:                                         ; preds = %else494, %for.end501
  %ifval547 = phi i64 [ 0, %for.end501 ], [ 0, %else494 ], !dbg !212
  %arena_mask = alloca i64, align 8, !dbg !213
  store i64 0, ptr %arena_mask, align 8, !dbg !213, !tbaa !6
    #dbg_declare(ptr %arena_mask, !57, !DIExpression(), !214)
  %num_arenas = alloca i64, align 8, !dbg !215
  store i64 0, ptr %num_arenas, align 8, !dbg !215, !tbaa !6
    #dbg_declare(ptr %num_arenas, !58, !DIExpression(), !216)
  %lifetime_violations = alloca i64, align 8, !dbg !217
  store i64 0, ptr %lifetime_violations, align 8, !dbg !217, !tbaa !6
    #dbg_declare(ptr %lifetime_violations, !59, !DIExpression(), !218)
  %scope_violations = alloca i64, align 8, !dbg !219
  store i64 0, ptr %scope_violations, align 8, !dbg !219, !tbaa !6
    #dbg_declare(ptr %scope_violations, !60, !DIExpression(), !220)
  %num_locals548 = load i64, ptr %num_locals, align 8, !dbg !219, !tbaa !6
  %le549 = icmp sle i64 %num_locals548, 64, !dbg !219
  %le.i64550 = zext i1 %le549 to i64, !dbg !219
  %cond551 = trunc i64 %le.i64550 to i1, !dbg !219
  br i1 %cond551, label %then552, label %else553, !dbg !219

for.cond498:                                      ; preds = %for.inc500, %then493
  %i502 = load i64, ptr %lid497, align 8, !dbg !211
  %cmp503 = icmp slt i64 %i502, %num_locals496, !dbg !211
  br i1 %cmp503, label %for.body499, label %for.end501, !dbg !211

for.body499:                                      ; preds = %for.cond498
  %lid504 = load i64, ptr %lid497, align 8, !dbg !211, !tbaa !6
  %ge505 = icmp sge i64 %lid504, 64, !dbg !211
  %ge.i64506 = zext i1 %ge505 to i64, !dbg !211
  %cond507 = trunc i64 %ge.i64506 to i1, !dbg !211
  br i1 %cond507, label %then508, label %else509, !dbg !211

for.inc500:                                       ; preds = %merge523
  %i.cur545 = load i64, ptr %lid497, align 8, !dbg !212
  %i.next546 = add i64 %i.cur545, 1, !dbg !212
  store i64 %i.next546, ptr %lid497, align 8, !dbg !212
  br label %for.cond498, !dbg !212

for.end501:                                       ; preds = %for.cond498
  br label %merge495, !dbg !212

then508:                                          ; preds = %for.body499
  br label %merge510, !dbg !221

else509:                                          ; preds = %for.body499
  br label %merge510, !dbg !221

merge510:                                         ; preds = %else509, %then508
  %ifval511 = phi i64 [ 0, %then508 ], [ 0, %else509 ], !dbg !221
  %one512 = alloca i64, align 8, !dbg !222
  store i64 1, ptr %one512, align 8, !dbg !222
    #dbg_declare(ptr %one512, !55, !DIExpression(), !223)
  %lid513 = load i64, ptr %lid497, align 8, !dbg !212, !tbaa !6
  %shl514 = shl i64 1, %lid513, !dbg !212
  %lbit515 = alloca i64, align 8, !dbg !212
  store i64 %shl514, ptr %lbit515, align 8, !dbg !212
    #dbg_declare(ptr %lbit515, !56, !DIExpression(), !224)
  %escape_mask516 = load i64, ptr %escape_mask, align 8, !dbg !212, !tbaa !6
  %and517 = and i64 %escape_mask516, %shl514, !dbg !212
  %ne518 = icmp ne i64 %and517, 0, !dbg !212
  %ne.i64519 = zext i1 %ne518 to i64, !dbg !212
  %cond520 = trunc i64 %ne.i64519 to i1, !dbg !212
  br i1 %cond520, label %then521, label %else522, !dbg !212

then521:                                          ; preds = %merge510
  %call524 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !212
  %lid525 = load i64, ptr %lid497, align 8, !dbg !212, !tbaa !6
  %local_names526 = load i64, ptr %local_names, align 8, !dbg !212, !tbaa !6
  %tlen527 = call i64 @__typed_list_len(i64 %local_names526), !dbg !212
  %lt528 = icmp slt i64 %lid525, %tlen527, !dbg !212
  %lt.i64529 = zext i1 %lt528 to i64, !dbg !212
  %cond530 = trunc i64 %lt.i64529 to i1, !dbg !212
  br i1 %cond530, label %then531, label %else532, !dbg !212

else522:                                          ; preds = %merge510
  br label %merge523, !dbg !212

merge523:                                         ; preds = %else522, %merge533
  %ifval544 = phi i64 [ %call543, %merge533 ], [ 0, %else522 ], !dbg !212
  br label %for.inc500, !dbg !212

then531:                                          ; preds = %then521
  %local_names534 = load i64, ptr %local_names, align 8, !dbg !212, !tbaa !6
  %lid535 = load i64, ptr %lid497, align 8, !dbg !212, !tbaa !6
  %tget536 = call i64 @__typed_list_get_8(i64 %local_names534, i64 %lid535), !dbg !212
  %call537 = call i64 @eprint(i64 %tget536), !dbg !212
  br label %merge533, !dbg !212

else532:                                          ; preds = %then521
  %call538 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !212
  br label %merge533, !dbg !212

merge533:                                         ; preds = %else532, %then531
  %ifval539 = phi i64 [ %call537, %then531 ], [ %call538, %else532 ], !dbg !212
  %call540 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !212
  %fn_name541 = load i64, ptr %fn_name, align 8, !dbg !212, !tbaa !6
  %call542 = call i64 @eprint(i64 %fn_name541), !dbg !212
  %call543 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !212
  br label %merge523, !dbg !212

then552:                                          ; preds = %merge495
  %num_locals555 = load i64, ptr %num_locals, align 8, !dbg !225, !tbaa !6
  %lid556 = alloca i64, align 8, !dbg !225
  store i64 0, ptr %lid556, align 8, !dbg !225
  br label %for.cond557, !dbg !225

else553:                                          ; preds = %merge495
  br label %merge554, !dbg !226

merge554:                                         ; preds = %else553, %for.end560
  %ifval599 = phi i64 [ 0, %for.end560 ], [ 0, %else553 ], !dbg !226
  %arena_mask600 = load i64, ptr %arena_mask, align 8, !dbg !226, !tbaa !6
  %ne601 = icmp ne i64 %arena_mask600, 0, !dbg !226
  %ne.i64602 = zext i1 %ne601 to i64, !dbg !226
  %cond603 = trunc i64 %ne.i64602 to i1, !dbg !226
  br i1 %cond603, label %then604, label %else605, !dbg !226

for.cond557:                                      ; preds = %for.inc559, %then552
  %i561 = load i64, ptr %lid556, align 8, !dbg !225
  %cmp562 = icmp slt i64 %i561, %num_locals555, !dbg !225
  br i1 %cmp562, label %for.body558, label %for.end560, !dbg !225

for.body558:                                      ; preds = %for.cond557
  %lid563 = load i64, ptr %lid556, align 8, !dbg !225, !tbaa !6
  %local_names564 = load i64, ptr %local_names, align 8, !dbg !225, !tbaa !6
  %tlen565 = call i64 @__typed_list_len(i64 %local_names564), !dbg !225
  %ge566 = icmp sge i64 %lid563, %tlen565, !dbg !225
  %ge.i64567 = zext i1 %ge566 to i64, !dbg !225
  %cond568 = trunc i64 %ge.i64567 to i1, !dbg !225
  br i1 %cond568, label %then569, label %else570, !dbg !225

for.inc559:                                       ; preds = %merge588
  %i.cur597 = load i64, ptr %lid556, align 8, !dbg !226
  %i.next598 = add i64 %i.cur597, 1, !dbg !226
  store i64 %i.next598, ptr %lid556, align 8, !dbg !226
  br label %for.cond557, !dbg !226

for.end560:                                       ; preds = %for.cond557
  br label %merge554, !dbg !226

then569:                                          ; preds = %for.body558
  br label %merge571, !dbg !227

else570:                                          ; preds = %for.body558
  br label %merge571, !dbg !227

merge571:                                         ; preds = %else570, %then569
  %ifval572 = phi i64 [ 0, %then569 ], [ 0, %else570 ], !dbg !227
  %lid573 = load i64, ptr %lid556, align 8, !dbg !227, !tbaa !6
  %ge574 = icmp sge i64 %lid573, 64, !dbg !227
  %ge.i64575 = zext i1 %ge574 to i64, !dbg !227
  %cond576 = trunc i64 %ge.i64575 to i1, !dbg !227
  br i1 %cond576, label %then577, label %else578, !dbg !227

then577:                                          ; preds = %merge571
  br label %merge579, !dbg !228

else578:                                          ; preds = %merge571
  br label %merge579, !dbg !228

merge579:                                         ; preds = %else578, %then577
  %ifval580 = phi i64 [ 0, %then577 ], [ 0, %else578 ], !dbg !228
  %local_names581 = load i64, ptr %local_names, align 8, !dbg !228, !tbaa !6
  %lid582 = load i64, ptr %lid556, align 8, !dbg !228, !tbaa !6
  %tget583 = call i64 @__typed_list_get_8(i64 %local_names581, i64 %lid582), !dbg !228
  %call584 = call i64 @is_arena_name(i64 %tget583), !dbg !228
  %cond585 = trunc i64 %call584 to i1, !dbg !228
  br i1 %cond585, label %then586, label %else587, !dbg !228

then586:                                          ; preds = %merge579
  %one589 = alloca i64, align 8, !dbg !229
  store i64 1, ptr %one589, align 8, !dbg !229
    #dbg_declare(ptr %one589, !61, !DIExpression(), !230)
  %arena_mask590 = load i64, ptr %arena_mask, align 8, !dbg !231, !tbaa !6
  %lid591 = load i64, ptr %lid556, align 8, !dbg !231, !tbaa !6
  %shl592 = shl i64 1, %lid591, !dbg !231
  %or593 = or i64 %arena_mask590, %shl592, !dbg !231
  store i64 %or593, ptr %arena_mask, align 8, !dbg !231, !tbaa !6
  %num_arenas594 = load i64, ptr %num_arenas, align 8, !dbg !226, !tbaa !6
  %add595 = add i64 %num_arenas594, 1, !dbg !226
  store i64 %add595, ptr %num_arenas, align 8, !dbg !226, !tbaa !6
  br label %merge588, !dbg !226

else587:                                          ; preds = %merge579
  br label %merge588, !dbg !226

merge588:                                         ; preds = %else587, %then586
  %ifval596 = phi i64 [ %add595, %then586 ], [ 0, %else587 ], !dbg !226
  br label %for.inc559, !dbg !226

then604:                                          ; preds = %merge554
  %all_stmts607 = load i64, ptr %all_stmts, align 8, !dbg !232, !tbaa !6
  %tlen608 = call i64 @__typed_list_len(i64 %all_stmts607), !dbg !232
  %si609 = alloca i64, align 8, !dbg !232
  store i64 0, ptr %si609, align 8, !dbg !232
  br label %for.cond610, !dbg !232

else605:                                          ; preds = %merge554
  br label %merge606, !dbg !233

merge606:                                         ; preds = %else605, %merge722
  %ifval736 = phi i64 [ %ifval735, %merge722 ], [ 0, %else605 ], !dbg !233
  %lifetime_violations737 = load i64, ptr %lifetime_violations, align 8, !dbg !234, !tbaa !6
  %shl738 = shl i64 %lifetime_violations737, 32, !dbg !234
  %borrow_conflicts739 = load i64, ptr %borrow_conflicts, align 8, !dbg !234, !tbaa !6
  %and740 = and i64 %borrow_conflicts739, 4294967295, !dbg !234
  %or741 = or i64 %shl738, %and740, !dbg !234
  store i64 %or741, ptr @_pass_borrow_errors, align 8, !dbg !234, !tbaa !6
  %scope_violations742 = load i64, ptr %scope_violations, align 8, !dbg !235, !tbaa !6
  store i64 %scope_violations742, ptr @_pass_scope_violations, align 8, !dbg !235, !tbaa !6
  %num_arenas743 = load i64, ptr %num_arenas, align 8, !dbg !236, !tbaa !6
  store i64 %num_arenas743, ptr @_pass_num_arenas, align 8, !dbg !236, !tbaa !6
  store i64 1, ptr @_pass_ran, align 8, !dbg !237, !tbaa !6
  ret i64 1, !dbg !237

for.cond610:                                      ; preds = %for.inc612, %then604
  %i614 = load i64, ptr %si609, align 8, !dbg !232
  %cmp615 = icmp slt i64 %i614, %tlen608, !dbg !232
  br i1 %cmp615, label %for.body611, label %for.end613, !dbg !232

for.body611:                                      ; preds = %for.cond610
  %stmt_block_ids616 = load i64, ptr %stmt_block_ids, align 8, !dbg !238, !tbaa !6
  %si617 = load i64, ptr %si609, align 8, !dbg !238, !tbaa !6
  %tget618 = call i64 @__typed_list_get_8(i64 %stmt_block_ids616, i64 %si617), !dbg !238
  %bid619 = alloca i64, align 8, !dbg !238
  store i64 %tget618, ptr %bid619, align 8, !dbg !238
    #dbg_declare(ptr %bid619, !62, !DIExpression(), !239)
  %num_blocks620 = load i64, ptr %num_blocks, align 8, !dbg !238, !tbaa !6
  %ge621 = icmp sge i64 %tget618, %num_blocks620, !dbg !238
  %ge.i64622 = zext i1 %ge621 to i64, !dbg !238
  %cond623 = trunc i64 %ge.i64622 to i1, !dbg !238
  br i1 %cond623, label %then624, label %else625, !dbg !238

for.inc612:                                       ; preds = %merge673
  %i.cur687 = load i64, ptr %si609, align 8, !dbg !240
  %i.next688 = add i64 %i.cur687, 1, !dbg !240
  store i64 %i.next688, ptr %si609, align 8, !dbg !240
  br label %for.cond610, !dbg !240

for.end613:                                       ; preds = %for.cond610
  %has_value_return = alloca i64, align 8, !dbg !241
  store i64 0, ptr %has_value_return, align 8, !dbg !241, !tbaa !6
    #dbg_declare(ptr %has_value_return, !67, !DIExpression(), !242)
  %num_blocks689 = load i64, ptr %num_blocks, align 8, !dbg !243, !tbaa !6
  %bid690 = alloca i64, align 8, !dbg !243
  store i64 0, ptr %bid690, align 8, !dbg !243
  br label %for.cond691, !dbg !243

then624:                                          ; preds = %for.body611
  br label %merge626, !dbg !244

else625:                                          ; preds = %for.body611
  br label %merge626, !dbg !244

merge626:                                         ; preds = %else625, %then624
  %ifval627 = phi i64 [ 0, %then624 ], [ 0, %else625 ], !dbg !244
  %reachable628 = load i64, ptr %reachable, align 8, !dbg !244, !tbaa !6
  %tget629 = call i64 @__typed_list_get_8(i64 %reachable628, i64 %tget618), !dbg !244
  %eq630 = icmp eq i64 %tget629, 0, !dbg !244
  %eq.i64631 = zext i1 %eq630 to i64, !dbg !244
  %cond632 = trunc i64 %eq.i64631 to i1, !dbg !244
  br i1 %cond632, label %then633, label %else634, !dbg !244

then633:                                          ; preds = %merge626
  br label %merge635, !dbg !245

else634:                                          ; preds = %merge626
  br label %merge635, !dbg !245

merge635:                                         ; preds = %else634, %then633
  %ifval636 = phi i64 [ 0, %then633 ], [ 0, %else634 ], !dbg !245
  %all_stmts637 = load i64, ptr %all_stmts, align 8, !dbg !246, !tbaa !6
  %si638 = load i64, ptr %si609, align 8, !dbg !246, !tbaa !6
  %tget639 = call i64 @__typed_list_get_8(i64 %all_stmts637, i64 %si638), !dbg !246
  %num_locals640 = load i64, ptr %num_locals, align 8, !dbg !246, !tbaa !6
  %call641 = call i64 @flat_stmt_writes(i64 %tget639, i64 %num_locals640), !dbg !246
  %write_mask = alloca i64, align 8, !dbg !246
  store i64 %call641, ptr %write_mask, align 8, !dbg !246
    #dbg_declare(ptr %write_mask, !63, !DIExpression(), !247)
  %all_stmts642 = load i64, ptr %all_stmts, align 8, !dbg !248, !tbaa !6
  %si643 = load i64, ptr %si609, align 8, !dbg !248, !tbaa !6
  %tget644 = call i64 @__typed_list_get_8(i64 %all_stmts642, i64 %si643), !dbg !248
  %num_locals645 = load i64, ptr %num_locals, align 8, !dbg !248, !tbaa !6
  %call646 = call i64 @flat_stmt_reads(i64 %tget644, i64 %num_locals645), !dbg !248
  %read_mask = alloca i64, align 8, !dbg !248
  store i64 %call646, ptr %read_mask, align 8, !dbg !248
    #dbg_declare(ptr %read_mask, !64, !DIExpression(), !249)
  %eq647 = icmp eq i64 %call641, 0, !dbg !248
  %eq.i64648 = zext i1 %eq647 to i64, !dbg !248
  %or.l = trunc i64 %eq.i64648 to i1, !dbg !248
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !248

or.rhs:                                           ; preds = %merge635
  %eq649 = icmp eq i64 %call646, 0, !dbg !248
  %eq.i64650 = zext i1 %eq649 to i64, !dbg !248
  br label %or.merge, !dbg !248

or.merge:                                         ; preds = %or.rhs, %merge635
  %or651 = phi i64 [ 1, %merge635 ], [ %eq.i64650, %or.rhs ], !dbg !248
  %cond652 = trunc i64 %or651 to i1, !dbg !248
  br i1 %cond652, label %then653, label %else654, !dbg !248

then653:                                          ; preds = %or.merge
  br label %merge655, !dbg !250

else654:                                          ; preds = %or.merge
  br label %merge655, !dbg !250

merge655:                                         ; preds = %else654, %then653
  %ifval656 = phi i64 [ 0, %then653 ], [ 0, %else654 ], !dbg !250
  %arena_mask657 = load i64, ptr %arena_mask, align 8, !dbg !251, !tbaa !6
  %and658 = and i64 %call646, %arena_mask657, !dbg !251
  %arena_reads = alloca i64, align 8, !dbg !251
  store i64 %and658, ptr %arena_reads, align 8, !dbg !251
    #dbg_declare(ptr %arena_reads, !65, !DIExpression(), !252)
  %arena_mask659 = load i64, ptr %arena_mask, align 8, !dbg !253, !tbaa !6
  %bitnot = xor i64 %arena_mask659, -1, !dbg !253
  %and660 = and i64 %call641, %bitnot, !dbg !253
  %nonarena_writes = alloca i64, align 8, !dbg !253
  store i64 %and660, ptr %nonarena_writes, align 8, !dbg !253
    #dbg_declare(ptr %nonarena_writes, !66, !DIExpression(), !254)
  %ne661 = icmp ne i64 %and658, 0, !dbg !253
  %ne.i64662 = zext i1 %ne661 to i64, !dbg !253
  %and.l663 = trunc i64 %ne.i64662 to i1, !dbg !253
  br i1 %and.l663, label %and.rhs664, label %and.merge665, !dbg !253

and.rhs664:                                       ; preds = %merge655
  %ne666 = icmp ne i64 %and660, 0, !dbg !253
  %ne.i64667 = zext i1 %ne666 to i64, !dbg !253
  %and.r668 = trunc i64 %ne.i64667 to i1, !dbg !253
  br label %and.merge665, !dbg !253

and.merge665:                                     ; preds = %and.rhs664, %merge655
  %and669 = phi i64 [ 0, %merge655 ], [ %ne.i64667, %and.rhs664 ], !dbg !253
  %cond670 = trunc i64 %and669 to i1, !dbg !253
  br i1 %cond670, label %then671, label %else672, !dbg !253

then671:                                          ; preds = %and.merge665
  %scope_violations674 = load i64, ptr %scope_violations, align 8, !dbg !240, !tbaa !6
  %add675 = add i64 %scope_violations674, 1, !dbg !240
  store i64 %add675, ptr %scope_violations, align 8, !dbg !240, !tbaa !6
  %_verbose676 = load i64, ptr @_verbose, align 8, !dbg !240, !tbaa !6
  %cond677 = trunc i64 %_verbose676 to i1, !dbg !240
  br i1 %cond677, label %then678, label %else679, !dbg !240

else672:                                          ; preds = %and.merge665
  br label %merge673, !dbg !240

merge673:                                         ; preds = %else672, %merge680
  %ifval686 = phi i64 [ %ifval685, %merge680 ], [ 0, %else672 ], !dbg !240
  br label %for.inc612, !dbg !240

then678:                                          ; preds = %then671
  %call681 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !240
  %fn_name682 = load i64, ptr %fn_name, align 8, !dbg !240, !tbaa !6
  %call683 = call i64 @eprint(i64 %fn_name682), !dbg !240
  %call684 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !240
  br label %merge680, !dbg !240

else679:                                          ; preds = %then671
  br label %merge680, !dbg !240

merge680:                                         ; preds = %else679, %then678
  %ifval685 = phi i64 [ %call684, %then678 ], [ 0, %else679 ], !dbg !240
  br label %merge673, !dbg !240

for.cond691:                                      ; preds = %for.inc693, %for.end613
  %i695 = load i64, ptr %bid690, align 8, !dbg !243
  %cmp696 = icmp slt i64 %i695, %num_blocks689, !dbg !243
  br i1 %cmp696, label %for.body692, label %for.end694, !dbg !243

for.body692:                                      ; preds = %for.cond691
  %reachable697 = load i64, ptr %reachable, align 8, !dbg !243, !tbaa !6
  %bid698 = load i64, ptr %bid690, align 8, !dbg !243, !tbaa !6
  %tget699 = call i64 @__typed_list_get_8(i64 %reachable697, i64 %bid698), !dbg !243
  %eq700 = icmp eq i64 %tget699, 0, !dbg !243
  %eq.i64701 = zext i1 %eq700 to i64, !dbg !243
  %cond702 = trunc i64 %eq.i64701 to i1, !dbg !243
  br i1 %cond702, label %then703, label %else704, !dbg !243

for.inc693:                                       ; preds = %merge714
  %i.cur716 = load i64, ptr %bid690, align 8, !dbg !255
  %i.next717 = add i64 %i.cur716, 1, !dbg !255
  store i64 %i.next717, ptr %bid690, align 8, !dbg !255
  br label %for.cond691, !dbg !255

for.end694:                                       ; preds = %for.cond691
  %has_value_return718 = load i64, ptr %has_value_return, align 8, !dbg !255, !tbaa !6
  %cond719 = trunc i64 %has_value_return718 to i1, !dbg !255
  br i1 %cond719, label %then720, label %else721, !dbg !255

then703:                                          ; preds = %for.body692
  br label %merge705, !dbg !256

else704:                                          ; preds = %for.body692
  br label %merge705, !dbg !256

merge705:                                         ; preds = %else704, %then703
  %ifval706 = phi i64 [ 0, %then703 ], [ 0, %else704 ], !dbg !256
  %block_terminators707 = load i64, ptr %block_terminators, align 8, !dbg !256, !tbaa !6
  %bid708 = load i64, ptr %bid690, align 8, !dbg !256, !tbaa !6
  %tget709 = call i64 @__typed_list_get_8(i64 %block_terminators707, i64 %bid708), !dbg !256
  %call710 = call i64 @is_value_return(i64 %tget709), !dbg !256
  %cond711 = trunc i64 %call710 to i1, !dbg !256
  br i1 %cond711, label %then712, label %else713, !dbg !256

then712:                                          ; preds = %merge705
  store i64 1, ptr %has_value_return, align 8, !dbg !257, !tbaa !6
  br label %merge714, !dbg !255

else713:                                          ; preds = %merge705
  br label %merge714, !dbg !255

merge714:                                         ; preds = %else713, %then712
  %ifval715 = phi i64 [ 0, %then712 ], [ 0, %else713 ], !dbg !255
  br label %for.inc693, !dbg !255

then720:                                          ; preds = %for.end694
  %lifetime_violations723 = load i64, ptr %lifetime_violations, align 8, !dbg !233, !tbaa !6
  %add724 = add i64 %lifetime_violations723, 1, !dbg !233
  store i64 %add724, ptr %lifetime_violations, align 8, !dbg !233, !tbaa !6
  %_verbose725 = load i64, ptr @_verbose, align 8, !dbg !233, !tbaa !6
  %cond726 = trunc i64 %_verbose725 to i1, !dbg !233
  br i1 %cond726, label %then727, label %else728, !dbg !233

else721:                                          ; preds = %for.end694
  br label %merge722, !dbg !233

merge722:                                         ; preds = %else721, %merge729
  %ifval735 = phi i64 [ %ifval734, %merge729 ], [ 0, %else721 ], !dbg !233
  br label %merge606, !dbg !233

then727:                                          ; preds = %then720
  %call730 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !233
  %fn_name731 = load i64, ptr %fn_name, align 8, !dbg !233, !tbaa !6
  %call732 = call i64 @eprint(i64 %fn_name731), !dbg !233
  %call733 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !233
  br label %merge729, !dbg !233

else728:                                          ; preds = %then720
  br label %merge729, !dbg !233

merge729:                                         ; preds = %else728, %then727
  %ifval734 = phi i64 [ %call733, %then727 ], [ 0, %else728 ], !dbg !233
  br label %merge722, !dbg !233
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @flat_stmt_reads(i64, i64)

declare i64 @flat_stmt_writes(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @set_u64(i64, i64, i64, i64)

declare i64 @flat_term_reads(i64, i64)

declare i64 @flat_stmt_borrow_count(i64)

declare i64 @flat_stmt_mut_borrow_count(i64)

declare i64 @flat_stmt_arg_escapes(i64, i64)

declare i64 @flat_term_return_escapes(i64, i64)

define internal i64 @is_arena_name(i64 %0) !dbg !258 {
entry:
  %name = alloca i64, align 8, !dbg !259
  store i64 %0, ptr %name, align 8, !dbg !259
  %name1 = load i64, ptr %name, align 8, !dbg !259, !tbaa !6
  %call = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !259
  %cond = trunc i64 %call to i1, !dbg !259
  br i1 %cond, label %then, label %else, !dbg !259

then:                                             ; preds = %entry
  ret i64 1, !dbg !261

else:                                             ; preds = %entry
  br label %merge, !dbg !261

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !261, !tbaa !6
  %call3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !261
  %cond4 = trunc i64 %call3 to i1, !dbg !261
  br i1 %cond4, label %then5, label %else6, !dbg !261

then5:                                            ; preds = %merge
  ret i64 1, !dbg !262

else6:                                            ; preds = %merge
  br label %merge7, !dbg !262

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !262, !tbaa !6
  %call9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !262
  %cond10 = trunc i64 %call9 to i1, !dbg !262
  br i1 %cond10, label %then11, label %else12, !dbg !262

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !263

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !263

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !263, !tbaa !6
  %call15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !263
  %cond16 = trunc i64 %call15 to i1, !dbg !263
  br i1 %cond16, label %then17, label %else18, !dbg !263

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !264

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !264

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !265
}

define internal i64 @is_value_return(i64 %0) !dbg !266 {
entry:
  %term = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %term, align 8, !dbg !265
  %term1 = load i64, ptr %term, align 8, !dbg !265, !tbaa !6
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !265
  %kind = load i64, ptr %field, align 8, !dbg !265
  %match.res = alloca i64, align 8, !dbg !265
  store i64 0, ptr %match.res, align 8, !dbg !265
  %tag = and i64 %kind, 255, !dbg !265
  %match.cmp = icmp eq i64 %tag, 3, !dbg !265
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !265

match.end:                                        ; preds = %match.next14
  %match.val = load i64, ptr %match.res, align 8, !dbg !267
  ret i64 %match.val, !dbg !267

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !265
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !268
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !268
  %has_value = load i64, ptr %field3, align 8, !dbg !268
  ret i64 %has_value, !dbg !268

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !268
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !268

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %kind, 8, !dbg !268
  ret i64 0, !dbg !269

match.next6:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !269
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !269

match.arm8:                                       ; preds = %match.next6
  %payload11 = ashr i64 %kind, 8, !dbg !269
  ret i64 0, !dbg !270

match.next10:                                     ; preds = %match.next6
  %match.cmp13 = icmp eq i64 %tag, 4, !dbg !270
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !270

match.arm12:                                      ; preds = %match.next10
  %payload15 = ashr i64 %kind, 8, !dbg !270
  ret i64 0, !dbg !271

match.next14:                                     ; preds = %match.next10
  %match.cmp17 = icmp eq i64 %tag, 0, !dbg !271
  br i1 %match.cmp17, label %match.arm16, label %match.end, !dbg !271

match.arm16:                                      ; preds = %match.next14
  ret i64 0, !dbg !267
}

define i64 @mir_run_passes() !dbg !272 {
entry:
  ret i64 0, !dbg !237
}

define i64 @pass_ran() !dbg !273 {
entry:
  %_pass_ran = load i64, ptr @_pass_ran, align 8, !dbg !274, !tbaa !6
  ret i64 %_pass_ran, !dbg !274
}

define i64 @pass_borrow_errors() !dbg !275 {
entry:
  %_pass_borrow_errors = load i64, ptr @_pass_borrow_errors, align 8, !dbg !276, !tbaa !6
  ret i64 %_pass_borrow_errors, !dbg !276
}

define i64 @pass_lifetime_errors() !dbg !277 {
entry:
  %_pass_lifetime_errors = load i64, ptr @_pass_lifetime_errors, align 8, !dbg !278, !tbaa !6
  ret i64 %_pass_lifetime_errors, !dbg !278
}

define i64 @pass_escape_promotable() !dbg !279 {
entry:
  %_pass_escape_promotable = load i64, ptr @_pass_escape_promotable, align 8, !dbg !280, !tbaa !6
  ret i64 %_pass_escape_promotable, !dbg !280
}

define i64 @pass_dce_blocks_removed() !dbg !281 {
entry:
  %_pass_dce_blocks_removed = load i64, ptr @_pass_dce_blocks_removed, align 8, !dbg !282, !tbaa !6
  ret i64 %_pass_dce_blocks_removed, !dbg !282
}

define i64 @pass_dce_stmts_removed() !dbg !283 {
entry:
  %_pass_dce_stmts_removed = load i64, ptr @_pass_dce_stmts_removed, align 8, !dbg !284, !tbaa !6
  ret i64 %_pass_dce_stmts_removed, !dbg !284
}

define i64 @pass_liveness_iters() !dbg !285 {
entry:
  %_pass_liveness_iters = load i64, ptr @_pass_liveness_iters, align 8, !dbg !286, !tbaa !6
  ret i64 %_pass_liveness_iters, !dbg !286
}

define i64 @pass_total_locals() !dbg !287 {
entry:
  %_pass_total_locals = load i64, ptr @_pass_total_locals, align 8, !dbg !288, !tbaa !6
  ret i64 %_pass_total_locals, !dbg !288
}

define i64 @pass_total_blocks() !dbg !289 {
entry:
  %_pass_total_blocks = load i64, ptr @_pass_total_blocks, align 8, !dbg !290, !tbaa !6
  ret i64 %_pass_total_blocks, !dbg !290
}

define i64 @pass_scope_violations() !dbg !291 {
entry:
  %_pass_scope_violations = load i64, ptr @_pass_scope_violations, align 8, !dbg !292, !tbaa !6
  ret i64 %_pass_scope_violations, !dbg !292
}

define i64 @pass_num_arenas() !dbg !260 {
entry:
  %_pass_num_arenas = load i64, ptr @_pass_num_arenas, align 8, !dbg !259, !tbaa !6
  ret i64 %_pass_num_arenas, !dbg !259
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/passes.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mir_set_verbose", linkageName: "mir_set_verbose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 55, column: 14, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mir_run_passes_with_data", linkageName: "mir_run_passes_with_data", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67}
!12 = !DILocalVariable(name: "gen", scope: !10, file: !1, line: 97, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "kill", scope: !10, file: !1, line: 98, type: !13)
!15 = !DILocalVariable(name: "bid", scope: !10, file: !1, line: 104, type: !13)
!16 = !DILocalVariable(name: "r", scope: !10, file: !1, line: 106, type: !13)
!17 = !DILocalVariable(name: "w", scope: !10, file: !1, line: 107, type: !13)
!18 = !DILocalVariable(name: "cur_kill", scope: !10, file: !1, line: 108, type: !13)
!19 = !DILocalVariable(name: "tr", scope: !10, file: !1, line: 114, type: !13)
!20 = !DILocalVariable(name: "cur_kill", scope: !10, file: !1, line: 115, type: !13)
!21 = !DILocalVariable(name: "live_in", scope: !10, file: !1, line: 120, type: !13)
!22 = !DILocalVariable(name: "live_out", scope: !10, file: !1, line: 121, type: !13)
!23 = !DILocalVariable(name: "changed", scope: !10, file: !1, line: 127, type: !13)
!24 = !DILocalVariable(name: "iters", scope: !10, file: !1, line: 128, type: !13)
!25 = !DILocalVariable(name: "rpo_len", scope: !10, file: !1, line: 129, type: !13)
!26 = !DILocalVariable(name: "ri", scope: !10, file: !1, line: 138, type: !13)
!27 = !DILocalVariable(name: "bid", scope: !10, file: !1, line: 139, type: !13)
!28 = !DILocalVariable(name: "new_out", scope: !10, file: !1, line: 142, type: !13)
!29 = !DILocalVariable(name: "sc", scope: !10, file: !1, line: 143, type: !13)
!30 = !DILocalVariable(name: "s_off", scope: !10, file: !1, line: 144, type: !13)
!31 = !DILocalVariable(name: "succ", scope: !10, file: !1, line: 146, type: !13)
!32 = !DILocalVariable(name: "k", scope: !10, file: !1, line: 153, type: !13)
!33 = !DILocalVariable(name: "diff", scope: !10, file: !1, line: 154, type: !13)
!34 = !DILocalVariable(name: "new_in", scope: !10, file: !1, line: 155, type: !13)
!35 = !DILocalVariable(name: "dead_blocks", scope: !10, file: !1, line: 170, type: !13)
!36 = !DILocalVariable(name: "total_borrows", scope: !10, file: !1, line: 182, type: !13)
!37 = !DILocalVariable(name: "total_mut_borrows", scope: !10, file: !1, line: 183, type: !13)
!38 = !DILocalVariable(name: "borrow_conflicts", scope: !10, file: !1, line: 184, type: !13)
!39 = !DILocalVariable(name: "shared_mask", scope: !10, file: !1, line: 185, type: !13)
!40 = !DILocalVariable(name: "mut_mask", scope: !10, file: !1, line: 186, type: !13)
!41 = !DILocalVariable(name: "sid", scope: !10, file: !1, line: 189, type: !13)
!42 = !DILocalVariable(name: "bc", scope: !10, file: !1, line: 192, type: !13)
!43 = !DILocalVariable(name: "mc", scope: !10, file: !1, line: 193, type: !13)
!44 = !DILocalVariable(name: "writes", scope: !10, file: !1, line: 197, type: !13)
!45 = !DILocalVariable(name: "writes", scope: !10, file: !1, line: 208, type: !13)
!46 = !DILocalVariable(name: "one", scope: !10, file: !1, line: 223, type: !13)
!47 = !DILocalVariable(name: "lbit", scope: !10, file: !1, line: 224, type: !13)
!48 = !DILocalVariable(name: "has_shared", scope: !10, file: !1, line: 225, type: !13)
!49 = !DILocalVariable(name: "has_mut", scope: !10, file: !1, line: 226, type: !13)
!50 = !DILocalVariable(name: "escape_mask", scope: !10, file: !1, line: 244, type: !13)
!51 = !DILocalVariable(name: "sid", scope: !10, file: !1, line: 247, type: !13)
!52 = !DILocalVariable(name: "escape_count", scope: !10, file: !1, line: 257, type: !13)
!53 = !DILocalVariable(name: "local_mask", scope: !10, file: !1, line: 258, type: !13)
!54 = !DILocalVariable(name: "promotable", scope: !10, file: !1, line: 263, type: !13)
!55 = !DILocalVariable(name: "one", scope: !10, file: !1, line: 270, type: !13)
!56 = !DILocalVariable(name: "lbit", scope: !10, file: !1, line: 271, type: !13)
!57 = !DILocalVariable(name: "arena_mask", scope: !10, file: !1, line: 290, type: !13)
!58 = !DILocalVariable(name: "num_arenas", scope: !10, file: !1, line: 291, type: !13)
!59 = !DILocalVariable(name: "lifetime_violations", scope: !10, file: !1, line: 292, type: !13)
!60 = !DILocalVariable(name: "scope_violations", scope: !10, file: !1, line: 293, type: !13)
!61 = !DILocalVariable(name: "one", scope: !10, file: !1, line: 299, type: !13)
!62 = !DILocalVariable(name: "bid", scope: !10, file: !1, line: 311, type: !13)
!63 = !DILocalVariable(name: "write_mask", scope: !10, file: !1, line: 314, type: !13)
!64 = !DILocalVariable(name: "read_mask", scope: !10, file: !1, line: 315, type: !13)
!65 = !DILocalVariable(name: "arena_reads", scope: !10, file: !1, line: 317, type: !13)
!66 = !DILocalVariable(name: "nonarena_writes", scope: !10, file: !1, line: 318, type: !13)
!67 = !DILocalVariable(name: "has_value_return", scope: !10, file: !1, line: 331, type: !13)
!68 = !DILocation(line: 78, column: 25, scope: !10)
!69 = !DILocation(line: 79, column: 27, scope: !10)
!70 = !DILocation(line: 80, column: 29, scope: !10)
!71 = !DILocation(line: 81, column: 30, scope: !10)
!72 = !DILocation(line: 82, column: 29, scope: !10)
!73 = !DILocation(line: 83, column: 26, scope: !10)
!74 = !DILocation(line: 84, column: 24, scope: !10)
!75 = !DILocation(line: 85, column: 24, scope: !10)
!76 = !DILocation(line: 86, column: 28, scope: !10)
!77 = !DILocation(line: 87, column: 22, scope: !10)
!78 = !DILocation(line: 90, column: 19, scope: !10)
!79 = !DILocation(line: 91, column: 9, scope: !10)
!80 = !DILocation(line: 97, column: 5, scope: !10)
!81 = !DILocation(line: 97, scope: !10)
!82 = !DILocation(line: 98, column: 5, scope: !10)
!83 = !DILocation(line: 98, scope: !10)
!84 = !DILocation(line: 99, column: 5, scope: !10)
!85 = !DILocation(line: 103, column: 5, scope: !10)
!86 = !DILocation(line: 104, column: 9, scope: !10)
!87 = !DILocation(line: 104, scope: !10)
!88 = !DILocation(line: 110, column: 14, scope: !10)
!89 = !DILocation(line: 113, column: 5, scope: !10)
!90 = !DILocation(line: 105, column: 32, scope: !10)
!91 = !DILocation(line: 106, column: 9, scope: !10)
!92 = !DILocation(line: 106, scope: !10)
!93 = !DILocation(line: 107, column: 9, scope: !10)
!94 = !DILocation(line: 107, scope: !10)
!95 = !DILocation(line: 108, column: 9, scope: !10)
!96 = !DILocation(line: 108, scope: !10)
!97 = !DILocation(line: 109, column: 13, scope: !10)
!98 = !DILocation(line: 114, column: 9, scope: !10)
!99 = !DILocation(line: 114, scope: !10)
!100 = !DILocation(line: 115, column: 9, scope: !10)
!101 = !DILocation(line: 115, scope: !10)
!102 = !DILocation(line: 116, column: 13, scope: !10)
!103 = !DILocation(line: 120, column: 5, scope: !10)
!104 = !DILocation(line: 120, scope: !10)
!105 = !DILocation(line: 121, column: 5, scope: !10)
!106 = !DILocation(line: 121, scope: !10)
!107 = !DILocation(line: 122, column: 5, scope: !10)
!108 = !DILocation(line: 127, column: 5, scope: !10)
!109 = !DILocation(line: 127, scope: !10)
!110 = !DILocation(line: 128, column: 5, scope: !10)
!111 = !DILocation(line: 128, scope: !10)
!112 = !DILocation(line: 129, column: 5, scope: !10)
!113 = !DILocation(line: 129, scope: !10)
!114 = !DILocation(line: 130, column: 5, scope: !10)
!115 = !DILocation(line: 167, column: 26, scope: !10)
!116 = !DILocation(line: 170, column: 5, scope: !10)
!117 = !DILocation(line: 170, scope: !10)
!118 = !DILocation(line: 171, column: 5, scope: !10)
!119 = !DILocation(line: 132, column: 13, scope: !10)
!120 = !DILocation(line: 134, column: 15, scope: !10)
!121 = !DILocation(line: 135, column: 17, scope: !10)
!122 = !DILocation(line: 137, column: 9, scope: !10)
!123 = !DILocation(line: 138, column: 13, scope: !10)
!124 = !DILocation(line: 138, scope: !10)
!125 = !DILocation(line: 139, column: 13, scope: !10)
!126 = !DILocation(line: 139, scope: !10)
!127 = !DILocation(line: 142, column: 13, scope: !10)
!128 = !DILocation(line: 142, scope: !10)
!129 = !DILocation(line: 143, column: 13, scope: !10)
!130 = !DILocation(line: 143, scope: !10)
!131 = !DILocation(line: 144, column: 13, scope: !10)
!132 = !DILocation(line: 144, scope: !10)
!133 = !DILocation(line: 145, column: 13, scope: !10)
!134 = !DILocation(line: 163, column: 25, scope: !10)
!135 = !DILocation(line: 146, column: 17, scope: !10)
!136 = !DILocation(line: 146, scope: !10)
!137 = !DILocation(line: 148, column: 29, scope: !10)
!138 = !DILocation(line: 153, column: 13, scope: !10)
!139 = !DILocation(line: 153, scope: !10)
!140 = !DILocation(line: 154, column: 13, scope: !10)
!141 = !DILocation(line: 154, scope: !10)
!142 = !DILocation(line: 155, column: 13, scope: !10)
!143 = !DILocation(line: 155, scope: !10)
!144 = !DILocation(line: 158, column: 25, scope: !10)
!145 = !DILocation(line: 159, column: 25, scope: !10)
!146 = !DILocation(line: 162, column: 26, scope: !10)
!147 = !DILocation(line: 173, column: 25, scope: !10)
!148 = !DILocation(line: 176, column: 30, scope: !10)
!149 = !DILocation(line: 182, column: 5, scope: !10)
!150 = !DILocation(line: 182, scope: !10)
!151 = !DILocation(line: 183, column: 5, scope: !10)
!152 = !DILocation(line: 183, scope: !10)
!153 = !DILocation(line: 184, column: 5, scope: !10)
!154 = !DILocation(line: 184, scope: !10)
!155 = !DILocation(line: 185, column: 5, scope: !10)
!156 = !DILocation(line: 185, scope: !10)
!157 = !DILocation(line: 186, column: 5, scope: !10)
!158 = !DILocation(line: 186, scope: !10)
!159 = !DILocation(line: 188, column: 9, scope: !10)
!160 = !DILocation(line: 212, column: 33, scope: !10)
!161 = !DILocation(line: 218, column: 27, scope: !10)
!162 = !DILocation(line: 189, column: 13, scope: !10)
!163 = !DILocation(line: 189, scope: !10)
!164 = !DILocation(line: 190, column: 36, scope: !10)
!165 = !DILocation(line: 191, column: 38, scope: !10)
!166 = !DILocation(line: 192, column: 13, scope: !10)
!167 = !DILocation(line: 192, scope: !10)
!168 = !DILocation(line: 193, column: 13, scope: !10)
!169 = !DILocation(line: 193, scope: !10)
!170 = !DILocation(line: 194, column: 27, scope: !10)
!171 = !DILocation(line: 195, column: 31, scope: !10)
!172 = !DILocation(line: 197, column: 17, scope: !10)
!173 = !DILocation(line: 197, scope: !10)
!174 = !DILocation(line: 204, column: 26, scope: !10)
!175 = !DILocation(line: 199, column: 38, scope: !10)
!176 = !DILocation(line: 202, column: 38, scope: !10)
!177 = !DILocation(line: 208, column: 21, scope: !10)
!178 = !DILocation(line: 208, scope: !10)
!179 = !DILocation(line: 210, column: 42, scope: !10)
!180 = !DILocation(line: 221, column: 9, scope: !10)
!181 = !DILocation(line: 226, column: 13, scope: !10)
!182 = !DILocation(line: 244, column: 5, scope: !10)
!183 = !DILocation(line: 244, scope: !10)
!184 = !DILocation(line: 222, column: 28, scope: !10)
!185 = !DILocation(line: 223, column: 13, scope: !10)
!186 = !DILocation(line: 223, scope: !10)
!187 = !DILocation(line: 224, column: 13, scope: !10)
!188 = !DILocation(line: 224, scope: !10)
!189 = !DILocation(line: 225, column: 13, scope: !10)
!190 = !DILocation(line: 225, scope: !10)
!191 = !DILocation(line: 226, scope: !10)
!192 = !DILocation(line: 246, column: 9, scope: !10)
!193 = !DILocation(line: 254, column: 25, scope: !10)
!194 = !DILocation(line: 257, column: 5, scope: !10)
!195 = !DILocation(line: 257, scope: !10)
!196 = !DILocation(line: 258, column: 5, scope: !10)
!197 = !DILocation(line: 258, scope: !10)
!198 = !DILocation(line: 259, column: 5, scope: !10)
!199 = !DILocation(line: 247, column: 13, scope: !10)
!200 = !DILocation(line: 247, scope: !10)
!201 = !DILocation(line: 250, column: 25, scope: !10)
!202 = !DILocation(line: 252, column: 9, scope: !10)
!203 = !DILocation(line: 248, column: 36, scope: !10)
!204 = !DILocation(line: 249, column: 38, scope: !10)
!205 = !DILocation(line: 253, column: 38, scope: !10)
!206 = !DILocation(line: 260, column: 22, scope: !10)
!207 = !DILocation(line: 261, column: 20, scope: !10)
!208 = !DILocation(line: 263, column: 5, scope: !10)
!209 = !DILocation(line: 263, scope: !10)
!210 = !DILocation(line: 265, column: 29, scope: !10)
!211 = !DILocation(line: 268, column: 9, scope: !10)
!212 = !DILocation(line: 271, column: 13, scope: !10)
!213 = !DILocation(line: 290, column: 5, scope: !10)
!214 = !DILocation(line: 290, scope: !10)
!215 = !DILocation(line: 291, column: 5, scope: !10)
!216 = !DILocation(line: 291, scope: !10)
!217 = !DILocation(line: 292, column: 5, scope: !10)
!218 = !DILocation(line: 292, scope: !10)
!219 = !DILocation(line: 293, column: 5, scope: !10)
!220 = !DILocation(line: 293, scope: !10)
!221 = !DILocation(line: 269, column: 28, scope: !10)
!222 = !DILocation(line: 270, column: 13, scope: !10)
!223 = !DILocation(line: 270, scope: !10)
!224 = !DILocation(line: 271, scope: !10)
!225 = !DILocation(line: 295, column: 9, scope: !10)
!226 = !DILocation(line: 301, column: 28, scope: !10)
!227 = !DILocation(line: 296, column: 43, scope: !10)
!228 = !DILocation(line: 297, column: 28, scope: !10)
!229 = !DILocation(line: 299, column: 17, scope: !10)
!230 = !DILocation(line: 299, scope: !10)
!231 = !DILocation(line: 300, column: 28, scope: !10)
!232 = !DILocation(line: 310, column: 9, scope: !10)
!233 = !DILocation(line: 340, column: 33, scope: !10)
!234 = !DILocation(line: 348, column: 25, scope: !10)
!235 = !DILocation(line: 349, column: 28, scope: !10)
!236 = !DILocation(line: 350, column: 22, scope: !10)
!237 = !DILocation(line: 352, column: 15, scope: !10)
!238 = !DILocation(line: 311, column: 13, scope: !10)
!239 = !DILocation(line: 311, scope: !10)
!240 = !DILocation(line: 320, column: 34, scope: !10)
!241 = !DILocation(line: 331, column: 9, scope: !10)
!242 = !DILocation(line: 331, scope: !10)
!243 = !DILocation(line: 332, column: 9, scope: !10)
!244 = !DILocation(line: 312, column: 36, scope: !10)
!245 = !DILocation(line: 313, column: 38, scope: !10)
!246 = !DILocation(line: 314, column: 13, scope: !10)
!247 = !DILocation(line: 314, scope: !10)
!248 = !DILocation(line: 315, column: 13, scope: !10)
!249 = !DILocation(line: 315, scope: !10)
!250 = !DILocation(line: 316, column: 52, scope: !10)
!251 = !DILocation(line: 317, column: 13, scope: !10)
!252 = !DILocation(line: 317, scope: !10)
!253 = !DILocation(line: 318, column: 13, scope: !10)
!254 = !DILocation(line: 318, scope: !10)
!255 = !DILocation(line: 336, column: 17, scope: !10)
!256 = !DILocation(line: 333, column: 38, scope: !10)
!257 = !DILocation(line: 335, column: 34, scope: !10)
!258 = distinct !DISubprogram(name: "is_arena_name", linkageName: "is_arena_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!259 = !DILocation(line: 378, column: 32, scope: !260)
!260 = distinct !DISubprogram(name: "pass_num_arenas", linkageName: "pass_num_arenas", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 385, column: 32, scope: !258)
!262 = !DILocation(line: 386, column: 34, scope: !258)
!263 = !DILocation(line: 387, column: 37, scope: !258)
!264 = !DILocation(line: 388, column: 32, scope: !258)
!265 = !DILocation(line: 389, column: 5, scope: !258)
!266 = distinct !DISubprogram(name: "is_value_return", linkageName: "is_value_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!267 = !DILocation(line: 398, column: 38, scope: !266)
!268 = !DILocation(line: 394, column: 36, scope: !266)
!269 = !DILocation(line: 395, column: 34, scope: !266)
!270 = !DILocation(line: 396, column: 36, scope: !266)
!271 = !DILocation(line: 397, column: 36, scope: !266)
!272 = distinct !DISubprogram(name: "mir_run_passes", linkageName: "mir_run_passes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = distinct !DISubprogram(name: "pass_ran", linkageName: "pass_ran", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!274 = !DILocation(line: 365, column: 26, scope: !273)
!275 = distinct !DISubprogram(name: "pass_borrow_errors", linkageName: "pass_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 366, column: 35, scope: !275)
!277 = distinct !DISubprogram(name: "pass_lifetime_errors", linkageName: "pass_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!278 = !DILocation(line: 367, column: 37, scope: !277)
!279 = distinct !DISubprogram(name: "pass_escape_promotable", linkageName: "pass_escape_promotable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!280 = !DILocation(line: 368, column: 39, scope: !279)
!281 = distinct !DISubprogram(name: "pass_dce_blocks_removed", linkageName: "pass_dce_blocks_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!282 = !DILocation(line: 369, column: 40, scope: !281)
!283 = distinct !DISubprogram(name: "pass_dce_stmts_removed", linkageName: "pass_dce_stmts_removed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!284 = !DILocation(line: 370, column: 39, scope: !283)
!285 = distinct !DISubprogram(name: "pass_liveness_iters", linkageName: "pass_liveness_iters", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!286 = !DILocation(line: 371, column: 36, scope: !285)
!287 = distinct !DISubprogram(name: "pass_total_locals", linkageName: "pass_total_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!288 = !DILocation(line: 375, column: 34, scope: !287)
!289 = distinct !DISubprogram(name: "pass_total_blocks", linkageName: "pass_total_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!290 = !DILocation(line: 376, column: 34, scope: !289)
!291 = distinct !DISubprogram(name: "pass_scope_violations", linkageName: "pass_scope_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!292 = !DILocation(line: 377, column: 38, scope: !291)

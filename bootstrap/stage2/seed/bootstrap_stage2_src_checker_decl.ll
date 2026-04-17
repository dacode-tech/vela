; ModuleID = 'bootstrap/stage2/src/checker/decl.vl'
source_filename = "bootstrap/stage2/src/checker/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.1 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unknown type in impl\00" }>
@.vstr.2 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unknown trait in impl\00" }>
@.vstr.3 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unknown trait in impl\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"impl for '\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"' missing method '\00" }>
@.vstr.6 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' required by trait '\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"method '\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"' has \00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" params but trait '\00" }>
@.vstr.11 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"' requires \00" }>

define void @Checker.check_fn_decl(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %d = alloca ptr, align 8
  store ptr %1, ptr %d, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !36
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !36
  %fget = call i64 @Checker.__field_get_locals(ptr %xm.ptr), !dbg !36
  %saved_locals = alloca i64, align 8, !dbg !36
  store i64 %fget, ptr %saved_locals, align 8, !dbg !36
    #dbg_declare(ptr %saved_locals, !6, !DIExpression(), !37)
  %self2 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !38
  %fget4 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr3), !dbg !38
  %saved_mutables = alloca i64, align 8, !dbg !38
  store i64 %fget4, ptr %saved_mutables, align 8, !dbg !38
    #dbg_declare(ptr %saved_mutables, !8, !DIExpression(), !39)
  %self5 = load i64, ptr %self, align 8, !dbg !40
  %xm.ptr6 = inttoptr i64 %self5 to ptr, !dbg !40
  %fget7 = call i64 @Checker.__field_get_current_fn_effects(ptr %xm.ptr6), !dbg !40
  %saved_effects = alloca i64, align 8, !dbg !40
  store i64 %fget7, ptr %saved_effects, align 8, !dbg !40
    #dbg_declare(ptr %saved_effects, !9, !DIExpression(), !41)
  %call = call i64 @Map.new(), !dbg !42
  %self8 = load i64, ptr %self, align 8, !dbg !42
  %fset = call i64 @Checker.__field_set_locals(i64 %self8, i64 %call), !dbg !42
  %call9 = call i64 @Map.new(), !dbg !43
  %self10 = load i64, ptr %self, align 8, !dbg !43
  %fset11 = call i64 @Checker.__field_set_mutables(i64 %self10, i64 %call9), !dbg !43
  %fn_effects = alloca i64, align 8, !dbg !44
  %call12 = call i64 @List.new(), !dbg !44
  store i64 %call12, ptr %fn_effects, align 8, !dbg !44
    #dbg_declare(ptr %fn_effects, !10, !DIExpression(), !45)
  %d13 = load i64, ptr %d, align 8, !dbg !44
  %xm.ptr14 = inttoptr i64 %d13 to ptr, !dbg !44
  %fget15 = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr14), !dbg !44
  %match.res = alloca i64, align 8, !dbg !44
  store i64 0, ptr %match.res, align 8, !dbg !44
  %tag = and i64 %fget15, 255, !dbg !44
  %tag.val = call i64 @Option.Some(), !dbg !44
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !44
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !44

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !44
  %fn_effects21 = load i64, ptr %fn_effects, align 8, !dbg !46
  %self22 = load i64, ptr %self, align 8, !dbg !46
  %fset23 = call i64 @Checker.__field_set_current_fn_effects(i64 %self22, i64 %fn_effects21), !dbg !46
  %d24 = load i64, ptr %d, align 8, !dbg !47
  %call25 = call i64 @FnDecl.__field_get_type_params(i64 %d24), !dbg !47
  %tplist = alloca i64, align 8, !dbg !47
  store i64 %call25, ptr %tplist, align 8, !dbg !47
    #dbg_declare(ptr %tplist, !11, !DIExpression(), !48)
  %call26 = call i64 @List.len(i64 %call25), !dbg !49
  %tpcount = alloca i64, align 8, !dbg !49
  store i64 %call26, ptr %tpcount, align 8, !dbg !49
    #dbg_declare(ptr %tpcount, !12, !DIExpression(), !50)
  %tpi = alloca i64, align 8, !dbg !51
  store i64 0, ptr %tpi, align 8, !dbg !51
    #dbg_declare(ptr %tpi, !13, !DIExpression(), !52)
  br label %while.cond, !dbg !53

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget15, 8, !dbg !44
  %fn_effects16 = load i64, ptr %fn_effects, align 8, !dbg !44
  %call17 = call i64 @List.push(i64 %fn_effects16, i64 %payload), !dbg !44
  store i64 %call17, ptr %match.res, align 8, !dbg !44
  br label %match.end, !dbg !44

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !44
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !44
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !44

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !44

while.cond:                                       ; preds = %while.body, %match.end
  %tpi27 = load i64, ptr %tpi, align 8, !dbg !53
  %lt = icmp slt i64 %tpi27, %call26, !dbg !53
  %lt.i64 = zext i1 %lt to i64, !dbg !53
  %cond = trunc i64 %lt.i64 to i1, !dbg !53
  br i1 %cond, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %tpi28 = load i64, ptr %tpi, align 8, !dbg !54
  %idx = call i64 @List.__index(i64 %call25, i64 %tpi28), !dbg !54
  %tp = alloca i64, align 8, !dbg !54
  store i64 %idx, ptr %tp, align 8, !dbg !54
    #dbg_declare(ptr %tp, !14, !DIExpression(), !55)
  %call29 = call i64 @TypeParam.__field_get_name(i64 %idx), !dbg !56
  %tpname = alloca i64, align 8, !dbg !56
  store i64 %call29, ptr %tpname, align 8, !dbg !56
    #dbg_declare(ptr %tpname, !15, !DIExpression(), !57)
  %self30 = load i64, ptr %self, align 8, !dbg !56
  %xm.ptr31 = inttoptr i64 %self30 to ptr, !dbg !56
  %fget32 = call i64 @Checker.__field_get_types(ptr %xm.ptr31), !dbg !56
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %call29, ptr %field, align 8, !dbg !56
  %call33 = call i64 @List.new(), !dbg !56
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %call33, ptr %field34, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  %enum.ptr = call ptr @Type.TypeParam(i64 %struct.i64), !dbg !56
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !56
  %call35 = call i64 @Map.set(i64 %fget32, i64 %call29, i64 %enum.i64), !dbg !56
  %tpi36 = load i64, ptr %tpi, align 8, !dbg !58
  %add = add i64 %tpi36, 1, !dbg !58
  store i64 %add, ptr %tpi, align 8, !dbg !58
  br label %while.cond, !dbg !58

while.end:                                        ; preds = %while.cond
  %d37 = load i64, ptr %d, align 8, !dbg !59
  %xm.ptr38 = inttoptr i64 %d37 to ptr, !dbg !59
  %fget39 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr38), !dbg !59
  %plist = alloca i64, align 8, !dbg !59
  store i64 %fget39, ptr %plist, align 8, !dbg !59
    #dbg_declare(ptr %plist, !16, !DIExpression(), !60)
  %call40 = call i64 @List.len(i64 %fget39), !dbg !61
  %pcount = alloca i64, align 8, !dbg !61
  store i64 %call40, ptr %pcount, align 8, !dbg !61
    #dbg_declare(ptr %pcount, !17, !DIExpression(), !62)
  %pi = alloca i64, align 8, !dbg !63
  store i64 0, ptr %pi, align 8, !dbg !63
    #dbg_declare(ptr %pi, !18, !DIExpression(), !64)
  br label %while.cond41, !dbg !65

while.cond41:                                     ; preds = %while.body42, %while.end
  %pi44 = load i64, ptr %pi, align 8, !dbg !65
  %lt45 = icmp slt i64 %pi44, %call40, !dbg !65
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !65
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !65
  br i1 %cond47, label %while.body42, label %while.end43, !dbg !65

while.body42:                                     ; preds = %while.cond41
  %pi48 = load i64, ptr %pi, align 8, !dbg !66
  %idx49 = call i64 @List.__index(i64 %fget39, i64 %pi48), !dbg !66
  %p = alloca i64, align 8, !dbg !66
  store i64 %idx49, ptr %p, align 8, !dbg !66
    #dbg_declare(ptr %p, !19, !DIExpression(), !67)
  %call50 = call i64 @Param.__field_get_name(i64 %idx49), !dbg !68
  %pname = alloca i64, align 8, !dbg !68
  store i64 %call50, ptr %pname, align 8, !dbg !68
    #dbg_declare(ptr %pname, !20, !DIExpression(), !69)
  %call51 = call i64 @Param.__field_get_type_expr(i64 %idx49), !dbg !70
  %pte = alloca i64, align 8, !dbg !70
  store i64 %call51, ptr %pte, align 8, !dbg !70
    #dbg_declare(ptr %pte, !21, !DIExpression(), !71)
  %self52 = load i64, ptr %self, align 8, !dbg !72
  %call53 = call i64 @Checker.resolve_type(i64 %self52, i64 %call51), !dbg !72
  %pt = alloca i64, align 8, !dbg !72
  store i64 %call53, ptr %pt, align 8, !dbg !72
    #dbg_declare(ptr %pt, !22, !DIExpression(), !73)
  %self54 = load i64, ptr %self, align 8, !dbg !72
  %xm.ptr55 = inttoptr i64 %self54 to ptr, !dbg !72
  %fget56 = call i64 @Checker.__field_get_locals(ptr %xm.ptr55), !dbg !72
  %call57 = call i64 @Map.set(i64 %fget56, i64 %call50, i64 %call53), !dbg !72
  %pi58 = load i64, ptr %pi, align 8, !dbg !74
  %add59 = add i64 %pi58, 1, !dbg !74
  store i64 %add59, ptr %pi, align 8, !dbg !74
  br label %while.cond41, !dbg !74

while.end43:                                      ; preds = %while.cond41
  %ret = alloca i64, align 8, !dbg !75
  %call60 = call i64 @mk_void(), !dbg !75
  store i64 %call60, ptr %ret, align 8, !dbg !75
    #dbg_declare(ptr %ret, !23, !DIExpression(), !76)
  %d61 = load i64, ptr %d, align 8, !dbg !75
  %xm.ptr62 = inttoptr i64 %d61 to ptr, !dbg !75
  %fget63 = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr62), !dbg !75
  %match.res64 = alloca i64, align 8, !dbg !75
  store i64 0, ptr %match.res64, align 8, !dbg !75
  %tag65 = and i64 %fget63, 255, !dbg !75
  %tag.val68 = call i64 @Option.Some(), !dbg !75
  %match.cmp69 = icmp eq i64 %tag65, %tag.val68, !dbg !75
  br i1 %match.cmp69, label %match.arm67, label %match.next70, !dbg !75

match.end66:                                      ; preds = %match.arm74, %match.next70, %match.arm67
  %match.val77 = load i64, ptr %match.res64, align 8, !dbg !77
  %d78 = load i64, ptr %d, align 8, !dbg !78
  %call79 = call i64 @FnDecl.__field_get_pos(i64 %d78), !dbg !78
  %fn_pos = alloca i64, align 8, !dbg !78
  store i64 %call79, ptr %fn_pos, align 8, !dbg !78
    #dbg_declare(ptr %fn_pos, !24, !DIExpression(), !79)
  %self80 = load i64, ptr %self, align 8, !dbg !78
  %call81 = call i64 @Checker.check_type_param_bounds(i64 %self80, i64 %call25, i64 %call79), !dbg !78
  %d82 = load i64, ptr %d, align 8, !dbg !80
  %call83 = call i64 @FnDecl.__field_get_where_clauses(i64 %d82), !dbg !80
  %wclist = alloca i64, align 8, !dbg !80
  store i64 %call83, ptr %wclist, align 8, !dbg !80
    #dbg_declare(ptr %wclist, !25, !DIExpression(), !81)
  %self84 = load i64, ptr %self, align 8, !dbg !80
  %call85 = call i64 @Checker.check_where_clauses(i64 %self84, i64 %call83, i64 %call79), !dbg !80
  %self86 = load i64, ptr %self, align 8, !dbg !82
  %xm.ptr87 = inttoptr i64 %self86 to ptr, !dbg !82
  %fget88 = call i64 @Checker.__field_get_ret_type(ptr %xm.ptr87), !dbg !82
  %saved_ret = alloca i64, align 8, !dbg !82
  store i64 %fget88, ptr %saved_ret, align 8, !dbg !82
    #dbg_declare(ptr %saved_ret, !26, !DIExpression(), !83)
  %ret89 = load i64, ptr %ret, align 8, !dbg !84
  %self90 = load i64, ptr %self, align 8, !dbg !84
  %fset91 = call i64 @Checker.__field_set_ret_type(i64 %self90, i64 %ret89), !dbg !84
  %self92 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr93 = inttoptr i64 %self92 to ptr, !dbg !85
  %fget94 = call i64 @Checker.__field_get_current_fn_is_stackless(ptr %xm.ptr93), !dbg !85
  %saved_stackless = alloca i64, align 8, !dbg !85
  store i64 %fget94, ptr %saved_stackless, align 8, !dbg !85
    #dbg_declare(ptr %saved_stackless, !27, !DIExpression(), !86)
  %self95 = load i64, ptr %self, align 8, !dbg !87
  %xm.ptr96 = inttoptr i64 %self95 to ptr, !dbg !87
  %fget97 = call i64 @Checker.__field_get_stackless_stack_enabled(ptr %xm.ptr96), !dbg !87
  %saved_stack_enabled = alloca i64, align 8, !dbg !87
  store i64 %fget97, ptr %saved_stack_enabled, align 8, !dbg !87
    #dbg_declare(ptr %saved_stack_enabled, !28, !DIExpression(), !88)
  %self98 = load i64, ptr %self, align 8, !dbg !89
  %fset99 = call i64 @Checker.__field_set_current_fn_is_stackless(i64 %self98, i64 0), !dbg !89
  %self100 = load i64, ptr %self, align 8, !dbg !90
  %fset101 = call i64 @Checker.__field_set_stackless_stack_enabled(i64 %self100, i64 0), !dbg !90
  %d102 = load i64, ptr %d, align 8, !dbg !91
  %call103 = call i64 @FnDecl.__field_get_annotations(i64 %d102), !dbg !91
  %ann_list2 = alloca i64, align 8, !dbg !91
  store i64 %call103, ptr %ann_list2, align 8, !dbg !91
    #dbg_declare(ptr %ann_list2, !29, !DIExpression(), !92)
  %call104 = call i64 @List.len(i64 %call103), !dbg !93
  %ann_count2 = alloca i64, align 8, !dbg !93
  store i64 %call104, ptr %ann_count2, align 8, !dbg !93
    #dbg_declare(ptr %ann_count2, !30, !DIExpression(), !94)
  %aj = alloca i64, align 8, !dbg !95
  store i64 0, ptr %aj, align 8, !dbg !95
    #dbg_declare(ptr %aj, !31, !DIExpression(), !96)
  br label %while.cond105, !dbg !97

match.arm67:                                      ; preds = %while.end43
  %payload71 = ashr i64 %fget63, 8, !dbg !75
  %self72 = load i64, ptr %self, align 8, !dbg !77
  %call73 = call i64 @Checker.resolve_type(i64 %self72, i64 %payload71), !dbg !77
  store i64 %call73, ptr %ret, align 8, !dbg !77
  store i64 %call73, ptr %match.res64, align 8, !dbg !77
  br label %match.end66, !dbg !77

match.next70:                                     ; preds = %while.end43
  %tag.val75 = call i64 @Option.None(), !dbg !77
  %match.cmp76 = icmp eq i64 %tag65, %tag.val75, !dbg !77
  br i1 %match.cmp76, label %match.arm74, label %match.end66, !dbg !77

match.arm74:                                      ; preds = %match.next70
  br label %match.end66, !dbg !77

while.cond105:                                    ; preds = %merge, %match.end66
  %aj108 = load i64, ptr %aj, align 8, !dbg !97
  %lt109 = icmp slt i64 %aj108, %call104, !dbg !97
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !97
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !97
  br i1 %cond111, label %while.body106, label %while.end107, !dbg !97

while.body106:                                    ; preds = %while.cond105
  %aj112 = load i64, ptr %aj, align 8, !dbg !98
  %idx113 = call i64 @List.__index(i64 %call103, i64 %aj112), !dbg !98
  %a2 = alloca i64, align 8, !dbg !98
  store i64 %idx113, ptr %a2, align 8, !dbg !98
    #dbg_declare(ptr %a2, !32, !DIExpression(), !99)
  %call114 = call i64 @str_eq(i64 %idx113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !98
  %cond115 = trunc i64 %call114 to i1, !dbg !98
  br i1 %cond115, label %then, label %else, !dbg !98

while.end107:                                     ; preds = %while.cond105
  %self120 = load i64, ptr %self, align 8, !dbg !100
  %d121 = load i64, ptr %d, align 8, !dbg !100
  %xm.ptr122 = inttoptr i64 %d121 to ptr, !dbg !100
  %fget123 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr122), !dbg !100
  %call124 = call i64 @Checker.check_block(i64 %self120, i64 %fget123), !dbg !100
  %self125 = load i64, ptr %self, align 8, !dbg !100
  %d126 = load i64, ptr %d, align 8, !dbg !100
  %xm.ptr127 = inttoptr i64 %d126 to ptr, !dbg !100
  %fget128 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr127), !dbg !100
  %call129 = call i64 @Checker.check_init(i64 %self125, i64 %fget128), !dbg !100
  %self130 = load i64, ptr %self, align 8, !dbg !101
  %fset131 = call i64 @Checker.__field_set_ret_type(i64 %self130, i64 %fget88), !dbg !101
  %self132 = load i64, ptr %self, align 8, !dbg !102
  %fset133 = call i64 @Checker.__field_set_current_fn_is_stackless(i64 %self132, i64 %fget94), !dbg !102
  %self134 = load i64, ptr %self, align 8, !dbg !103
  %fset135 = call i64 @Checker.__field_set_stackless_stack_enabled(i64 %self134, i64 %fget97), !dbg !103
  %tpj = alloca i64, align 8, !dbg !104
  store i64 0, ptr %tpj, align 8, !dbg !104
    #dbg_declare(ptr %tpj, !33, !DIExpression(), !105)
  br label %while.cond136, !dbg !106

then:                                             ; preds = %while.body106
  %self116 = load i64, ptr %self, align 8, !dbg !107
  %fset117 = call i64 @Checker.__field_set_current_fn_is_stackless(i64 %self116, i64 1), !dbg !107
  br label %merge, !dbg !107

else:                                             ; preds = %while.body106
  br label %merge, !dbg !107

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !107
  %aj118 = load i64, ptr %aj, align 8, !dbg !100
  %add119 = add i64 %aj118, 1, !dbg !100
  store i64 %add119, ptr %aj, align 8, !dbg !100
  br label %while.cond105, !dbg !100

while.cond136:                                    ; preds = %while.body137, %while.end107
  %tpj139 = load i64, ptr %tpj, align 8, !dbg !106
  %lt140 = icmp slt i64 %tpj139, %call26, !dbg !106
  %lt.i64141 = zext i1 %lt140 to i64, !dbg !106
  %cond142 = trunc i64 %lt.i64141 to i1, !dbg !106
  br i1 %cond142, label %while.body137, label %while.end138, !dbg !106

while.body137:                                    ; preds = %while.cond136
  %tpj143 = load i64, ptr %tpj, align 8, !dbg !108
  %idx144 = call i64 @List.__index(i64 %call25, i64 %tpj143), !dbg !108
  %tp2 = alloca i64, align 8, !dbg !108
  store i64 %idx144, ptr %tp2, align 8, !dbg !108
    #dbg_declare(ptr %tp2, !34, !DIExpression(), !109)
  %call145 = call i64 @TypeParam.__field_get_name(i64 %idx144), !dbg !110
  %tpn = alloca i64, align 8, !dbg !110
  store i64 %call145, ptr %tpn, align 8, !dbg !110
    #dbg_declare(ptr %tpn, !35, !DIExpression(), !111)
  %self146 = load i64, ptr %self, align 8, !dbg !110
  %xm.ptr147 = inttoptr i64 %self146 to ptr, !dbg !110
  %fget148 = call i64 @Checker.__field_get_types(ptr %xm.ptr147), !dbg !110
  %call149 = call i64 @Map.remove(i64 %fget148, i64 %call145), !dbg !110
  %tpj150 = load i64, ptr %tpj, align 8, !dbg !112
  %add151 = add i64 %tpj150, 1, !dbg !112
  store i64 %add151, ptr %tpj, align 8, !dbg !112
  br label %while.cond136, !dbg !112

while.end138:                                     ; preds = %while.cond136
  %self152 = load i64, ptr %self, align 8, !dbg !113
  %fset153 = call i64 @Checker.__field_set_locals(i64 %self152, i64 %fget), !dbg !113
  %self154 = load i64, ptr %self, align 8, !dbg !114
  %fset155 = call i64 @Checker.__field_set_mutables(i64 %self154, i64 %fget4), !dbg !114
  %self156 = load i64, ptr %self, align 8, !dbg !115
  %fset157 = call i64 @Checker.__field_set_current_fn_effects(i64 %self156, i64 %fget7), !dbg !115
  ret void, !dbg !115
}

declare i64 @Checker.__field_get_locals(i64)

declare i64 @Checker.__field_get_mutables(i64)

declare i64 @Checker.__field_get_current_fn_effects(i64)

declare i64 @Map.new()

declare i64 @Checker.__field_set_locals(i64, i64)

declare i64 @Checker.__field_set_mutables(i64, i64)

declare i64 @List.new()

declare i64 @FnDecl.__field_get_effect(i64)

declare i64 @Option.Some()

declare i64 @List.push(i64, i64)

declare i64 @Option.None()

declare i64 @Checker.__field_set_current_fn_effects(i64, i64)

declare i64 @FnDecl.__field_get_type_params(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @TypeParam.__field_get_name(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Type.TypeParam(i64)

declare noalias ptr @malloc(i32)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @mk_void()

declare i64 @FnDecl.__field_get_ret_type(i64)

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @Checker.check_type_param_bounds(i64, i64, i64)

declare i64 @FnDecl.__field_get_where_clauses(i64)

declare i64 @Checker.check_where_clauses(i64, i64, i64)

declare i64 @Checker.__field_get_ret_type(i64)

declare i64 @Checker.__field_set_ret_type(i64, i64)

declare i64 @Checker.__field_get_current_fn_is_stackless(i64)

declare i64 @Checker.__field_get_stackless_stack_enabled(i64)

declare i64 @Checker.__field_set_current_fn_is_stackless(i64, i64)

declare i64 @Checker.__field_set_stackless_stack_enabled(i64, i64)

declare i64 @FnDecl.__field_get_annotations(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @Checker.check_block(i64, i64)

declare i64 @FnDecl.__field_get_body_block(i64)

declare i64 @Checker.check_init(i64, i64)

declare i64 @Map.remove(i64, i64)

define void @Checker.check_impl_decl(ptr %0, ptr %1) !dbg !116 {
entry:
  %self = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %self, align 8, !dbg !115
  %d = alloca ptr, align 8, !dbg !115
  store ptr %1, ptr %d, align 8, !dbg !115
  %self1 = load i64, ptr %self, align 8, !dbg !130
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !130
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !130
  %d2 = load i64, ptr %d, align 8, !dbg !130
  %xm.ptr3 = inttoptr i64 %d2 to ptr, !dbg !130
  %fget4 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr3), !dbg !130
  %call = call i64 @Map.get(i64 %fget, i64 %fget4), !dbg !130
  %found_type = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %found_type, align 8, !dbg !130
    #dbg_declare(ptr %found_type, !118, !DIExpression(), !131)
  %match.res = alloca i64, align 8, !dbg !130
  store i64 0, ptr %match.res, align 8, !dbg !130
  %tag = and i64 %call, 255, !dbg !130
  %tag.val = call i64 @Option.Some(), !dbg !130
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !130
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !130

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !130
  %impl_method_names = alloca i64, align 8, !dbg !132
  %call13 = call i64 @List.new(), !dbg !132
  store i64 %call13, ptr %impl_method_names, align 8, !dbg !132
    #dbg_declare(ptr %impl_method_names, !119, !DIExpression(), !133)
  %d14 = load i64, ptr %d, align 8, !dbg !134
  %xm.ptr15 = inttoptr i64 %d14 to ptr, !dbg !134
  %fget16 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr15), !dbg !134
  %mlist = alloca i64, align 8, !dbg !134
  store i64 %fget16, ptr %mlist, align 8, !dbg !134
    #dbg_declare(ptr %mlist, !120, !DIExpression(), !135)
  %call17 = call i64 @List.len(i64 %fget16), !dbg !136
  %mcount = alloca i64, align 8, !dbg !136
  store i64 %call17, ptr %mcount, align 8, !dbg !136
    #dbg_declare(ptr %mcount, !121, !DIExpression(), !137)
  %mi = alloca i64, align 8, !dbg !138
  store i64 0, ptr %mi, align 8, !dbg !138
    #dbg_declare(ptr %mi, !122, !DIExpression(), !139)
  br label %while.cond, !dbg !140

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !130
  br label %match.end, !dbg !130

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !130
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !130
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !130

match.arm5:                                       ; preds = %match.next
  %self8 = load i64, ptr %self, align 8, !dbg !130
  %d9 = load i64, ptr %d, align 8, !dbg !130
  %xm.ptr10 = inttoptr i64 %d9 to ptr, !dbg !130
  %fget11 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr10), !dbg !130
  %call12 = call i64 @Checker.error(i64 %self8, i64 %fget11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !130
  store i64 %call12, ptr %match.res, align 8, !dbg !130
  br label %match.end, !dbg !130

while.cond:                                       ; preds = %while.body, %match.end
  %mi18 = load i64, ptr %mi, align 8, !dbg !140
  %lt = icmp slt i64 %mi18, %call17, !dbg !140
  %lt.i64 = zext i1 %lt to i64, !dbg !140
  %cond = trunc i64 %lt.i64 to i1, !dbg !140
  br i1 %cond, label %while.body, label %while.end, !dbg !140

while.body:                                       ; preds = %while.cond
  %mi19 = load i64, ptr %mi, align 8, !dbg !141
  %idx = call i64 @List.__index(i64 %fget16, i64 %mi19), !dbg !141
  %method = alloca i64, align 8, !dbg !141
  store i64 %idx, ptr %method, align 8, !dbg !141
    #dbg_declare(ptr %method, !123, !DIExpression(), !142)
  %call20 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !143
  %mname = alloca i64, align 8, !dbg !143
  store i64 %call20, ptr %mname, align 8, !dbg !143
    #dbg_declare(ptr %mname, !124, !DIExpression(), !144)
  %impl_method_names21 = load i64, ptr %impl_method_names, align 8, !dbg !143
  %call22 = call i64 @List.push(i64 %impl_method_names21, i64 %call20), !dbg !143
  %mi23 = load i64, ptr %mi, align 8, !dbg !145
  %add = add i64 %mi23, 1, !dbg !145
  store i64 %add, ptr %mi, align 8, !dbg !145
  br label %while.cond, !dbg !145

while.end:                                        ; preds = %while.cond
  %d24 = load i64, ptr %d, align 8, !dbg !145
  %xm.ptr25 = inttoptr i64 %d24 to ptr, !dbg !145
  %fget26 = call i64 @ImplDecl.__field_get_trait_name(ptr %xm.ptr25), !dbg !145
  %match.res27 = alloca i64, align 8, !dbg !145
  store i64 0, ptr %match.res27, align 8, !dbg !145
  %tag28 = and i64 %fget26, 255, !dbg !145
  %tag.val31 = call i64 @Option.Some(), !dbg !145
  %match.cmp32 = icmp eq i64 %tag28, %tag.val31, !dbg !145
  br i1 %match.cmp32, label %match.arm30, label %match.next33, !dbg !145

match.end29:                                      ; preds = %match.arm69, %match.next33, %match.end41
  %match.val72 = load i64, ptr %match.res27, align 8, !dbg !146
  %d73 = load i64, ptr %d, align 8, !dbg !147
  %call74 = call i64 @ImplDecl.__field_get_where_clauses(i64 %d73), !dbg !147
  %wclist = alloca i64, align 8, !dbg !147
  store i64 %call74, ptr %wclist, align 8, !dbg !147
    #dbg_declare(ptr %wclist, !126, !DIExpression(), !148)
  %self75 = load i64, ptr %self, align 8, !dbg !147
  %d76 = load i64, ptr %d, align 8, !dbg !147
  %xm.ptr77 = inttoptr i64 %d76 to ptr, !dbg !147
  %fget78 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr77), !dbg !147
  %call79 = call i64 @Checker.check_where_clauses(i64 %self75, i64 %call74, i64 %fget78), !dbg !147
  %self80 = load i64, ptr %self, align 8, !dbg !147
  %xm.ptr81 = inttoptr i64 %self80 to ptr, !dbg !147
  %fget82 = call i64 @Checker.__field_get_impls(ptr %xm.ptr81), !dbg !147
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %d83 = load i64, ptr %d, align 8, !dbg !147
  %xm.ptr84 = inttoptr i64 %d83 to ptr, !dbg !147
  %fget85 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr84), !dbg !147
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !147
  store i64 %fget85, ptr %field, align 8, !dbg !147
  %d86 = load i64, ptr %d, align 8, !dbg !147
  %xm.ptr87 = inttoptr i64 %d86 to ptr, !dbg !147
  %fget88 = call i64 @ImplDecl.__field_get_trait_name(ptr %xm.ptr87), !dbg !147
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !147
  store i64 %fget88, ptr %field89, align 8, !dbg !147
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !147
  %call90 = call i64 @List.push(i64 %fget82, i64 %struct.i64), !dbg !147
  %self91 = load i64, ptr %self, align 8, !dbg !149
  %xm.ptr92 = inttoptr i64 %self91 to ptr, !dbg !149
  %fget93 = call i64 @Checker.__field_get_self_type_name(ptr %xm.ptr92), !dbg !149
  %saved_self_type = alloca i64, align 8, !dbg !149
  store i64 %fget93, ptr %saved_self_type, align 8, !dbg !149
    #dbg_declare(ptr %saved_self_type, !127, !DIExpression(), !150)
  %d94 = load i64, ptr %d, align 8, !dbg !151
  %xm.ptr95 = inttoptr i64 %d94 to ptr, !dbg !151
  %fget96 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr95), !dbg !151
  %self97 = load i64, ptr %self, align 8, !dbg !151
  %fset = call i64 @Checker.__field_set_self_type_name(i64 %self97, i64 %fget96), !dbg !151
  %mi2 = alloca i64, align 8, !dbg !152
  store i64 0, ptr %mi2, align 8, !dbg !152
    #dbg_declare(ptr %mi2, !128, !DIExpression(), !153)
  br label %while.cond98, !dbg !154

match.arm30:                                      ; preds = %while.end
  %payload34 = ashr i64 %fget26, 8, !dbg !145
  %self35 = load i64, ptr %self, align 8, !dbg !146
  %xm.ptr36 = inttoptr i64 %self35 to ptr, !dbg !146
  %fget37 = call i64 @Checker.__field_get_traits(ptr %xm.ptr36), !dbg !146
  %call38 = call i64 @Map.get(i64 %fget37, i64 %payload34), !dbg !146
  %found_trait = alloca i64, align 8, !dbg !146
  store i64 %call38, ptr %found_trait, align 8, !dbg !146
    #dbg_declare(ptr %found_trait, !125, !DIExpression(), !155)
  %match.res39 = alloca i64, align 8, !dbg !146
  store i64 0, ptr %match.res39, align 8, !dbg !146
  %tag40 = and i64 %call38, 255, !dbg !146
  %tag.val43 = call i64 @Option.Some(), !dbg !146
  %match.cmp44 = icmp eq i64 %tag40, %tag.val43, !dbg !146
  br i1 %match.cmp44, label %match.arm42, label %match.next45, !dbg !146

match.next33:                                     ; preds = %while.end
  %tag.val70 = call i64 @Option.None(), !dbg !146
  %match.cmp71 = icmp eq i64 %tag28, %tag.val70, !dbg !146
  br i1 %match.cmp71, label %match.arm69, label %match.end29, !dbg !146

match.end41:                                      ; preds = %match.arm60, %match.next45, %match.arm42
  %match.val68 = load i64, ptr %match.res39, align 8, !dbg !146
  store i64 %match.val68, ptr %match.res27, align 8, !dbg !146
  br label %match.end29, !dbg !146

match.arm42:                                      ; preds = %match.arm30
  %payload46 = ashr i64 %call38, 8, !dbg !146
  %self47 = load i64, ptr %self, align 8, !dbg !146
  %d48 = load i64, ptr %d, align 8, !dbg !146
  %xm.ptr49 = inttoptr i64 %d48 to ptr, !dbg !146
  %fget50 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr49), !dbg !146
  %d51 = load i64, ptr %d, align 8, !dbg !146
  %xm.ptr52 = inttoptr i64 %d51 to ptr, !dbg !146
  %fget53 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr52), !dbg !146
  %impl_method_names54 = load i64, ptr %impl_method_names, align 8, !dbg !146
  %a.ptr = inttoptr i64 %self47 to ptr, !dbg !146
  %a.ptr55 = inttoptr i64 %fget50 to ptr, !dbg !146
  %a.ptr56 = inttoptr i64 %fget53 to ptr, !dbg !146
  %a.ptr57 = inttoptr i64 %payload34 to ptr, !dbg !146
  %a.ptr58 = inttoptr i64 %impl_method_names54 to ptr, !dbg !146
  %a.ptr59 = inttoptr i64 %fget16 to ptr, !dbg !146
  call void @Checker.check_trait_conformance(ptr %a.ptr, ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57, ptr %a.ptr58, ptr %a.ptr59, i64 %call17), !dbg !146
  store i64 0, ptr %match.res39, align 8, !dbg !146
  br label %match.end41, !dbg !146

match.next45:                                     ; preds = %match.arm30
  %tag.val61 = call i64 @Option.None(), !dbg !146
  %match.cmp62 = icmp eq i64 %tag40, %tag.val61, !dbg !146
  br i1 %match.cmp62, label %match.arm60, label %match.end41, !dbg !146

match.arm60:                                      ; preds = %match.next45
  %self63 = load i64, ptr %self, align 8, !dbg !146
  %d64 = load i64, ptr %d, align 8, !dbg !146
  %xm.ptr65 = inttoptr i64 %d64 to ptr, !dbg !146
  %fget66 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr65), !dbg !146
  %call67 = call i64 @Checker.error(i64 %self63, i64 %fget66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !146
  store i64 %call67, ptr %match.res39, align 8, !dbg !146
  br label %match.end41, !dbg !146

match.arm69:                                      ; preds = %match.next33
  br label %match.end29, !dbg !146

while.cond98:                                     ; preds = %while.body99, %match.end29
  %mi2101 = load i64, ptr %mi2, align 8, !dbg !154
  %lt102 = icmp slt i64 %mi2101, %call17, !dbg !154
  %lt.i64103 = zext i1 %lt102 to i64, !dbg !154
  %cond104 = trunc i64 %lt.i64103 to i1, !dbg !154
  br i1 %cond104, label %while.body99, label %while.end100, !dbg !154

while.body99:                                     ; preds = %while.cond98
  %mi2105 = load i64, ptr %mi2, align 8, !dbg !156
  %idx106 = call i64 @List.__index(i64 %fget16, i64 %mi2105), !dbg !156
  %method107 = alloca i64, align 8, !dbg !156
  store i64 %idx106, ptr %method107, align 8, !dbg !156
    #dbg_declare(ptr %method107, !129, !DIExpression(), !157)
  %self108 = load i64, ptr %self, align 8, !dbg !156
  %a.ptr109 = inttoptr i64 %self108 to ptr, !dbg !156
  %a.ptr110 = inttoptr i64 %idx106 to ptr, !dbg !156
  call void @Checker.check_fn_decl(ptr %a.ptr109, ptr %a.ptr110), !dbg !156
  %mi2111 = load i64, ptr %mi2, align 8, !dbg !158
  %add112 = add i64 %mi2111, 1, !dbg !158
  store i64 %add112, ptr %mi2, align 8, !dbg !158
  br label %while.cond98, !dbg !158

while.end100:                                     ; preds = %while.cond98
  %self113 = load i64, ptr %self, align 8, !dbg !159
  %fset114 = call i64 @Checker.__field_set_self_type_name(i64 %self113, i64 %fget93), !dbg !159
  ret void, !dbg !159
}

declare i64 @Map.get(i64, i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @ImplDecl.__field_get_pos(i64)

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @ImplDecl.__field_get_trait_name(i64)

declare i64 @Checker.__field_get_traits(i64)

define void @Checker.check_trait_conformance(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4, ptr %5, i64 %6) !dbg !160 {
entry:
  %self = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %self, align 8, !dbg !159
  %pos = alloca i64, align 8, !dbg !159
  store i64 %1, ptr %pos, align 8, !dbg !159
  %impl_type = alloca ptr, align 8, !dbg !159
  store ptr %2, ptr %impl_type, align 8, !dbg !159
  %trait_name = alloca ptr, align 8, !dbg !159
  store ptr %3, ptr %trait_name, align 8, !dbg !159
  %impl_names = alloca ptr, align 8, !dbg !159
  store ptr %4, ptr %impl_names, align 8, !dbg !159
  %impl_methods = alloca ptr, align 8, !dbg !159
  store ptr %5, ptr %impl_methods, align 8, !dbg !159
  %impl_count = alloca i64, align 8, !dbg !159
  store i64 %6, ptr %impl_count, align 8, !dbg !159
  %self1 = load i64, ptr %self, align 8, !dbg !176
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !176
  %fget = call i64 @Checker.__field_get_traits(ptr %xm.ptr), !dbg !176
  %trait_name2 = load ptr, ptr %trait_name, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %trait_name2 to i64, !dbg !176
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !176
  %found_trait = alloca i64, align 8, !dbg !176
  store i64 %call, ptr %found_trait, align 8, !dbg !176
    #dbg_declare(ptr %found_trait, !162, !DIExpression(), !177)
  %match.res = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res, align 8, !dbg !176
  %tag = and i64 %call, 255, !dbg !176
  %tag.val = call i64 @Option.Some(), !dbg !176
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !176
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !176

match.end:                                        ; preds = %match.arm60, %match.next, %while.end
  %match.val = load i64, ptr %match.res, align 8, !dbg !178
  ret void, !dbg !178

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !176
  %call3 = call i64 @TraitTypeInfo.__field_get_methods(i64 %payload), !dbg !179
  %req_methods = alloca i64, align 8, !dbg !179
  store i64 %call3, ptr %req_methods, align 8, !dbg !179
    #dbg_declare(ptr %req_methods, !163, !DIExpression(), !180)
  %call4 = call i64 @List.len(i64 %call3), !dbg !181
  %req_count = alloca i64, align 8, !dbg !181
  store i64 %call4, ptr %req_count, align 8, !dbg !181
    #dbg_declare(ptr %req_count, !164, !DIExpression(), !182)
  %ri = alloca i64, align 8, !dbg !183
  store i64 0, ptr %ri, align 8, !dbg !183
    #dbg_declare(ptr %ri, !165, !DIExpression(), !184)
  br label %while.cond, !dbg !185

match.next:                                       ; preds = %entry
  %tag.val61 = call i64 @Option.None(), !dbg !178
  %match.cmp62 = icmp eq i64 %tag, %tag.val61, !dbg !178
  br i1 %match.cmp62, label %match.arm60, label %match.end, !dbg !178

while.cond:                                       ; preds = %merge45, %match.arm
  %ri5 = load i64, ptr %ri, align 8, !dbg !185
  %lt = icmp slt i64 %ri5, %call4, !dbg !185
  %lt.i64 = zext i1 %lt to i64, !dbg !185
  %cond = trunc i64 %lt.i64 to i1, !dbg !185
  br i1 %cond, label %while.body, label %while.end, !dbg !185

while.body:                                       ; preds = %while.cond
  %ri6 = load i64, ptr %ri, align 8, !dbg !186
  %idx = call i64 @List.__index(i64 %call3, i64 %ri6), !dbg !186
  %req = alloca i64, align 8, !dbg !186
  store i64 %idx, ptr %req, align 8, !dbg !186
    #dbg_declare(ptr %req, !166, !DIExpression(), !187)
  %call7 = call i64 @FuncTypeInfo.__field_get_name(i64 %idx), !dbg !188
  %req_name = alloca i64, align 8, !dbg !188
  store i64 %call7, ptr %req_name, align 8, !dbg !188
    #dbg_declare(ptr %req_name, !167, !DIExpression(), !189)
  %call8 = call i64 @FuncTypeInfo.__field_get_params(i64 %idx), !dbg !190
  %req_params = alloca i64, align 8, !dbg !190
  store i64 %call8, ptr %req_params, align 8, !dbg !190
    #dbg_declare(ptr %req_params, !168, !DIExpression(), !191)
  %call9 = call i64 @List.len(i64 %call8), !dbg !192
  %req_param_count = alloca i64, align 8, !dbg !192
  store i64 %call9, ptr %req_param_count, align 8, !dbg !192
    #dbg_declare(ptr %req_param_count, !169, !DIExpression(), !193)
  %found = alloca i64, align 8, !dbg !194
  store i64 0, ptr %found, align 8, !dbg !194
    #dbg_declare(ptr %found, !170, !DIExpression(), !195)
  %ji = alloca i64, align 8, !dbg !196
  store i64 0, ptr %ji, align 8, !dbg !196
    #dbg_declare(ptr %ji, !171, !DIExpression(), !197)
  br label %while.cond10, !dbg !198

while.end:                                        ; preds = %while.cond
  br label %match.end, !dbg !178

while.cond10:                                     ; preds = %merge, %while.body
  %ji13 = load i64, ptr %ji, align 8, !dbg !198
  %impl_count14 = load i64, ptr %impl_count, align 8, !dbg !198
  %lt15 = icmp slt i64 %ji13, %impl_count14, !dbg !198
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !198
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !198
  br i1 %cond17, label %while.body11, label %while.end12, !dbg !198

while.body11:                                     ; preds = %while.cond10
  %impl_names18 = load i64, ptr %impl_names, align 8, !dbg !199
  %ji19 = load i64, ptr %ji, align 8, !dbg !199
  %idx20 = call i64 @List.__index(i64 %impl_names18, i64 %ji19), !dbg !199
  %iname = alloca i64, align 8, !dbg !199
  store i64 %idx20, ptr %iname, align 8, !dbg !199
    #dbg_declare(ptr %iname, !172, !DIExpression(), !200)
  %call21 = call i64 @str_eq(i64 %idx20, i64 %call7), !dbg !199
  %cond22 = trunc i64 %call21 to i1, !dbg !199
  br i1 %cond22, label %then, label %else, !dbg !199

while.end12:                                      ; preds = %while.cond10
  %found41 = load i64, ptr %found, align 8, !dbg !201
  %eq = icmp eq i64 %found41, 0, !dbg !201
  %eq.i64 = zext i1 %eq to i64, !dbg !201
  %cond42 = trunc i64 %eq.i64 to i1, !dbg !201
  br i1 %cond42, label %then43, label %else44, !dbg !201

then:                                             ; preds = %while.body11
  store i64 1, ptr %found, align 8, !dbg !202
  %impl_methods23 = load i64, ptr %impl_methods, align 8, !dbg !203
  %ji24 = load i64, ptr %ji, align 8, !dbg !203
  %idx25 = call i64 @List.__index(i64 %impl_methods23, i64 %ji24), !dbg !203
  %im = alloca i64, align 8, !dbg !203
  store i64 %idx25, ptr %im, align 8, !dbg !203
    #dbg_declare(ptr %im, !173, !DIExpression(), !204)
  %call26 = call i64 @FnDecl.__field_get_params(i64 %idx25), !dbg !205
  %im_params = alloca i64, align 8, !dbg !205
  store i64 %call26, ptr %im_params, align 8, !dbg !205
    #dbg_declare(ptr %im_params, !174, !DIExpression(), !206)
  %call27 = call i64 @List.len(i64 %call26), !dbg !207
  %im_param_count = alloca i64, align 8, !dbg !207
  store i64 %call27, ptr %im_param_count, align 8, !dbg !207
    #dbg_declare(ptr %im_param_count, !175, !DIExpression(), !208)
  %ne = icmp ne i64 %call27, %call9, !dbg !207
  %ne.i64 = zext i1 %ne to i64, !dbg !207
  %cond28 = trunc i64 %ne.i64 to i1, !dbg !207
  br i1 %cond28, label %then29, label %else30, !dbg !207

else:                                             ; preds = %while.body11
  br label %merge, !dbg !207

merge:                                            ; preds = %else, %merge31
  %ifval39 = phi i64 [ %ifval, %merge31 ], [ 0, %else ], !dbg !207
  %ji40 = load i64, ptr %ji, align 8, !dbg !201
  %add = add i64 %ji40, 1, !dbg !201
  store i64 %add, ptr %ji, align 8, !dbg !201
  br label %while.cond10, !dbg !201

then29:                                           ; preds = %then
  %self32 = load i64, ptr %self, align 8, !dbg !207
  %pos33 = load i64, ptr %pos, align 8, !dbg !207
  %trait_name34 = load ptr, ptr %trait_name, align 8, !dbg !207
  %v.i6435 = ptrtoint ptr %trait_name34 to i64, !dbg !207
  %a.ptr = inttoptr i64 %self32 to ptr, !dbg !207
  %a.ptr36 = inttoptr i64 %pos33 to ptr, !dbg !207
  %a.ptr37 = inttoptr i64 %call7 to ptr, !dbg !207
  %a.ptr38 = inttoptr i64 %v.i6435 to ptr, !dbg !207
  call void @Checker.emit_param_count_error(ptr %a.ptr, ptr %a.ptr36, ptr %a.ptr37, i64 %call27, ptr %a.ptr38, i64 %call9), !dbg !207
  br label %merge31, !dbg !207

else30:                                           ; preds = %then
  br label %merge31, !dbg !207

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ 0, %then29 ], [ 0, %else30 ], !dbg !207
  br label %merge, !dbg !207

then43:                                           ; preds = %while.end12
  %self46 = load i64, ptr %self, align 8, !dbg !201
  %pos47 = load i64, ptr %pos, align 8, !dbg !201
  %impl_type48 = load ptr, ptr %impl_type, align 8, !dbg !201
  %v.i6449 = ptrtoint ptr %impl_type48 to i64, !dbg !201
  %trait_name50 = load ptr, ptr %trait_name, align 8, !dbg !201
  %v.i6451 = ptrtoint ptr %trait_name50 to i64, !dbg !201
  %a.ptr52 = inttoptr i64 %self46 to ptr, !dbg !201
  %a.ptr53 = inttoptr i64 %pos47 to ptr, !dbg !201
  %a.ptr54 = inttoptr i64 %v.i6449 to ptr, !dbg !201
  %a.ptr55 = inttoptr i64 %call7 to ptr, !dbg !201
  %a.ptr56 = inttoptr i64 %v.i6451 to ptr, !dbg !201
  call void @Checker.emit_missing_method_error(ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54, ptr %a.ptr55, ptr %a.ptr56), !dbg !201
  br label %merge45, !dbg !201

else44:                                           ; preds = %while.end12
  br label %merge45, !dbg !201

merge45:                                          ; preds = %else44, %then43
  %ifval57 = phi i64 [ 0, %then43 ], [ 0, %else44 ], !dbg !201
  %ri58 = load i64, ptr %ri, align 8, !dbg !178
  %add59 = add i64 %ri58, 1, !dbg !178
  store i64 %add59, ptr %ri, align 8, !dbg !178
  br label %while.cond, !dbg !178

match.arm60:                                      ; preds = %match.next
  %self63 = load i64, ptr %self, align 8, !dbg !178
  %pos64 = load i64, ptr %pos, align 8, !dbg !178
  %call65 = call i64 @Checker.error(i64 %self63, i64 %pos64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !178
  store i64 %call65, ptr %match.res, align 8, !dbg !178
  br label %match.end, !dbg !178
}

declare i64 @ImplDecl.__field_get_where_clauses(i64)

declare i64 @Checker.__field_get_impls(i64)

declare i64 @Checker.__field_get_self_type_name(i64)

declare i64 @Checker.__field_set_self_type_name(i64, i64)

declare i64 @TraitTypeInfo.__field_get_methods(i64)

declare i64 @FuncTypeInfo.__field_get_name(i64)

declare i64 @FuncTypeInfo.__field_get_params(i64)

define void @Checker.emit_param_count_error(ptr %0, i64 %1, ptr %2, i64 %3, ptr %4, i64 %5) !dbg !209 {
entry:
  %self = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %self, align 8, !dbg !210
  %pos = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %pos, align 8, !dbg !210
  %method_name = alloca ptr, align 8, !dbg !210
  store ptr %2, ptr %method_name, align 8, !dbg !210
  %actual = alloca i64, align 8, !dbg !210
  store i64 %3, ptr %actual, align 8, !dbg !210
  %trait_name = alloca ptr, align 8, !dbg !210
  store ptr %4, ptr %trait_name, align 8, !dbg !210
  %expected = alloca i64, align 8, !dbg !210
  store i64 %5, ptr %expected, align 8, !dbg !210
  %self1 = load i64, ptr %self, align 8, !dbg !210
  %pos2 = load i64, ptr %pos, align 8, !dbg !210
  %method_name3 = load ptr, ptr %method_name, align 8, !dbg !210
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %method_name3), !dbg !210
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !210
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !210
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !210
  %actual6 = load i64, ptr %actual, align 8, !dbg !210
  %istr = call ptr @__vela_i64_to_string(i64 %actual6), !dbg !210
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !210
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %istr.i64), !dbg !210
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !210
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !210
  %trait_name11 = load ptr, ptr %trait_name, align 8, !dbg !210
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6410, ptr %trait_name11), !dbg !210
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !210
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !210
  %expected16 = load i64, ptr %expected, align 8, !dbg !210
  %istr17 = call ptr @__vela_i64_to_string(i64 %expected16), !dbg !210
  %istr.i6418 = ptrtoint ptr %istr17 to i64, !dbg !210
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %istr.i6418), !dbg !210
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !210
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6420), !dbg !210
  ret void, !dbg !210
}

define void @Checker.emit_missing_method_error(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !216 {
entry:
  %self = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %self, align 8, !dbg !210
  %pos = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %pos, align 8, !dbg !210
  %impl_type = alloca ptr, align 8, !dbg !210
  store ptr %2, ptr %impl_type, align 8, !dbg !210
  %method_name = alloca ptr, align 8, !dbg !210
  store ptr %3, ptr %method_name, align 8, !dbg !210
  %trait_name = alloca ptr, align 8, !dbg !210
  store ptr %4, ptr %trait_name, align 8, !dbg !210
  %self1 = load i64, ptr %self, align 8, !dbg !210
  %pos2 = load i64, ptr %pos, align 8, !dbg !210
  %impl_type3 = load ptr, ptr %impl_type, align 8, !dbg !210
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %impl_type3), !dbg !210
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !210
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !210
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !210
  %method_name6 = load ptr, ptr %method_name, align 8, !dbg !210
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %method_name6), !dbg !210
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !210
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !210
  %trait_name11 = load ptr, ptr %trait_name, align 8, !dbg !210
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6410, ptr %trait_name11), !dbg !210
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !210
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !210
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6415), !dbg !210
  ret void, !dbg !210
}

define void @Checker.check_test_decl(ptr %0, ptr %1) !dbg !211 {
entry:
  %self = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %self, align 8, !dbg !178
  %d = alloca ptr, align 8, !dbg !178
  store ptr %1, ptr %d, align 8, !dbg !178
  %self1 = load i64, ptr %self, align 8, !dbg !217
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !217
  %fget = call i64 @Checker.__field_get_ret_type(ptr %xm.ptr), !dbg !217
  %saved_ret = alloca i64, align 8, !dbg !217
  store i64 %fget, ptr %saved_ret, align 8, !dbg !217
    #dbg_declare(ptr %saved_ret, !213, !DIExpression(), !218)
  %self2 = load i64, ptr %self, align 8, !dbg !219
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !219
  %fget4 = call i64 @Checker.__field_get_locals(ptr %xm.ptr3), !dbg !219
  %saved_locals = alloca i64, align 8, !dbg !219
  store i64 %fget4, ptr %saved_locals, align 8, !dbg !219
    #dbg_declare(ptr %saved_locals, !214, !DIExpression(), !220)
  %self5 = load i64, ptr %self, align 8, !dbg !221
  %xm.ptr6 = inttoptr i64 %self5 to ptr, !dbg !221
  %fget7 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr6), !dbg !221
  %saved_mutables = alloca i64, align 8, !dbg !221
  store i64 %fget7, ptr %saved_mutables, align 8, !dbg !221
    #dbg_declare(ptr %saved_mutables, !215, !DIExpression(), !222)
  %call = call i64 @mk_void(), !dbg !223
  %self8 = load i64, ptr %self, align 8, !dbg !223
  %fset = call i64 @Checker.__field_set_ret_type(i64 %self8, i64 %call), !dbg !223
  %call9 = call i64 @Map.new(), !dbg !224
  %self10 = load i64, ptr %self, align 8, !dbg !224
  %fset11 = call i64 @Checker.__field_set_locals(i64 %self10, i64 %call9), !dbg !224
  %call12 = call i64 @Map.new(), !dbg !225
  %self13 = load i64, ptr %self, align 8, !dbg !225
  %fset14 = call i64 @Checker.__field_set_mutables(i64 %self13, i64 %call12), !dbg !225
  %self15 = load i64, ptr %self, align 8, !dbg !225
  %d16 = load i64, ptr %d, align 8, !dbg !225
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !225
  %fget18 = call i64 @TestDecl.__field_get_body(ptr %xm.ptr17), !dbg !225
  %call19 = call i64 @Checker.check_block(i64 %self15, i64 %fget18), !dbg !225
  %self20 = load i64, ptr %self, align 8, !dbg !225
  %d21 = load i64, ptr %d, align 8, !dbg !225
  %xm.ptr22 = inttoptr i64 %d21 to ptr, !dbg !225
  %fget23 = call i64 @TestDecl.__field_get_body(ptr %xm.ptr22), !dbg !225
  %call24 = call i64 @Checker.check_init(i64 %self20, i64 %fget23), !dbg !225
  %self25 = load i64, ptr %self, align 8, !dbg !226
  %fset26 = call i64 @Checker.__field_set_locals(i64 %self25, i64 %fget4), !dbg !226
  %self27 = load i64, ptr %self, align 8, !dbg !227
  %fset28 = call i64 @Checker.__field_set_mutables(i64 %self27, i64 %fget7), !dbg !227
  %self29 = load i64, ptr %self, align 8, !dbg !210
  %fset30 = call i64 @Checker.__field_set_ret_type(i64 %self29, i64 %fget), !dbg !210
  ret void, !dbg !210
}

declare i64 @TestDecl.__field_get_body(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_fn_decl", linkageName: "Checker.check_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35}
!6 = !DILocalVariable(name: "saved_locals", scope: !2, file: !1, line: 12, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "saved_mutables", scope: !2, file: !1, line: 13, type: !7)
!9 = !DILocalVariable(name: "saved_effects", scope: !2, file: !1, line: 14, type: !7)
!10 = !DILocalVariable(name: "fn_effects", scope: !2, file: !1, line: 19, type: !7)
!11 = !DILocalVariable(name: "tplist", scope: !2, file: !1, line: 27, type: !7)
!12 = !DILocalVariable(name: "tpcount", scope: !2, file: !1, line: 28, type: !7)
!13 = !DILocalVariable(name: "tpi", scope: !2, file: !1, line: 29, type: !7)
!14 = !DILocalVariable(name: "tp", scope: !2, file: !1, line: 31, type: !7)
!15 = !DILocalVariable(name: "tpname", scope: !2, file: !1, line: 32, type: !7)
!16 = !DILocalVariable(name: "plist", scope: !2, file: !1, line: 38, type: !7)
!17 = !DILocalVariable(name: "pcount", scope: !2, file: !1, line: 39, type: !7)
!18 = !DILocalVariable(name: "pi", scope: !2, file: !1, line: 40, type: !7)
!19 = !DILocalVariable(name: "p", scope: !2, file: !1, line: 42, type: !7)
!20 = !DILocalVariable(name: "pname", scope: !2, file: !1, line: 43, type: !7)
!21 = !DILocalVariable(name: "pte", scope: !2, file: !1, line: 44, type: !7)
!22 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 45, type: !7)
!23 = !DILocalVariable(name: "ret", scope: !2, file: !1, line: 50, type: !7)
!24 = !DILocalVariable(name: "fn_pos", scope: !2, file: !1, line: 59, type: !7)
!25 = !DILocalVariable(name: "wclist", scope: !2, file: !1, line: 61, type: !7)
!26 = !DILocalVariable(name: "saved_ret", scope: !2, file: !1, line: 64, type: !7)
!27 = !DILocalVariable(name: "saved_stackless", scope: !2, file: !1, line: 68, type: !7)
!28 = !DILocalVariable(name: "saved_stack_enabled", scope: !2, file: !1, line: 69, type: !7)
!29 = !DILocalVariable(name: "ann_list2", scope: !2, file: !1, line: 72, type: !7)
!30 = !DILocalVariable(name: "ann_count2", scope: !2, file: !1, line: 73, type: !7)
!31 = !DILocalVariable(name: "aj", scope: !2, file: !1, line: 74, type: !7)
!32 = !DILocalVariable(name: "a2", scope: !2, file: !1, line: 76, type: !7)
!33 = !DILocalVariable(name: "tpj", scope: !2, file: !1, line: 93, type: !7)
!34 = !DILocalVariable(name: "tp2", scope: !2, file: !1, line: 95, type: !7)
!35 = !DILocalVariable(name: "tpn", scope: !2, file: !1, line: 96, type: !7)
!36 = !DILocation(line: 12, column: 9, scope: !2)
!37 = !DILocation(line: 12, scope: !2)
!38 = !DILocation(line: 13, column: 9, scope: !2)
!39 = !DILocation(line: 13, scope: !2)
!40 = !DILocation(line: 14, column: 9, scope: !2)
!41 = !DILocation(line: 14, scope: !2)
!42 = !DILocation(line: 15, column: 21, scope: !2)
!43 = !DILocation(line: 16, column: 23, scope: !2)
!44 = !DILocation(line: 19, column: 9, scope: !2)
!45 = !DILocation(line: 19, scope: !2)
!46 = !DILocation(line: 24, column: 33, scope: !2)
!47 = !DILocation(line: 27, column: 9, scope: !2)
!48 = !DILocation(line: 27, scope: !2)
!49 = !DILocation(line: 28, column: 9, scope: !2)
!50 = !DILocation(line: 28, scope: !2)
!51 = !DILocation(line: 29, column: 9, scope: !2)
!52 = !DILocation(line: 29, scope: !2)
!53 = !DILocation(line: 30, column: 9, scope: !2)
!54 = !DILocation(line: 31, column: 13, scope: !2)
!55 = !DILocation(line: 31, scope: !2)
!56 = !DILocation(line: 32, column: 13, scope: !2)
!57 = !DILocation(line: 32, scope: !2)
!58 = !DILocation(line: 34, column: 17, scope: !2)
!59 = !DILocation(line: 38, column: 9, scope: !2)
!60 = !DILocation(line: 38, scope: !2)
!61 = !DILocation(line: 39, column: 9, scope: !2)
!62 = !DILocation(line: 39, scope: !2)
!63 = !DILocation(line: 40, column: 9, scope: !2)
!64 = !DILocation(line: 40, scope: !2)
!65 = !DILocation(line: 41, column: 9, scope: !2)
!66 = !DILocation(line: 42, column: 13, scope: !2)
!67 = !DILocation(line: 42, scope: !2)
!68 = !DILocation(line: 43, column: 13, scope: !2)
!69 = !DILocation(line: 43, scope: !2)
!70 = !DILocation(line: 44, column: 13, scope: !2)
!71 = !DILocation(line: 44, scope: !2)
!72 = !DILocation(line: 45, column: 13, scope: !2)
!73 = !DILocation(line: 45, scope: !2)
!74 = !DILocation(line: 47, column: 16, scope: !2)
!75 = !DILocation(line: 50, column: 9, scope: !2)
!76 = !DILocation(line: 50, scope: !2)
!77 = !DILocation(line: 53, column: 21, scope: !2)
!78 = !DILocation(line: 59, column: 9, scope: !2)
!79 = !DILocation(line: 59, scope: !2)
!80 = !DILocation(line: 61, column: 9, scope: !2)
!81 = !DILocation(line: 61, scope: !2)
!82 = !DILocation(line: 64, column: 9, scope: !2)
!83 = !DILocation(line: 64, scope: !2)
!84 = !DILocation(line: 65, column: 23, scope: !2)
!85 = !DILocation(line: 68, column: 9, scope: !2)
!86 = !DILocation(line: 68, scope: !2)
!87 = !DILocation(line: 69, column: 9, scope: !2)
!88 = !DILocation(line: 69, scope: !2)
!89 = !DILocation(line: 70, column: 38, scope: !2)
!90 = !DILocation(line: 71, column: 38, scope: !2)
!91 = !DILocation(line: 72, column: 9, scope: !2)
!92 = !DILocation(line: 72, scope: !2)
!93 = !DILocation(line: 73, column: 9, scope: !2)
!94 = !DILocation(line: 73, scope: !2)
!95 = !DILocation(line: 74, column: 9, scope: !2)
!96 = !DILocation(line: 74, scope: !2)
!97 = !DILocation(line: 75, column: 9, scope: !2)
!98 = !DILocation(line: 76, column: 13, scope: !2)
!99 = !DILocation(line: 76, scope: !2)
!100 = !DILocation(line: 80, column: 16, scope: !2)
!101 = !DILocation(line: 88, column: 23, scope: !2)
!102 = !DILocation(line: 89, column: 38, scope: !2)
!103 = !DILocation(line: 90, column: 38, scope: !2)
!104 = !DILocation(line: 93, column: 9, scope: !2)
!105 = !DILocation(line: 93, scope: !2)
!106 = !DILocation(line: 94, column: 9, scope: !2)
!107 = !DILocation(line: 78, column: 46, scope: !2)
!108 = !DILocation(line: 95, column: 13, scope: !2)
!109 = !DILocation(line: 95, scope: !2)
!110 = !DILocation(line: 96, column: 13, scope: !2)
!111 = !DILocation(line: 96, scope: !2)
!112 = !DILocation(line: 98, column: 17, scope: !2)
!113 = !DILocation(line: 102, column: 21, scope: !2)
!114 = !DILocation(line: 103, column: 23, scope: !2)
!115 = !DILocation(line: 104, column: 33, scope: !2)
!116 = distinct !DISubprogram(name: "Checker.check_impl_decl", linkageName: "Checker.check_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129}
!118 = !DILocalVariable(name: "found_type", scope: !116, file: !1, line: 108, type: !7)
!119 = !DILocalVariable(name: "impl_method_names", scope: !116, file: !1, line: 117, type: !7)
!120 = !DILocalVariable(name: "mlist", scope: !116, file: !1, line: 118, type: !7)
!121 = !DILocalVariable(name: "mcount", scope: !116, file: !1, line: 119, type: !7)
!122 = !DILocalVariable(name: "mi", scope: !116, file: !1, line: 120, type: !7)
!123 = !DILocalVariable(name: "method", scope: !116, file: !1, line: 122, type: !7)
!124 = !DILocalVariable(name: "mname", scope: !116, file: !1, line: 123, type: !7)
!125 = !DILocalVariable(name: "found_trait", scope: !116, file: !1, line: 130, type: !7)
!126 = !DILocalVariable(name: "wclist", scope: !116, file: !1, line: 145, type: !7)
!127 = !DILocalVariable(name: "saved_self_type", scope: !116, file: !1, line: 154, type: !7)
!128 = !DILocalVariable(name: "mi2", scope: !116, file: !1, line: 156, type: !7)
!129 = !DILocalVariable(name: "method", scope: !116, file: !1, line: 158, type: !7)
!130 = !DILocation(line: 108, column: 9, scope: !116)
!131 = !DILocation(line: 108, scope: !116)
!132 = !DILocation(line: 117, column: 9, scope: !116)
!133 = !DILocation(line: 117, scope: !116)
!134 = !DILocation(line: 118, column: 9, scope: !116)
!135 = !DILocation(line: 118, scope: !116)
!136 = !DILocation(line: 119, column: 9, scope: !116)
!137 = !DILocation(line: 119, scope: !116)
!138 = !DILocation(line: 120, column: 9, scope: !116)
!139 = !DILocation(line: 120, scope: !116)
!140 = !DILocation(line: 121, column: 9, scope: !116)
!141 = !DILocation(line: 122, column: 13, scope: !116)
!142 = !DILocation(line: 122, scope: !116)
!143 = !DILocation(line: 123, column: 13, scope: !116)
!144 = !DILocation(line: 123, scope: !116)
!145 = !DILocation(line: 125, column: 16, scope: !116)
!146 = !DILocation(line: 130, column: 17, scope: !116)
!147 = !DILocation(line: 145, column: 9, scope: !116)
!148 = !DILocation(line: 145, scope: !116)
!149 = !DILocation(line: 154, column: 9, scope: !116)
!150 = !DILocation(line: 154, scope: !116)
!151 = !DILocation(line: 155, column: 29, scope: !116)
!152 = !DILocation(line: 156, column: 9, scope: !116)
!153 = !DILocation(line: 156, scope: !116)
!154 = !DILocation(line: 157, column: 9, scope: !116)
!155 = !DILocation(line: 130, scope: !116)
!156 = !DILocation(line: 158, column: 13, scope: !116)
!157 = !DILocation(line: 158, scope: !116)
!158 = !DILocation(line: 160, column: 17, scope: !116)
!159 = !DILocation(line: 162, column: 29, scope: !116)
!160 = distinct !DISubprogram(name: "Checker.check_trait_conformance", linkageName: "Checker.check_trait_conformance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175}
!162 = !DILocalVariable(name: "found_trait", scope: !160, file: !1, line: 166, type: !7)
!163 = !DILocalVariable(name: "req_methods", scope: !160, file: !1, line: 170, type: !7)
!164 = !DILocalVariable(name: "req_count", scope: !160, file: !1, line: 171, type: !7)
!165 = !DILocalVariable(name: "ri", scope: !160, file: !1, line: 172, type: !7)
!166 = !DILocalVariable(name: "req", scope: !160, file: !1, line: 174, type: !7)
!167 = !DILocalVariable(name: "req_name", scope: !160, file: !1, line: 175, type: !7)
!168 = !DILocalVariable(name: "req_params", scope: !160, file: !1, line: 176, type: !7)
!169 = !DILocalVariable(name: "req_param_count", scope: !160, file: !1, line: 177, type: !7)
!170 = !DILocalVariable(name: "found", scope: !160, file: !1, line: 181, type: !7)
!171 = !DILocalVariable(name: "ji", scope: !160, file: !1, line: 182, type: !7)
!172 = !DILocalVariable(name: "iname", scope: !160, file: !1, line: 184, type: !7)
!173 = !DILocalVariable(name: "im", scope: !160, file: !1, line: 188, type: !7)
!174 = !DILocalVariable(name: "im_params", scope: !160, file: !1, line: 189, type: !7)
!175 = !DILocalVariable(name: "im_param_count", scope: !160, file: !1, line: 190, type: !7)
!176 = !DILocation(line: 166, column: 9, scope: !160)
!177 = !DILocation(line: 166, scope: !160)
!178 = !DILocation(line: 200, column: 24, scope: !160)
!179 = !DILocation(line: 170, column: 17, scope: !160)
!180 = !DILocation(line: 170, scope: !160)
!181 = !DILocation(line: 171, column: 17, scope: !160)
!182 = !DILocation(line: 171, scope: !160)
!183 = !DILocation(line: 172, column: 17, scope: !160)
!184 = !DILocation(line: 172, scope: !160)
!185 = !DILocation(line: 173, column: 17, scope: !160)
!186 = !DILocation(line: 174, column: 21, scope: !160)
!187 = !DILocation(line: 174, scope: !160)
!188 = !DILocation(line: 175, column: 21, scope: !160)
!189 = !DILocation(line: 175, scope: !160)
!190 = !DILocation(line: 176, column: 21, scope: !160)
!191 = !DILocation(line: 176, scope: !160)
!192 = !DILocation(line: 177, column: 21, scope: !160)
!193 = !DILocation(line: 177, scope: !160)
!194 = !DILocation(line: 181, column: 21, scope: !160)
!195 = !DILocation(line: 181, scope: !160)
!196 = !DILocation(line: 182, column: 21, scope: !160)
!197 = !DILocation(line: 182, scope: !160)
!198 = !DILocation(line: 183, column: 21, scope: !160)
!199 = !DILocation(line: 184, column: 25, scope: !160)
!200 = !DILocation(line: 184, scope: !160)
!201 = !DILocation(line: 195, column: 28, scope: !160)
!202 = !DILocation(line: 186, column: 35, scope: !160)
!203 = !DILocation(line: 188, column: 29, scope: !160)
!204 = !DILocation(line: 188, scope: !160)
!205 = !DILocation(line: 189, column: 29, scope: !160)
!206 = !DILocation(line: 189, scope: !160)
!207 = !DILocation(line: 190, column: 29, scope: !160)
!208 = !DILocation(line: 190, scope: !160)
!209 = distinct !DISubprogram(name: "Checker.emit_param_count_error", linkageName: "Checker.emit_param_count_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 223, column: 23, scope: !211)
!211 = distinct !DISubprogram(name: "Checker.check_test_decl", linkageName: "Checker.check_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !212)
!212 = !{!213, !214, !215}
!213 = !DILocalVariable(name: "saved_ret", scope: !211, file: !1, line: 210, type: !7)
!214 = !DILocalVariable(name: "saved_locals", scope: !211, file: !1, line: 211, type: !7)
!215 = !DILocalVariable(name: "saved_mutables", scope: !211, file: !1, line: 212, type: !7)
!216 = distinct !DISubprogram(name: "Checker.emit_missing_method_error", linkageName: "Checker.emit_missing_method_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!217 = !DILocation(line: 210, column: 9, scope: !211)
!218 = !DILocation(line: 210, scope: !211)
!219 = !DILocation(line: 211, column: 9, scope: !211)
!220 = !DILocation(line: 211, scope: !211)
!221 = !DILocation(line: 212, column: 9, scope: !211)
!222 = !DILocation(line: 212, scope: !211)
!223 = !DILocation(line: 213, column: 23, scope: !211)
!224 = !DILocation(line: 214, column: 21, scope: !211)
!225 = !DILocation(line: 215, column: 23, scope: !211)
!226 = !DILocation(line: 221, column: 21, scope: !211)
!227 = !DILocation(line: 222, column: 23, scope: !211)

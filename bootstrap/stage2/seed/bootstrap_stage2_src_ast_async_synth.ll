; ModuleID = 'bootstrap/stage2/src/ast/async_synth.vl'
source_filename = "bootstrap/stage2/src/ast/async_synth.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.1 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"resume_point\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.4 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"new_state_machine\00" }>
@.vstr.5 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"resume_point\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"resume_point\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"waker\00" }>
@.vstr.9 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"mock_poll\00" }>
@.vstr.10 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"poll_result_is_pending\00" }>
@.vstr.11 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"poll_result_pending\00" }>
@.vstr.12 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"poll_result_value\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__async_discard_\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"result\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"result\00" }>
@.vstr.18 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"state_machine_finish\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"result\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"resume_point\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"result\00" }>
@.vstr.23 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"poll_result_ready\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"__async_propagate_unsupported__\00" }>
@.vstr.26 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"__async_fallback_unsupported__\00" }>
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"resume_point\00" }>
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"resume_point\00" }>
@.vstr.29 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"poll_result_pending\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"frame\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"waker\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

define internal i64 @build_frame_struct(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !2 {
entry:
  %fn_name = alloca i64, align 8
  store i64 %0, ptr %fn_name, align 8
  %fd = alloca i64, align 8
  store i64 %1, ptr %fd, align 8
  %await_count = alloca i64, align 8
  store i64 %2, ptr %await_count, align 8
  %lifted = alloca i64, align 8
  store i64 %3, ptr %lifted, align 8
  %is_pub = alloca i64, align 8
  store i64 %4, ptr %is_pub, align 8
  %pos = alloca i64, align 8
  store i64 %5, ptr %pos, align 8
  %fields = alloca i64, align 8, !dbg !11
  %call = call i64 @List.new(), !dbg !11
  store i64 %call, ptr %fields, align 8, !dbg !11, !tbaa !12
    #dbg_declare(ptr %fields, !6, !DIExpression(), !16)
  %fields1 = load i64, ptr %fields, align 8, !dbg !11, !tbaa !12
  %pos2 = load i64, ptr %pos, align 8, !dbg !11, !tbaa !12
  %call3 = call i64 @mk_field_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %pos2), !dbg !11
  %call4 = call i64 @List.push(i64 %fields1, i64 %call3), !dbg !11
  %fields5 = load i64, ptr %fields, align 8, !dbg !11, !tbaa !12
  %pos6 = load i64, ptr %pos, align 8, !dbg !11, !tbaa !12
  %call7 = call i64 @mk_field_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %pos6), !dbg !11
  %call8 = call i64 @List.push(i64 %fields5, i64 %call7), !dbg !11
  %fd9 = load i64, ptr %fd, align 8, !dbg !17, !tbaa !12
  %s.ptr = inttoptr i64 %fd9 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !17
  %params = load i64, ptr %field, align 8, !dbg !17
  %len = call i64 @List.len(i64 %params), !dbg !17
  %__iter_i = alloca i64, align 8, !dbg !17
  %p = alloca i64, align 8, !dbg !17
  store i64 0, ptr %__iter_i, align 8, !dbg !17
  br label %iter.cond, !dbg !17

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !17
  %cmp = icmp slt i64 %i, %len, !dbg !17
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !17

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !17
  %elem = call i64 @List.__index(i64 %params, i64 %i.cur), !dbg !17
  store i64 %elem, ptr %p, align 8, !dbg !17
  %p10 = load i64, ptr %p, align 8, !dbg !18, !tbaa !12
  %call11 = call i64 @Param.__field_get_name(i64 %p10), !dbg !18
  %pname = alloca i64, align 8, !dbg !18
  store i64 %call11, ptr %pname, align 8, !dbg !18
    #dbg_declare(ptr %pname, !8, !DIExpression(), !19)
  %p12 = load i64, ptr %p, align 8, !dbg !20, !tbaa !12
  %call13 = call i64 @Param.__field_get_pos(i64 %p12), !dbg !20
  %ppos = alloca i64, align 8, !dbg !20
  store i64 %call13, ptr %ppos, align 8, !dbg !20
    #dbg_declare(ptr %ppos, !9, !DIExpression(), !21)
  %fields14 = load i64, ptr %fields, align 8, !dbg !20, !tbaa !12
  %call15 = call i64 @ast_arg_field_name(i64 %call11), !dbg !20
  %call16 = call i64 @mk_field_decl(i64 %call15, i64 %call13), !dbg !20
  %call17 = call i64 @List.push(i64 %fields14, i64 %call16), !dbg !20
  br label %iter.inc, !dbg !20

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !20
  %i.next = add i64 %i.inc, 1, !dbg !20
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !20
  br label %iter.cond, !dbg !20

iter.end:                                         ; preds = %iter.cond
  %i18 = alloca i64, align 8, !dbg !22
  store i64 0, ptr %i18, align 8, !dbg !22, !tbaa !12
    #dbg_declare(ptr %i18, !10, !DIExpression(), !23)
  br label %while.cond, !dbg !24

while.cond:                                       ; preds = %while.body, %iter.end
  %i19 = load i64, ptr %i18, align 8, !dbg !24, !tbaa !12
  %await_count20 = load i64, ptr %await_count, align 8, !dbg !24, !tbaa !12
  %lt = icmp slt i64 %i19, %await_count20, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond, label %while.body, label %while.end, !dbg !24

while.body:                                       ; preds = %while.cond
  %fields21 = load i64, ptr %fields, align 8, !dbg !24, !tbaa !12
  %i22 = load i64, ptr %i18, align 8, !dbg !24, !tbaa !12
  %call23 = call i64 @ast_pollable_field_name(i64 %i22), !dbg !24
  %pos24 = load i64, ptr %pos, align 8, !dbg !24, !tbaa !12
  %call25 = call i64 @mk_field_decl(i64 %call23, i64 %pos24), !dbg !24
  %call26 = call i64 @List.push(i64 %fields21, i64 %call25), !dbg !24
  %i27 = load i64, ptr %i18, align 8, !dbg !25, !tbaa !12
  %add = add i64 %i27, 1, !dbg !25
  store i64 %add, ptr %i18, align 8, !dbg !25, !tbaa !12
  br label %while.cond, !dbg !25

while.end:                                        ; preds = %while.cond
  %lifted28 = load i64, ptr %lifted, align 8, !dbg !26, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %lifted28), !dbg !26
  %__iter_i29 = alloca i64, align 8, !dbg !26
  %lname = alloca i64, align 8, !dbg !26
  store i64 0, ptr %__iter_i29, align 8, !dbg !26
  br label %iter.cond30, !dbg !26

iter.cond30:                                      ; preds = %iter.inc32, %while.end
  %i34 = load i64, ptr %__iter_i29, align 8, !dbg !26
  %cmp35 = icmp slt i64 %i34, %tlen, !dbg !26
  br i1 %cmp35, label %iter.body31, label %iter.end33, !dbg !26

iter.body31:                                      ; preds = %iter.cond30
  %i.cur36 = load i64, ptr %__iter_i29, align 8, !dbg !26
  %tget = call i64 @__typed_list_get_8(i64 %lifted28, i64 %i.cur36), !dbg !26
  store i64 %tget, ptr %lname, align 8, !dbg !26
  %fields37 = load i64, ptr %fields, align 8, !dbg !26, !tbaa !12
  %lname38 = load i64, ptr %lname, align 8, !dbg !26, !tbaa !12
  %pos39 = load i64, ptr %pos, align 8, !dbg !26, !tbaa !12
  %call40 = call i64 @mk_field_decl(i64 %lname38, i64 %pos39), !dbg !26
  %call41 = call i64 @List.push(i64 %fields37, i64 %call40), !dbg !26
  br label %iter.inc32, !dbg !26

iter.inc32:                                       ; preds = %iter.body31
  %i.inc42 = load i64, ptr %__iter_i29, align 8, !dbg !26
  %i.next43 = add i64 %i.inc42, 1, !dbg !26
  store i64 %i.next43, ptr %__iter_i29, align 8, !dbg !26
  br label %iter.cond30, !dbg !26

iter.end33:                                       ; preds = %iter.cond30
  %fields44 = load i64, ptr %fields, align 8, !dbg !26, !tbaa !12
  %pos45 = load i64, ptr %pos, align 8, !dbg !26, !tbaa !12
  %call46 = call i64 @mk_field_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %pos45), !dbg !26
  %call47 = call i64 @List.push(i64 %fields44, i64 %call46), !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %is_pub48 = load i64, ptr %is_pub, align 8, !dbg !27, !tbaa !12
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %is_pub48, ptr %field49, align 8, !dbg !27
  %pos50 = load i64, ptr %pos, align 8, !dbg !27, !tbaa !12
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %pos50, ptr %field51, align 8, !dbg !27
  %fn_name52 = load i64, ptr %fn_name, align 8, !dbg !27, !tbaa !12
  %call53 = call i64 @ast_frame_struct_name(i64 %fn_name52), !dbg !27
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %call53, ptr %field54, align 8, !dbg !27
  %call55 = call i64 @List.new(), !dbg !27
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %call55, ptr %field56, align 8, !dbg !27
  %fields57 = load i64, ptr %fields, align 8, !dbg !27, !tbaa !12
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 %fields57, ptr %field58, align 8, !dbg !27
  %call59 = call i64 @List.new(), !dbg !27
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 %call59, ptr %field60, align 8, !dbg !27
  %call61 = call i64 @List.new(), !dbg !27
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !27
  store i64 %call61, ptr %field62, align 8, !dbg !27
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !27
  store i64 0, ptr %field63, align 8, !dbg !27
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !27
  store i64 0, ptr %field64, align 8, !dbg !27
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !27
  store i64 0, ptr %field65, align 8, !dbg !27
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !27
  store i64 0, ptr %field66, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %shl = shl i64 %struct.i64, 8, !dbg !27
  %enum = or i64 %shl, 1, !dbg !27
  ret i64 %enum, !dbg !27
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @mk_field_decl(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

declare i64 @ast_arg_field_name(i64)

declare i64 @ast_pollable_field_name(i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @ast_frame_struct_name(i64)

define internal i64 @build_ctor_fn(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !28 {
entry:
  %fn_name = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %fn_name, align 8, !dbg !27
  %fd = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %fd, align 8, !dbg !27
  %await_count = alloca i64, align 8, !dbg !27
  store i64 %2, ptr %await_count, align 8, !dbg !27
  %lifted = alloca i64, align 8, !dbg !27
  store i64 %3, ptr %lifted, align 8, !dbg !27
  %pos = alloca i64, align 8, !dbg !27
  store i64 %4, ptr %pos, align 8, !dbg !27
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !39, !tbaa !12
  %call = call i64 @ast_frame_struct_name(i64 %fn_name1), !dbg !39
  %frame_name = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %frame_name, align 8, !dbg !39
    #dbg_declare(ptr %frame_name, !30, !DIExpression(), !40)
  %params = alloca i64, align 8, !dbg !41
  %call2 = call i64 @List.new(), !dbg !41
  store i64 %call2, ptr %params, align 8, !dbg !41, !tbaa !12
    #dbg_declare(ptr %params, !31, !DIExpression(), !42)
  %fd3 = load i64, ptr %fd, align 8, !dbg !43, !tbaa !12
  %s.ptr = inttoptr i64 %fd3 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !43
  %params4 = load i64, ptr %field, align 8, !dbg !43
  %len = call i64 @List.len(i64 %params4), !dbg !43
  %__iter_i = alloca i64, align 8, !dbg !43
  %p = alloca i64, align 8, !dbg !43
  store i64 0, ptr %__iter_i, align 8, !dbg !43
  br label %iter.cond, !dbg !43

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !43
  %cmp = icmp slt i64 %i, %len, !dbg !43
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !43

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !43
  %elem = call i64 @List.__index(i64 %params4, i64 %i.cur), !dbg !43
  store i64 %elem, ptr %p, align 8, !dbg !43
  %params5 = load i64, ptr %params, align 8, !dbg !43, !tbaa !12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %p6 = load i64, ptr %p, align 8, !dbg !43, !tbaa !12
  %call7 = call i64 @Param.__field_get_name(i64 %p6), !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %call7, ptr %field8, align 8, !dbg !43
  %p9 = load i64, ptr %p, align 8, !dbg !43, !tbaa !12
  %call10 = call i64 @Param.__field_get_pos(i64 %p9), !dbg !43
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %call10, ptr %field11, align 8, !dbg !43
  %p12 = load i64, ptr %p, align 8, !dbg !43, !tbaa !12
  %call13 = call i64 @Param.__field_get_type_expr(i64 %p12), !dbg !43
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 %call13, ptr %field14, align 8, !dbg !43
  %p15 = load i64, ptr %p, align 8, !dbg !43, !tbaa !12
  %call16 = call i64 @Param.__field_get_default_value(i64 %p15), !dbg !43
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 %call16, ptr %field17, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %call18 = call i64 @List.push(i64 %params5, i64 %struct.i64), !dbg !43
  br label %iter.inc, !dbg !43

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !43
  %i.next = add i64 %i.inc, 1, !dbg !43
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !43
  br label %iter.cond, !dbg !43

iter.end:                                         ; preds = %iter.cond
  %field_inits = alloca i64, align 8, !dbg !44
  %call19 = call i64 @List.new(), !dbg !44
  store i64 %call19, ptr %field_inits, align 8, !dbg !44, !tbaa !12
    #dbg_declare(ptr %field_inits, !32, !DIExpression(), !45)
  %field_inits20 = load i64, ptr %field_inits, align 8, !dbg !44, !tbaa !12
  %call21 = call i64 @List.new(), !dbg !44
  %pos22 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !12
  %call23 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call21, i64 %pos22), !dbg !44
  %pos24 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !12
  %call25 = call i64 @mk_field_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call23, i64 %pos24), !dbg !44
  %call26 = call i64 @List.push(i64 %field_inits20, i64 %call25), !dbg !44
  %field_inits27 = load i64, ptr %field_inits, align 8, !dbg !44, !tbaa !12
  %pos28 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !12
  %call29 = call i64 @mk_int_lit(i64 0, i64 %pos28), !dbg !44
  %pos30 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !12
  %call31 = call i64 @mk_field_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call29, i64 %pos30), !dbg !44
  %call32 = call i64 @List.push(i64 %field_inits27, i64 %call31), !dbg !44
  %fd33 = load i64, ptr %fd, align 8, !dbg !46, !tbaa !12
  %s.ptr34 = inttoptr i64 %fd33 to ptr, !dbg !46
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !46
  %params36 = load i64, ptr %field35, align 8, !dbg !46
  %len37 = call i64 @List.len(i64 %params36), !dbg !46
  %__iter_i38 = alloca i64, align 8, !dbg !46
  %p39 = alloca i64, align 8, !dbg !46
  store i64 0, ptr %__iter_i38, align 8, !dbg !46
  br label %iter.cond40, !dbg !46

iter.cond40:                                      ; preds = %iter.inc42, %iter.end
  %i44 = load i64, ptr %__iter_i38, align 8, !dbg !46
  %cmp45 = icmp slt i64 %i44, %len37, !dbg !46
  br i1 %cmp45, label %iter.body41, label %iter.end43, !dbg !46

iter.body41:                                      ; preds = %iter.cond40
  %i.cur46 = load i64, ptr %__iter_i38, align 8, !dbg !46
  %elem47 = call i64 @List.__index(i64 %params36, i64 %i.cur46), !dbg !46
  store i64 %elem47, ptr %p39, align 8, !dbg !46
  %p48 = load i64, ptr %p39, align 8, !dbg !47, !tbaa !12
  %call49 = call i64 @Param.__field_get_name(i64 %p48), !dbg !47
  %pname = alloca i64, align 8, !dbg !47
  store i64 %call49, ptr %pname, align 8, !dbg !47
    #dbg_declare(ptr %pname, !33, !DIExpression(), !48)
  %p50 = load i64, ptr %p39, align 8, !dbg !49, !tbaa !12
  %call51 = call i64 @Param.__field_get_pos(i64 %p50), !dbg !49
  %ppos = alloca i64, align 8, !dbg !49
  store i64 %call51, ptr %ppos, align 8, !dbg !49
    #dbg_declare(ptr %ppos, !34, !DIExpression(), !50)
  %field_inits52 = load i64, ptr %field_inits, align 8, !dbg !49, !tbaa !12
  %call53 = call i64 @ast_arg_field_name(i64 %call49), !dbg !49
  %call54 = call i64 @mk_ident(i64 %call49, i64 %call51), !dbg !49
  %call55 = call i64 @mk_field_init(i64 %call53, i64 %call54, i64 %call51), !dbg !49
  %call56 = call i64 @List.push(i64 %field_inits52, i64 %call55), !dbg !49
  br label %iter.inc42, !dbg !49

iter.inc42:                                       ; preds = %iter.body41
  %i.inc57 = load i64, ptr %__iter_i38, align 8, !dbg !49
  %i.next58 = add i64 %i.inc57, 1, !dbg !49
  store i64 %i.next58, ptr %__iter_i38, align 8, !dbg !49
  br label %iter.cond40, !dbg !49

iter.end43:                                       ; preds = %iter.cond40
  %i59 = alloca i64, align 8, !dbg !51
  store i64 0, ptr %i59, align 8, !dbg !51, !tbaa !12
    #dbg_declare(ptr %i59, !35, !DIExpression(), !52)
  br label %while.cond, !dbg !53

while.cond:                                       ; preds = %while.body, %iter.end43
  %i60 = load i64, ptr %i59, align 8, !dbg !53, !tbaa !12
  %await_count61 = load i64, ptr %await_count, align 8, !dbg !53, !tbaa !12
  %lt = icmp slt i64 %i60, %await_count61, !dbg !53
  %lt.i64 = zext i1 %lt to i64, !dbg !53
  %cond = trunc i64 %lt.i64 to i1, !dbg !53
  br i1 %cond, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %field_inits62 = load i64, ptr %field_inits, align 8, !dbg !53, !tbaa !12
  %i63 = load i64, ptr %i59, align 8, !dbg !53, !tbaa !12
  %call64 = call i64 @ast_pollable_field_name(i64 %i63), !dbg !53
  %pos65 = load i64, ptr %pos, align 8, !dbg !53, !tbaa !12
  %call66 = call i64 @mk_int_lit(i64 0, i64 %pos65), !dbg !53
  %pos67 = load i64, ptr %pos, align 8, !dbg !53, !tbaa !12
  %call68 = call i64 @mk_field_init(i64 %call64, i64 %call66, i64 %pos67), !dbg !53
  %call69 = call i64 @List.push(i64 %field_inits62, i64 %call68), !dbg !53
  %i70 = load i64, ptr %i59, align 8, !dbg !54, !tbaa !12
  %add = add i64 %i70, 1, !dbg !54
  store i64 %add, ptr %i59, align 8, !dbg !54, !tbaa !12
  br label %while.cond, !dbg !54

while.end:                                        ; preds = %while.cond
  %lifted71 = load i64, ptr %lifted, align 8, !dbg !55, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %lifted71), !dbg !55
  %__iter_i72 = alloca i64, align 8, !dbg !55
  %lname = alloca i64, align 8, !dbg !55
  store i64 0, ptr %__iter_i72, align 8, !dbg !55
  br label %iter.cond73, !dbg !55

iter.cond73:                                      ; preds = %iter.inc75, %while.end
  %i77 = load i64, ptr %__iter_i72, align 8, !dbg !55
  %cmp78 = icmp slt i64 %i77, %tlen, !dbg !55
  br i1 %cmp78, label %iter.body74, label %iter.end76, !dbg !55

iter.body74:                                      ; preds = %iter.cond73
  %i.cur79 = load i64, ptr %__iter_i72, align 8, !dbg !55
  %tget = call i64 @__typed_list_get_8(i64 %lifted71, i64 %i.cur79), !dbg !55
  store i64 %tget, ptr %lname, align 8, !dbg !55
  %field_inits80 = load i64, ptr %field_inits, align 8, !dbg !55, !tbaa !12
  %lname81 = load i64, ptr %lname, align 8, !dbg !55, !tbaa !12
  %pos82 = load i64, ptr %pos, align 8, !dbg !55, !tbaa !12
  %call83 = call i64 @mk_int_lit(i64 0, i64 %pos82), !dbg !55
  %pos84 = load i64, ptr %pos, align 8, !dbg !55, !tbaa !12
  %call85 = call i64 @mk_field_init(i64 %lname81, i64 %call83, i64 %pos84), !dbg !55
  %call86 = call i64 @List.push(i64 %field_inits80, i64 %call85), !dbg !55
  br label %iter.inc75, !dbg !55

iter.inc75:                                       ; preds = %iter.body74
  %i.inc87 = load i64, ptr %__iter_i72, align 8, !dbg !55
  %i.next88 = add i64 %i.inc87, 1, !dbg !55
  store i64 %i.next88, ptr %__iter_i72, align 8, !dbg !55
  br label %iter.cond73, !dbg !55

iter.end76:                                       ; preds = %iter.cond73
  %field_inits89 = load i64, ptr %field_inits, align 8, !dbg !55, !tbaa !12
  %pos90 = load i64, ptr %pos, align 8, !dbg !55, !tbaa !12
  %call91 = call i64 @mk_int_lit(i64 0, i64 %pos90), !dbg !55
  %pos92 = load i64, ptr %pos, align 8, !dbg !55, !tbaa !12
  %call93 = call i64 @mk_field_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call91, i64 %pos92), !dbg !55
  %call94 = call i64 @List.push(i64 %field_inits89, i64 %call93), !dbg !55
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !56
  store i64 %call, ptr %field96, align 8, !dbg !56
  %pos97 = load i64, ptr %pos, align 8, !dbg !56, !tbaa !12
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !56
  store i64 %pos97, ptr %field98, align 8, !dbg !56
  %pos99 = load i64, ptr %pos, align 8, !dbg !56, !tbaa !12
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !56
  store i64 %pos99, ptr %field100, align 8, !dbg !56
  %field_inits101 = load i64, ptr %field_inits, align 8, !dbg !56, !tbaa !12
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !56
  store i64 %field_inits101, ptr %field102, align 8, !dbg !56
  %etag = call i64 @Option.None(), !dbg !56
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 4, !dbg !56
  store i64 %etag, ptr %field103, align 8, !dbg !56
  %pos104 = load i64, ptr %pos, align 8, !dbg !56, !tbaa !12
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 5, !dbg !56
  store i64 %pos104, ptr %field105, align 8, !dbg !56
  %struct.i64106 = ptrtoint ptr %struct95 to i64, !dbg !56
  %shl = shl i64 %struct.i64106, 8, !dbg !56
  %enum = or i64 %shl, 14, !dbg !56
  %struct_lit = alloca i64, align 8, !dbg !56
  store i64 %enum, ptr %struct_lit, align 8, !dbg !56
    #dbg_declare(ptr %struct_lit, !36, !DIExpression(), !57)
  %stmts = alloca i64, align 8, !dbg !58
  %call107 = call i64 @List.new(), !dbg !58
  store i64 %call107, ptr %stmts, align 8, !dbg !58, !tbaa !12
    #dbg_declare(ptr %stmts, !37, !DIExpression(), !59)
  %stmts108 = load i64, ptr %stmts, align 8, !dbg !58, !tbaa !12
  %pos109 = load i64, ptr %pos, align 8, !dbg !58, !tbaa !12
  %call110 = call i64 @mk_return(i64 %enum, i64 %pos109), !dbg !58
  %call111 = call i64 @List.push(i64 %stmts108, i64 %call110), !dbg !58
  %struct112 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %stmts113 = load i64, ptr %stmts, align 8, !dbg !60, !tbaa !12
  %field114 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct112, i32 0, i32 0, !dbg !60
  store i64 %stmts113, ptr %field114, align 8, !dbg !60
  %pos115 = load i64, ptr %pos, align 8, !dbg !60, !tbaa !12
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct112, i32 0, i32 1, !dbg !60
  store i64 %pos115, ptr %field116, align 8, !dbg !60
  %pos117 = load i64, ptr %pos, align 8, !dbg !60, !tbaa !12
  %field118 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct112, i32 0, i32 2, !dbg !60
  store i64 %pos117, ptr %field118, align 8, !dbg !60
  %struct.i64119 = ptrtoint ptr %struct112 to i64, !dbg !60
  %body_block = alloca i64, align 8, !dbg !60
  store i64 %struct.i64119, ptr %body_block, align 8, !dbg !60
    #dbg_declare(ptr %body_block, !38, !DIExpression(), !61)
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %fd121 = load i64, ptr %fd, align 8, !dbg !62, !tbaa !12
  %s.ptr122 = inttoptr i64 %fd121 to ptr, !dbg !62
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 0, !dbg !62
  %is_pub = load i64, ptr %field123, align 8, !dbg !62
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !62
  store i64 %is_pub, ptr %field124, align 8, !dbg !62
  %pos125 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !62
  store i64 %pos125, ptr %field126, align 8, !dbg !62
  %fn_name127 = load i64, ptr %fn_name, align 8, !dbg !62, !tbaa !12
  %call128 = call i64 @ast_ctor_fn_name(i64 %fn_name127), !dbg !62
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !62
  store i64 %call128, ptr %field129, align 8, !dbg !62
  %call130 = call i64 @List.new(), !dbg !62
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 3, !dbg !62
  store i64 %call130, ptr %field131, align 8, !dbg !62
  %params132 = load i64, ptr %params, align 8, !dbg !62, !tbaa !12
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 4, !dbg !62
  store i64 %params132, ptr %field133, align 8, !dbg !62
  %tag = call i64 @Option.Some(), !dbg !62
  %pos134 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %call135 = call i64 @mk_named_type(i64 %call, i64 %pos134), !dbg !62
  %shl136 = shl i64 %call135, 8, !dbg !62
  %enum137 = or i64 %shl136, %tag, !dbg !62
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 5, !dbg !62
  store i64 %enum137, ptr %field138, align 8, !dbg !62
  %call139 = call i64 @List.new(), !dbg !62
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 6, !dbg !62
  store i64 %call139, ptr %field140, align 8, !dbg !62
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 7, !dbg !62
  store i64 1, ptr %field141, align 8, !dbg !62
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 8, !dbg !62
  store i64 %struct.i64119, ptr %field142, align 8, !dbg !62
  %tag143 = call i64 @Option.Some(), !dbg !62
  %shl144 = shl i64 %struct.i64119, 8, !dbg !62
  %enum145 = or i64 %shl144, %tag143, !dbg !62
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 9, !dbg !62
  store i64 %enum145, ptr %field146, align 8, !dbg !62
  %etag147 = call i64 @Option.None(), !dbg !62
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 10, !dbg !62
  store i64 %etag147, ptr %field148, align 8, !dbg !62
  %call149 = call i64 @List.new(), !dbg !62
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 11, !dbg !62
  store i64 %call149, ptr %field150, align 8, !dbg !62
  %struct.i64151 = ptrtoint ptr %struct120 to i64, !dbg !62
  %shl152 = shl i64 %struct.i64151, 8, !dbg !62
  %enum153 = or i64 %shl152, 0, !dbg !62
  ret i64 %enum153, !dbg !62
}

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Param.__field_get_default_value(i64)

declare i64 @mk_field_init(i64, i64, i64)

declare i64 @mk_call(i64, i64, i64)

declare i64 @mk_int_lit(i64, i64)

declare i64 @mk_ident(i64, i64)

declare i64 @Option.None()

declare i64 @mk_return(i64, i64)

declare i64 @ast_ctor_fn_name(i64)

declare i64 @Option.Some()

declare i64 @mk_named_type(i64, i64)

define internal i64 @emit_await_boundary(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !63 {
entry:
  %seg_stmts = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %seg_stmts, align 8, !dbg !62
  %k = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %k, align 8, !dbg !62
  %inner = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %inner, align 8, !dbg !62
  %pos = alloca i64, align 8, !dbg !62
  store i64 %3, ptr %pos, align 8, !dbg !62
  %seg_stmts1 = load i64, ptr %seg_stmts, align 8, !dbg !62, !tbaa !12
  %k2 = load i64, ptr %k, align 8, !dbg !62, !tbaa !12
  %call = call i64 @ast_pollable_field_name(i64 %k2), !dbg !62
  %pos3 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %call4 = call i64 @mk_frame_field(i64 %call, i64 %pos3), !dbg !62
  %inner5 = load i64, ptr %inner, align 8, !dbg !62, !tbaa !12
  %pos6 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %call7 = call i64 @ast_mk_assign(i64 %call4, i64 %inner5, i64 %pos6), !dbg !62
  %4 = call i64 @__typed_list_push_8(i64 %seg_stmts1, i64 %call7), !dbg !62
  %seg_stmts8 = load i64, ptr %seg_stmts, align 8, !dbg !62, !tbaa !12
  %pos9 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %call10 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %pos9), !dbg !62
  %k11 = load i64, ptr %k, align 8, !dbg !62, !tbaa !12
  %add = add i64 %k11, 1, !dbg !62
  %pos12 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %call13 = call i64 @mk_int_lit(i64 %add, i64 %pos12), !dbg !62
  %pos14 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %call15 = call i64 @ast_mk_assign(i64 %call10, i64 %call13, i64 %pos14), !dbg !62
  %5 = call i64 @__typed_list_push_8(i64 %seg_stmts8, i64 %call15), !dbg !62
  ret i64 %5, !dbg !62
}

declare i64 @ast_mk_assign(i64, i64, i64)

declare i64 @mk_frame_field(i64, i64)

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @emit_await_resume(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !64 {
entry:
  %seg_stmts = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %seg_stmts, align 8, !dbg !62
  %k = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %k, align 8, !dbg !62
  %binder_name = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %binder_name, align 8, !dbg !62
  %is_var = alloca i64, align 8, !dbg !62
  store i64 %3, ptr %is_var, align 8, !dbg !62
  %lifted = alloca i64, align 8, !dbg !62
  store i64 %4, ptr %lifted, align 8, !dbg !62
  %pos = alloca i64, align 8, !dbg !62
  store i64 %5, ptr %pos, align 8, !dbg !62
  %k1 = load i64, ptr %k, align 8, !dbg !74, !tbaa !12
  %call = call i64 @segment_pr_name(i64 %k1), !dbg !74
  %pr_name = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %pr_name, align 8, !dbg !74
    #dbg_declare(ptr %pr_name, !66, !DIExpression(), !75)
  %mp_args = alloca i64, align 8, !dbg !76
  %call2 = call i64 @List.new(), !dbg !76
  store i64 %call2, ptr %mp_args, align 8, !dbg !76, !tbaa !12
    #dbg_declare(ptr %mp_args, !67, !DIExpression(), !77)
  %mp_args3 = load i64, ptr %mp_args, align 8, !dbg !76, !tbaa !12
  %k4 = load i64, ptr %k, align 8, !dbg !76, !tbaa !12
  %call5 = call i64 @ast_pollable_field_name(i64 %k4), !dbg !76
  %pos6 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !12
  %call7 = call i64 @mk_frame_field(i64 %call5, i64 %pos6), !dbg !76
  %call8 = call i64 @List.push(i64 %mp_args3, i64 %call7), !dbg !76
  %mp_args9 = load i64, ptr %mp_args, align 8, !dbg !76, !tbaa !12
  %pos10 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !12
  %call11 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %pos10), !dbg !76
  %call12 = call i64 @List.push(i64 %mp_args9, i64 %call11), !dbg !76
  %seg_stmts13 = load i64, ptr %seg_stmts, align 8, !dbg !76, !tbaa !12
  %mp_args14 = load i64, ptr %mp_args, align 8, !dbg !76, !tbaa !12
  %pos15 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !12
  %call16 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %mp_args14, i64 %pos15), !dbg !76
  %pos17 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !12
  %call18 = call i64 @mk_const_decl(i64 %call, i64 %call16, i64 %pos17), !dbg !76
  %6 = call i64 @__typed_list_push_8(i64 %seg_stmts13, i64 %call18), !dbg !76
  %pip_args = alloca i64, align 8, !dbg !78
  %call19 = call i64 @List.new(), !dbg !78
  store i64 %call19, ptr %pip_args, align 8, !dbg !78, !tbaa !12
    #dbg_declare(ptr %pip_args, !68, !DIExpression(), !79)
  %pip_args20 = load i64, ptr %pip_args, align 8, !dbg !78, !tbaa !12
  %pos21 = load i64, ptr %pos, align 8, !dbg !78, !tbaa !12
  %call22 = call i64 @mk_ident(i64 %call, i64 %pos21), !dbg !78
  %call23 = call i64 @List.push(i64 %pip_args20, i64 %call22), !dbg !78
  %pip_args24 = load i64, ptr %pip_args, align 8, !dbg !80, !tbaa !12
  %pos25 = load i64, ptr %pos, align 8, !dbg !80, !tbaa !12
  %call26 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %pip_args24, i64 %pos25), !dbg !80
  %pip_call = alloca i64, align 8, !dbg !80
  store i64 %call26, ptr %pip_call, align 8, !dbg !80
    #dbg_declare(ptr %pip_call, !69, !DIExpression(), !81)
  %pos27 = load i64, ptr %pos, align 8, !dbg !82, !tbaa !12
  %call28 = call i64 @mk_int_lit(i64 1, i64 %pos27), !dbg !82
  %pos29 = load i64, ptr %pos, align 8, !dbg !82, !tbaa !12
  %call30 = call i64 @mk_eq(i64 %call26, i64 %call28, i64 %pos29), !dbg !82
  %pending_check = alloca i64, align 8, !dbg !82
  store i64 %call30, ptr %pending_check, align 8, !dbg !82
    #dbg_declare(ptr %pending_check, !70, !DIExpression(), !83)
  %ret_stmts = alloca i64, align 8, !dbg !84
  %call31 = call i64 @List.new(), !dbg !84
  store i64 %call31, ptr %ret_stmts, align 8, !dbg !84, !tbaa !12
    #dbg_declare(ptr %ret_stmts, !71, !DIExpression(), !85)
  %ret_stmts32 = load i64, ptr %ret_stmts, align 8, !dbg !84, !tbaa !12
  %call33 = call i64 @List.new(), !dbg !84
  %pos34 = load i64, ptr %pos, align 8, !dbg !84, !tbaa !12
  %call35 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call33, i64 %pos34), !dbg !84
  %pos36 = load i64, ptr %pos, align 8, !dbg !84, !tbaa !12
  %call37 = call i64 @mk_return(i64 %call35, i64 %pos36), !dbg !84
  %call38 = call i64 @List.push(i64 %ret_stmts32, i64 %call37), !dbg !84
  %seg_stmts39 = load i64, ptr %seg_stmts, align 8, !dbg !84, !tbaa !12
  %ret_stmts40 = load i64, ptr %ret_stmts, align 8, !dbg !84, !tbaa !12
  %pos41 = load i64, ptr %pos, align 8, !dbg !84, !tbaa !12
  %call42 = call i64 @mk_if_block(i64 %call30, i64 %ret_stmts40, i64 %pos41), !dbg !84
  %7 = call i64 @__typed_list_push_8(i64 %seg_stmts39, i64 %call42), !dbg !84
  %prv_args = alloca i64, align 8, !dbg !86
  %call43 = call i64 @List.new(), !dbg !86
  store i64 %call43, ptr %prv_args, align 8, !dbg !86, !tbaa !12
    #dbg_declare(ptr %prv_args, !72, !DIExpression(), !87)
  %prv_args44 = load i64, ptr %prv_args, align 8, !dbg !86, !tbaa !12
  %pos45 = load i64, ptr %pos, align 8, !dbg !86, !tbaa !12
  %call46 = call i64 @mk_ident(i64 %call, i64 %pos45), !dbg !86
  %call47 = call i64 @List.push(i64 %prv_args44, i64 %call46), !dbg !86
  %prv_args48 = load i64, ptr %prv_args, align 8, !dbg !88, !tbaa !12
  %pos49 = load i64, ptr %pos, align 8, !dbg !88, !tbaa !12
  %call50 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %prv_args48, i64 %pos49), !dbg !88
  %prv_call = alloca i64, align 8, !dbg !88
  store i64 %call50, ptr %prv_call, align 8, !dbg !88
    #dbg_declare(ptr %prv_call, !73, !DIExpression(), !89)
  %binder_name51 = load i64, ptr %binder_name, align 8, !dbg !88, !tbaa !12
  %call52 = call i64 @str_eq(i64 %binder_name51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !88
  %cond = trunc i64 %call52 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %seg_stmts53 = load i64, ptr %seg_stmts, align 8, !dbg !88, !tbaa !12
  %k54 = load i64, ptr %k, align 8, !dbg !88, !tbaa !12
  %istr = call i64 @__vela_i64_to_string(i64 %k54), !dbg !88
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %istr), !dbg !88
  %pos55 = load i64, ptr %pos, align 8, !dbg !88, !tbaa !12
  %call56 = call i64 @mk_const_decl(i64 %concat, i64 %call50, i64 %pos55), !dbg !88
  %8 = call i64 @__typed_list_push_8(i64 %seg_stmts53, i64 %call56), !dbg !88
  ret i64 0, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %lifted57 = load i64, ptr %lifted, align 8, !dbg !90, !tbaa !12
  %binder_name58 = load i64, ptr %binder_name, align 8, !dbg !90, !tbaa !12
  %call59 = call i64 @names_contains(i64 %lifted57, i64 %binder_name58), !dbg !90
  %cond60 = trunc i64 %call59 to i1, !dbg !90
  br i1 %cond60, label %then61, label %else62, !dbg !90

then61:                                           ; preds = %merge
  %seg_stmts64 = load i64, ptr %seg_stmts, align 8, !dbg !90, !tbaa !12
  %binder_name65 = load i64, ptr %binder_name, align 8, !dbg !90, !tbaa !12
  %pos66 = load i64, ptr %pos, align 8, !dbg !90, !tbaa !12
  %call67 = call i64 @mk_frame_field(i64 %binder_name65, i64 %pos66), !dbg !90
  %pos68 = load i64, ptr %pos, align 8, !dbg !90, !tbaa !12
  %call69 = call i64 @ast_mk_assign(i64 %call67, i64 %call50, i64 %pos68), !dbg !90
  %9 = call i64 @__typed_list_push_8(i64 %seg_stmts64, i64 %call69), !dbg !90
  ret i64 0, !dbg !91

else62:                                           ; preds = %merge
  br label %merge63, !dbg !91

merge63:                                          ; preds = %else62
  %is_var70 = load i64, ptr %is_var, align 8, !dbg !91, !tbaa !12
  %cond71 = trunc i64 %is_var70 to i1, !dbg !91
  br i1 %cond71, label %then72, label %else73, !dbg !91

then72:                                           ; preds = %merge63
  %seg_stmts75 = load i64, ptr %seg_stmts, align 8, !dbg !91, !tbaa !12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %pos76 = load i64, ptr %pos, align 8, !dbg !91, !tbaa !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !91
  store i64 %pos76, ptr %field, align 8, !dbg !91
  %binder_name77 = load i64, ptr %binder_name, align 8, !dbg !91, !tbaa !12
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !91
  store i64 %binder_name77, ptr %field78, align 8, !dbg !91
  %etag = call i64 @Option.None(), !dbg !91
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !91
  store i64 %etag, ptr %field79, align 8, !dbg !91
  %tag = call i64 @Option.Some(), !dbg !91
  %shl = shl i64 %call50, 8, !dbg !91
  %enum = or i64 %shl, %tag, !dbg !91
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !91
  store i64 %enum, ptr %field80, align 8, !dbg !91
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !91
  %shl81 = shl i64 %struct.i64, 8, !dbg !91
  %enum82 = or i64 %shl81, 3, !dbg !91
  %10 = call i64 @__typed_list_push_8(i64 %seg_stmts75, i64 %enum82), !dbg !91
  ret i64 0, !dbg !92

else73:                                           ; preds = %merge63
  br label %merge74, !dbg !92

merge74:                                          ; preds = %else73
  %seg_stmts83 = load i64, ptr %seg_stmts, align 8, !dbg !92, !tbaa !12
  %binder_name84 = load i64, ptr %binder_name, align 8, !dbg !92, !tbaa !12
  %pos85 = load i64, ptr %pos, align 8, !dbg !92, !tbaa !12
  %call86 = call i64 @mk_const_decl(i64 %binder_name84, i64 %call50, i64 %pos85), !dbg !92
  %11 = call i64 @__typed_list_push_8(i64 %seg_stmts83, i64 %call86), !dbg !92
  ret i64 %11, !dbg !92
}

declare i64 @segment_pr_name(i64)

declare i64 @mk_const_decl(i64, i64, i64)

declare i64 @mk_eq(i64, i64, i64)

declare i64 @mk_if_block(i64, i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @names_contains(i64, i64)

define internal i64 @emit_return_finish(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !93 {
entry:
  %seg_stmts = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %seg_stmts, align 8, !dbg !92
  %expr = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %expr, align 8, !dbg !92
  %final_rp = alloca i64, align 8, !dbg !92
  store i64 %2, ptr %final_rp, align 8, !dbg !92
  %pos = alloca i64, align 8, !dbg !92
  store i64 %3, ptr %pos, align 8, !dbg !92
  %seg_stmts1 = load i64, ptr %seg_stmts, align 8, !dbg !92, !tbaa !12
  %expr2 = load i64, ptr %expr, align 8, !dbg !92, !tbaa !12
  %pos3 = load i64, ptr %pos, align 8, !dbg !92, !tbaa !12
  %call = call i64 @mk_const_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %expr2, i64 %pos3), !dbg !92
  %4 = call i64 @__typed_list_push_8(i64 %seg_stmts1, i64 %call), !dbg !92
  %smf_args = alloca i64, align 8, !dbg !97
  %call4 = call i64 @List.new(), !dbg !97
  store i64 %call4, ptr %smf_args, align 8, !dbg !97, !tbaa !12
    #dbg_declare(ptr %smf_args, !95, !DIExpression(), !98)
  %smf_args5 = load i64, ptr %smf_args, align 8, !dbg !97, !tbaa !12
  %pos6 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call7 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %pos6), !dbg !97
  %call8 = call i64 @List.push(i64 %smf_args5, i64 %call7), !dbg !97
  %smf_args9 = load i64, ptr %smf_args, align 8, !dbg !97, !tbaa !12
  %pos10 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call11 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %pos10), !dbg !97
  %call12 = call i64 @List.push(i64 %smf_args9, i64 %call11), !dbg !97
  %seg_stmts13 = load i64, ptr %seg_stmts, align 8, !dbg !97, !tbaa !12
  %smf_args14 = load i64, ptr %smf_args, align 8, !dbg !97, !tbaa !12
  %pos15 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call16 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %smf_args14, i64 %pos15), !dbg !97
  %call17 = call i64 @mk_expr_stmt(i64 %call16), !dbg !97
  %5 = call i64 @__typed_list_push_8(i64 %seg_stmts13, i64 %call17), !dbg !97
  %seg_stmts18 = load i64, ptr %seg_stmts, align 8, !dbg !97, !tbaa !12
  %pos19 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call20 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %pos19), !dbg !97
  %pos21 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call22 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %pos21), !dbg !97
  %pos23 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call24 = call i64 @ast_mk_assign(i64 %call20, i64 %call22, i64 %pos23), !dbg !97
  %6 = call i64 @__typed_list_push_8(i64 %seg_stmts18, i64 %call24), !dbg !97
  %seg_stmts25 = load i64, ptr %seg_stmts, align 8, !dbg !97, !tbaa !12
  %pos26 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call27 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %pos26), !dbg !97
  %final_rp28 = load i64, ptr %final_rp, align 8, !dbg !97, !tbaa !12
  %pos29 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call30 = call i64 @mk_int_lit(i64 %final_rp28, i64 %pos29), !dbg !97
  %pos31 = load i64, ptr %pos, align 8, !dbg !97, !tbaa !12
  %call32 = call i64 @ast_mk_assign(i64 %call27, i64 %call30, i64 %pos31), !dbg !97
  %7 = call i64 @__typed_list_push_8(i64 %seg_stmts25, i64 %call32), !dbg !97
  %pr_args = alloca i64, align 8, !dbg !99
  %call33 = call i64 @List.new(), !dbg !99
  store i64 %call33, ptr %pr_args, align 8, !dbg !99, !tbaa !12
    #dbg_declare(ptr %pr_args, !96, !DIExpression(), !100)
  %pr_args34 = load i64, ptr %pr_args, align 8, !dbg !99, !tbaa !12
  %pos35 = load i64, ptr %pos, align 8, !dbg !99, !tbaa !12
  %call36 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %pos35), !dbg !99
  %call37 = call i64 @List.push(i64 %pr_args34, i64 %call36), !dbg !99
  %seg_stmts38 = load i64, ptr %seg_stmts, align 8, !dbg !99, !tbaa !12
  %pr_args39 = load i64, ptr %pr_args, align 8, !dbg !99, !tbaa !12
  %pos40 = load i64, ptr %pos, align 8, !dbg !99, !tbaa !12
  %call41 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %pr_args39, i64 %pos40), !dbg !99
  %pos42 = load i64, ptr %pos, align 8, !dbg !99, !tbaa !12
  %call43 = call i64 @mk_return(i64 %call41, i64 %pos42), !dbg !99
  %8 = call i64 @__typed_list_push_8(i64 %seg_stmts38, i64 %call43), !dbg !99
  ret i64 %8, !dbg !99
}

declare i64 @mk_expr_stmt(i64)

define i64 @AwaitStmtInfo.__field_get_binder_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %binder_name = load i64, ptr %f.ptr, align 8, !dbg !99
  ret i64 %binder_name, !dbg !99
}

define i64 @AwaitStmtInfo.__field_set_binder_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  store i64 %1, ptr %f.ptr, align 8, !dbg !99
  ret i64 0, !dbg !99
}

define i64 @AwaitStmtInfo.__field_get_is_var(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !99
  %is_var = load i64, ptr %f.ptr, align 8, !dbg !99
  ret i64 %is_var, !dbg !99
}

define i64 @AwaitStmtInfo.__field_set_is_var(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !99
  store i64 %1, ptr %f.ptr, align 8, !dbg !99
  ret i64 0, !dbg !99
}

define i64 @AwaitStmtInfo.__field_get_inner(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  %inner = load i64, ptr %f.ptr, align 8, !dbg !99
  ret i64 %inner, !dbg !99
}

define i64 @AwaitStmtInfo.__field_set_inner(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  store i64 %1, ptr %f.ptr, align 8, !dbg !99
  ret i64 0, !dbg !99
}

define i64 @AwaitStmtInfo.__field_get_is_propagate(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !99
  %is_propagate = load i64, ptr %f.ptr, align 8, !dbg !99
  ret i64 %is_propagate, !dbg !99
}

define i64 @AwaitStmtInfo.__field_set_is_propagate(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !99
  store i64 %1, ptr %f.ptr, align 8, !dbg !99
  ret i64 0, !dbg !99
}

define i64 @AwaitStmtInfo.__field_get_is_fallback(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !99
  %is_fallback = load i64, ptr %f.ptr, align 8, !dbg !99
  ret i64 %is_fallback, !dbg !99
}

define i64 @AwaitStmtInfo.__field_set_is_fallback(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !99
  store i64 %1, ptr %f.ptr, align 8, !dbg !99
  ret i64 0, !dbg !99
}

define i64 @AwaitStmtInfo.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !99
  %pos = load i64, ptr %f.ptr, align 8, !dbg !99
  ret i64 %pos, !dbg !99
}

define i64 @AwaitStmtInfo.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !99
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !99
  store i64 %1, ptr %f.ptr, align 8, !dbg !99
  ret i64 0, !dbg !99
}

define internal i64 @classify_await_stmt(i64 %0) !dbg !101 {
entry:
  %s = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %s, align 8, !dbg !99
  %s1 = load i64, ptr %s, align 8, !dbg !99, !tbaa !12
  %match.res = alloca i64, align 8, !dbg !99
  store i64 0, ptr %match.res, align 8, !dbg !99
  %tag = and i64 %s1, 255, !dbg !99
  %match.cmp = icmp eq i64 %tag, 4, !dbg !99
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !99

match.end:                                        ; preds = %match.end78, %match.end30, %match.end5
  %match.val105 = load i64, ptr %match.res, align 8, !dbg !106
  ret i64 %match.val105, !dbg !106

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !99
  %call = call i64 @ConstDeclStmt.__field_get_value(i64 %payload), !dbg !107
  %val = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %val, align 8, !dbg !107
    #dbg_declare(ptr %val, !103, !DIExpression(), !108)
  %call2 = call i64 @extract_await_inner(i64 %call), !dbg !107
  %match.res3 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res3, align 8, !dbg !107
  %tag4 = and i64 %call2, 255, !dbg !107
  %tag.val = call i64 @Option.Some(), !dbg !107
  %match.cmp7 = icmp eq i64 %tag4, %tag.val, !dbg !107
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !107

match.next:                                       ; preds = %entry
  %match.cmp24 = icmp eq i64 %tag, 3, !dbg !109
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !109

match.end5:                                       ; preds = %match.next8
  %match.val = load i64, ptr %match.res3, align 8, !dbg !109
  store i64 %match.val, ptr %match.res, align 8, !dbg !109
  br label %match.end, !dbg !109

match.arm6:                                       ; preds = %match.arm
  %payload9 = ashr i64 %call2, 8, !dbg !107
  %tag10 = call i64 @Option.Some(), !dbg !110
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %call11 = call i64 @ConstDeclStmt.__field_get_name(i64 %payload), !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %call11, ptr %field, align 8, !dbg !110
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 0, ptr %field12, align 8, !dbg !110
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !110
  store i64 %payload9, ptr %field13, align 8, !dbg !110
  %call14 = call i64 @expr_is_propagate_await(i64 %call), !dbg !110
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !110
  store i64 %call14, ptr %field15, align 8, !dbg !110
  %call16 = call i64 @expr_is_fallback_await(i64 %call), !dbg !110
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !110
  store i64 %call16, ptr %field17, align 8, !dbg !110
  %call18 = call i64 @ConstDeclStmt.__field_get_pos(i64 %payload), !dbg !110
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !110
  store i64 %call18, ptr %field19, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %shl = shl i64 %struct.i64, 8, !dbg !110
  %enum = or i64 %shl, %tag10, !dbg !110
  ret i64 %enum, !dbg !110

match.next8:                                      ; preds = %match.arm
  %tag.val21 = call i64 @Option.None(), !dbg !110
  %match.cmp22 = icmp eq i64 %tag4, %tag.val21, !dbg !110
  br i1 %match.cmp22, label %match.arm20, label %match.end5, !dbg !110

match.arm20:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !109
  ret i64 %etag, !dbg !109

match.arm23:                                      ; preds = %match.next
  %payload26 = ashr i64 %s1, 8, !dbg !109
  %call27 = call i64 @VarDeclStmt.__field_get_value(i64 %payload26), !dbg !111
  %vopt = alloca i64, align 8, !dbg !111
  store i64 %call27, ptr %vopt, align 8, !dbg !111
    #dbg_declare(ptr %vopt, !104, !DIExpression(), !112)
  %match.res28 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res28, align 8, !dbg !111
  %tag29 = and i64 %call27, 255, !dbg !111
  %tag.val32 = call i64 @Option.Some(), !dbg !111
  %match.cmp33 = icmp eq i64 %tag29, %tag.val32, !dbg !111
  br i1 %match.cmp33, label %match.arm31, label %match.next34, !dbg !111

match.next25:                                     ; preds = %match.next
  %match.cmp71 = icmp eq i64 %tag, 0, !dbg !113
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !113

match.end30:                                      ; preds = %match.next34, %match.end39
  %match.val69 = load i64, ptr %match.res28, align 8, !dbg !113
  store i64 %match.val69, ptr %match.res, align 8, !dbg !113
  br label %match.end, !dbg !113

match.arm31:                                      ; preds = %match.arm23
  %payload35 = ashr i64 %call27, 8, !dbg !111
  %call36 = call i64 @extract_await_inner(i64 %payload35), !dbg !111
  %match.res37 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res37, align 8, !dbg !111
  %tag38 = and i64 %call36, 255, !dbg !111
  %tag.val41 = call i64 @Option.Some(), !dbg !111
  %match.cmp42 = icmp eq i64 %tag38, %tag.val41, !dbg !111
  br i1 %match.cmp42, label %match.arm40, label %match.next43, !dbg !111

match.next34:                                     ; preds = %match.arm23
  %tag.val66 = call i64 @Option.None(), !dbg !114
  %match.cmp67 = icmp eq i64 %tag29, %tag.val66, !dbg !114
  br i1 %match.cmp67, label %match.arm65, label %match.end30, !dbg !114

match.end39:                                      ; preds = %match.next43
  %match.val64 = load i64, ptr %match.res37, align 8, !dbg !114
  store i64 %match.val64, ptr %match.res28, align 8, !dbg !114
  br label %match.end30, !dbg !114

match.arm40:                                      ; preds = %match.arm31
  %payload44 = ashr i64 %call36, 8, !dbg !111
  %tag45 = call i64 @Option.Some(), !dbg !115
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %call47 = call i64 @VarDeclStmt.__field_get_name(i64 %payload26), !dbg !115
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !115
  store i64 %call47, ptr %field48, align 8, !dbg !115
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !115
  store i64 1, ptr %field49, align 8, !dbg !115
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !115
  store i64 %payload44, ptr %field50, align 8, !dbg !115
  %call51 = call i64 @expr_is_propagate_await(i64 %payload35), !dbg !115
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 3, !dbg !115
  store i64 %call51, ptr %field52, align 8, !dbg !115
  %call53 = call i64 @expr_is_fallback_await(i64 %payload35), !dbg !115
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 4, !dbg !115
  store i64 %call53, ptr %field54, align 8, !dbg !115
  %call55 = call i64 @VarDeclStmt.__field_get_pos(i64 %payload26), !dbg !115
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 5, !dbg !115
  store i64 %call55, ptr %field56, align 8, !dbg !115
  %struct.i6457 = ptrtoint ptr %struct46 to i64, !dbg !115
  %shl58 = shl i64 %struct.i6457, 8, !dbg !115
  %enum59 = or i64 %shl58, %tag45, !dbg !115
  ret i64 %enum59, !dbg !115

match.next43:                                     ; preds = %match.arm31
  %tag.val61 = call i64 @Option.None(), !dbg !115
  %match.cmp62 = icmp eq i64 %tag38, %tag.val61, !dbg !115
  br i1 %match.cmp62, label %match.arm60, label %match.end39, !dbg !115

match.arm60:                                      ; preds = %match.next43
  %etag63 = call i64 @Option.None(), !dbg !114
  ret i64 %etag63, !dbg !114

match.arm65:                                      ; preds = %match.next34
  %etag68 = call i64 @Option.None(), !dbg !113
  ret i64 %etag68, !dbg !113

match.arm70:                                      ; preds = %match.next25
  %payload73 = ashr i64 %s1, 8, !dbg !113
  %call74 = call i64 @ExprStmt.__field_get_expr(i64 %payload73), !dbg !116
  %ee = alloca i64, align 8, !dbg !116
  store i64 %call74, ptr %ee, align 8, !dbg !116
    #dbg_declare(ptr %ee, !105, !DIExpression(), !117)
  %call75 = call i64 @extract_await_inner(i64 %call74), !dbg !116
  %match.res76 = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res76, align 8, !dbg !116
  %tag77 = and i64 %call75, 255, !dbg !116
  %tag.val80 = call i64 @Option.Some(), !dbg !116
  %match.cmp81 = icmp eq i64 %tag77, %tag.val80, !dbg !116
  br i1 %match.cmp81, label %match.arm79, label %match.next82, !dbg !116

match.next72:                                     ; preds = %match.next25
  br label %match.arm103, !dbg !118

match.end78:                                      ; preds = %match.next82
  %match.val102 = load i64, ptr %match.res76, align 8, !dbg !118
  store i64 %match.val102, ptr %match.res, align 8, !dbg !118
  br label %match.end, !dbg !118

match.arm79:                                      ; preds = %match.arm70
  %payload83 = ashr i64 %call75, 8, !dbg !116
  %tag84 = call i64 @Option.Some(), !dbg !119
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field86, align 8, !dbg !119
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !119
  store i64 0, ptr %field87, align 8, !dbg !119
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 2, !dbg !119
  store i64 %payload83, ptr %field88, align 8, !dbg !119
  %call89 = call i64 @expr_is_propagate_await(i64 %call74), !dbg !119
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 3, !dbg !119
  store i64 %call89, ptr %field90, align 8, !dbg !119
  %call91 = call i64 @expr_is_fallback_await(i64 %call74), !dbg !119
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 4, !dbg !119
  store i64 %call91, ptr %field92, align 8, !dbg !119
  %call93 = call i64 @Pos.unknown(), !dbg !119
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 5, !dbg !119
  store i64 %call93, ptr %field94, align 8, !dbg !119
  %struct.i6495 = ptrtoint ptr %struct85 to i64, !dbg !119
  %shl96 = shl i64 %struct.i6495, 8, !dbg !119
  %enum97 = or i64 %shl96, %tag84, !dbg !119
  ret i64 %enum97, !dbg !119

match.next82:                                     ; preds = %match.arm70
  %tag.val99 = call i64 @Option.None(), !dbg !119
  %match.cmp100 = icmp eq i64 %tag77, %tag.val99, !dbg !119
  br i1 %match.cmp100, label %match.arm98, label %match.end78, !dbg !119

match.arm98:                                      ; preds = %match.next82
  %etag101 = call i64 @Option.None(), !dbg !118
  ret i64 %etag101, !dbg !118

match.arm103:                                     ; preds = %match.next72
  %etag104 = call i64 @Option.None(), !dbg !106
  ret i64 %etag104, !dbg !106
}

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @extract_await_inner(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @expr_is_propagate_await(i64)

declare i64 @expr_is_fallback_await(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @ExprStmt.__field_get_expr(i64)

declare i64 @Pos.unknown()

define internal i64 @build_poll_body(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !120 {
entry:
  %body = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %body, align 8, !dbg !106
  %await_count = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %await_count, align 8, !dbg !106
  %lifted = alloca i64, align 8, !dbg !106
  store i64 %2, ptr %lifted, align 8, !dbg !106
  %pos = alloca i64, align 8, !dbg !106
  store i64 %3, ptr %pos, align 8, !dbg !106
  %out_stmts = alloca i64, align 8, !dbg !130
  %call = call i64 @List.new(), !dbg !130
  store i64 %call, ptr %out_stmts, align 8, !dbg !130, !tbaa !12
    #dbg_declare(ptr %out_stmts, !122, !DIExpression(), !131)
  %cur_seg = alloca i64, align 8, !dbg !132
  %call1 = call i64 @List.new(), !dbg !132
  store i64 %call1, ptr %cur_seg, align 8, !dbg !132, !tbaa !12
    #dbg_declare(ptr %cur_seg, !123, !DIExpression(), !133)
  %cur_k = alloca i64, align 8, !dbg !134
  store i64 0, ptr %cur_k, align 8, !dbg !134, !tbaa !12
    #dbg_declare(ptr %cur_k, !124, !DIExpression(), !135)
  %body2 = load i64, ptr %body, align 8, !dbg !136, !tbaa !12
  %s.ptr = inttoptr i64 %body2 to ptr, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !136
  %stmts = load i64, ptr %field, align 8, !dbg !136
  %call3 = call i64 @List.len(i64 %stmts), !dbg !136
  %i = alloca i64, align 8, !dbg !136
  store i64 0, ptr %i, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !136
  %cmp = icmp slt i64 %i4, %call3, !dbg !136
  br i1 %cmp, label %for.body, label %for.end, !dbg !136

for.body:                                         ; preds = %for.cond
  %body5 = load i64, ptr %body, align 8, !dbg !137, !tbaa !12
  %s.ptr6 = inttoptr i64 %body5 to ptr, !dbg !137
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !137
  %stmts8 = load i64, ptr %field7, align 8, !dbg !137
  %i9 = load i64, ptr %i, align 8, !dbg !137, !tbaa !12
  %idx = call i64 @List.__index(i64 %stmts8, i64 %i9), !dbg !137
  %s_raw = alloca i64, align 8, !dbg !137
  store i64 %idx, ptr %s_raw, align 8, !dbg !137
    #dbg_declare(ptr %s_raw, !125, !DIExpression(), !138)
  %call10 = call i64 @classify_await_stmt(i64 %idx), !dbg !137
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %call10, 255, !dbg !137
  %tag.val = call i64 @Option.Some(), !dbg !137
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

for.inc:                                          ; preds = %match.end62
  %i.cur = load i64, ptr %i, align 8, !dbg !139
  %i.next = add i64 %i.cur, 1, !dbg !139
  store i64 %i.next, ptr %i, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.end:                                          ; preds = %for.cond
  %cur_seg106 = load i64, ptr %cur_seg, align 8, !dbg !139, !tbaa !12
  %call107 = call i64 @List.len(i64 %cur_seg106), !dbg !139
  %gt = icmp sgt i64 %call107, 0, !dbg !139
  %gt.i64 = zext i1 %gt to i64, !dbg !139
  %cond108 = trunc i64 %gt.i64 to i1, !dbg !139
  br i1 %cond108, label %then109, label %else110, !dbg !139

match.end:                                        ; preds = %match.arm57, %match.next, %merge21
  %match.val = load i64, ptr %match.res, align 8, !dbg !140
  %match.res60 = alloca i64, align 8, !dbg !140
  store i64 0, ptr %match.res60, align 8, !dbg !140
  %tag61 = and i64 %idx, 255, !dbg !140
  %match.cmp64 = icmp eq i64 %tag61, 1, !dbg !140
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !140

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %call10, 8, !dbg !137
  %fget = call i64 @AwaitStmtInfo.__field_get_is_propagate(i64 %payload), !dbg !137
  %cond = trunc i64 %fget to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

match.next:                                       ; preds = %for.body
  %tag.val58 = call i64 @Option.None(), !dbg !140
  %match.cmp59 = icmp eq i64 %tag, %tag.val58, !dbg !140
  br i1 %match.cmp59, label %match.arm57, label %match.end, !dbg !140

then:                                             ; preds = %match.arm
  %cur_seg11 = load i64, ptr %cur_seg, align 8, !dbg !137, !tbaa !12
  %call12 = call i64 @List.new(), !dbg !137
  %fget13 = call i64 @AwaitStmtInfo.__field_get_pos(i64 %payload), !dbg !137
  %call14 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call12, i64 %fget13), !dbg !137
  %call15 = call i64 @mk_expr_stmt(i64 %call14), !dbg !137
  %call16 = call i64 @List.push(i64 %cur_seg11, i64 %call15), !dbg !137
  br label %merge, !dbg !137

else:                                             ; preds = %match.arm
  br label %merge, !dbg !137

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call16, %then ], [ 0, %else ], !dbg !137
  %fget17 = call i64 @AwaitStmtInfo.__field_get_is_fallback(i64 %payload), !dbg !137
  %cond18 = trunc i64 %fget17 to i1, !dbg !137
  br i1 %cond18, label %then19, label %else20, !dbg !137

then19:                                           ; preds = %merge
  %cur_seg22 = load i64, ptr %cur_seg, align 8, !dbg !137, !tbaa !12
  %call23 = call i64 @List.new(), !dbg !137
  %fget24 = call i64 @AwaitStmtInfo.__field_get_pos(i64 %payload), !dbg !137
  %call25 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call23, i64 %fget24), !dbg !137
  %call26 = call i64 @mk_expr_stmt(i64 %call25), !dbg !137
  %call27 = call i64 @List.push(i64 %cur_seg22, i64 %call26), !dbg !137
  br label %merge21, !dbg !137

else20:                                           ; preds = %merge
  br label %merge21, !dbg !137

merge21:                                          ; preds = %else20, %then19
  %ifval28 = phi i64 [ %call27, %then19 ], [ 0, %else20 ], !dbg !137
  %fget29 = call i64 @AwaitStmtInfo.__field_get_inner(i64 %payload), !dbg !141
  %call30 = call i64 @copy_expr(i64 %fget29), !dbg !141
  %inner = alloca i64, align 8, !dbg !141
  store i64 %call30, ptr %inner, align 8, !dbg !141
    #dbg_declare(ptr %inner, !126, !DIExpression(), !142)
  %cur_seg31 = load i64, ptr %cur_seg, align 8, !dbg !141, !tbaa !12
  %ref = load ptr, ptr %cur_seg, align 8, !dbg !141, !tbaa !143
  %cur_k32 = load i64, ptr %cur_k, align 8, !dbg !141, !tbaa !12
  %fget33 = call i64 @AwaitStmtInfo.__field_get_pos(i64 %payload), !dbg !141
  %call34 = call i64 @emit_await_boundary(ptr %ref, i64 %cur_k32, i64 %call30, i64 %fget33), !dbg !141
  %pos35 = load i64, ptr %pos, align 8, !dbg !145, !tbaa !12
  %call36 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %pos35), !dbg !145
  %cur_k37 = load i64, ptr %cur_k, align 8, !dbg !145, !tbaa !12
  %pos38 = load i64, ptr %pos, align 8, !dbg !145, !tbaa !12
  %call39 = call i64 @mk_int_lit(i64 %cur_k37, i64 %pos38), !dbg !145
  %pos40 = load i64, ptr %pos, align 8, !dbg !145, !tbaa !12
  %call41 = call i64 @mk_eq(i64 %call36, i64 %call39, i64 %pos40), !dbg !145
  %cond_k = alloca i64, align 8, !dbg !145
  store i64 %call41, ptr %cond_k, align 8, !dbg !145
    #dbg_declare(ptr %cond_k, !127, !DIExpression(), !146)
  %out_stmts42 = load i64, ptr %out_stmts, align 8, !dbg !145, !tbaa !12
  %cur_seg43 = load i64, ptr %cur_seg, align 8, !dbg !145, !tbaa !12
  %pos44 = load i64, ptr %pos, align 8, !dbg !145, !tbaa !12
  %call45 = call i64 @mk_if_block(i64 %call41, i64 %cur_seg43, i64 %pos44), !dbg !145
  %call46 = call i64 @List.push(i64 %out_stmts42, i64 %call45), !dbg !145
  %call47 = call i64 @List.new(), !dbg !147
  store i64 %call47, ptr %cur_seg, align 8, !dbg !147, !tbaa !12
  %cur_k48 = load i64, ptr %cur_k, align 8, !dbg !148, !tbaa !12
  %add = add i64 %cur_k48, 1, !dbg !148
  store i64 %add, ptr %cur_k, align 8, !dbg !148, !tbaa !12
  %cur_seg49 = load i64, ptr %cur_seg, align 8, !dbg !148, !tbaa !12
  %ref50 = load ptr, ptr %cur_seg, align 8, !dbg !148, !tbaa !143
  %cur_k51 = load i64, ptr %cur_k, align 8, !dbg !148, !tbaa !12
  %sub = sub i64 %cur_k51, 1, !dbg !148
  %fget52 = call i64 @AwaitStmtInfo.__field_get_binder_name(i64 %payload), !dbg !148
  %fget53 = call i64 @AwaitStmtInfo.__field_get_is_var(i64 %payload), !dbg !148
  %lifted54 = load i64, ptr %lifted, align 8, !dbg !148, !tbaa !12
  %fget55 = call i64 @AwaitStmtInfo.__field_get_pos(i64 %payload), !dbg !148
  %call56 = call i64 @emit_await_resume(ptr %ref50, i64 %sub, i64 %fget52, i64 %fget53, i64 %lifted54, i64 %fget55), !dbg !148
  br label %match.end, !dbg !140

match.arm57:                                      ; preds = %match.next
  br label %match.end, !dbg !140

match.end62:                                      ; preds = %match.arm102, %match.end71
  %match.val105 = load i64, ptr %match.res60, align 8, !dbg !139
  br label %for.inc, !dbg !139

match.arm63:                                      ; preds = %match.end
  %payload66 = ashr i64 %idx, 8, !dbg !140
  %s.ptr67 = inttoptr i64 %payload66 to ptr, !dbg !140
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !140
  %value = load i64, ptr %field68, align 8, !dbg !140
  %match.res69 = alloca i64, align 8, !dbg !140
  store i64 0, ptr %match.res69, align 8, !dbg !140
  %tag70 = and i64 %value, 255, !dbg !140
  %tag.val73 = call i64 @Option.Some(), !dbg !140
  %match.cmp74 = icmp eq i64 %tag70, %tag.val73, !dbg !140
  br i1 %match.cmp74, label %match.arm72, label %match.next75, !dbg !140

match.next65:                                     ; preds = %match.end
  br label %match.arm102, !dbg !139

match.end71:                                      ; preds = %match.arm86, %match.next75, %match.arm72
  %match.val101 = load i64, ptr %match.res69, align 8, !dbg !139
  store i64 %match.val101, ptr %match.res60, align 8, !dbg !139
  br label %match.end62, !dbg !139

match.arm72:                                      ; preds = %match.arm63
  %payload76 = ashr i64 %value, 8, !dbg !140
  %call77 = call i64 @copy_expr(i64 %payload76), !dbg !139
  %rv2 = alloca i64, align 8, !dbg !139
  store i64 %call77, ptr %rv2, align 8, !dbg !139
    #dbg_declare(ptr %rv2, !128, !DIExpression(), !149)
  %cur_seg78 = load i64, ptr %cur_seg, align 8, !dbg !139, !tbaa !12
  %ref79 = load ptr, ptr %cur_seg, align 8, !dbg !139, !tbaa !143
  %await_count80 = load i64, ptr %await_count, align 8, !dbg !139, !tbaa !12
  %add81 = add i64 %await_count80, 1, !dbg !139
  %s.ptr82 = inttoptr i64 %payload66 to ptr, !dbg !139
  %field83 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr82, i32 0, i32 0, !dbg !139
  %pos84 = load i64, ptr %field83, align 8, !dbg !139
  %call85 = call i64 @emit_return_finish(ptr %ref79, i64 %call77, i64 %add81, i64 %pos84), !dbg !139
  store i64 %call85, ptr %match.res69, align 8, !dbg !139
  br label %match.end71, !dbg !139

match.next75:                                     ; preds = %match.arm63
  %tag.val87 = call i64 @Option.None(), !dbg !139
  %match.cmp88 = icmp eq i64 %tag70, %tag.val87, !dbg !139
  br i1 %match.cmp88, label %match.arm86, label %match.end71, !dbg !139

match.arm86:                                      ; preds = %match.next75
  %cur_seg89 = load i64, ptr %cur_seg, align 8, !dbg !139, !tbaa !12
  %ref90 = load ptr, ptr %cur_seg, align 8, !dbg !139, !tbaa !143
  %s.ptr91 = inttoptr i64 %payload66 to ptr, !dbg !139
  %field92 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr91, i32 0, i32 0, !dbg !139
  %pos93 = load i64, ptr %field92, align 8, !dbg !139
  %call94 = call i64 @mk_int_lit(i64 0, i64 %pos93), !dbg !139
  %await_count95 = load i64, ptr %await_count, align 8, !dbg !139, !tbaa !12
  %add96 = add i64 %await_count95, 1, !dbg !139
  %s.ptr97 = inttoptr i64 %payload66 to ptr, !dbg !139
  %field98 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr97, i32 0, i32 0, !dbg !139
  %pos99 = load i64, ptr %field98, align 8, !dbg !139
  %call100 = call i64 @emit_return_finish(ptr %ref90, i64 %call94, i64 %add96, i64 %pos99), !dbg !139
  store i64 %call100, ptr %match.res69, align 8, !dbg !139
  br label %match.end71, !dbg !139

match.arm102:                                     ; preds = %match.next65
  %cur_seg103 = load i64, ptr %cur_seg, align 8, !dbg !139, !tbaa !12
  %call104 = call i64 @List.push(i64 %cur_seg103, i64 %idx), !dbg !139
  store i64 %call104, ptr %match.res60, align 8, !dbg !139
  br label %match.end62, !dbg !139

then109:                                          ; preds = %for.end
  %pos112 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !12
  %call113 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %pos112), !dbg !150
  %cur_k114 = load i64, ptr %cur_k, align 8, !dbg !150, !tbaa !12
  %pos115 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !12
  %call116 = call i64 @mk_int_lit(i64 %cur_k114, i64 %pos115), !dbg !150
  %pos117 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !12
  %call118 = call i64 @mk_eq(i64 %call113, i64 %call116, i64 %pos117), !dbg !150
  %cond_last = alloca i64, align 8, !dbg !150
  store i64 %call118, ptr %cond_last, align 8, !dbg !150
    #dbg_declare(ptr %cond_last, !129, !DIExpression(), !151)
  %out_stmts119 = load i64, ptr %out_stmts, align 8, !dbg !150, !tbaa !12
  %cur_seg120 = load i64, ptr %cur_seg, align 8, !dbg !150, !tbaa !12
  %pos121 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !12
  %call122 = call i64 @mk_if_block(i64 %call118, i64 %cur_seg120, i64 %pos121), !dbg !150
  %call123 = call i64 @List.push(i64 %out_stmts119, i64 %call122), !dbg !150
  br label %merge111, !dbg !150

else110:                                          ; preds = %for.end
  br label %merge111, !dbg !150

merge111:                                         ; preds = %else110, %then109
  %ifval124 = phi i64 [ %call123, %then109 ], [ 0, %else110 ], !dbg !150
  %out_stmts125 = load i64, ptr %out_stmts, align 8, !dbg !150, !tbaa !12
  %call126 = call i64 @List.new(), !dbg !150
  %pos127 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !12
  %call128 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call126, i64 %pos127), !dbg !150
  %pos129 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !12
  %call130 = call i64 @mk_return(i64 %call128, i64 %pos129), !dbg !150
  %call131 = call i64 @List.push(i64 %out_stmts125, i64 %call130), !dbg !150
  %out_stmts132 = load i64, ptr %out_stmts, align 8, !dbg !152, !tbaa !12
  ret i64 %out_stmts132, !dbg !152
}

declare i64 @copy_expr(i64)

define internal i64 @build_poll_fn(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !153 {
entry:
  %fn_name = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %fn_name, align 8, !dbg !152
  %fd = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %fd, align 8, !dbg !152
  %rewritten_body = alloca i64, align 8, !dbg !152
  store i64 %2, ptr %rewritten_body, align 8, !dbg !152
  %await_count = alloca i64, align 8, !dbg !152
  store i64 %3, ptr %await_count, align 8, !dbg !152
  %lifted = alloca i64, align 8, !dbg !152
  store i64 %4, ptr %lifted, align 8, !dbg !152
  %pos = alloca i64, align 8, !dbg !152
  store i64 %5, ptr %pos, align 8, !dbg !152
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !159, !tbaa !12
  %call = call i64 @ast_frame_struct_name(i64 %fn_name1), !dbg !159
  %frame_name = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %frame_name, align 8, !dbg !159
    #dbg_declare(ptr %frame_name, !155, !DIExpression(), !160)
  %params = alloca i64, align 8, !dbg !161
  %call2 = call i64 @List.new(), !dbg !161
  store i64 %call2, ptr %params, align 8, !dbg !161, !tbaa !12
    #dbg_declare(ptr %params, !156, !DIExpression(), !162)
  %params3 = load i64, ptr %params, align 8, !dbg !161, !tbaa !12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !161
  %pos4 = load i64, ptr %pos, align 8, !dbg !161, !tbaa !12
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !161
  store i64 %pos4, ptr %field5, align 8, !dbg !161
  %pos6 = load i64, ptr %pos, align 8, !dbg !161, !tbaa !12
  %call7 = call i64 @mk_ref_mut_type(i64 %call, i64 %pos6), !dbg !161
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !161
  store i64 %call7, ptr %field8, align 8, !dbg !161
  %etag = call i64 @Option.None(), !dbg !161
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !161
  store i64 %etag, ptr %field9, align 8, !dbg !161
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !161
  %call10 = call i64 @List.push(i64 %params3, i64 %struct.i64), !dbg !161
  %params11 = load i64, ptr %params, align 8, !dbg !161, !tbaa !12
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !161
  %pos14 = load i64, ptr %pos, align 8, !dbg !161, !tbaa !12
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !161
  store i64 %pos14, ptr %field15, align 8, !dbg !161
  %pos16 = load i64, ptr %pos, align 8, !dbg !161, !tbaa !12
  %call17 = call i64 @mk_named_type(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %pos16), !dbg !161
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 2, !dbg !161
  store i64 %call17, ptr %field18, align 8, !dbg !161
  %etag19 = call i64 @Option.None(), !dbg !161
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 3, !dbg !161
  store i64 %etag19, ptr %field20, align 8, !dbg !161
  %struct.i6421 = ptrtoint ptr %struct12 to i64, !dbg !161
  %call22 = call i64 @List.push(i64 %params11, i64 %struct.i6421), !dbg !161
  %rewritten_body23 = load i64, ptr %rewritten_body, align 8, !dbg !163, !tbaa !12
  %await_count24 = load i64, ptr %await_count, align 8, !dbg !163, !tbaa !12
  %lifted25 = load i64, ptr %lifted, align 8, !dbg !163, !tbaa !12
  %pos26 = load i64, ptr %pos, align 8, !dbg !163, !tbaa !12
  %call27 = call i64 @build_poll_body(i64 %rewritten_body23, i64 %await_count24, i64 %lifted25, i64 %pos26), !dbg !163
  %out_stmts = alloca i64, align 8, !dbg !163
  store i64 %call27, ptr %out_stmts, align 8, !dbg !163
    #dbg_declare(ptr %out_stmts, !157, !DIExpression(), !164)
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !165
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !165
  store i64 %call27, ptr %field29, align 8, !dbg !165
  %pos30 = load i64, ptr %pos, align 8, !dbg !165, !tbaa !12
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !165
  store i64 %pos30, ptr %field31, align 8, !dbg !165
  %pos32 = load i64, ptr %pos, align 8, !dbg !165, !tbaa !12
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !165
  store i64 %pos32, ptr %field33, align 8, !dbg !165
  %struct.i6434 = ptrtoint ptr %struct28 to i64, !dbg !165
  %body_block = alloca i64, align 8, !dbg !165
  store i64 %struct.i6434, ptr %body_block, align 8, !dbg !165
    #dbg_declare(ptr %body_block, !158, !DIExpression(), !166)
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %fd36 = load i64, ptr %fd, align 8, !dbg !167, !tbaa !12
  %s.ptr = inttoptr i64 %fd36 to ptr, !dbg !167
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !167
  %is_pub = load i64, ptr %field37, align 8, !dbg !167
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !167
  store i64 %is_pub, ptr %field38, align 8, !dbg !167
  %pos39 = load i64, ptr %pos, align 8, !dbg !167, !tbaa !12
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !167
  store i64 %pos39, ptr %field40, align 8, !dbg !167
  %fn_name41 = load i64, ptr %fn_name, align 8, !dbg !167, !tbaa !12
  %call42 = call i64 @ast_poll_fn_name(i64 %fn_name41), !dbg !167
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !167
  store i64 %call42, ptr %field43, align 8, !dbg !167
  %call44 = call i64 @List.new(), !dbg !167
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 3, !dbg !167
  store i64 %call44, ptr %field45, align 8, !dbg !167
  %params46 = load i64, ptr %params, align 8, !dbg !167, !tbaa !12
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 4, !dbg !167
  store i64 %params46, ptr %field47, align 8, !dbg !167
  %tag = call i64 @Option.Some(), !dbg !167
  %pos48 = load i64, ptr %pos, align 8, !dbg !167, !tbaa !12
  %call49 = call i64 @mk_named_type(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %pos48), !dbg !167
  %shl = shl i64 %call49, 8, !dbg !167
  %enum = or i64 %shl, %tag, !dbg !167
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 5, !dbg !167
  store i64 %enum, ptr %field50, align 8, !dbg !167
  %call51 = call i64 @List.new(), !dbg !167
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 6, !dbg !167
  store i64 %call51, ptr %field52, align 8, !dbg !167
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 7, !dbg !167
  store i64 1, ptr %field53, align 8, !dbg !167
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 8, !dbg !167
  store i64 %struct.i6434, ptr %field54, align 8, !dbg !167
  %tag55 = call i64 @Option.Some(), !dbg !167
  %shl56 = shl i64 %struct.i6434, 8, !dbg !167
  %enum57 = or i64 %shl56, %tag55, !dbg !167
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 9, !dbg !167
  store i64 %enum57, ptr %field58, align 8, !dbg !167
  %etag59 = call i64 @Option.None(), !dbg !167
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 10, !dbg !167
  store i64 %etag59, ptr %field60, align 8, !dbg !167
  %call61 = call i64 @List.new(), !dbg !167
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 11, !dbg !167
  store i64 %call61, ptr %field62, align 8, !dbg !167
  %struct.i6463 = ptrtoint ptr %struct35 to i64, !dbg !167
  %shl64 = shl i64 %struct.i6463, 8, !dbg !167
  %enum65 = or i64 %shl64, 0, !dbg !167
  ret i64 %enum65, !dbg !167
}

declare i64 @mk_ref_mut_type(i64, i64)

declare i64 @ast_poll_fn_name(i64)

define i64 @run_async_synth(i64 %0) !dbg !168 {
entry:
  %decls = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %decls, align 8, !dbg !167
  %snapshot = alloca i64, align 8, !dbg !181
  %call = call i64 @List.new(), !dbg !181
  store i64 %call, ptr %snapshot, align 8, !dbg !181, !tbaa !12
    #dbg_declare(ptr %snapshot, !170, !DIExpression(), !182)
  %decls1 = load i64, ptr %decls, align 8, !dbg !183, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %decls1), !dbg !183
  %__iter_i = alloca i64, align 8, !dbg !183
  %d = alloca i64, align 8, !dbg !183
  store i64 0, ptr %__iter_i, align 8, !dbg !183
  br label %iter.cond, !dbg !183

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !183
  %cmp = icmp slt i64 %i, %tlen, !dbg !183
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !183

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !183
  %tget = call i64 @__typed_list_get_8(i64 %decls1, i64 %i.cur), !dbg !183
  store i64 %tget, ptr %d, align 8, !dbg !183
  %snapshot2 = load i64, ptr %snapshot, align 8, !dbg !183, !tbaa !12
  %d3 = load i64, ptr %d, align 8, !dbg !183, !tbaa !12
  %call4 = call i64 @List.push(i64 %snapshot2, i64 %d3), !dbg !183
  br label %iter.inc, !dbg !183

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !183
  %i.next = add i64 %i.inc, 1, !dbg !183
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !183
  br label %iter.cond, !dbg !183

iter.end:                                         ; preds = %iter.cond
  %decls5 = load i64, ptr %decls, align 8, !dbg !183, !tbaa !12
  %call6 = call i64 @List.clear(i64 %decls5), !dbg !183
  %snapshot7 = load i64, ptr %snapshot, align 8, !dbg !184, !tbaa !12
  %ref = load ptr, ptr %snapshot, align 8, !dbg !184, !tbaa !143
  %call8 = call i64 @collect_async_names(ptr %ref), !dbg !184
  %async_names = alloca i64, align 8, !dbg !184
  store i64 %call8, ptr %async_names, align 8, !dbg !184
    #dbg_declare(ptr %async_names, !171, !DIExpression(), !185)
  %snapshot9 = load i64, ptr %snapshot, align 8, !dbg !186, !tbaa !12
  %len = call i64 @List.len(i64 %snapshot9), !dbg !186
  %__iter_i10 = alloca i64, align 8, !dbg !186
  %d11 = alloca i64, align 8, !dbg !186
  store i64 0, ptr %__iter_i10, align 8, !dbg !186
  br label %iter.cond12, !dbg !186

iter.cond12:                                      ; preds = %iter.inc14, %iter.end
  %i16 = load i64, ptr %__iter_i10, align 8, !dbg !186
  %cmp17 = icmp slt i64 %i16, %len, !dbg !186
  br i1 %cmp17, label %iter.body13, label %iter.end15, !dbg !186

iter.body13:                                      ; preds = %iter.cond12
  %i.cur18 = load i64, ptr %__iter_i10, align 8, !dbg !186
  %elem = call i64 @List.__index(i64 %snapshot9, i64 %i.cur18), !dbg !186
  store i64 %elem, ptr %d11, align 8, !dbg !186
  %d19 = load i64, ptr %d11, align 8, !dbg !186, !tbaa !12
  %match.res = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  %tag = and i64 %d19, 255, !dbg !186
  %match.cmp = icmp eq i64 %tag, 0, !dbg !186
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !186

iter.inc14:                                       ; preds = %match.end, %then46, %then
  %i.inc114 = load i64, ptr %__iter_i10, align 8, !dbg !187
  %i.next115 = add i64 %i.inc114, 1, !dbg !187
  store i64 %i.next115, ptr %__iter_i10, align 8, !dbg !187
  br label %iter.cond12, !dbg !187

iter.end15:                                       ; preds = %iter.cond12
  ret i64 0, !dbg !188

match.end:                                        ; preds = %match.arm110, %match.end61
  %match.val113 = load i64, ptr %match.res, align 8, !dbg !187
  br label %iter.inc14, !dbg !187

match.arm:                                        ; preds = %iter.body13
  %payload = ashr i64 %d19, 8, !dbg !186
  %call20 = call i64 @is_async_fn(i64 %payload), !dbg !186
  %cond = trunc i64 %call20 to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

match.next:                                       ; preds = %iter.body13
  br label %match.arm110, !dbg !187

then:                                             ; preds = %match.arm
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !189
  %name = load i64, ptr %field, align 8, !dbg !189
  %fn_name = alloca i64, align 8, !dbg !189
  store i64 %name, ptr %fn_name, align 8, !dbg !189
    #dbg_declare(ptr %fn_name, !172, !DIExpression(), !190)
  %s.ptr21 = inttoptr i64 %payload to ptr, !dbg !191
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !191
  %pos = load i64, ptr %field22, align 8, !dbg !191
  %pos23 = alloca i64, align 8, !dbg !191
  store i64 %pos, ptr %pos23, align 8, !dbg !191
    #dbg_declare(ptr %pos23, !173, !DIExpression(), !192)
  %call24 = call i64 @collect_param_names(i64 %payload), !dbg !193
  %params = alloca i64, align 8, !dbg !193
  store i64 %call24, ptr %params, align 8, !dbg !193
    #dbg_declare(ptr %params, !174, !DIExpression(), !194)
  %s.ptr25 = inttoptr i64 %payload to ptr, !dbg !195
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 8, !dbg !195
  %body_block = load i64, ptr %field26, align 8, !dbg !195
  %call27 = call i64 @compute_lifted_locals(i64 %body_block), !dbg !195
  %lifted = alloca i64, align 8, !dbg !195
  store i64 %call27, ptr %lifted, align 8, !dbg !195
    #dbg_declare(ptr %lifted, !175, !DIExpression(), !196)
  %s.ptr28 = inttoptr i64 %payload to ptr, !dbg !197
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 8, !dbg !197
  %body_block30 = load i64, ptr %field29, align 8, !dbg !197
  %call31 = call i64 @count_awaits_top_level(i64 %body_block30), !dbg !197
  %await_count = alloca i64, align 8, !dbg !197
  store i64 %call31, ptr %await_count, align 8, !dbg !197
    #dbg_declare(ptr %await_count, !176, !DIExpression(), !198)
  %s.ptr32 = inttoptr i64 %payload to ptr, !dbg !199
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 8, !dbg !199
  %body_block34 = load i64, ptr %field33, align 8, !dbg !199
  %call35 = call i64 @rewrite_block(i64 %body_block34, i64 %call24, i64 %call27, i64 %call8), !dbg !199
  %rewritten = alloca i64, align 8, !dbg !199
  store i64 %call35, ptr %rewritten, align 8, !dbg !199
    #dbg_declare(ptr %rewritten, !177, !DIExpression(), !200)
  %decls36 = load i64, ptr %decls, align 8, !dbg !199, !tbaa !12
  %s.ptr37 = inttoptr i64 %payload to ptr, !dbg !199
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !199
  %is_pub = load i64, ptr %field38, align 8, !dbg !199
  %call39 = call i64 @build_frame_struct(i64 %name, i64 %payload, i64 %call31, i64 %call27, i64 %is_pub, i64 %pos), !dbg !199
  %1 = call i64 @__typed_list_push_8(i64 %decls36, i64 %call39), !dbg !199
  %decls40 = load i64, ptr %decls, align 8, !dbg !199, !tbaa !12
  %call41 = call i64 @build_ctor_fn(i64 %name, i64 %payload, i64 %call31, i64 %call27, i64 %pos), !dbg !199
  %2 = call i64 @__typed_list_push_8(i64 %decls40, i64 %call41), !dbg !199
  %decls42 = load i64, ptr %decls, align 8, !dbg !199, !tbaa !12
  %call43 = call i64 @build_poll_fn(i64 %name, i64 %payload, i64 %call35, i64 %call31, i64 %call27, i64 %pos), !dbg !199
  %3 = call i64 @__typed_list_push_8(i64 %decls42, i64 %call43), !dbg !199
  br label %iter.inc14, !dbg !201

else:                                             ; preds = %match.arm
  br label %merge, !dbg !201

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !201
  %call44 = call i64 @List.len(i64 %call8), !dbg !201
  %eq = icmp eq i64 %call44, 0, !dbg !201
  %eq.i64 = zext i1 %eq to i64, !dbg !201
  %cond45 = trunc i64 %eq.i64 to i1, !dbg !201
  br i1 %cond45, label %then46, label %else47, !dbg !201

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !201

then46:                                           ; preds = %merge
  %decls49 = load i64, ptr %decls, align 8, !dbg !201, !tbaa !12
  %d50 = load i64, ptr %d11, align 8, !dbg !201, !tbaa !12
  %4 = call i64 @__typed_list_push_8(i64 %decls49, i64 %d50), !dbg !201
  br label %iter.inc14, !dbg !202

else47:                                           ; preds = %merge
  br label %merge48, !dbg !202

merge48:                                          ; preds = %else47, %post.cont51
  %ifval52 = phi i64 [ 0, %post.cont51 ], [ 0, %else47 ], !dbg !202
  %s.ptr53 = inttoptr i64 %payload to ptr, !dbg !203
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 8, !dbg !203
  %body_block55 = load i64, ptr %field54, align 8, !dbg !203
  %call56 = call i64 @rewrite_sync_block(i64 %body_block55, i64 %call8), !dbg !203
  %sync_body = alloca i64, align 8, !dbg !203
  store i64 %call56, ptr %sync_body, align 8, !dbg !203
    #dbg_declare(ptr %sync_body, !178, !DIExpression(), !204)
  %new_body_opt = alloca i64, align 8, !dbg !205
  %etag = call i64 @Option.None(), !dbg !205
  store i64 %etag, ptr %new_body_opt, align 8, !dbg !205, !tbaa !12
    #dbg_declare(ptr %new_body_opt, !179, !DIExpression(), !206)
  %s.ptr57 = inttoptr i64 %payload to ptr, !dbg !205
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 9, !dbg !205
  %body = load i64, ptr %field58, align 8, !dbg !205
  %match.res59 = alloca i64, align 8, !dbg !205
  store i64 0, ptr %match.res59, align 8, !dbg !205
  %tag60 = and i64 %body, 255, !dbg !205
  %tag.val = call i64 @Option.Some(), !dbg !205
  %match.cmp63 = icmp eq i64 %tag60, %tag.val, !dbg !205
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !205

post.cont51:                                      ; No predecessors!
  br label %merge48, !dbg !202

match.end61:                                      ; preds = %match.arm67, %match.next64, %match.arm62
  %match.val = load i64, ptr %match.res59, align 8, !dbg !207
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !187
  %s.ptr70 = inttoptr i64 %payload to ptr, !dbg !187
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !187
  %is_pub72 = load i64, ptr %field71, align 8, !dbg !187
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !187
  store i64 %is_pub72, ptr %field73, align 8, !dbg !187
  %s.ptr74 = inttoptr i64 %payload to ptr, !dbg !187
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !187
  %pos76 = load i64, ptr %field75, align 8, !dbg !187
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !187
  store i64 %pos76, ptr %field77, align 8, !dbg !187
  %s.ptr78 = inttoptr i64 %payload to ptr, !dbg !187
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !187
  %name80 = load i64, ptr %field79, align 8, !dbg !187
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !187
  store i64 %name80, ptr %field81, align 8, !dbg !187
  %s.ptr82 = inttoptr i64 %payload to ptr, !dbg !187
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 3, !dbg !187
  %type_params = load i64, ptr %field83, align 8, !dbg !187
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !187
  store i64 %type_params, ptr %field84, align 8, !dbg !187
  %s.ptr85 = inttoptr i64 %payload to ptr, !dbg !187
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 4, !dbg !187
  %params87 = load i64, ptr %field86, align 8, !dbg !187
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !187
  store i64 %params87, ptr %field88, align 8, !dbg !187
  %s.ptr89 = inttoptr i64 %payload to ptr, !dbg !187
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 5, !dbg !187
  %ret_type = load i64, ptr %field90, align 8, !dbg !187
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !187
  store i64 %ret_type, ptr %field91, align 8, !dbg !187
  %s.ptr92 = inttoptr i64 %payload to ptr, !dbg !187
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 6, !dbg !187
  %where_clauses = load i64, ptr %field93, align 8, !dbg !187
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !187
  store i64 %where_clauses, ptr %field94, align 8, !dbg !187
  %s.ptr95 = inttoptr i64 %payload to ptr, !dbg !187
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 7, !dbg !187
  %has_body = load i64, ptr %field96, align 8, !dbg !187
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !187
  store i64 %has_body, ptr %field97, align 8, !dbg !187
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !187
  store i64 %call56, ptr %field98, align 8, !dbg !187
  %new_body_opt99 = load i64, ptr %new_body_opt, align 8, !dbg !187, !tbaa !12
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !187
  store i64 %new_body_opt99, ptr %field100, align 8, !dbg !187
  %s.ptr101 = inttoptr i64 %payload to ptr, !dbg !187
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 10, !dbg !187
  %effect = load i64, ptr %field102, align 8, !dbg !187
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !187
  store i64 %effect, ptr %field103, align 8, !dbg !187
  %s.ptr104 = inttoptr i64 %payload to ptr, !dbg !187
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 11, !dbg !187
  %annotations = load i64, ptr %field105, align 8, !dbg !187
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !187
  store i64 %annotations, ptr %field106, align 8, !dbg !187
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !187
  %new_fd = alloca i64, align 8, !dbg !187
  store i64 %struct.i64, ptr %new_fd, align 8, !dbg !187
    #dbg_declare(ptr %new_fd, !180, !DIExpression(), !208)
  %decls107 = load i64, ptr %decls, align 8, !dbg !187, !tbaa !12
  %shl108 = shl i64 %struct.i64, 8, !dbg !187
  %enum109 = or i64 %shl108, 0, !dbg !187
  %5 = call i64 @__typed_list_push_8(i64 %decls107, i64 %enum109), !dbg !187
  store i64 %5, ptr %match.res, align 8, !dbg !187
  br label %match.end, !dbg !187

match.arm62:                                      ; preds = %merge48
  %payload65 = ashr i64 %body, 8, !dbg !205
  %tag66 = call i64 @Option.Some(), !dbg !207
  %shl = shl i64 %call56, 8, !dbg !207
  %enum = or i64 %shl, %tag66, !dbg !207
  store i64 %enum, ptr %new_body_opt, align 8, !dbg !207, !tbaa !12
  store i64 %enum, ptr %match.res59, align 8, !dbg !207
  br label %match.end61, !dbg !207

match.next64:                                     ; preds = %merge48
  %tag.val68 = call i64 @Option.None(), !dbg !207
  %match.cmp69 = icmp eq i64 %tag60, %tag.val68, !dbg !207
  br i1 %match.cmp69, label %match.arm67, label %match.end61, !dbg !207

match.arm67:                                      ; preds = %match.next64
  br label %match.end61, !dbg !207

match.arm110:                                     ; preds = %match.next
  %decls111 = load i64, ptr %decls, align 8, !dbg !187, !tbaa !12
  %d112 = load i64, ptr %d11, align 8, !dbg !187, !tbaa !12
  %6 = call i64 @__typed_list_push_8(i64 %decls111, i64 %d112), !dbg !187
  store i64 %6, ptr %match.res, align 8, !dbg !187
  br label %match.end, !dbg !187
}

declare i64 @List.clear(i64)

declare i64 @collect_async_names(i64)

declare i64 @is_async_fn(i64)

declare i64 @collect_param_names(i64)

declare i64 @compute_lifted_locals(i64)

declare i64 @count_awaits_top_level(i64)

declare i64 @rewrite_block(i64, i64, i64, i64)

declare i64 @rewrite_sync_block(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ast/async_synth.vl", directory: ".")
!2 = distinct !DISubprogram(name: "build_frame_struct", linkageName: "build_frame_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fields", scope: !2, file: !1, line: 43, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "pname", scope: !2, file: !1, line: 49, type: !7)
!9 = !DILocalVariable(name: "ppos", scope: !2, file: !1, line: 50, type: !7)
!10 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 54, type: !7)
!11 = !DILocation(line: 43, column: 5, scope: !2)
!12 = !{!13, !13, i64 0}
!13 = !{!"vela_i64", !14, i64 0}
!14 = !{!"omnipotent_char", !15, i64 0}
!15 = !{!"Vela TBAA"}
!16 = !DILocation(line: 43, scope: !2)
!17 = !DILocation(line: 48, column: 5, scope: !2)
!18 = !DILocation(line: 49, column: 9, scope: !2)
!19 = !DILocation(line: 49, scope: !2)
!20 = !DILocation(line: 50, column: 9, scope: !2)
!21 = !DILocation(line: 50, scope: !2)
!22 = !DILocation(line: 54, column: 5, scope: !2)
!23 = !DILocation(line: 54, scope: !2)
!24 = !DILocation(line: 55, column: 5, scope: !2)
!25 = !DILocation(line: 57, column: 11, scope: !2)
!26 = !DILocation(line: 59, column: 5, scope: !2)
!27 = !DILocation(line: 64, column: 5, scope: !2)
!28 = distinct !DISubprogram(name: "build_ctor_fn", linkageName: "build_ctor_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32, !33, !34, !35, !36, !37, !38}
!30 = !DILocalVariable(name: "frame_name", scope: !28, file: !1, line: 81, type: !7)
!31 = !DILocalVariable(name: "params", scope: !28, file: !1, line: 84, type: !7)
!32 = !DILocalVariable(name: "field_inits", scope: !28, file: !1, line: 94, type: !7)
!33 = !DILocalVariable(name: "pname", scope: !28, file: !1, line: 101, type: !7)
!34 = !DILocalVariable(name: "ppos", scope: !28, file: !1, line: 102, type: !7)
!35 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 107, type: !7)
!36 = !DILocalVariable(name: "struct_lit", scope: !28, file: !1, line: 118, type: !7)
!37 = !DILocalVariable(name: "stmts", scope: !28, file: !1, line: 127, type: !7)
!38 = !DILocalVariable(name: "body_block", scope: !28, file: !1, line: 129, type: !7)
!39 = !DILocation(line: 81, column: 5, scope: !28)
!40 = !DILocation(line: 81, scope: !28)
!41 = !DILocation(line: 84, column: 5, scope: !28)
!42 = !DILocation(line: 84, scope: !28)
!43 = !DILocation(line: 85, column: 5, scope: !28)
!44 = !DILocation(line: 94, column: 5, scope: !28)
!45 = !DILocation(line: 94, scope: !28)
!46 = !DILocation(line: 100, column: 5, scope: !28)
!47 = !DILocation(line: 101, column: 9, scope: !28)
!48 = !DILocation(line: 101, scope: !28)
!49 = !DILocation(line: 102, column: 9, scope: !28)
!50 = !DILocation(line: 102, scope: !28)
!51 = !DILocation(line: 107, column: 5, scope: !28)
!52 = !DILocation(line: 107, scope: !28)
!53 = !DILocation(line: 108, column: 5, scope: !28)
!54 = !DILocation(line: 111, column: 11, scope: !28)
!55 = !DILocation(line: 113, column: 5, scope: !28)
!56 = !DILocation(line: 118, column: 5, scope: !28)
!57 = !DILocation(line: 118, scope: !28)
!58 = !DILocation(line: 127, column: 5, scope: !28)
!59 = !DILocation(line: 127, scope: !28)
!60 = !DILocation(line: 129, column: 5, scope: !28)
!61 = !DILocation(line: 129, scope: !28)
!62 = !DILocation(line: 131, column: 5, scope: !28)
!63 = distinct !DISubprogram(name: "emit_await_boundary", linkageName: "emit_await_boundary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = distinct !DISubprogram(name: "emit_await_resume", linkageName: "emit_await_resume", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70, !71, !72, !73}
!66 = !DILocalVariable(name: "pr_name", scope: !64, file: !1, line: 164, type: !7)
!67 = !DILocalVariable(name: "mp_args", scope: !64, file: !1, line: 165, type: !7)
!68 = !DILocalVariable(name: "pip_args", scope: !64, file: !1, line: 170, type: !7)
!69 = !DILocalVariable(name: "pip_call", scope: !64, file: !1, line: 172, type: !7)
!70 = !DILocalVariable(name: "pending_check", scope: !64, file: !1, line: 173, type: !7)
!71 = !DILocalVariable(name: "ret_stmts", scope: !64, file: !1, line: 175, type: !7)
!72 = !DILocalVariable(name: "prv_args", scope: !64, file: !1, line: 180, type: !7)
!73 = !DILocalVariable(name: "prv_call", scope: !64, file: !1, line: 182, type: !7)
!74 = !DILocation(line: 164, column: 5, scope: !64)
!75 = !DILocation(line: 164, scope: !64)
!76 = !DILocation(line: 165, column: 5, scope: !64)
!77 = !DILocation(line: 165, scope: !64)
!78 = !DILocation(line: 170, column: 5, scope: !64)
!79 = !DILocation(line: 170, scope: !64)
!80 = !DILocation(line: 172, column: 5, scope: !64)
!81 = !DILocation(line: 172, scope: !64)
!82 = !DILocation(line: 173, column: 5, scope: !64)
!83 = !DILocation(line: 173, scope: !64)
!84 = !DILocation(line: 175, column: 5, scope: !64)
!85 = !DILocation(line: 175, scope: !64)
!86 = !DILocation(line: 180, column: 5, scope: !64)
!87 = !DILocation(line: 180, scope: !64)
!88 = !DILocation(line: 182, column: 5, scope: !64)
!89 = !DILocation(line: 182, scope: !64)
!90 = !DILocation(line: 188, column: 9, scope: !64)
!91 = !DILocation(line: 192, column: 9, scope: !64)
!92 = !DILocation(line: 202, column: 9, scope: !64)
!93 = distinct !DISubprogram(name: "emit_return_finish", linkageName: "emit_return_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96}
!95 = !DILocalVariable(name: "smf_args", scope: !93, file: !1, line: 211, type: !7)
!96 = !DILocalVariable(name: "pr_args", scope: !93, file: !1, line: 222, type: !7)
!97 = !DILocation(line: 211, column: 5, scope: !93)
!98 = !DILocation(line: 211, scope: !93)
!99 = !DILocation(line: 222, column: 5, scope: !93)
!100 = !DILocation(line: 222, scope: !93)
!101 = distinct !DISubprogram(name: "classify_await_stmt", linkageName: "classify_await_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105}
!103 = !DILocalVariable(name: "val", scope: !101, file: !1, line: 243, type: !7)
!104 = !DILocalVariable(name: "vopt", scope: !101, file: !1, line: 259, type: !7)
!105 = !DILocalVariable(name: "ee", scope: !101, file: !1, line: 280, type: !7)
!106 = !DILocation(line: 295, column: 16, scope: !101)
!107 = !DILocation(line: 243, column: 13, scope: !101)
!108 = !DILocation(line: 243, scope: !101)
!109 = !DILocation(line: 255, column: 34, scope: !101)
!110 = !DILocation(line: 246, column: 21, scope: !101)
!111 = !DILocation(line: 259, column: 13, scope: !101)
!112 = !DILocation(line: 259, scope: !101)
!113 = !DILocation(line: 276, column: 34, scope: !101)
!114 = !DILocation(line: 273, column: 42, scope: !101)
!115 = !DILocation(line: 264, column: 29, scope: !101)
!116 = !DILocation(line: 280, column: 13, scope: !101)
!117 = !DILocation(line: 280, scope: !101)
!118 = !DILocation(line: 292, column: 34, scope: !101)
!119 = !DILocation(line: 283, column: 21, scope: !101)
!120 = distinct !DISubprogram(name: "build_poll_body", linkageName: "build_poll_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129}
!122 = !DILocalVariable(name: "out_stmts", scope: !120, file: !1, line: 305, type: !7)
!123 = !DILocalVariable(name: "cur_seg", scope: !120, file: !1, line: 306, type: !7)
!124 = !DILocalVariable(name: "cur_k", scope: !120, file: !1, line: 307, type: !7)
!125 = !DILocalVariable(name: "s_raw", scope: !120, file: !1, line: 310, type: !7)
!126 = !DILocalVariable(name: "inner", scope: !120, file: !1, line: 328, type: !7)
!127 = !DILocalVariable(name: "cond_k", scope: !120, file: !1, line: 330, type: !7)
!128 = !DILocalVariable(name: "rv2", scope: !120, file: !1, line: 347, type: !7)
!129 = !DILocalVariable(name: "cond_last", scope: !120, file: !1, line: 365, type: !7)
!130 = !DILocation(line: 305, column: 5, scope: !120)
!131 = !DILocation(line: 305, scope: !120)
!132 = !DILocation(line: 306, column: 5, scope: !120)
!133 = !DILocation(line: 306, scope: !120)
!134 = !DILocation(line: 307, column: 5, scope: !120)
!135 = !DILocation(line: 307, scope: !120)
!136 = !DILocation(line: 309, column: 5, scope: !120)
!137 = !DILocation(line: 310, column: 9, scope: !120)
!138 = !DILocation(line: 310, scope: !120)
!139 = !DILocation(line: 347, column: 25, scope: !120)
!140 = !DILocation(line: 338, column: 17, scope: !120)
!141 = !DILocation(line: 328, column: 17, scope: !120)
!142 = !DILocation(line: 328, scope: !120)
!143 = !{!144, !144, i64 0}
!144 = !{!"vela_ptr", !14, i64 0}
!145 = !DILocation(line: 330, column: 17, scope: !120)
!146 = !DILocation(line: 330, scope: !120)
!147 = !DILocation(line: 334, column: 25, scope: !120)
!148 = !DILocation(line: 335, column: 23, scope: !120)
!149 = !DILocation(line: 347, scope: !120)
!150 = !DILocation(line: 365, column: 9, scope: !120)
!151 = !DILocation(line: 365, scope: !120)
!152 = !DILocation(line: 373, column: 5, scope: !120)
!153 = distinct !DISubprogram(name: "build_poll_fn", linkageName: "build_poll_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155, !156, !157, !158}
!155 = !DILocalVariable(name: "frame_name", scope: !153, file: !1, line: 378, type: !7)
!156 = !DILocalVariable(name: "params", scope: !153, file: !1, line: 380, type: !7)
!157 = !DILocalVariable(name: "out_stmts", scope: !153, file: !1, line: 392, type: !7)
!158 = !DILocalVariable(name: "body_block", scope: !153, file: !1, line: 393, type: !7)
!159 = !DILocation(line: 378, column: 5, scope: !153)
!160 = !DILocation(line: 378, scope: !153)
!161 = !DILocation(line: 380, column: 5, scope: !153)
!162 = !DILocation(line: 380, scope: !153)
!163 = !DILocation(line: 392, column: 5, scope: !153)
!164 = !DILocation(line: 392, scope: !153)
!165 = !DILocation(line: 393, column: 5, scope: !153)
!166 = !DILocation(line: 393, scope: !153)
!167 = !DILocation(line: 395, column: 5, scope: !153)
!168 = distinct !DISubprogram(name: "run_async_synth", linkageName: "run_async_synth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180}
!170 = !DILocalVariable(name: "snapshot", scope: !168, file: !1, line: 416, type: !7)
!171 = !DILocalVariable(name: "async_names", scope: !168, file: !1, line: 422, type: !7)
!172 = !DILocalVariable(name: "fn_name", scope: !168, file: !1, line: 428, type: !7)
!173 = !DILocalVariable(name: "pos", scope: !168, file: !1, line: 429, type: !7)
!174 = !DILocalVariable(name: "params", scope: !168, file: !1, line: 430, type: !7)
!175 = !DILocalVariable(name: "lifted", scope: !168, file: !1, line: 431, type: !7)
!176 = !DILocalVariable(name: "await_count", scope: !168, file: !1, line: 432, type: !7)
!177 = !DILocalVariable(name: "rewritten", scope: !168, file: !1, line: 433, type: !7)
!178 = !DILocalVariable(name: "sync_body", scope: !168, file: !1, line: 454, type: !7)
!179 = !DILocalVariable(name: "new_body_opt", scope: !168, file: !1, line: 455, type: !7)
!180 = !DILocalVariable(name: "new_fd", scope: !168, file: !1, line: 460, type: !7)
!181 = !DILocation(line: 416, column: 5, scope: !168)
!182 = !DILocation(line: 416, scope: !168)
!183 = !DILocation(line: 417, column: 5, scope: !168)
!184 = !DILocation(line: 422, column: 5, scope: !168)
!185 = !DILocation(line: 422, scope: !168)
!186 = !DILocation(line: 424, column: 5, scope: !168)
!187 = !DILocation(line: 460, column: 17, scope: !168)
!188 = !DILocation(line: 479, column: 5, scope: !168)
!189 = !DILocation(line: 428, column: 21, scope: !168)
!190 = !DILocation(line: 428, scope: !168)
!191 = !DILocation(line: 429, column: 21, scope: !168)
!192 = !DILocation(line: 429, scope: !168)
!193 = !DILocation(line: 430, column: 21, scope: !168)
!194 = !DILocation(line: 430, scope: !168)
!195 = !DILocation(line: 431, column: 21, scope: !168)
!196 = !DILocation(line: 431, scope: !168)
!197 = !DILocation(line: 432, column: 21, scope: !168)
!198 = !DILocation(line: 432, scope: !168)
!199 = !DILocation(line: 433, column: 21, scope: !168)
!200 = !DILocation(line: 433, scope: !168)
!201 = !DILocation(line: 442, column: 21, scope: !168)
!202 = !DILocation(line: 452, column: 21, scope: !168)
!203 = !DILocation(line: 454, column: 17, scope: !168)
!204 = !DILocation(line: 454, scope: !168)
!205 = !DILocation(line: 455, column: 17, scope: !168)
!206 = !DILocation(line: 455, scope: !168)
!207 = !DILocation(line: 457, column: 54, scope: !168)
!208 = !DILocation(line: 460, scope: !168)

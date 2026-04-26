; ModuleID = 'bootstrap/stage2/src/ast/async_synth.vl'
source_filename = "bootstrap/stage2/src/ast/async_synth.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Stmt = type { i8, i64 }
%Decl = type { i8, i64 }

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

define internal ptr @build_frame_struct(ptr %0, ptr %1, i64 %2, ptr %3, i1 %4, i64 %5) !dbg !2 {
entry:
  %fn_name = alloca ptr, align 8
  store ptr %0, ptr %fn_name, align 8
  %fd = alloca ptr, align 8
  store ptr %1, ptr %fd, align 8
  %await_count = alloca i64, align 8
  store i64 %2, ptr %await_count, align 8
  %lifted = alloca ptr, align 8
  store ptr %3, ptr %lifted, align 8
  %is_pub = alloca i64, align 8
  %p.nat = zext i1 %4 to i64
  store i64 %p.nat, ptr %is_pub, align 8
  %pos = alloca i64, align 8
  store i64 %5, ptr %pos, align 8
  %fields = alloca i64, align 8, !dbg !11
  %call = call i64 @List.new(), !dbg !11
  store i64 %call, ptr %fields, align 8, !dbg !11
    #dbg_declare(ptr %fields, !6, !DIExpression(), !12)
  %fields1 = load i64, ptr %fields, align 8, !dbg !11
  %pos2 = load i64, ptr %pos, align 8, !dbg !11
  %call3 = call i64 @mk_field_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %pos2), !dbg !11
  %call4 = call i64 @List.push(i64 %fields1, i64 %call3), !dbg !11
  %fields5 = load i64, ptr %fields, align 8, !dbg !11
  %pos6 = load i64, ptr %pos, align 8, !dbg !11
  %call7 = call i64 @mk_field_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %pos6), !dbg !11
  %call8 = call i64 @List.push(i64 %fields5, i64 %call7), !dbg !11
  %fd9 = load i64, ptr %fd, align 8, !dbg !13
  %xm.ptr = inttoptr i64 %fd9 to ptr, !dbg !13
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !13
  %len = call i64 @List.len(i64 %fget), !dbg !13
  %__iter_i = alloca i64, align 8, !dbg !13
  %p = alloca i64, align 8, !dbg !13
  store i64 0, ptr %__iter_i, align 8, !dbg !13
  br label %iter.cond, !dbg !13

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !13
  %cmp = icmp slt i64 %i, %len, !dbg !13
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !13

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !13
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !13
  store i64 %elem, ptr %p, align 8, !dbg !13
  %p10 = load i64, ptr %p, align 8, !dbg !14
  %call11 = call i64 @Param.__field_get_name(i64 %p10), !dbg !14
  %pname = alloca i64, align 8, !dbg !14
  store i64 %call11, ptr %pname, align 8, !dbg !14
    #dbg_declare(ptr %pname, !8, !DIExpression(), !15)
  %p12 = load i64, ptr %p, align 8, !dbg !16
  %call13 = call i64 @Param.__field_get_pos(i64 %p12), !dbg !16
  %ppos = alloca i64, align 8, !dbg !16
  store i64 %call13, ptr %ppos, align 8, !dbg !16
    #dbg_declare(ptr %ppos, !9, !DIExpression(), !17)
  %fields14 = load i64, ptr %fields, align 8, !dbg !16
  %call15 = call i64 @ast_arg_field_name(i64 %call11), !dbg !16
  %call16 = call i64 @mk_field_decl(i64 %call15, i64 %call13), !dbg !16
  %call17 = call i64 @List.push(i64 %fields14, i64 %call16), !dbg !16
  br label %iter.inc, !dbg !16

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !16
  %i.next = add i64 %i.inc, 1, !dbg !16
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !16
  br label %iter.cond, !dbg !16

iter.end:                                         ; preds = %iter.cond
  %i18 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i18, align 8, !dbg !18
    #dbg_declare(ptr %i18, !10, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %while.body, %iter.end
  %i19 = load i64, ptr %i18, align 8, !dbg !20
  %await_count20 = load i64, ptr %await_count, align 8, !dbg !20
  %lt = icmp slt i64 %i19, %await_count20, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %fields21 = load i64, ptr %fields, align 8, !dbg !20
  %i22 = load i64, ptr %i18, align 8, !dbg !20
  %call23 = call i64 @ast_pollable_field_name(i64 %i22), !dbg !20
  %pos24 = load i64, ptr %pos, align 8, !dbg !20
  %call25 = call i64 @mk_field_decl(i64 %call23, i64 %pos24), !dbg !20
  %call26 = call i64 @List.push(i64 %fields21, i64 %call25), !dbg !20
  %i27 = load i64, ptr %i18, align 8, !dbg !21
  %add = add i64 %i27, 1, !dbg !21
  store i64 %add, ptr %i18, align 8, !dbg !21
  br label %while.cond, !dbg !21

while.end:                                        ; preds = %while.cond
  %lifted28 = load i64, ptr %lifted, align 8, !dbg !22
  %len29 = call i64 @List.len(i64 %lifted28), !dbg !22
  %__iter_i30 = alloca i64, align 8, !dbg !22
  %lname = alloca i64, align 8, !dbg !22
  store i64 0, ptr %__iter_i30, align 8, !dbg !22
  br label %iter.cond31, !dbg !22

iter.cond31:                                      ; preds = %iter.inc33, %while.end
  %i35 = load i64, ptr %__iter_i30, align 8, !dbg !22
  %cmp36 = icmp slt i64 %i35, %len29, !dbg !22
  br i1 %cmp36, label %iter.body32, label %iter.end34, !dbg !22

iter.body32:                                      ; preds = %iter.cond31
  %i.cur37 = load i64, ptr %__iter_i30, align 8, !dbg !22
  %elem38 = call i64 @List.__index(i64 %lifted28, i64 %i.cur37), !dbg !22
  store i64 %elem38, ptr %lname, align 8, !dbg !22
  %fields39 = load i64, ptr %fields, align 8, !dbg !22
  %lname40 = load ptr, ptr %lname, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %lname40 to i64, !dbg !22
  %pos41 = load i64, ptr %pos, align 8, !dbg !22
  %call42 = call i64 @mk_field_decl(i64 %v.i64, i64 %pos41), !dbg !22
  %call43 = call i64 @List.push(i64 %fields39, i64 %call42), !dbg !22
  br label %iter.inc33, !dbg !22

iter.inc33:                                       ; preds = %iter.body32
  %i.inc44 = load i64, ptr %__iter_i30, align 8, !dbg !22
  %i.next45 = add i64 %i.inc44, 1, !dbg !22
  store i64 %i.next45, ptr %__iter_i30, align 8, !dbg !22
  br label %iter.cond31, !dbg !22

iter.end34:                                       ; preds = %iter.cond31
  %fields46 = load i64, ptr %fields, align 8, !dbg !22
  %pos47 = load i64, ptr %pos, align 8, !dbg !22
  %call48 = call i64 @mk_field_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %pos47), !dbg !22
  %call49 = call i64 @List.push(i64 %fields46, i64 %call48), !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %is_pub50 = load i64, ptr %is_pub, align 8, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %is_pub50, ptr %field, align 8, !dbg !23
  %pos51 = load i64, ptr %pos, align 8, !dbg !23
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %pos51, ptr %field52, align 8, !dbg !23
  %fn_name53 = load ptr, ptr %fn_name, align 8, !dbg !23
  %v.i6454 = ptrtoint ptr %fn_name53 to i64, !dbg !23
  %call55 = call i64 @ast_frame_struct_name(i64 %v.i6454), !dbg !23
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %call55, ptr %field56, align 8, !dbg !23
  %call57 = call i64 @List.new(), !dbg !23
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 %call57, ptr %field58, align 8, !dbg !23
  %fields59 = load i64, ptr %fields, align 8, !dbg !23
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 %fields59, ptr %field60, align 8, !dbg !23
  %call61 = call i64 @List.new(), !dbg !23
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !23
  store i64 %call61, ptr %field62, align 8, !dbg !23
  %call63 = call i64 @List.new(), !dbg !23
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !23
  store i64 %call63, ptr %field64, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %enum.ptr = call ptr @Decl.Struct(i64 %struct.i64), !dbg !23
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !23
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !23
  ret ptr %ret.ptr, !dbg !23
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @mk_field_decl(i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

declare i64 @ast_arg_field_name(i64)

declare i64 @ast_pollable_field_name(i64)

declare ptr @Decl.Struct(i64)

declare noalias ptr @malloc(i32)

declare i64 @ast_frame_struct_name(i64)

define internal ptr @build_ctor_fn(ptr %0, ptr %1, i64 %2, ptr %3, i64 %4) !dbg !24 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %fn_name, align 8, !dbg !23
  %fd = alloca ptr, align 8, !dbg !23
  store ptr %1, ptr %fd, align 8, !dbg !23
  %await_count = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %await_count, align 8, !dbg !23
  %lifted = alloca ptr, align 8, !dbg !23
  store ptr %3, ptr %lifted, align 8, !dbg !23
  %pos = alloca i64, align 8, !dbg !23
  store i64 %4, ptr %pos, align 8, !dbg !23
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %fn_name1 to i64, !dbg !35
  %call = call i64 @ast_frame_struct_name(i64 %v.i64), !dbg !35
  %frame_name = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %frame_name, align 8, !dbg !35
    #dbg_declare(ptr %frame_name, !26, !DIExpression(), !36)
  %params = alloca i64, align 8, !dbg !37
  %call2 = call i64 @List.new(), !dbg !37
  store i64 %call2, ptr %params, align 8, !dbg !37
    #dbg_declare(ptr %params, !27, !DIExpression(), !38)
  %fd3 = load i64, ptr %fd, align 8, !dbg !39
  %xm.ptr = inttoptr i64 %fd3 to ptr, !dbg !39
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !39
  %len = call i64 @List.len(i64 %fget), !dbg !39
  %__iter_i = alloca i64, align 8, !dbg !39
  %p = alloca i64, align 8, !dbg !39
  store i64 0, ptr %__iter_i, align 8, !dbg !39
  br label %iter.cond, !dbg !39

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !39
  %cmp = icmp slt i64 %i, %len, !dbg !39
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !39

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !39
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !39
  store i64 %elem, ptr %p, align 8, !dbg !39
  %params4 = load i64, ptr %params, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %p5 = load i64, ptr %p, align 8, !dbg !39
  %call6 = call i64 @Param.__field_get_name(i64 %p5), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %call6, ptr %field, align 8, !dbg !39
  %p7 = load i64, ptr %p, align 8, !dbg !39
  %call8 = call i64 @Param.__field_get_pos(i64 %p7), !dbg !39
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 %call8, ptr %field9, align 8, !dbg !39
  %p10 = load i64, ptr %p, align 8, !dbg !39
  %call11 = call i64 @Param.__field_get_type_expr(i64 %p10), !dbg !39
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 %call11, ptr %field12, align 8, !dbg !39
  %p13 = load i64, ptr %p, align 8, !dbg !39
  %call14 = call i64 @Param.__field_get_default_value(i64 %p13), !dbg !39
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 %call14, ptr %field15, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %call16 = call i64 @List.push(i64 %params4, i64 %struct.i64), !dbg !39
  br label %iter.inc, !dbg !39

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !39
  %i.next = add i64 %i.inc, 1, !dbg !39
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !39
  br label %iter.cond, !dbg !39

iter.end:                                         ; preds = %iter.cond
  %field_inits = alloca i64, align 8, !dbg !40
  %call17 = call i64 @List.new(), !dbg !40
  store i64 %call17, ptr %field_inits, align 8, !dbg !40
    #dbg_declare(ptr %field_inits, !28, !DIExpression(), !41)
  %field_inits18 = load i64, ptr %field_inits, align 8, !dbg !40
  %call19 = call i64 @List.new(), !dbg !40
  %pos20 = load i64, ptr %pos, align 8, !dbg !40
  %call21 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call19, i64 %pos20), !dbg !40
  %pos22 = load i64, ptr %pos, align 8, !dbg !40
  %call23 = call i64 @mk_field_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call21, i64 %pos22), !dbg !40
  %call24 = call i64 @List.push(i64 %field_inits18, i64 %call23), !dbg !40
  %field_inits25 = load i64, ptr %field_inits, align 8, !dbg !40
  %pos26 = load i64, ptr %pos, align 8, !dbg !40
  %call27 = call i64 @mk_int_lit(i64 0, i64 %pos26), !dbg !40
  %pos28 = load i64, ptr %pos, align 8, !dbg !40
  %call29 = call i64 @mk_field_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call27, i64 %pos28), !dbg !40
  %call30 = call i64 @List.push(i64 %field_inits25, i64 %call29), !dbg !40
  %fd31 = load i64, ptr %fd, align 8, !dbg !42
  %xm.ptr32 = inttoptr i64 %fd31 to ptr, !dbg !42
  %fget33 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr32), !dbg !42
  %len34 = call i64 @List.len(i64 %fget33), !dbg !42
  %__iter_i35 = alloca i64, align 8, !dbg !42
  %p36 = alloca i64, align 8, !dbg !42
  store i64 0, ptr %__iter_i35, align 8, !dbg !42
  br label %iter.cond37, !dbg !42

iter.cond37:                                      ; preds = %iter.inc39, %iter.end
  %i41 = load i64, ptr %__iter_i35, align 8, !dbg !42
  %cmp42 = icmp slt i64 %i41, %len34, !dbg !42
  br i1 %cmp42, label %iter.body38, label %iter.end40, !dbg !42

iter.body38:                                      ; preds = %iter.cond37
  %i.cur43 = load i64, ptr %__iter_i35, align 8, !dbg !42
  %elem44 = call i64 @List.__index(i64 %fget33, i64 %i.cur43), !dbg !42
  store i64 %elem44, ptr %p36, align 8, !dbg !42
  %p45 = load i64, ptr %p36, align 8, !dbg !43
  %call46 = call i64 @Param.__field_get_name(i64 %p45), !dbg !43
  %pname = alloca i64, align 8, !dbg !43
  store i64 %call46, ptr %pname, align 8, !dbg !43
    #dbg_declare(ptr %pname, !29, !DIExpression(), !44)
  %p47 = load i64, ptr %p36, align 8, !dbg !45
  %call48 = call i64 @Param.__field_get_pos(i64 %p47), !dbg !45
  %ppos = alloca i64, align 8, !dbg !45
  store i64 %call48, ptr %ppos, align 8, !dbg !45
    #dbg_declare(ptr %ppos, !30, !DIExpression(), !46)
  %field_inits49 = load i64, ptr %field_inits, align 8, !dbg !45
  %call50 = call i64 @ast_arg_field_name(i64 %call46), !dbg !45
  %call51 = call i64 @mk_ident(i64 %call46, i64 %call48), !dbg !45
  %call52 = call i64 @mk_field_init(i64 %call50, i64 %call51, i64 %call48), !dbg !45
  %call53 = call i64 @List.push(i64 %field_inits49, i64 %call52), !dbg !45
  br label %iter.inc39, !dbg !45

iter.inc39:                                       ; preds = %iter.body38
  %i.inc54 = load i64, ptr %__iter_i35, align 8, !dbg !45
  %i.next55 = add i64 %i.inc54, 1, !dbg !45
  store i64 %i.next55, ptr %__iter_i35, align 8, !dbg !45
  br label %iter.cond37, !dbg !45

iter.end40:                                       ; preds = %iter.cond37
  %i56 = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i56, align 8, !dbg !47
    #dbg_declare(ptr %i56, !31, !DIExpression(), !48)
  br label %while.cond, !dbg !49

while.cond:                                       ; preds = %while.body, %iter.end40
  %i57 = load i64, ptr %i56, align 8, !dbg !49
  %await_count58 = load i64, ptr %await_count, align 8, !dbg !49
  %lt = icmp slt i64 %i57, %await_count58, !dbg !49
  %lt.i64 = zext i1 %lt to i64, !dbg !49
  %cond = trunc i64 %lt.i64 to i1, !dbg !49
  br i1 %cond, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %while.cond
  %field_inits59 = load i64, ptr %field_inits, align 8, !dbg !49
  %i60 = load i64, ptr %i56, align 8, !dbg !49
  %call61 = call i64 @ast_pollable_field_name(i64 %i60), !dbg !49
  %pos62 = load i64, ptr %pos, align 8, !dbg !49
  %call63 = call i64 @mk_int_lit(i64 0, i64 %pos62), !dbg !49
  %pos64 = load i64, ptr %pos, align 8, !dbg !49
  %call65 = call i64 @mk_field_init(i64 %call61, i64 %call63, i64 %pos64), !dbg !49
  %call66 = call i64 @List.push(i64 %field_inits59, i64 %call65), !dbg !49
  %i67 = load i64, ptr %i56, align 8, !dbg !50
  %add = add i64 %i67, 1, !dbg !50
  store i64 %add, ptr %i56, align 8, !dbg !50
  br label %while.cond, !dbg !50

while.end:                                        ; preds = %while.cond
  %lifted68 = load i64, ptr %lifted, align 8, !dbg !51
  %len69 = call i64 @List.len(i64 %lifted68), !dbg !51
  %__iter_i70 = alloca i64, align 8, !dbg !51
  %lname = alloca i64, align 8, !dbg !51
  store i64 0, ptr %__iter_i70, align 8, !dbg !51
  br label %iter.cond71, !dbg !51

iter.cond71:                                      ; preds = %iter.inc73, %while.end
  %i75 = load i64, ptr %__iter_i70, align 8, !dbg !51
  %cmp76 = icmp slt i64 %i75, %len69, !dbg !51
  br i1 %cmp76, label %iter.body72, label %iter.end74, !dbg !51

iter.body72:                                      ; preds = %iter.cond71
  %i.cur77 = load i64, ptr %__iter_i70, align 8, !dbg !51
  %elem78 = call i64 @List.__index(i64 %lifted68, i64 %i.cur77), !dbg !51
  store i64 %elem78, ptr %lname, align 8, !dbg !51
  %field_inits79 = load i64, ptr %field_inits, align 8, !dbg !51
  %lname80 = load ptr, ptr %lname, align 8, !dbg !51
  %v.i6481 = ptrtoint ptr %lname80 to i64, !dbg !51
  %pos82 = load i64, ptr %pos, align 8, !dbg !51
  %call83 = call i64 @mk_int_lit(i64 0, i64 %pos82), !dbg !51
  %pos84 = load i64, ptr %pos, align 8, !dbg !51
  %call85 = call i64 @mk_field_init(i64 %v.i6481, i64 %call83, i64 %pos84), !dbg !51
  %call86 = call i64 @List.push(i64 %field_inits79, i64 %call85), !dbg !51
  br label %iter.inc73, !dbg !51

iter.inc73:                                       ; preds = %iter.body72
  %i.inc87 = load i64, ptr %__iter_i70, align 8, !dbg !51
  %i.next88 = add i64 %i.inc87, 1, !dbg !51
  store i64 %i.next88, ptr %__iter_i70, align 8, !dbg !51
  br label %iter.cond71, !dbg !51

iter.end74:                                       ; preds = %iter.cond71
  %field_inits89 = load i64, ptr %field_inits, align 8, !dbg !51
  %pos90 = load i64, ptr %pos, align 8, !dbg !51
  %call91 = call i64 @mk_int_lit(i64 0, i64 %pos90), !dbg !51
  %pos92 = load i64, ptr %pos, align 8, !dbg !51
  %call93 = call i64 @mk_field_init(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call91, i64 %pos92), !dbg !51
  %call94 = call i64 @List.push(i64 %field_inits89, i64 %call93), !dbg !51
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !52
  store i64 %call, ptr %field96, align 8, !dbg !52
  %pos97 = load i64, ptr %pos, align 8, !dbg !52
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !52
  store i64 %pos97, ptr %field98, align 8, !dbg !52
  %pos99 = load i64, ptr %pos, align 8, !dbg !52
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !52
  store i64 %pos99, ptr %field100, align 8, !dbg !52
  %field_inits101 = load i64, ptr %field_inits, align 8, !dbg !52
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !52
  store i64 %field_inits101, ptr %field102, align 8, !dbg !52
  %etag = call i64 @Option.None(), !dbg !52
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 4, !dbg !52
  store i64 %etag, ptr %field103, align 8, !dbg !52
  %pos104 = load i64, ptr %pos, align 8, !dbg !52
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 5, !dbg !52
  store i64 %pos104, ptr %field105, align 8, !dbg !52
  %struct.i64106 = ptrtoint ptr %struct95 to i64, !dbg !52
  %enum.ptr = call ptr @Expr.StructLiteral(i64 %struct.i64106), !dbg !52
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !52
  %struct_lit = alloca i64, align 8, !dbg !52
  store i64 %enum.i64, ptr %struct_lit, align 8, !dbg !52
    #dbg_declare(ptr %struct_lit, !32, !DIExpression(), !53)
  %stmts = alloca i64, align 8, !dbg !54
  %call107 = call i64 @List.new(), !dbg !54
  store i64 %call107, ptr %stmts, align 8, !dbg !54
    #dbg_declare(ptr %stmts, !33, !DIExpression(), !55)
  %stmts108 = load i64, ptr %stmts, align 8, !dbg !54
  %pos109 = load i64, ptr %pos, align 8, !dbg !54
  %call110 = call i64 @mk_return(i64 %enum.i64, i64 %pos109), !dbg !54
  %call111 = call i64 @List.push(i64 %stmts108, i64 %call110), !dbg !54
  %struct112 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %stmts113 = load i64, ptr %stmts, align 8, !dbg !56
  %field114 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct112, i32 0, i32 0, !dbg !56
  store i64 %stmts113, ptr %field114, align 8, !dbg !56
  %pos115 = load i64, ptr %pos, align 8, !dbg !56
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct112, i32 0, i32 1, !dbg !56
  store i64 %pos115, ptr %field116, align 8, !dbg !56
  %pos117 = load i64, ptr %pos, align 8, !dbg !56
  %field118 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct112, i32 0, i32 2, !dbg !56
  store i64 %pos117, ptr %field118, align 8, !dbg !56
  %struct.i64119 = ptrtoint ptr %struct112 to i64, !dbg !56
  %body_block = alloca i64, align 8, !dbg !56
  store i64 %struct.i64119, ptr %body_block, align 8, !dbg !56
    #dbg_declare(ptr %body_block, !34, !DIExpression(), !57)
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %fd121 = load i64, ptr %fd, align 8, !dbg !58
  %s.ptr = inttoptr i64 %fd121 to ptr, !dbg !58
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %is_pub = load i64, ptr %field122, align 8, !dbg !58
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !58
  store i64 %is_pub, ptr %field123, align 8, !dbg !58
  %pos124 = load i64, ptr %pos, align 8, !dbg !58
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !58
  store i64 %pos124, ptr %field125, align 8, !dbg !58
  %fn_name126 = load ptr, ptr %fn_name, align 8, !dbg !58
  %v.i64127 = ptrtoint ptr %fn_name126 to i64, !dbg !58
  %call128 = call i64 @ast_ctor_fn_name(i64 %v.i64127), !dbg !58
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !58
  store i64 %call128, ptr %field129, align 8, !dbg !58
  %call130 = call i64 @List.new(), !dbg !58
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 3, !dbg !58
  store i64 %call130, ptr %field131, align 8, !dbg !58
  %params132 = load i64, ptr %params, align 8, !dbg !58
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 4, !dbg !58
  store i64 %params132, ptr %field133, align 8, !dbg !58
  %tag = call i64 @Option.Some(), !dbg !58
  %pos134 = load i64, ptr %pos, align 8, !dbg !58
  %call135 = call i64 @mk_named_type(i64 %call, i64 %pos134), !dbg !58
  %shl = shl i64 %call135, 8, !dbg !58
  %enum = or i64 %shl, %tag, !dbg !58
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 5, !dbg !58
  store i64 %enum, ptr %field136, align 8, !dbg !58
  %call137 = call i64 @List.new(), !dbg !58
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 6, !dbg !58
  store i64 %call137, ptr %field138, align 8, !dbg !58
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 7, !dbg !58
  store i64 1, ptr %field139, align 8, !dbg !58
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 8, !dbg !58
  store i64 %struct.i64119, ptr %field140, align 8, !dbg !58
  %tag141 = call i64 @Option.Some(), !dbg !58
  %shl142 = shl i64 %struct.i64119, 8, !dbg !58
  %enum143 = or i64 %shl142, %tag141, !dbg !58
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 9, !dbg !58
  store i64 %enum143, ptr %field144, align 8, !dbg !58
  %etag145 = call i64 @Option.None(), !dbg !58
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 10, !dbg !58
  store i64 %etag145, ptr %field146, align 8, !dbg !58
  %call147 = call i64 @List.new(), !dbg !58
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 11, !dbg !58
  store i64 %call147, ptr %field148, align 8, !dbg !58
  %struct.i64149 = ptrtoint ptr %struct120 to i64, !dbg !58
  %enum.ptr150 = call ptr @Decl.Fn(i64 %struct.i64149), !dbg !58
  %enum.i64151 = ptrtoint ptr %enum.ptr150 to i64, !dbg !58
  %ret.ptr = inttoptr i64 %enum.i64151 to ptr, !dbg !58
  ret ptr %ret.ptr, !dbg !58
}

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Param.__field_get_default_value(i64)

declare i64 @mk_field_init(i64, i64, i64)

declare i64 @mk_call(i64, i64, i64)

declare i64 @mk_int_lit(i64, i64)

declare i64 @mk_ident(i64, i64)

declare ptr @Expr.StructLiteral(i64)

declare i64 @Option.None()

declare i64 @mk_return(i64, i64)

declare ptr @Decl.Fn(i64)

declare i64 @ast_ctor_fn_name(i64)

declare i64 @Option.Some()

declare i64 @mk_named_type(i64, i64)

define internal void @emit_await_boundary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !59 {
entry:
  %seg_stmts = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %seg_stmts, align 8, !dbg !58
  %k = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %k, align 8, !dbg !58
  %inner = alloca ptr, align 8, !dbg !58
  store ptr %2, ptr %inner, align 8, !dbg !58
  %pos = alloca i64, align 8, !dbg !58
  store i64 %3, ptr %pos, align 8, !dbg !58
  %seg_stmts1 = load i64, ptr %seg_stmts, align 8, !dbg !58
  %k2 = load i64, ptr %k, align 8, !dbg !58
  %call = call i64 @ast_pollable_field_name(i64 %k2), !dbg !58
  %pos3 = load i64, ptr %pos, align 8, !dbg !58
  %call4 = call i64 @mk_frame_field(i64 %call, i64 %pos3), !dbg !58
  %inner5 = load ptr, ptr %inner, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %inner5 to i64, !dbg !58
  %pos6 = load i64, ptr %pos, align 8, !dbg !58
  %call7 = call i64 @ast_mk_assign(i64 %call4, i64 %v.i64, i64 %pos6), !dbg !58
  %call8 = call i64 @List.push(i64 %seg_stmts1, i64 %call7), !dbg !58
  %seg_stmts9 = load i64, ptr %seg_stmts, align 8, !dbg !58
  %pos10 = load i64, ptr %pos, align 8, !dbg !58
  %call11 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %pos10), !dbg !58
  %k12 = load i64, ptr %k, align 8, !dbg !58
  %add = add i64 %k12, 1, !dbg !58
  %pos13 = load i64, ptr %pos, align 8, !dbg !58
  %call14 = call i64 @mk_int_lit(i64 %add, i64 %pos13), !dbg !58
  %pos15 = load i64, ptr %pos, align 8, !dbg !58
  %call16 = call i64 @ast_mk_assign(i64 %call11, i64 %call14, i64 %pos15), !dbg !58
  %call17 = call i64 @List.push(i64 %seg_stmts9, i64 %call16), !dbg !58
  ret void, !dbg !58
}

declare i64 @ast_mk_assign(i64, i64, i64)

declare i64 @mk_frame_field(i64, i64)

define internal void @emit_await_resume(ptr %0, i64 %1, ptr %2, i1 %3, ptr %4, i64 %5) !dbg !60 {
entry:
  %seg_stmts = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %seg_stmts, align 8, !dbg !58
  %k = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %k, align 8, !dbg !58
  %binder_name = alloca ptr, align 8, !dbg !58
  store ptr %2, ptr %binder_name, align 8, !dbg !58
  %is_var = alloca i64, align 8, !dbg !58
  %p.nat = zext i1 %3 to i64, !dbg !58
  store i64 %p.nat, ptr %is_var, align 8, !dbg !58
  %lifted = alloca ptr, align 8, !dbg !58
  store ptr %4, ptr %lifted, align 8, !dbg !58
  %pos = alloca i64, align 8, !dbg !58
  store i64 %5, ptr %pos, align 8, !dbg !58
  %k1 = load i64, ptr %k, align 8, !dbg !70
  %call = call i64 @segment_pr_name(i64 %k1), !dbg !70
  %pr_name = alloca i64, align 8, !dbg !70
  store i64 %call, ptr %pr_name, align 8, !dbg !70
    #dbg_declare(ptr %pr_name, !62, !DIExpression(), !71)
  %mp_args = alloca i64, align 8, !dbg !72
  %call2 = call i64 @List.new(), !dbg !72
  store i64 %call2, ptr %mp_args, align 8, !dbg !72
    #dbg_declare(ptr %mp_args, !63, !DIExpression(), !73)
  %mp_args3 = load i64, ptr %mp_args, align 8, !dbg !72
  %k4 = load i64, ptr %k, align 8, !dbg !72
  %call5 = call i64 @ast_pollable_field_name(i64 %k4), !dbg !72
  %pos6 = load i64, ptr %pos, align 8, !dbg !72
  %call7 = call i64 @mk_frame_field(i64 %call5, i64 %pos6), !dbg !72
  %call8 = call i64 @List.push(i64 %mp_args3, i64 %call7), !dbg !72
  %mp_args9 = load i64, ptr %mp_args, align 8, !dbg !72
  %pos10 = load i64, ptr %pos, align 8, !dbg !72
  %call11 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %pos10), !dbg !72
  %call12 = call i64 @List.push(i64 %mp_args9, i64 %call11), !dbg !72
  %seg_stmts13 = load i64, ptr %seg_stmts, align 8, !dbg !72
  %mp_args14 = load i64, ptr %mp_args, align 8, !dbg !72
  %pos15 = load i64, ptr %pos, align 8, !dbg !72
  %call16 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %mp_args14, i64 %pos15), !dbg !72
  %pos17 = load i64, ptr %pos, align 8, !dbg !72
  %call18 = call i64 @mk_const_decl(i64 %call, i64 %call16, i64 %pos17), !dbg !72
  %call19 = call i64 @List.push(i64 %seg_stmts13, i64 %call18), !dbg !72
  %pip_args = alloca i64, align 8, !dbg !74
  %call20 = call i64 @List.new(), !dbg !74
  store i64 %call20, ptr %pip_args, align 8, !dbg !74
    #dbg_declare(ptr %pip_args, !64, !DIExpression(), !75)
  %pip_args21 = load i64, ptr %pip_args, align 8, !dbg !74
  %pos22 = load i64, ptr %pos, align 8, !dbg !74
  %call23 = call i64 @mk_ident(i64 %call, i64 %pos22), !dbg !74
  %call24 = call i64 @List.push(i64 %pip_args21, i64 %call23), !dbg !74
  %pip_args25 = load i64, ptr %pip_args, align 8, !dbg !76
  %pos26 = load i64, ptr %pos, align 8, !dbg !76
  %call27 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %pip_args25, i64 %pos26), !dbg !76
  %pip_call = alloca i64, align 8, !dbg !76
  store i64 %call27, ptr %pip_call, align 8, !dbg !76
    #dbg_declare(ptr %pip_call, !65, !DIExpression(), !77)
  %pos28 = load i64, ptr %pos, align 8, !dbg !78
  %call29 = call i64 @mk_int_lit(i64 1, i64 %pos28), !dbg !78
  %pos30 = load i64, ptr %pos, align 8, !dbg !78
  %call31 = call i64 @mk_eq(i64 %call27, i64 %call29, i64 %pos30), !dbg !78
  %pending_check = alloca i64, align 8, !dbg !78
  store i64 %call31, ptr %pending_check, align 8, !dbg !78
    #dbg_declare(ptr %pending_check, !66, !DIExpression(), !79)
  %ret_stmts = alloca i64, align 8, !dbg !80
  %call32 = call i64 @List.new(), !dbg !80
  store i64 %call32, ptr %ret_stmts, align 8, !dbg !80
    #dbg_declare(ptr %ret_stmts, !67, !DIExpression(), !81)
  %ret_stmts33 = load i64, ptr %ret_stmts, align 8, !dbg !80
  %call34 = call i64 @List.new(), !dbg !80
  %pos35 = load i64, ptr %pos, align 8, !dbg !80
  %call36 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call34, i64 %pos35), !dbg !80
  %pos37 = load i64, ptr %pos, align 8, !dbg !80
  %call38 = call i64 @mk_return(i64 %call36, i64 %pos37), !dbg !80
  %call39 = call i64 @List.push(i64 %ret_stmts33, i64 %call38), !dbg !80
  %seg_stmts40 = load i64, ptr %seg_stmts, align 8, !dbg !80
  %ret_stmts41 = load i64, ptr %ret_stmts, align 8, !dbg !80
  %pos42 = load i64, ptr %pos, align 8, !dbg !80
  %call43 = call i64 @mk_if_block(i64 %call31, i64 %ret_stmts41, i64 %pos42), !dbg !80
  %call44 = call i64 @List.push(i64 %seg_stmts40, i64 %call43), !dbg !80
  %prv_args = alloca i64, align 8, !dbg !82
  %call45 = call i64 @List.new(), !dbg !82
  store i64 %call45, ptr %prv_args, align 8, !dbg !82
    #dbg_declare(ptr %prv_args, !68, !DIExpression(), !83)
  %prv_args46 = load i64, ptr %prv_args, align 8, !dbg !82
  %pos47 = load i64, ptr %pos, align 8, !dbg !82
  %call48 = call i64 @mk_ident(i64 %call, i64 %pos47), !dbg !82
  %call49 = call i64 @List.push(i64 %prv_args46, i64 %call48), !dbg !82
  %prv_args50 = load i64, ptr %prv_args, align 8, !dbg !84
  %pos51 = load i64, ptr %pos, align 8, !dbg !84
  %call52 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %prv_args50, i64 %pos51), !dbg !84
  %prv_call = alloca i64, align 8, !dbg !84
  store i64 %call52, ptr %prv_call, align 8, !dbg !84
    #dbg_declare(ptr %prv_call, !69, !DIExpression(), !85)
  %binder_name53 = load ptr, ptr %binder_name, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %binder_name53 to i64, !dbg !84
  %call54 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !84
  %cond = trunc i64 %call54 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %seg_stmts55 = load i64, ptr %seg_stmts, align 8, !dbg !84
  %k56 = load i64, ptr %k, align 8, !dbg !84
  %istr = call ptr @__vela_i64_to_string(i64 %k56), !dbg !84
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !84
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !84
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !84
  %pos57 = load i64, ptr %pos, align 8, !dbg !84
  %call58 = call i64 @mk_const_decl(i64 %concat.i64, i64 %call52, i64 %pos57), !dbg !84
  %call59 = call i64 @List.push(i64 %seg_stmts55, i64 %call58), !dbg !84
  ret void, !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %lifted60 = load i64, ptr %lifted, align 8, !dbg !86
  %binder_name61 = load ptr, ptr %binder_name, align 8, !dbg !86
  %v.i6462 = ptrtoint ptr %binder_name61 to i64, !dbg !86
  %call63 = call i64 @names_contains(i64 %lifted60, i64 %v.i6462), !dbg !86
  %cond64 = trunc i64 %call63 to i1, !dbg !86
  br i1 %cond64, label %then65, label %else66, !dbg !86

then65:                                           ; preds = %merge
  %seg_stmts68 = load i64, ptr %seg_stmts, align 8, !dbg !86
  %binder_name69 = load ptr, ptr %binder_name, align 8, !dbg !86
  %v.i6470 = ptrtoint ptr %binder_name69 to i64, !dbg !86
  %pos71 = load i64, ptr %pos, align 8, !dbg !86
  %call72 = call i64 @mk_frame_field(i64 %v.i6470, i64 %pos71), !dbg !86
  %pos73 = load i64, ptr %pos, align 8, !dbg !86
  %call74 = call i64 @ast_mk_assign(i64 %call72, i64 %call52, i64 %pos73), !dbg !86
  %call75 = call i64 @List.push(i64 %seg_stmts68, i64 %call74), !dbg !86
  ret void, !dbg !87

else66:                                           ; preds = %merge
  br label %merge67, !dbg !87

merge67:                                          ; preds = %else66
  %is_var76 = load i64, ptr %is_var, align 8, !dbg !87
  %cond77 = trunc i64 %is_var76 to i1, !dbg !87
  br i1 %cond77, label %then78, label %else79, !dbg !87

then78:                                           ; preds = %merge67
  %seg_stmts81 = load i64, ptr %seg_stmts, align 8, !dbg !87
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %pos82 = load i64, ptr %pos, align 8, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !87
  store i64 %pos82, ptr %field, align 8, !dbg !87
  %binder_name83 = load ptr, ptr %binder_name, align 8, !dbg !87
  %v.i6484 = ptrtoint ptr %binder_name83 to i64, !dbg !87
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !87
  store i64 %v.i6484, ptr %field85, align 8, !dbg !87
  %etag = call i64 @Option.None(), !dbg !87
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !87
  store i64 %etag, ptr %field86, align 8, !dbg !87
  %tag = call i64 @Option.Some(), !dbg !87
  %shl = shl i64 %call52, 8, !dbg !87
  %enum = or i64 %shl, %tag, !dbg !87
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !87
  store i64 %enum, ptr %field87, align 8, !dbg !87
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !87
  %enum.ptr = call ptr @Stmt.VarDecl(i64 %struct.i64), !dbg !87
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !87
  %call88 = call i64 @List.push(i64 %seg_stmts81, i64 %enum.i64), !dbg !87
  ret void, !dbg !88

else79:                                           ; preds = %merge67
  br label %merge80, !dbg !88

merge80:                                          ; preds = %else79
  %seg_stmts89 = load i64, ptr %seg_stmts, align 8, !dbg !88
  %binder_name90 = load ptr, ptr %binder_name, align 8, !dbg !88
  %v.i6491 = ptrtoint ptr %binder_name90 to i64, !dbg !88
  %pos92 = load i64, ptr %pos, align 8, !dbg !88
  %call93 = call i64 @mk_const_decl(i64 %v.i6491, i64 %call52, i64 %pos92), !dbg !88
  %call94 = call i64 @List.push(i64 %seg_stmts89, i64 %call93), !dbg !88
  ret void, !dbg !88
}

declare i64 @segment_pr_name(i64)

declare i64 @mk_const_decl(i64, i64, i64)

declare i64 @mk_eq(i64, i64, i64)

declare i64 @mk_if_block(i64, i64, i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @names_contains(i64, i64)

declare ptr @Stmt.VarDecl(i64)

define internal void @emit_return_finish(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !89 {
entry:
  %seg_stmts = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %seg_stmts, align 8, !dbg !88
  %expr = alloca ptr, align 8, !dbg !88
  store ptr %1, ptr %expr, align 8, !dbg !88
  %final_rp = alloca i64, align 8, !dbg !88
  store i64 %2, ptr %final_rp, align 8, !dbg !88
  %pos = alloca i64, align 8, !dbg !88
  store i64 %3, ptr %pos, align 8, !dbg !88
  %seg_stmts1 = load i64, ptr %seg_stmts, align 8, !dbg !88
  %expr2 = load ptr, ptr %expr, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %expr2 to i64, !dbg !88
  %pos3 = load i64, ptr %pos, align 8, !dbg !88
  %call = call i64 @mk_const_decl(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %v.i64, i64 %pos3), !dbg !88
  %call4 = call i64 @List.push(i64 %seg_stmts1, i64 %call), !dbg !88
  %smf_args = alloca i64, align 8, !dbg !93
  %call5 = call i64 @List.new(), !dbg !93
  store i64 %call5, ptr %smf_args, align 8, !dbg !93
    #dbg_declare(ptr %smf_args, !91, !DIExpression(), !94)
  %smf_args6 = load i64, ptr %smf_args, align 8, !dbg !93
  %pos7 = load i64, ptr %pos, align 8, !dbg !93
  %call8 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %pos7), !dbg !93
  %call9 = call i64 @List.push(i64 %smf_args6, i64 %call8), !dbg !93
  %smf_args10 = load i64, ptr %smf_args, align 8, !dbg !93
  %pos11 = load i64, ptr %pos, align 8, !dbg !93
  %call12 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %pos11), !dbg !93
  %call13 = call i64 @List.push(i64 %smf_args10, i64 %call12), !dbg !93
  %seg_stmts14 = load i64, ptr %seg_stmts, align 8, !dbg !93
  %smf_args15 = load i64, ptr %smf_args, align 8, !dbg !93
  %pos16 = load i64, ptr %pos, align 8, !dbg !93
  %call17 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %smf_args15, i64 %pos16), !dbg !93
  %call18 = call i64 @mk_expr_stmt(i64 %call17), !dbg !93
  %call19 = call i64 @List.push(i64 %seg_stmts14, i64 %call18), !dbg !93
  %seg_stmts20 = load i64, ptr %seg_stmts, align 8, !dbg !93
  %pos21 = load i64, ptr %pos, align 8, !dbg !93
  %call22 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %pos21), !dbg !93
  %pos23 = load i64, ptr %pos, align 8, !dbg !93
  %call24 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %pos23), !dbg !93
  %pos25 = load i64, ptr %pos, align 8, !dbg !93
  %call26 = call i64 @ast_mk_assign(i64 %call22, i64 %call24, i64 %pos25), !dbg !93
  %call27 = call i64 @List.push(i64 %seg_stmts20, i64 %call26), !dbg !93
  %seg_stmts28 = load i64, ptr %seg_stmts, align 8, !dbg !93
  %pos29 = load i64, ptr %pos, align 8, !dbg !93
  %call30 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %pos29), !dbg !93
  %final_rp31 = load i64, ptr %final_rp, align 8, !dbg !93
  %pos32 = load i64, ptr %pos, align 8, !dbg !93
  %call33 = call i64 @mk_int_lit(i64 %final_rp31, i64 %pos32), !dbg !93
  %pos34 = load i64, ptr %pos, align 8, !dbg !93
  %call35 = call i64 @ast_mk_assign(i64 %call30, i64 %call33, i64 %pos34), !dbg !93
  %call36 = call i64 @List.push(i64 %seg_stmts28, i64 %call35), !dbg !93
  %pr_args = alloca i64, align 8, !dbg !95
  %call37 = call i64 @List.new(), !dbg !95
  store i64 %call37, ptr %pr_args, align 8, !dbg !95
    #dbg_declare(ptr %pr_args, !92, !DIExpression(), !96)
  %pr_args38 = load i64, ptr %pr_args, align 8, !dbg !95
  %pos39 = load i64, ptr %pos, align 8, !dbg !95
  %call40 = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %pos39), !dbg !95
  %call41 = call i64 @List.push(i64 %pr_args38, i64 %call40), !dbg !95
  %seg_stmts42 = load i64, ptr %seg_stmts, align 8, !dbg !95
  %pr_args43 = load i64, ptr %pr_args, align 8, !dbg !95
  %pos44 = load i64, ptr %pos, align 8, !dbg !95
  %call45 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %pr_args43, i64 %pos44), !dbg !95
  %pos46 = load i64, ptr %pos, align 8, !dbg !95
  %call47 = call i64 @mk_return(i64 %call45, i64 %pos46), !dbg !95
  %call48 = call i64 @List.push(i64 %seg_stmts42, i64 %call47), !dbg !95
  ret void, !dbg !95
}

declare i64 @mk_expr_stmt(i64)

define i64 @AwaitStmtInfo.__field_get_binder_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !95
  %binder_name = load i64, ptr %f.ptr, align 8, !dbg !95
  ret i64 %binder_name, !dbg !95
}

define i64 @AwaitStmtInfo.__field_set_binder_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !95
  store i64 %1, ptr %f.ptr, align 8, !dbg !95
  ret i64 0, !dbg !95
}

define i64 @AwaitStmtInfo.__field_get_is_var(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !95
  %is_var = load i64, ptr %f.ptr, align 8, !dbg !95
  ret i64 %is_var, !dbg !95
}

define i64 @AwaitStmtInfo.__field_set_is_var(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !95
  store i64 %1, ptr %f.ptr, align 8, !dbg !95
  ret i64 0, !dbg !95
}

define i64 @AwaitStmtInfo.__field_get_inner(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !95
  %inner = load i64, ptr %f.ptr, align 8, !dbg !95
  ret i64 %inner, !dbg !95
}

define i64 @AwaitStmtInfo.__field_set_inner(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !95
  store i64 %1, ptr %f.ptr, align 8, !dbg !95
  ret i64 0, !dbg !95
}

define i64 @AwaitStmtInfo.__field_get_is_propagate(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !95
  %is_propagate = load i64, ptr %f.ptr, align 8, !dbg !95
  ret i64 %is_propagate, !dbg !95
}

define i64 @AwaitStmtInfo.__field_set_is_propagate(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !95
  store i64 %1, ptr %f.ptr, align 8, !dbg !95
  ret i64 0, !dbg !95
}

define i64 @AwaitStmtInfo.__field_get_is_fallback(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !95
  %is_fallback = load i64, ptr %f.ptr, align 8, !dbg !95
  ret i64 %is_fallback, !dbg !95
}

define i64 @AwaitStmtInfo.__field_set_is_fallback(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !95
  store i64 %1, ptr %f.ptr, align 8, !dbg !95
  ret i64 0, !dbg !95
}

define i64 @AwaitStmtInfo.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !95
  %pos = load i64, ptr %f.ptr, align 8, !dbg !95
  ret i64 %pos, !dbg !95
}

define i64 @AwaitStmtInfo.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !95
  store i64 %1, ptr %f.ptr, align 8, !dbg !95
  ret i64 0, !dbg !95
}

define internal ptr @classify_await_stmt(ptr %0) !dbg !97 {
entry:
  %s = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %s, align 8, !dbg !95
  %s1 = load ptr, ptr %s, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !95
  %match.res = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res, align 8, !dbg !95
  %is.null = icmp eq i64 %v.i64, 0, !dbg !95
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !95

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !95
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !95
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !95
  br label %tag.done, !dbg !95

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !95
  br label %tag.done, !dbg !95

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !95
  %ctor.ptr = call ptr @Stmt.ConstDecl(), !dbg !95
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !95
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !95
  %ctag = zext i8 %ctag.i8 to i64, !dbg !95
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !95
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !95

match.end:                                        ; preds = %match.end94, %match.end37, %match.end5
  %match.val124 = load i64, ptr %match.res, align 8, !dbg !102
  %ret.ptr125 = inttoptr i64 %match.val124 to ptr, !dbg !102
  ret ptr %ret.ptr125, !dbg !102

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !95
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !95
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !95
  %call = call i64 @ConstDeclStmt.__field_get_value(i64 %payload), !dbg !103
  %val = alloca i64, align 8, !dbg !103
  store i64 %call, ptr %val, align 8, !dbg !103
    #dbg_declare(ptr %val, !99, !DIExpression(), !104)
  %call2 = call i64 @extract_await_inner(i64 %call), !dbg !103
  %match.res3 = alloca i64, align 8, !dbg !103
  store i64 0, ptr %match.res3, align 8, !dbg !103
  %tag4 = and i64 %call2, 255, !dbg !103
  %tag.val = call i64 @Option.Some(), !dbg !103
  %match.cmp7 = icmp eq i64 %tag4, %tag.val, !dbg !103
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !103

match.next:                                       ; preds = %tag.done
  %ctor.ptr25 = call ptr @Stmt.VarDecl(), !dbg !105
  %ctag.ptr26 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr25, i32 0, i32 0, !dbg !105
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !105
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !105
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !105
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !105

match.end5:                                       ; preds = %match.next8
  %match.val = load i64, ptr %match.res3, align 8, !dbg !105
  store i64 %match.val, ptr %match.res, align 8, !dbg !105
  br label %match.end, !dbg !105

match.arm6:                                       ; preds = %match.arm
  %payload9 = ashr i64 %call2, 8, !dbg !103
  %tag10 = call i64 @Option.Some(), !dbg !106
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %call11 = call i64 @ConstDeclStmt.__field_get_name(i64 %payload), !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !106
  store i64 %call11, ptr %field, align 8, !dbg !106
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !106
  store i64 0, ptr %field12, align 8, !dbg !106
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !106
  store i64 %payload9, ptr %field13, align 8, !dbg !106
  %call14 = call i64 @expr_is_propagate_await(i64 %call), !dbg !106
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !106
  store i64 %call14, ptr %field15, align 8, !dbg !106
  %call16 = call i64 @expr_is_fallback_await(i64 %call), !dbg !106
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !106
  store i64 %call16, ptr %field17, align 8, !dbg !106
  %call18 = call i64 @ConstDeclStmt.__field_get_pos(i64 %payload), !dbg !106
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !106
  store i64 %call18, ptr %field19, align 8, !dbg !106
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !106
  %shl = shl i64 %struct.i64, 8, !dbg !106
  %enum = or i64 %shl, %tag10, !dbg !106
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !106
  ret ptr %ret.ptr, !dbg !106

match.next8:                                      ; preds = %match.arm
  %tag.val21 = call i64 @Option.None(), !dbg !106
  %match.cmp22 = icmp eq i64 %tag4, %tag.val21, !dbg !106
  br i1 %match.cmp22, label %match.arm20, label %match.end5, !dbg !106

match.arm20:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !105
  %ret.ptr23 = inttoptr i64 %etag to ptr, !dbg !105
  ret ptr %ret.ptr23, !dbg !105

match.arm24:                                      ; preds = %match.next
  %subj.ptr231 = inttoptr i64 %v.i64 to ptr, !dbg !105
  %pay.ptr32 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr231, i32 0, i32 1, !dbg !105
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !105
  %call34 = call i64 @VarDeclStmt.__field_get_value(i64 %payload33), !dbg !107
  %vopt = alloca i64, align 8, !dbg !107
  store i64 %call34, ptr %vopt, align 8, !dbg !107
    #dbg_declare(ptr %vopt, !100, !DIExpression(), !108)
  %match.res35 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res35, align 8, !dbg !107
  %tag36 = and i64 %call34, 255, !dbg !107
  %tag.val39 = call i64 @Option.Some(), !dbg !107
  %match.cmp40 = icmp eq i64 %tag36, %tag.val39, !dbg !107
  br i1 %match.cmp40, label %match.arm38, label %match.next41, !dbg !107

match.next30:                                     ; preds = %match.next
  %ctor.ptr81 = call ptr @Stmt.Expr(), !dbg !109
  %ctag.ptr82 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr81, i32 0, i32 0, !dbg !109
  %ctag.i883 = load i8, ptr %ctag.ptr82, align 1, !dbg !109
  %ctag84 = zext i8 %ctag.i883 to i64, !dbg !109
  %match.cmp85 = icmp eq i64 %tag, %ctag84, !dbg !109
  br i1 %match.cmp85, label %match.arm80, label %match.next86, !dbg !109

match.end37:                                      ; preds = %match.next41, %match.end46
  %match.val79 = load i64, ptr %match.res35, align 8, !dbg !109
  store i64 %match.val79, ptr %match.res, align 8, !dbg !109
  br label %match.end, !dbg !109

match.arm38:                                      ; preds = %match.arm24
  %payload42 = ashr i64 %call34, 8, !dbg !107
  %call43 = call i64 @extract_await_inner(i64 %payload42), !dbg !107
  %match.res44 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res44, align 8, !dbg !107
  %tag45 = and i64 %call43, 255, !dbg !107
  %tag.val48 = call i64 @Option.Some(), !dbg !107
  %match.cmp49 = icmp eq i64 %tag45, %tag.val48, !dbg !107
  br i1 %match.cmp49, label %match.arm47, label %match.next50, !dbg !107

match.next41:                                     ; preds = %match.arm24
  %tag.val75 = call i64 @Option.None(), !dbg !110
  %match.cmp76 = icmp eq i64 %tag36, %tag.val75, !dbg !110
  br i1 %match.cmp76, label %match.arm74, label %match.end37, !dbg !110

match.end46:                                      ; preds = %match.next50
  %match.val73 = load i64, ptr %match.res44, align 8, !dbg !110
  store i64 %match.val73, ptr %match.res35, align 8, !dbg !110
  br label %match.end37, !dbg !110

match.arm47:                                      ; preds = %match.arm38
  %payload51 = ashr i64 %call43, 8, !dbg !107
  %tag52 = call i64 @Option.Some(), !dbg !111
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %call54 = call i64 @VarDeclStmt.__field_get_name(i64 %payload33), !dbg !111
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !111
  store i64 %call54, ptr %field55, align 8, !dbg !111
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !111
  store i64 1, ptr %field56, align 8, !dbg !111
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !111
  store i64 %payload51, ptr %field57, align 8, !dbg !111
  %call58 = call i64 @expr_is_propagate_await(i64 %payload42), !dbg !111
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 3, !dbg !111
  store i64 %call58, ptr %field59, align 8, !dbg !111
  %call60 = call i64 @expr_is_fallback_await(i64 %payload42), !dbg !111
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 4, !dbg !111
  store i64 %call60, ptr %field61, align 8, !dbg !111
  %call62 = call i64 @VarDeclStmt.__field_get_pos(i64 %payload33), !dbg !111
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 5, !dbg !111
  store i64 %call62, ptr %field63, align 8, !dbg !111
  %struct.i6464 = ptrtoint ptr %struct53 to i64, !dbg !111
  %shl65 = shl i64 %struct.i6464, 8, !dbg !111
  %enum66 = or i64 %shl65, %tag52, !dbg !111
  %ret.ptr67 = inttoptr i64 %enum66 to ptr, !dbg !111
  ret ptr %ret.ptr67, !dbg !111

match.next50:                                     ; preds = %match.arm38
  %tag.val69 = call i64 @Option.None(), !dbg !111
  %match.cmp70 = icmp eq i64 %tag45, %tag.val69, !dbg !111
  br i1 %match.cmp70, label %match.arm68, label %match.end46, !dbg !111

match.arm68:                                      ; preds = %match.next50
  %etag71 = call i64 @Option.None(), !dbg !110
  %ret.ptr72 = inttoptr i64 %etag71 to ptr, !dbg !110
  ret ptr %ret.ptr72, !dbg !110

match.arm74:                                      ; preds = %match.next41
  %etag77 = call i64 @Option.None(), !dbg !109
  %ret.ptr78 = inttoptr i64 %etag77 to ptr, !dbg !109
  ret ptr %ret.ptr78, !dbg !109

match.arm80:                                      ; preds = %match.next30
  %subj.ptr287 = inttoptr i64 %v.i64 to ptr, !dbg !109
  %pay.ptr88 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr287, i32 0, i32 1, !dbg !109
  %payload89 = load i64, ptr %pay.ptr88, align 8, !dbg !109
  %call90 = call i64 @ExprStmt.__field_get_expr(i64 %payload89), !dbg !112
  %ee = alloca i64, align 8, !dbg !112
  store i64 %call90, ptr %ee, align 8, !dbg !112
    #dbg_declare(ptr %ee, !101, !DIExpression(), !113)
  %call91 = call i64 @extract_await_inner(i64 %call90), !dbg !112
  %match.res92 = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res92, align 8, !dbg !112
  %tag93 = and i64 %call91, 255, !dbg !112
  %tag.val96 = call i64 @Option.Some(), !dbg !112
  %match.cmp97 = icmp eq i64 %tag93, %tag.val96, !dbg !112
  br i1 %match.cmp97, label %match.arm95, label %match.next98, !dbg !112

match.next86:                                     ; preds = %match.next30
  br label %match.arm121, !dbg !114

match.end94:                                      ; preds = %match.next98
  %match.val120 = load i64, ptr %match.res92, align 8, !dbg !114
  store i64 %match.val120, ptr %match.res, align 8, !dbg !114
  br label %match.end, !dbg !114

match.arm95:                                      ; preds = %match.arm80
  %payload99 = ashr i64 %call91, 8, !dbg !112
  %tag100 = call i64 @Option.Some(), !dbg !115
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field102, align 8, !dbg !115
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !115
  store i64 0, ptr %field103, align 8, !dbg !115
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 2, !dbg !115
  store i64 %payload99, ptr %field104, align 8, !dbg !115
  %call105 = call i64 @expr_is_propagate_await(i64 %call90), !dbg !115
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 3, !dbg !115
  store i64 %call105, ptr %field106, align 8, !dbg !115
  %call107 = call i64 @expr_is_fallback_await(i64 %call90), !dbg !115
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 4, !dbg !115
  store i64 %call107, ptr %field108, align 8, !dbg !115
  %call109 = call i64 @Pos.unknown(), !dbg !115
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 5, !dbg !115
  store i64 %call109, ptr %field110, align 8, !dbg !115
  %struct.i64111 = ptrtoint ptr %struct101 to i64, !dbg !115
  %shl112 = shl i64 %struct.i64111, 8, !dbg !115
  %enum113 = or i64 %shl112, %tag100, !dbg !115
  %ret.ptr114 = inttoptr i64 %enum113 to ptr, !dbg !115
  ret ptr %ret.ptr114, !dbg !115

match.next98:                                     ; preds = %match.arm80
  %tag.val116 = call i64 @Option.None(), !dbg !115
  %match.cmp117 = icmp eq i64 %tag93, %tag.val116, !dbg !115
  br i1 %match.cmp117, label %match.arm115, label %match.end94, !dbg !115

match.arm115:                                     ; preds = %match.next98
  %etag118 = call i64 @Option.None(), !dbg !114
  %ret.ptr119 = inttoptr i64 %etag118 to ptr, !dbg !114
  ret ptr %ret.ptr119, !dbg !114

match.arm121:                                     ; preds = %match.next86
  %etag122 = call i64 @Option.None(), !dbg !102
  %ret.ptr123 = inttoptr i64 %etag122 to ptr, !dbg !102
  ret ptr %ret.ptr123, !dbg !102
}

declare ptr @Stmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @extract_await_inner(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @expr_is_propagate_await(i64)

declare i64 @expr_is_fallback_await(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare ptr @Stmt.Expr(i64)

declare i64 @ExprStmt.__field_get_expr(i64)

declare i64 @Pos.unknown()

define internal ptr @build_poll_body(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !116 {
entry:
  %body = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %body, align 8, !dbg !102
  %await_count = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %await_count, align 8, !dbg !102
  %lifted = alloca ptr, align 8, !dbg !102
  store ptr %2, ptr %lifted, align 8, !dbg !102
  %pos = alloca i64, align 8, !dbg !102
  store i64 %3, ptr %pos, align 8, !dbg !102
  %out_stmts = alloca i64, align 8, !dbg !125
  %call = call i64 @List.new(), !dbg !125
  store i64 %call, ptr %out_stmts, align 8, !dbg !125
    #dbg_declare(ptr %out_stmts, !118, !DIExpression(), !126)
  %cur_seg = alloca i64, align 8, !dbg !127
  %call1 = call i64 @List.new(), !dbg !127
  store i64 %call1, ptr %cur_seg, align 8, !dbg !127
    #dbg_declare(ptr %cur_seg, !119, !DIExpression(), !128)
  %cur_k = alloca i64, align 8, !dbg !129
  store i64 0, ptr %cur_k, align 8, !dbg !129
    #dbg_declare(ptr %cur_k, !120, !DIExpression(), !130)
  %body2 = load i64, ptr %body, align 8, !dbg !131
  %s.ptr = inttoptr i64 %body2 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !131
  %stmts = load i64, ptr %field, align 8, !dbg !131
  %len = call i64 @List.len(i64 %stmts), !dbg !131
  %__iter_i = alloca i64, align 8, !dbg !131
  %s_raw = alloca i64, align 8, !dbg !131
  store i64 0, ptr %__iter_i, align 8, !dbg !131
  br label %iter.cond, !dbg !131

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !131
  %cmp = icmp slt i64 %i, %len, !dbg !131
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !131

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !131
  %elem = call i64 @List.__index(i64 %stmts, i64 %i.cur), !dbg !131
  store i64 %elem, ptr %s_raw, align 8, !dbg !131
  %s_raw3 = load i64, ptr %s_raw, align 8, !dbg !131
  %a.ptr = inttoptr i64 %s_raw3 to ptr, !dbg !131
  %call4 = call ptr @classify_await_stmt(ptr %a.ptr), !dbg !131
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !131
  %match.res = alloca i64, align 8, !dbg !131
  store i64 0, ptr %match.res, align 8, !dbg !131
  %tag = and i64 %r.nat, 255, !dbg !131
  %tag.val = call i64 @Option.Some(), !dbg !131
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !131
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !131

iter.inc:                                         ; preds = %match.end69, %merge17
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !132
  %i.next = add i64 %i.inc, 1, !dbg !132
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !132
  br label %iter.cond, !dbg !132

iter.end:                                         ; preds = %iter.cond
  %cur_seg112 = load i64, ptr %cur_seg, align 8, !dbg !132
  %call113 = call i64 @List.len(i64 %cur_seg112), !dbg !132
  %gt = icmp sgt i64 %call113, 0, !dbg !132
  %gt.i64 = zext i1 %gt to i64, !dbg !132
  %cond114 = trunc i64 %gt.i64 to i1, !dbg !132
  br i1 %cond114, label %then115, label %else116, !dbg !132

match.end:                                        ; preds = %match.arm63, %match.next, %post.cont
  %match.val = load i64, ptr %match.res, align 8, !dbg !133
  %s_raw66 = load i64, ptr %s_raw, align 8, !dbg !133
  %match.res67 = alloca i64, align 8, !dbg !133
  store i64 0, ptr %match.res67, align 8, !dbg !133
  %is.null = icmp eq i64 %s_raw66, 0, !dbg !133
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !133

match.arm:                                        ; preds = %iter.body
  %payload = ashr i64 %r.nat, 8, !dbg !131
  %f.ptr = inttoptr i64 %payload to ptr, !dbg !131
  %fget = call i64 @AwaitStmtInfo.__field_get_is_propagate(ptr %f.ptr), !dbg !131
  %cond = trunc i64 %fget to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

match.next:                                       ; preds = %iter.body
  %tag.val64 = call i64 @Option.None(), !dbg !133
  %match.cmp65 = icmp eq i64 %tag, %tag.val64, !dbg !133
  br i1 %match.cmp65, label %match.arm63, label %match.end, !dbg !133

then:                                             ; preds = %match.arm
  %cur_seg5 = load i64, ptr %cur_seg, align 8, !dbg !131
  %call6 = call i64 @List.new(), !dbg !131
  %f.ptr7 = inttoptr i64 %payload to ptr, !dbg !131
  %fget8 = call i64 @AwaitStmtInfo.__field_get_pos(ptr %f.ptr7), !dbg !131
  %call9 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call6, i64 %fget8), !dbg !131
  %call10 = call i64 @mk_expr_stmt(i64 %call9), !dbg !131
  %call11 = call i64 @List.push(i64 %cur_seg5, i64 %call10), !dbg !131
  br label %merge, !dbg !131

else:                                             ; preds = %match.arm
  br label %merge, !dbg !131

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ 0, %else ], !dbg !131
  %f.ptr12 = inttoptr i64 %payload to ptr, !dbg !131
  %fget13 = call i64 @AwaitStmtInfo.__field_get_is_fallback(ptr %f.ptr12), !dbg !131
  %cond14 = trunc i64 %fget13 to i1, !dbg !131
  br i1 %cond14, label %then15, label %else16, !dbg !131

then15:                                           ; preds = %merge
  %cur_seg18 = load i64, ptr %cur_seg, align 8, !dbg !131
  %call19 = call i64 @List.new(), !dbg !131
  %f.ptr20 = inttoptr i64 %payload to ptr, !dbg !131
  %fget21 = call i64 @AwaitStmtInfo.__field_get_pos(ptr %f.ptr20), !dbg !131
  %call22 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call19, i64 %fget21), !dbg !131
  %call23 = call i64 @mk_expr_stmt(i64 %call22), !dbg !131
  %call24 = call i64 @List.push(i64 %cur_seg18, i64 %call23), !dbg !131
  br label %merge17, !dbg !131

else16:                                           ; preds = %merge
  br label %merge17, !dbg !131

merge17:                                          ; preds = %else16, %then15
  %ifval25 = phi i64 [ %call24, %then15 ], [ 0, %else16 ], !dbg !131
  %f.ptr26 = inttoptr i64 %payload to ptr, !dbg !134
  %fget27 = call i64 @AwaitStmtInfo.__field_get_inner(ptr %f.ptr26), !dbg !134
  %call28 = call i64 @copy_expr(i64 %fget27), !dbg !134
  %inner = alloca i64, align 8, !dbg !134
  store i64 %call28, ptr %inner, align 8, !dbg !134
    #dbg_declare(ptr %inner, !121, !DIExpression(), !135)
  %cur_seg29 = load i64, ptr %cur_seg, align 8, !dbg !134
  %cur_k30 = load i64, ptr %cur_k, align 8, !dbg !134
  %f.ptr31 = inttoptr i64 %payload to ptr, !dbg !134
  %fget32 = call i64 @AwaitStmtInfo.__field_get_pos(ptr %f.ptr31), !dbg !134
  %a.ptr33 = inttoptr i64 %cur_seg29 to ptr, !dbg !134
  %a.ptr34 = inttoptr i64 %call28 to ptr, !dbg !134
  %a.ptr35 = inttoptr i64 %fget32 to ptr, !dbg !134
  call void @emit_await_boundary(ptr %a.ptr33, i64 %cur_k30, ptr %a.ptr34, ptr %a.ptr35), !dbg !134
  %pos36 = load i64, ptr %pos, align 8, !dbg !136
  %call37 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %pos36), !dbg !136
  %cur_k38 = load i64, ptr %cur_k, align 8, !dbg !136
  %pos39 = load i64, ptr %pos, align 8, !dbg !136
  %call40 = call i64 @mk_int_lit(i64 %cur_k38, i64 %pos39), !dbg !136
  %pos41 = load i64, ptr %pos, align 8, !dbg !136
  %call42 = call i64 @mk_eq(i64 %call37, i64 %call40, i64 %pos41), !dbg !136
  %cond_k = alloca i64, align 8, !dbg !136
  store i64 %call42, ptr %cond_k, align 8, !dbg !136
    #dbg_declare(ptr %cond_k, !122, !DIExpression(), !137)
  %out_stmts43 = load i64, ptr %out_stmts, align 8, !dbg !136
  %cur_seg44 = load i64, ptr %cur_seg, align 8, !dbg !136
  %pos45 = load i64, ptr %pos, align 8, !dbg !136
  %call46 = call i64 @mk_if_block(i64 %call42, i64 %cur_seg44, i64 %pos45), !dbg !136
  %call47 = call i64 @List.push(i64 %out_stmts43, i64 %call46), !dbg !136
  %call48 = call i64 @List.new(), !dbg !138
  store i64 %call48, ptr %cur_seg, align 8, !dbg !138
  %cur_k49 = load i64, ptr %cur_k, align 8, !dbg !139
  %add = add i64 %cur_k49, 1, !dbg !139
  store i64 %add, ptr %cur_k, align 8, !dbg !139
  %cur_seg50 = load i64, ptr %cur_seg, align 8, !dbg !139
  %cur_k51 = load i64, ptr %cur_k, align 8, !dbg !139
  %sub = sub i64 %cur_k51, 1, !dbg !139
  %f.ptr52 = inttoptr i64 %payload to ptr, !dbg !139
  %fget53 = call i64 @AwaitStmtInfo.__field_get_binder_name(ptr %f.ptr52), !dbg !139
  %f.ptr54 = inttoptr i64 %payload to ptr, !dbg !139
  %fget55 = call i64 @AwaitStmtInfo.__field_get_is_var(ptr %f.ptr54), !dbg !139
  %lifted56 = load i64, ptr %lifted, align 8, !dbg !139
  %f.ptr57 = inttoptr i64 %payload to ptr, !dbg !139
  %fget58 = call i64 @AwaitStmtInfo.__field_get_pos(ptr %f.ptr57), !dbg !139
  %a.ptr59 = inttoptr i64 %cur_seg50 to ptr, !dbg !139
  %a.ptr60 = inttoptr i64 %fget53 to ptr, !dbg !139
  %a.i1 = trunc i64 %fget55 to i1, !dbg !139
  %a.ptr61 = inttoptr i64 %lifted56 to ptr, !dbg !139
  %a.ptr62 = inttoptr i64 %fget58 to ptr, !dbg !139
  call void @emit_await_resume(ptr %a.ptr59, i64 %sub, ptr %a.ptr60, i1 %a.i1, ptr %a.ptr61, ptr %a.ptr62), !dbg !139
  br label %iter.inc, !dbg !133

post.cont:                                        ; No predecessors!
  br label %match.end, !dbg !133

match.arm63:                                      ; preds = %match.next
  br label %match.end, !dbg !133

tag.gep:                                          ; preds = %match.end
  %subj.ptr = inttoptr i64 %s_raw66 to ptr, !dbg !133
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !133
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !133
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !133
  br label %tag.done, !dbg !133

tag.null:                                         ; preds = %match.end
  %tag.mask = and i64 %s_raw66, 255, !dbg !133
  br label %tag.done, !dbg !133

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag68 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !133
  %ctor.ptr = call ptr @Stmt.Return(), !dbg !133
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !133
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !133
  %ctag = zext i8 %ctag.i8 to i64, !dbg !133
  %match.cmp71 = icmp eq i64 %tag68, %ctag, !dbg !133
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !133

match.end69:                                      ; preds = %match.arm107, %match.end77
  %match.val111 = load i64, ptr %match.res67, align 8, !dbg !132
  br label %iter.inc, !dbg !132

match.arm70:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %s_raw66 to ptr, !dbg !133
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !133
  %payload73 = load i64, ptr %pay.ptr, align 8, !dbg !133
  %xm.ptr = inttoptr i64 %payload73 to ptr, !dbg !133
  %fget74 = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr), !dbg !133
  %match.res75 = alloca i64, align 8, !dbg !133
  store i64 0, ptr %match.res75, align 8, !dbg !133
  %tag76 = and i64 %fget74, 255, !dbg !133
  %tag.val79 = call i64 @Option.Some(), !dbg !133
  %match.cmp80 = icmp eq i64 %tag76, %tag.val79, !dbg !133
  br i1 %match.cmp80, label %match.arm78, label %match.next81, !dbg !133

match.next72:                                     ; preds = %tag.done
  br label %match.arm107, !dbg !132

match.end77:                                      ; preds = %match.arm92, %match.next81, %match.arm78
  %match.val106 = load i64, ptr %match.res75, align 8, !dbg !132
  store i64 %match.val106, ptr %match.res67, align 8, !dbg !132
  br label %match.end69, !dbg !132

match.arm78:                                      ; preds = %match.arm70
  %payload82 = ashr i64 %fget74, 8, !dbg !133
  %call83 = call i64 @copy_expr(i64 %payload82), !dbg !132
  %rv2 = alloca i64, align 8, !dbg !132
  store i64 %call83, ptr %rv2, align 8, !dbg !132
    #dbg_declare(ptr %rv2, !123, !DIExpression(), !140)
  %cur_seg84 = load i64, ptr %cur_seg, align 8, !dbg !132
  %await_count85 = load i64, ptr %await_count, align 8, !dbg !132
  %add86 = add i64 %await_count85, 1, !dbg !132
  %xm.ptr87 = inttoptr i64 %payload73 to ptr, !dbg !132
  %fget88 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr87), !dbg !132
  %a.ptr89 = inttoptr i64 %cur_seg84 to ptr, !dbg !132
  %a.ptr90 = inttoptr i64 %call83 to ptr, !dbg !132
  %a.ptr91 = inttoptr i64 %fget88 to ptr, !dbg !132
  call void @emit_return_finish(ptr %a.ptr89, ptr %a.ptr90, i64 %add86, ptr %a.ptr91), !dbg !132
  store i64 0, ptr %match.res75, align 8, !dbg !132
  br label %match.end77, !dbg !132

match.next81:                                     ; preds = %match.arm70
  %tag.val93 = call i64 @Option.None(), !dbg !132
  %match.cmp94 = icmp eq i64 %tag76, %tag.val93, !dbg !132
  br i1 %match.cmp94, label %match.arm92, label %match.end77, !dbg !132

match.arm92:                                      ; preds = %match.next81
  %cur_seg95 = load i64, ptr %cur_seg, align 8, !dbg !132
  %xm.ptr96 = inttoptr i64 %payload73 to ptr, !dbg !132
  %fget97 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr96), !dbg !132
  %call98 = call i64 @mk_int_lit(i64 0, i64 %fget97), !dbg !132
  %await_count99 = load i64, ptr %await_count, align 8, !dbg !132
  %add100 = add i64 %await_count99, 1, !dbg !132
  %xm.ptr101 = inttoptr i64 %payload73 to ptr, !dbg !132
  %fget102 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr101), !dbg !132
  %a.ptr103 = inttoptr i64 %cur_seg95 to ptr, !dbg !132
  %a.ptr104 = inttoptr i64 %call98 to ptr, !dbg !132
  %a.ptr105 = inttoptr i64 %fget102 to ptr, !dbg !132
  call void @emit_return_finish(ptr %a.ptr103, ptr %a.ptr104, i64 %add100, ptr %a.ptr105), !dbg !132
  store i64 0, ptr %match.res75, align 8, !dbg !132
  br label %match.end77, !dbg !132

match.arm107:                                     ; preds = %match.next72
  %cur_seg108 = load i64, ptr %cur_seg, align 8, !dbg !132
  %s_raw109 = load i64, ptr %s_raw, align 8, !dbg !132
  %call110 = call i64 @List.push(i64 %cur_seg108, i64 %s_raw109), !dbg !132
  store i64 %call110, ptr %match.res67, align 8, !dbg !132
  br label %match.end69, !dbg !132

then115:                                          ; preds = %iter.end
  %pos118 = load i64, ptr %pos, align 8, !dbg !141
  %call119 = call i64 @mk_frame_field(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %pos118), !dbg !141
  %cur_k120 = load i64, ptr %cur_k, align 8, !dbg !141
  %pos121 = load i64, ptr %pos, align 8, !dbg !141
  %call122 = call i64 @mk_int_lit(i64 %cur_k120, i64 %pos121), !dbg !141
  %pos123 = load i64, ptr %pos, align 8, !dbg !141
  %call124 = call i64 @mk_eq(i64 %call119, i64 %call122, i64 %pos123), !dbg !141
  %cond_last = alloca i64, align 8, !dbg !141
  store i64 %call124, ptr %cond_last, align 8, !dbg !141
    #dbg_declare(ptr %cond_last, !124, !DIExpression(), !142)
  %out_stmts125 = load i64, ptr %out_stmts, align 8, !dbg !141
  %cur_seg126 = load i64, ptr %cur_seg, align 8, !dbg !141
  %pos127 = load i64, ptr %pos, align 8, !dbg !141
  %call128 = call i64 @mk_if_block(i64 %call124, i64 %cur_seg126, i64 %pos127), !dbg !141
  %call129 = call i64 @List.push(i64 %out_stmts125, i64 %call128), !dbg !141
  br label %merge117, !dbg !141

else116:                                          ; preds = %iter.end
  br label %merge117, !dbg !141

merge117:                                         ; preds = %else116, %then115
  %ifval130 = phi i64 [ %call129, %then115 ], [ 0, %else116 ], !dbg !141
  %out_stmts131 = load i64, ptr %out_stmts, align 8, !dbg !141
  %call132 = call i64 @List.new(), !dbg !141
  %pos133 = load i64, ptr %pos, align 8, !dbg !141
  %call134 = call i64 @mk_call(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call132, i64 %pos133), !dbg !141
  %pos135 = load i64, ptr %pos, align 8, !dbg !141
  %call136 = call i64 @mk_return(i64 %call134, i64 %pos135), !dbg !141
  %call137 = call i64 @List.push(i64 %out_stmts131, i64 %call136), !dbg !141
  %out_stmts138 = load i64, ptr %out_stmts, align 8, !dbg !143
  %ret.ptr = inttoptr i64 %out_stmts138 to ptr, !dbg !143
  ret ptr %ret.ptr, !dbg !143
}

declare i64 @copy_expr(i64)

declare ptr @Stmt.Return(i64)

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

define internal ptr @build_poll_fn(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4, i64 %5) !dbg !144 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %fn_name, align 8, !dbg !143
  %fd = alloca ptr, align 8, !dbg !143
  store ptr %1, ptr %fd, align 8, !dbg !143
  %rewritten_body = alloca ptr, align 8, !dbg !143
  store ptr %2, ptr %rewritten_body, align 8, !dbg !143
  %await_count = alloca i64, align 8, !dbg !143
  store i64 %3, ptr %await_count, align 8, !dbg !143
  %lifted = alloca ptr, align 8, !dbg !143
  store ptr %4, ptr %lifted, align 8, !dbg !143
  %pos = alloca i64, align 8, !dbg !143
  store i64 %5, ptr %pos, align 8, !dbg !143
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %fn_name1 to i64, !dbg !150
  %call = call i64 @ast_frame_struct_name(i64 %v.i64), !dbg !150
  %frame_name = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %frame_name, align 8, !dbg !150
    #dbg_declare(ptr %frame_name, !146, !DIExpression(), !151)
  %params = alloca i64, align 8, !dbg !152
  %call2 = call i64 @List.new(), !dbg !152
  store i64 %call2, ptr %params, align 8, !dbg !152
    #dbg_declare(ptr %params, !147, !DIExpression(), !153)
  %params3 = load i64, ptr %params, align 8, !dbg !152
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !152
  %pos4 = load i64, ptr %pos, align 8, !dbg !152
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !152
  store i64 %pos4, ptr %field5, align 8, !dbg !152
  %pos6 = load i64, ptr %pos, align 8, !dbg !152
  %call7 = call i64 @mk_ref_mut_type(i64 %call, i64 %pos6), !dbg !152
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !152
  store i64 %call7, ptr %field8, align 8, !dbg !152
  %etag = call i64 @Option.None(), !dbg !152
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !152
  store i64 %etag, ptr %field9, align 8, !dbg !152
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !152
  %call10 = call i64 @List.push(i64 %params3, i64 %struct.i64), !dbg !152
  %params11 = load i64, ptr %params, align 8, !dbg !152
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !152
  %pos14 = load i64, ptr %pos, align 8, !dbg !152
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !152
  store i64 %pos14, ptr %field15, align 8, !dbg !152
  %pos16 = load i64, ptr %pos, align 8, !dbg !152
  %call17 = call i64 @mk_named_type(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %pos16), !dbg !152
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 2, !dbg !152
  store i64 %call17, ptr %field18, align 8, !dbg !152
  %etag19 = call i64 @Option.None(), !dbg !152
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 3, !dbg !152
  store i64 %etag19, ptr %field20, align 8, !dbg !152
  %struct.i6421 = ptrtoint ptr %struct12 to i64, !dbg !152
  %call22 = call i64 @List.push(i64 %params11, i64 %struct.i6421), !dbg !152
  %rewritten_body23 = load i64, ptr %rewritten_body, align 8, !dbg !154
  %await_count24 = load i64, ptr %await_count, align 8, !dbg !154
  %lifted25 = load i64, ptr %lifted, align 8, !dbg !154
  %pos26 = load i64, ptr %pos, align 8, !dbg !154
  %a.ptr = inttoptr i64 %rewritten_body23 to ptr, !dbg !154
  %a.ptr27 = inttoptr i64 %lifted25 to ptr, !dbg !154
  %a.ptr28 = inttoptr i64 %pos26 to ptr, !dbg !154
  %call29 = call ptr @build_poll_body(ptr %a.ptr, i64 %await_count24, ptr %a.ptr27, ptr %a.ptr28), !dbg !154
  %r.nat = ptrtoint ptr %call29 to i64, !dbg !154
  %out_stmts = alloca i64, align 8, !dbg !154
  store i64 %r.nat, ptr %out_stmts, align 8, !dbg !154
    #dbg_declare(ptr %out_stmts, !148, !DIExpression(), !155)
  %struct30 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !156
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct30, i32 0, i32 0, !dbg !156
  store i64 %r.nat, ptr %field31, align 8, !dbg !156
  %pos32 = load i64, ptr %pos, align 8, !dbg !156
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct30, i32 0, i32 1, !dbg !156
  store i64 %pos32, ptr %field33, align 8, !dbg !156
  %pos34 = load i64, ptr %pos, align 8, !dbg !156
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct30, i32 0, i32 2, !dbg !156
  store i64 %pos34, ptr %field35, align 8, !dbg !156
  %struct.i6436 = ptrtoint ptr %struct30 to i64, !dbg !156
  %body_block = alloca i64, align 8, !dbg !156
  store i64 %struct.i6436, ptr %body_block, align 8, !dbg !156
    #dbg_declare(ptr %body_block, !149, !DIExpression(), !157)
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !158
  %fd38 = load i64, ptr %fd, align 8, !dbg !158
  %s.ptr = inttoptr i64 %fd38 to ptr, !dbg !158
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %is_pub = load i64, ptr %field39, align 8, !dbg !158
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !158
  store i64 %is_pub, ptr %field40, align 8, !dbg !158
  %pos41 = load i64, ptr %pos, align 8, !dbg !158
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !158
  store i64 %pos41, ptr %field42, align 8, !dbg !158
  %fn_name43 = load ptr, ptr %fn_name, align 8, !dbg !158
  %v.i6444 = ptrtoint ptr %fn_name43 to i64, !dbg !158
  %call45 = call i64 @ast_poll_fn_name(i64 %v.i6444), !dbg !158
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !158
  store i64 %call45, ptr %field46, align 8, !dbg !158
  %call47 = call i64 @List.new(), !dbg !158
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !158
  store i64 %call47, ptr %field48, align 8, !dbg !158
  %params49 = load i64, ptr %params, align 8, !dbg !158
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 4, !dbg !158
  store i64 %params49, ptr %field50, align 8, !dbg !158
  %tag = call i64 @Option.Some(), !dbg !158
  %pos51 = load i64, ptr %pos, align 8, !dbg !158
  %call52 = call i64 @mk_named_type(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %pos51), !dbg !158
  %shl = shl i64 %call52, 8, !dbg !158
  %enum = or i64 %shl, %tag, !dbg !158
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 5, !dbg !158
  store i64 %enum, ptr %field53, align 8, !dbg !158
  %call54 = call i64 @List.new(), !dbg !158
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 6, !dbg !158
  store i64 %call54, ptr %field55, align 8, !dbg !158
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 7, !dbg !158
  store i64 1, ptr %field56, align 8, !dbg !158
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 8, !dbg !158
  store i64 %struct.i6436, ptr %field57, align 8, !dbg !158
  %tag58 = call i64 @Option.Some(), !dbg !158
  %shl59 = shl i64 %struct.i6436, 8, !dbg !158
  %enum60 = or i64 %shl59, %tag58, !dbg !158
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 9, !dbg !158
  store i64 %enum60, ptr %field61, align 8, !dbg !158
  %etag62 = call i64 @Option.None(), !dbg !158
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 10, !dbg !158
  store i64 %etag62, ptr %field63, align 8, !dbg !158
  %call64 = call i64 @List.new(), !dbg !158
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 11, !dbg !158
  store i64 %call64, ptr %field65, align 8, !dbg !158
  %struct.i6466 = ptrtoint ptr %struct37 to i64, !dbg !158
  %enum.ptr = call ptr @Decl.Fn(i64 %struct.i6466), !dbg !158
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !158
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !158
  ret ptr %ret.ptr, !dbg !158
}

declare i64 @mk_ref_mut_type(i64, i64)

declare i64 @ast_poll_fn_name(i64)

define void @run_async_synth(ptr %0) !dbg !159 {
entry:
  %decls = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %decls, align 8, !dbg !158
  %snapshot = alloca i64, align 8, !dbg !172
  %call = call i64 @List.new(), !dbg !172
  store i64 %call, ptr %snapshot, align 8, !dbg !172
    #dbg_declare(ptr %snapshot, !161, !DIExpression(), !173)
  %decls1 = load i64, ptr %decls, align 8, !dbg !174
  %len = call i64 @List.len(i64 %decls1), !dbg !174
  %__iter_i = alloca i64, align 8, !dbg !174
  %d = alloca i64, align 8, !dbg !174
  store i64 0, ptr %__iter_i, align 8, !dbg !174
  br label %iter.cond, !dbg !174

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !174
  %cmp = icmp slt i64 %i, %len, !dbg !174
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !174

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !174
  %elem = call i64 @List.__index(i64 %decls1, i64 %i.cur), !dbg !174
  store i64 %elem, ptr %d, align 8, !dbg !174
  %snapshot2 = load i64, ptr %snapshot, align 8, !dbg !174
  %d3 = load ptr, ptr %d, align 8, !dbg !174
  %v.i64 = ptrtoint ptr %d3 to i64, !dbg !174
  %call4 = call i64 @List.push(i64 %snapshot2, i64 %v.i64), !dbg !174
  br label %iter.inc, !dbg !174

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !174
  %i.next = add i64 %i.inc, 1, !dbg !174
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !174
  br label %iter.cond, !dbg !174

iter.end:                                         ; preds = %iter.cond
  %decls5 = load i64, ptr %decls, align 8, !dbg !174
  %call6 = call i64 @List.clear(i64 %decls5), !dbg !174
  %snapshot7 = load i64, ptr %snapshot, align 8, !dbg !175
  %call8 = call i64 @collect_async_names(i64 %snapshot7), !dbg !175
  %async_names = alloca i64, align 8, !dbg !175
  store i64 %call8, ptr %async_names, align 8, !dbg !175
    #dbg_declare(ptr %async_names, !162, !DIExpression(), !176)
  %snapshot9 = load i64, ptr %snapshot, align 8, !dbg !177
  %len10 = call i64 @List.len(i64 %snapshot9), !dbg !177
  %__iter_i11 = alloca i64, align 8, !dbg !177
  %d12 = alloca i64, align 8, !dbg !177
  store i64 0, ptr %__iter_i11, align 8, !dbg !177
  br label %iter.cond13, !dbg !177

iter.cond13:                                      ; preds = %iter.inc15, %iter.end
  %i17 = load i64, ptr %__iter_i11, align 8, !dbg !177
  %cmp18 = icmp slt i64 %i17, %len10, !dbg !177
  br i1 %cmp18, label %iter.body14, label %iter.end16, !dbg !177

iter.body14:                                      ; preds = %iter.cond13
  %i.cur19 = load i64, ptr %__iter_i11, align 8, !dbg !177
  %elem20 = call i64 @List.__index(i64 %snapshot9, i64 %i.cur19), !dbg !177
  store i64 %elem20, ptr %d12, align 8, !dbg !177
  %d21 = load i64, ptr %d12, align 8, !dbg !177
  %match.res = alloca i64, align 8, !dbg !177
  store i64 0, ptr %match.res, align 8, !dbg !177
  %is.null = icmp eq i64 %d21, 0, !dbg !177
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !177

iter.inc15:                                       ; preds = %match.end, %then65, %then
  %i.inc134 = load i64, ptr %__iter_i11, align 8, !dbg !178
  %i.next135 = add i64 %i.inc134, 1, !dbg !178
  store i64 %i.next135, ptr %__iter_i11, align 8, !dbg !178
  br label %iter.cond13, !dbg !178

iter.end16:                                       ; preds = %iter.cond13
  ret void, !dbg !179

tag.gep:                                          ; preds = %iter.body14
  %subj.ptr = inttoptr i64 %d21 to ptr, !dbg !177
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !177
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !177
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !177
  br label %tag.done, !dbg !177

tag.null:                                         ; preds = %iter.body14
  %tag.mask = and i64 %d21, 255, !dbg !177
  br label %tag.done, !dbg !177

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !177
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !177
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !177
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !177
  %ctag = zext i8 %ctag.i8 to i64, !dbg !177
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !177
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !177

match.end:                                        ; preds = %match.arm129, %match.end81
  %match.val133 = load i64, ptr %match.res, align 8, !dbg !178
  br label %iter.inc15, !dbg !178

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %d21 to ptr, !dbg !177
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !177
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !177
  %call22 = call i64 @is_async_fn(i64 %payload), !dbg !177
  %cond = trunc i64 %call22 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

match.next:                                       ; preds = %tag.done
  br label %match.arm129, !dbg !178

then:                                             ; preds = %match.arm
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !180
  %name = load i64, ptr %field, align 8, !dbg !180
  %fn_name = alloca i64, align 8, !dbg !180
  store i64 %name, ptr %fn_name, align 8, !dbg !180
    #dbg_declare(ptr %fn_name, !163, !DIExpression(), !181)
  %s.ptr23 = inttoptr i64 %payload to ptr, !dbg !182
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !182
  %pos = load i64, ptr %field24, align 8, !dbg !182
  %pos25 = alloca i64, align 8, !dbg !182
  store i64 %pos, ptr %pos25, align 8, !dbg !182
    #dbg_declare(ptr %pos25, !164, !DIExpression(), !183)
  %call26 = call i64 @collect_param_names(i64 %payload), !dbg !184
  %params = alloca i64, align 8, !dbg !184
  store i64 %call26, ptr %params, align 8, !dbg !184
    #dbg_declare(ptr %params, !165, !DIExpression(), !185)
  %s.ptr27 = inttoptr i64 %payload to ptr, !dbg !186
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 8, !dbg !186
  %body_block = load i64, ptr %field28, align 8, !dbg !186
  %call29 = call i64 @compute_lifted_locals(i64 %body_block), !dbg !186
  %lifted = alloca i64, align 8, !dbg !186
  store i64 %call29, ptr %lifted, align 8, !dbg !186
    #dbg_declare(ptr %lifted, !166, !DIExpression(), !187)
  %s.ptr30 = inttoptr i64 %payload to ptr, !dbg !188
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 8, !dbg !188
  %body_block32 = load i64, ptr %field31, align 8, !dbg !188
  %call33 = call i64 @count_awaits_top_level(i64 %body_block32), !dbg !188
  %await_count = alloca i64, align 8, !dbg !188
  store i64 %call33, ptr %await_count, align 8, !dbg !188
    #dbg_declare(ptr %await_count, !167, !DIExpression(), !189)
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !190
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 8, !dbg !190
  %body_block36 = load i64, ptr %field35, align 8, !dbg !190
  %call37 = call i64 @rewrite_block(i64 %body_block36, i64 %call26, i64 %call29, i64 %call8), !dbg !190
  %rewritten = alloca i64, align 8, !dbg !190
  store i64 %call37, ptr %rewritten, align 8, !dbg !190
    #dbg_declare(ptr %rewritten, !168, !DIExpression(), !191)
  %decls38 = load i64, ptr %decls, align 8, !dbg !190
  %s.ptr39 = inttoptr i64 %payload to ptr, !dbg !190
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !190
  %is_pub = load i64, ptr %field40, align 8, !dbg !190
  %a.ptr = inttoptr i64 %name to ptr, !dbg !190
  %a.ptr41 = inttoptr i64 %payload to ptr, !dbg !190
  %a.ptr42 = inttoptr i64 %call29 to ptr, !dbg !190
  %a.i1 = trunc i64 %is_pub to i1, !dbg !190
  %a.ptr43 = inttoptr i64 %pos to ptr, !dbg !190
  %call44 = call ptr @build_frame_struct(ptr %a.ptr, ptr %a.ptr41, i64 %call33, ptr %a.ptr42, i1 %a.i1, ptr %a.ptr43), !dbg !190
  %r.nat = ptrtoint ptr %call44 to i64, !dbg !190
  %call45 = call i64 @List.push(i64 %decls38, i64 %r.nat), !dbg !190
  %decls46 = load i64, ptr %decls, align 8, !dbg !190
  %a.ptr47 = inttoptr i64 %name to ptr, !dbg !190
  %a.ptr48 = inttoptr i64 %payload to ptr, !dbg !190
  %a.ptr49 = inttoptr i64 %call29 to ptr, !dbg !190
  %a.ptr50 = inttoptr i64 %pos to ptr, !dbg !190
  %call51 = call ptr @build_ctor_fn(ptr %a.ptr47, ptr %a.ptr48, i64 %call33, ptr %a.ptr49, ptr %a.ptr50), !dbg !190
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !190
  %call53 = call i64 @List.push(i64 %decls46, i64 %r.nat52), !dbg !190
  %decls54 = load i64, ptr %decls, align 8, !dbg !190
  %a.ptr55 = inttoptr i64 %name to ptr, !dbg !190
  %a.ptr56 = inttoptr i64 %payload to ptr, !dbg !190
  %a.ptr57 = inttoptr i64 %call37 to ptr, !dbg !190
  %a.ptr58 = inttoptr i64 %call29 to ptr, !dbg !190
  %a.ptr59 = inttoptr i64 %pos to ptr, !dbg !190
  %call60 = call ptr @build_poll_fn(ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57, i64 %call33, ptr %a.ptr58, ptr %a.ptr59), !dbg !190
  %r.nat61 = ptrtoint ptr %call60 to i64, !dbg !190
  %call62 = call i64 @List.push(i64 %decls54, i64 %r.nat61), !dbg !190
  br label %iter.inc15, !dbg !192

else:                                             ; preds = %match.arm
  br label %merge, !dbg !192

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !192
  %call63 = call i64 @List.len(i64 %call8), !dbg !192
  %eq = icmp eq i64 %call63, 0, !dbg !192
  %eq.i64 = zext i1 %eq to i64, !dbg !192
  %cond64 = trunc i64 %eq.i64 to i1, !dbg !192
  br i1 %cond64, label %then65, label %else66, !dbg !192

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !192

then65:                                           ; preds = %merge
  %decls68 = load i64, ptr %decls, align 8, !dbg !192
  %d69 = load i64, ptr %d12, align 8, !dbg !192
  %call70 = call i64 @List.push(i64 %decls68, i64 %d69), !dbg !192
  br label %iter.inc15, !dbg !193

else66:                                           ; preds = %merge
  br label %merge67, !dbg !193

merge67:                                          ; preds = %else66, %post.cont71
  %ifval72 = phi i64 [ 0, %post.cont71 ], [ 0, %else66 ], !dbg !193
  %s.ptr73 = inttoptr i64 %payload to ptr, !dbg !194
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 8, !dbg !194
  %body_block75 = load i64, ptr %field74, align 8, !dbg !194
  %call76 = call i64 @rewrite_sync_block(i64 %body_block75, i64 %call8), !dbg !194
  %sync_body = alloca i64, align 8, !dbg !194
  store i64 %call76, ptr %sync_body, align 8, !dbg !194
    #dbg_declare(ptr %sync_body, !169, !DIExpression(), !195)
  %new_body_opt = alloca i64, align 8, !dbg !196
  %etag = call i64 @Option.None(), !dbg !196
  store i64 %etag, ptr %new_body_opt, align 8, !dbg !196
    #dbg_declare(ptr %new_body_opt, !170, !DIExpression(), !197)
  %s.ptr77 = inttoptr i64 %payload to ptr, !dbg !196
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 9, !dbg !196
  %body = load i64, ptr %field78, align 8, !dbg !196
  %match.res79 = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res79, align 8, !dbg !196
  %tag80 = and i64 %body, 255, !dbg !196
  %tag.val = call i64 @Option.Some(), !dbg !196
  %match.cmp83 = icmp eq i64 %tag80, %tag.val, !dbg !196
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !196

post.cont71:                                      ; No predecessors!
  br label %merge67, !dbg !193

match.end81:                                      ; preds = %match.arm87, %match.next84, %match.arm82
  %match.val = load i64, ptr %match.res79, align 8, !dbg !198
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !178
  %s.ptr90 = inttoptr i64 %payload to ptr, !dbg !178
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !178
  %is_pub92 = load i64, ptr %field91, align 8, !dbg !178
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !178
  store i64 %is_pub92, ptr %field93, align 8, !dbg !178
  %s.ptr94 = inttoptr i64 %payload to ptr, !dbg !178
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !178
  %pos96 = load i64, ptr %field95, align 8, !dbg !178
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !178
  store i64 %pos96, ptr %field97, align 8, !dbg !178
  %s.ptr98 = inttoptr i64 %payload to ptr, !dbg !178
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !178
  %name100 = load i64, ptr %field99, align 8, !dbg !178
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !178
  store i64 %name100, ptr %field101, align 8, !dbg !178
  %s.ptr102 = inttoptr i64 %payload to ptr, !dbg !178
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 3, !dbg !178
  %type_params = load i64, ptr %field103, align 8, !dbg !178
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !178
  store i64 %type_params, ptr %field104, align 8, !dbg !178
  %s.ptr105 = inttoptr i64 %payload to ptr, !dbg !178
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 4, !dbg !178
  %params107 = load i64, ptr %field106, align 8, !dbg !178
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !178
  store i64 %params107, ptr %field108, align 8, !dbg !178
  %s.ptr109 = inttoptr i64 %payload to ptr, !dbg !178
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 5, !dbg !178
  %ret_type = load i64, ptr %field110, align 8, !dbg !178
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !178
  store i64 %ret_type, ptr %field111, align 8, !dbg !178
  %s.ptr112 = inttoptr i64 %payload to ptr, !dbg !178
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 6, !dbg !178
  %where_clauses = load i64, ptr %field113, align 8, !dbg !178
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !178
  store i64 %where_clauses, ptr %field114, align 8, !dbg !178
  %s.ptr115 = inttoptr i64 %payload to ptr, !dbg !178
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 7, !dbg !178
  %has_body = load i64, ptr %field116, align 8, !dbg !178
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !178
  store i64 %has_body, ptr %field117, align 8, !dbg !178
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !178
  store i64 %call76, ptr %field118, align 8, !dbg !178
  %new_body_opt119 = load i64, ptr %new_body_opt, align 8, !dbg !178
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !178
  store i64 %new_body_opt119, ptr %field120, align 8, !dbg !178
  %s.ptr121 = inttoptr i64 %payload to ptr, !dbg !178
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 10, !dbg !178
  %effect = load i64, ptr %field122, align 8, !dbg !178
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !178
  store i64 %effect, ptr %field123, align 8, !dbg !178
  %s.ptr124 = inttoptr i64 %payload to ptr, !dbg !178
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 11, !dbg !178
  %annotations = load i64, ptr %field125, align 8, !dbg !178
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !178
  store i64 %annotations, ptr %field126, align 8, !dbg !178
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !178
  %new_fd = alloca i64, align 8, !dbg !178
  store i64 %struct.i64, ptr %new_fd, align 8, !dbg !178
    #dbg_declare(ptr %new_fd, !171, !DIExpression(), !199)
  %decls127 = load i64, ptr %decls, align 8, !dbg !178
  %enum.ptr = call ptr @Decl.Fn(i64 %struct.i64), !dbg !178
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !178
  %call128 = call i64 @List.push(i64 %decls127, i64 %enum.i64), !dbg !178
  store i64 %call128, ptr %match.res, align 8, !dbg !178
  br label %match.end, !dbg !178

match.arm82:                                      ; preds = %merge67
  %payload85 = ashr i64 %body, 8, !dbg !196
  %tag86 = call i64 @Option.Some(), !dbg !198
  %shl = shl i64 %call76, 8, !dbg !198
  %enum = or i64 %shl, %tag86, !dbg !198
  store i64 %enum, ptr %new_body_opt, align 8, !dbg !198
  store i64 %enum, ptr %match.res79, align 8, !dbg !198
  br label %match.end81, !dbg !198

match.next84:                                     ; preds = %merge67
  %tag.val88 = call i64 @Option.None(), !dbg !198
  %match.cmp89 = icmp eq i64 %tag80, %tag.val88, !dbg !198
  br i1 %match.cmp89, label %match.arm87, label %match.end81, !dbg !198

match.arm87:                                      ; preds = %match.next84
  br label %match.end81, !dbg !198

match.arm129:                                     ; preds = %match.next
  %decls130 = load i64, ptr %decls, align 8, !dbg !178
  %d131 = load i64, ptr %d12, align 8, !dbg !178
  %call132 = call i64 @List.push(i64 %decls130, i64 %d131), !dbg !178
  store i64 %call132, ptr %match.res, align 8, !dbg !178
  br label %match.end, !dbg !178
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
!12 = !DILocation(line: 43, scope: !2)
!13 = !DILocation(line: 48, column: 5, scope: !2)
!14 = !DILocation(line: 49, column: 9, scope: !2)
!15 = !DILocation(line: 49, scope: !2)
!16 = !DILocation(line: 50, column: 9, scope: !2)
!17 = !DILocation(line: 50, scope: !2)
!18 = !DILocation(line: 54, column: 5, scope: !2)
!19 = !DILocation(line: 54, scope: !2)
!20 = !DILocation(line: 55, column: 5, scope: !2)
!21 = !DILocation(line: 57, column: 11, scope: !2)
!22 = !DILocation(line: 59, column: 5, scope: !2)
!23 = !DILocation(line: 64, column: 5, scope: !2)
!24 = distinct !DISubprogram(name: "build_ctor_fn", linkageName: "build_ctor_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28, !29, !30, !31, !32, !33, !34}
!26 = !DILocalVariable(name: "frame_name", scope: !24, file: !1, line: 77, type: !7)
!27 = !DILocalVariable(name: "params", scope: !24, file: !1, line: 80, type: !7)
!28 = !DILocalVariable(name: "field_inits", scope: !24, file: !1, line: 90, type: !7)
!29 = !DILocalVariable(name: "pname", scope: !24, file: !1, line: 97, type: !7)
!30 = !DILocalVariable(name: "ppos", scope: !24, file: !1, line: 98, type: !7)
!31 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 103, type: !7)
!32 = !DILocalVariable(name: "struct_lit", scope: !24, file: !1, line: 114, type: !7)
!33 = !DILocalVariable(name: "stmts", scope: !24, file: !1, line: 123, type: !7)
!34 = !DILocalVariable(name: "body_block", scope: !24, file: !1, line: 125, type: !7)
!35 = !DILocation(line: 77, column: 5, scope: !24)
!36 = !DILocation(line: 77, scope: !24)
!37 = !DILocation(line: 80, column: 5, scope: !24)
!38 = !DILocation(line: 80, scope: !24)
!39 = !DILocation(line: 81, column: 5, scope: !24)
!40 = !DILocation(line: 90, column: 5, scope: !24)
!41 = !DILocation(line: 90, scope: !24)
!42 = !DILocation(line: 96, column: 5, scope: !24)
!43 = !DILocation(line: 97, column: 9, scope: !24)
!44 = !DILocation(line: 97, scope: !24)
!45 = !DILocation(line: 98, column: 9, scope: !24)
!46 = !DILocation(line: 98, scope: !24)
!47 = !DILocation(line: 103, column: 5, scope: !24)
!48 = !DILocation(line: 103, scope: !24)
!49 = !DILocation(line: 104, column: 5, scope: !24)
!50 = !DILocation(line: 107, column: 11, scope: !24)
!51 = !DILocation(line: 109, column: 5, scope: !24)
!52 = !DILocation(line: 114, column: 5, scope: !24)
!53 = !DILocation(line: 114, scope: !24)
!54 = !DILocation(line: 123, column: 5, scope: !24)
!55 = !DILocation(line: 123, scope: !24)
!56 = !DILocation(line: 125, column: 5, scope: !24)
!57 = !DILocation(line: 125, scope: !24)
!58 = !DILocation(line: 127, column: 5, scope: !24)
!59 = distinct !DISubprogram(name: "emit_await_boundary", linkageName: "emit_await_boundary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = distinct !DISubprogram(name: "emit_await_resume", linkageName: "emit_await_resume", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69}
!62 = !DILocalVariable(name: "pr_name", scope: !60, file: !1, line: 160, type: !7)
!63 = !DILocalVariable(name: "mp_args", scope: !60, file: !1, line: 161, type: !7)
!64 = !DILocalVariable(name: "pip_args", scope: !60, file: !1, line: 166, type: !7)
!65 = !DILocalVariable(name: "pip_call", scope: !60, file: !1, line: 168, type: !7)
!66 = !DILocalVariable(name: "pending_check", scope: !60, file: !1, line: 169, type: !7)
!67 = !DILocalVariable(name: "ret_stmts", scope: !60, file: !1, line: 171, type: !7)
!68 = !DILocalVariable(name: "prv_args", scope: !60, file: !1, line: 176, type: !7)
!69 = !DILocalVariable(name: "prv_call", scope: !60, file: !1, line: 178, type: !7)
!70 = !DILocation(line: 160, column: 5, scope: !60)
!71 = !DILocation(line: 160, scope: !60)
!72 = !DILocation(line: 161, column: 5, scope: !60)
!73 = !DILocation(line: 161, scope: !60)
!74 = !DILocation(line: 166, column: 5, scope: !60)
!75 = !DILocation(line: 166, scope: !60)
!76 = !DILocation(line: 168, column: 5, scope: !60)
!77 = !DILocation(line: 168, scope: !60)
!78 = !DILocation(line: 169, column: 5, scope: !60)
!79 = !DILocation(line: 169, scope: !60)
!80 = !DILocation(line: 171, column: 5, scope: !60)
!81 = !DILocation(line: 171, scope: !60)
!82 = !DILocation(line: 176, column: 5, scope: !60)
!83 = !DILocation(line: 176, scope: !60)
!84 = !DILocation(line: 178, column: 5, scope: !60)
!85 = !DILocation(line: 178, scope: !60)
!86 = !DILocation(line: 184, column: 9, scope: !60)
!87 = !DILocation(line: 188, column: 9, scope: !60)
!88 = !DILocation(line: 198, column: 9, scope: !60)
!89 = distinct !DISubprogram(name: "emit_return_finish", linkageName: "emit_return_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92}
!91 = !DILocalVariable(name: "smf_args", scope: !89, file: !1, line: 207, type: !7)
!92 = !DILocalVariable(name: "pr_args", scope: !89, file: !1, line: 218, type: !7)
!93 = !DILocation(line: 207, column: 5, scope: !89)
!94 = !DILocation(line: 207, scope: !89)
!95 = !DILocation(line: 218, column: 5, scope: !89)
!96 = !DILocation(line: 218, scope: !89)
!97 = distinct !DISubprogram(name: "classify_await_stmt", linkageName: "classify_await_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101}
!99 = !DILocalVariable(name: "val", scope: !97, file: !1, line: 239, type: !7)
!100 = !DILocalVariable(name: "vopt", scope: !97, file: !1, line: 255, type: !7)
!101 = !DILocalVariable(name: "ee", scope: !97, file: !1, line: 276, type: !7)
!102 = !DILocation(line: 291, column: 16, scope: !97)
!103 = !DILocation(line: 239, column: 13, scope: !97)
!104 = !DILocation(line: 239, scope: !97)
!105 = !DILocation(line: 251, column: 34, scope: !97)
!106 = !DILocation(line: 242, column: 21, scope: !97)
!107 = !DILocation(line: 255, column: 13, scope: !97)
!108 = !DILocation(line: 255, scope: !97)
!109 = !DILocation(line: 272, column: 34, scope: !97)
!110 = !DILocation(line: 269, column: 42, scope: !97)
!111 = !DILocation(line: 260, column: 29, scope: !97)
!112 = !DILocation(line: 276, column: 13, scope: !97)
!113 = !DILocation(line: 276, scope: !97)
!114 = !DILocation(line: 288, column: 34, scope: !97)
!115 = !DILocation(line: 279, column: 21, scope: !97)
!116 = distinct !DISubprogram(name: "build_poll_body", linkageName: "build_poll_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119, !120, !121, !122, !123, !124}
!118 = !DILocalVariable(name: "out_stmts", scope: !116, file: !1, line: 301, type: !7)
!119 = !DILocalVariable(name: "cur_seg", scope: !116, file: !1, line: 302, type: !7)
!120 = !DILocalVariable(name: "cur_k", scope: !116, file: !1, line: 303, type: !7)
!121 = !DILocalVariable(name: "inner", scope: !116, file: !1, line: 323, type: !7)
!122 = !DILocalVariable(name: "cond_k", scope: !116, file: !1, line: 325, type: !7)
!123 = !DILocalVariable(name: "rv2", scope: !116, file: !1, line: 342, type: !7)
!124 = !DILocalVariable(name: "cond_last", scope: !116, file: !1, line: 360, type: !7)
!125 = !DILocation(line: 301, column: 5, scope: !116)
!126 = !DILocation(line: 301, scope: !116)
!127 = !DILocation(line: 302, column: 5, scope: !116)
!128 = !DILocation(line: 302, scope: !116)
!129 = !DILocation(line: 303, column: 5, scope: !116)
!130 = !DILocation(line: 303, scope: !116)
!131 = !DILocation(line: 305, column: 5, scope: !116)
!132 = !DILocation(line: 342, column: 25, scope: !116)
!133 = !DILocation(line: 333, column: 17, scope: !116)
!134 = !DILocation(line: 323, column: 17, scope: !116)
!135 = !DILocation(line: 323, scope: !116)
!136 = !DILocation(line: 325, column: 17, scope: !116)
!137 = !DILocation(line: 325, scope: !116)
!138 = !DILocation(line: 329, column: 25, scope: !116)
!139 = !DILocation(line: 330, column: 23, scope: !116)
!140 = !DILocation(line: 342, scope: !116)
!141 = !DILocation(line: 360, column: 9, scope: !116)
!142 = !DILocation(line: 360, scope: !116)
!143 = !DILocation(line: 368, column: 5, scope: !116)
!144 = distinct !DISubprogram(name: "build_poll_fn", linkageName: "build_poll_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146, !147, !148, !149}
!146 = !DILocalVariable(name: "frame_name", scope: !144, file: !1, line: 373, type: !7)
!147 = !DILocalVariable(name: "params", scope: !144, file: !1, line: 375, type: !7)
!148 = !DILocalVariable(name: "out_stmts", scope: !144, file: !1, line: 387, type: !7)
!149 = !DILocalVariable(name: "body_block", scope: !144, file: !1, line: 388, type: !7)
!150 = !DILocation(line: 373, column: 5, scope: !144)
!151 = !DILocation(line: 373, scope: !144)
!152 = !DILocation(line: 375, column: 5, scope: !144)
!153 = !DILocation(line: 375, scope: !144)
!154 = !DILocation(line: 387, column: 5, scope: !144)
!155 = !DILocation(line: 387, scope: !144)
!156 = !DILocation(line: 388, column: 5, scope: !144)
!157 = !DILocation(line: 388, scope: !144)
!158 = !DILocation(line: 390, column: 5, scope: !144)
!159 = distinct !DISubprogram(name: "run_async_synth", linkageName: "run_async_synth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171}
!161 = !DILocalVariable(name: "snapshot", scope: !159, file: !1, line: 411, type: !7)
!162 = !DILocalVariable(name: "async_names", scope: !159, file: !1, line: 417, type: !7)
!163 = !DILocalVariable(name: "fn_name", scope: !159, file: !1, line: 423, type: !7)
!164 = !DILocalVariable(name: "pos", scope: !159, file: !1, line: 424, type: !7)
!165 = !DILocalVariable(name: "params", scope: !159, file: !1, line: 425, type: !7)
!166 = !DILocalVariable(name: "lifted", scope: !159, file: !1, line: 426, type: !7)
!167 = !DILocalVariable(name: "await_count", scope: !159, file: !1, line: 427, type: !7)
!168 = !DILocalVariable(name: "rewritten", scope: !159, file: !1, line: 428, type: !7)
!169 = !DILocalVariable(name: "sync_body", scope: !159, file: !1, line: 449, type: !7)
!170 = !DILocalVariable(name: "new_body_opt", scope: !159, file: !1, line: 450, type: !7)
!171 = !DILocalVariable(name: "new_fd", scope: !159, file: !1, line: 455, type: !7)
!172 = !DILocation(line: 411, column: 5, scope: !159)
!173 = !DILocation(line: 411, scope: !159)
!174 = !DILocation(line: 412, column: 5, scope: !159)
!175 = !DILocation(line: 417, column: 5, scope: !159)
!176 = !DILocation(line: 417, scope: !159)
!177 = !DILocation(line: 419, column: 5, scope: !159)
!178 = !DILocation(line: 455, column: 17, scope: !159)
!179 = !DILocation(line: 474, column: 5, scope: !159)
!180 = !DILocation(line: 423, column: 21, scope: !159)
!181 = !DILocation(line: 423, scope: !159)
!182 = !DILocation(line: 424, column: 21, scope: !159)
!183 = !DILocation(line: 424, scope: !159)
!184 = !DILocation(line: 425, column: 21, scope: !159)
!185 = !DILocation(line: 425, scope: !159)
!186 = !DILocation(line: 426, column: 21, scope: !159)
!187 = !DILocation(line: 426, scope: !159)
!188 = !DILocation(line: 427, column: 21, scope: !159)
!189 = !DILocation(line: 427, scope: !159)
!190 = !DILocation(line: 428, column: 21, scope: !159)
!191 = !DILocation(line: 428, scope: !159)
!192 = !DILocation(line: 437, column: 21, scope: !159)
!193 = !DILocation(line: 447, column: 21, scope: !159)
!194 = !DILocation(line: 449, column: 17, scope: !159)
!195 = !DILocation(line: 449, scope: !159)
!196 = !DILocation(line: 450, column: 17, scope: !159)
!197 = !DILocation(line: 450, scope: !159)
!198 = !DILocation(line: 452, column: 54, scope: !159)
!199 = !DILocation(line: 455, scope: !159)

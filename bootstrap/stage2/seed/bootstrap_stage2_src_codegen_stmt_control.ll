; ModuleID = 'bootstrap/stage2/src/codegen/stmt_control.vl'
source_filename = "bootstrap/stage2/src/codegen/stmt_control.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"for.cond\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"for.body\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"for.inc\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"for.end\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cmp\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.cur\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"i.next\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"List.len\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlen\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.13 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"__iter_i\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"iter.cond\00" }>
@.vstr.15 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"iter.body\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iter.inc\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iter.end\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cmp\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.cur\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"List.__index\00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"elem\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"elem\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"i.inc\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"i.next\00" }>
@.vstr.27 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while.cond\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while.body\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"while.end\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"cond\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop.body\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"loop.end\00" }>
@.vstr.33 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"post.break\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"post.cont\00" }>
@.vstr.35 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"defer: only 0-1 args supported, skipping\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"defer: method with extra args not supported, skipping\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"d.recv\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.41 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"defer: only 0-1 args supported, skipping\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"d.arg\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"rv.ptr\00" }>
@.vstr.44 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"ed.tag.i8\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ed.tag\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"errtag\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"iserr\00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ed.run\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ed.skip\00" }>
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"d.ld\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"d.call\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMBuildZExt(i64, i64, i64, ptr)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @byte_at(ptr, i64)

declare i64 @LLVMBuildAlloca(i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, ptr)

declare i64 @LLVMBuildSub(i64, i64, i64, ptr)

declare i64 @LLVMBuildMul(i64, i64, i64, ptr)

declare i64 @LLVMBuildSDiv(i64, i64, i64, ptr)

declare i64 @LLVMBuildSRem(i64, i64, i64, ptr)

declare i64 @LLVMBuildAnd(i64, i64, i64, ptr)

declare i64 @LLVMBuildOr(i64, i64, i64, ptr)

declare i64 @LLVMBuildXor(i64, i64, i64, ptr)

declare i64 @LLVMBuildShl(i64, i64, i64, ptr)

declare i64 @LLVMBuildAShr(i64, i64, i64, ptr)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildTrunc(i64, i64, i64, ptr)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @abi_is_typed()

declare ptr @abi_get_fn_ret()

declare i64 @i64_to_typed_ret(i64, i64, ptr, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @pos_line(i64)

declare i64 @pos_col(i64)

define i64 @codegen_for(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %s = alloca ptr, align 8
  store ptr %1, ptr %s, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !8
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !8
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !8
  %fn_val = alloca i64, align 8, !dbg !8
  store i64 %fget, ptr %fn_val, align 8, !dbg !8
    #dbg_declare(ptr %fn_val, !6, !DIExpression(), !9)
  %s2 = load i64, ptr %s, align 8, !dbg !8
  %xm.ptr3 = inttoptr i64 %s2 to ptr, !dbg !8
  %fget4 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr3), !dbg !8
  %match.res = alloca i64, align 8, !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  %tag = and i64 %fget4, 255, !dbg !8
  %tag.val = call i64 @Option.Some(), !dbg !8
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !8
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !8

match.end:                                        ; preds = %match.arm11, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  %s14 = load i64, ptr %s, align 8, !dbg !10
  %xm.ptr15 = inttoptr i64 %s14 to ptr, !dbg !10
  %fget16 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr15), !dbg !10
  %match.res17 = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res17, align 8, !dbg !10
  %tag18 = and i64 %fget16, 255, !dbg !10
  %tag.val21 = call i64 @Option.Some(), !dbg !10
  %match.cmp22 = icmp eq i64 %tag18, %tag.val21, !dbg !10
  br i1 %match.cmp22, label %match.arm20, label %match.next23, !dbg !10

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget4, 8, !dbg !8
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !10
  %s6 = load i64, ptr %s, align 8, !dbg !10
  %xm.ptr7 = inttoptr i64 %s6 to ptr, !dbg !10
  %fget8 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr7), !dbg !10
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !10
  %a.ptr9 = inttoptr i64 %payload to ptr, !dbg !10
  %a.ptr10 = inttoptr i64 %fget8 to ptr, !dbg !10
  %call = call i64 @codegen_for_range(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10), !dbg !10
  ret i64 %call, !dbg !10

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !10
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !10
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !10

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !10

match.end19:                                      ; preds = %match.arm33, %match.next23
  %match.val36 = load i64, ptr %match.res17, align 8, !dbg !11
  %s37 = load i64, ptr %s, align 8, !dbg !11
  %xm.ptr38 = inttoptr i64 %s37 to ptr, !dbg !11
  %fget39 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr38), !dbg !11
  %match.res40 = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res40, align 8, !dbg !11
  %tag41 = and i64 %fget39, 255, !dbg !11
  %tag.val44 = call i64 @Option.Some(), !dbg !11
  %match.cmp45 = icmp eq i64 %tag41, %tag.val44, !dbg !11
  br i1 %match.cmp45, label %match.arm43, label %match.next46, !dbg !11

match.arm20:                                      ; preds = %match.end
  %payload24 = ashr i64 %fget16, 8, !dbg !10
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !11
  %s26 = load i64, ptr %s, align 8, !dbg !11
  %xm.ptr27 = inttoptr i64 %s26 to ptr, !dbg !11
  %fget28 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr27), !dbg !11
  %a.ptr29 = inttoptr i64 %ctx25 to ptr, !dbg !11
  %a.ptr30 = inttoptr i64 %payload24 to ptr, !dbg !11
  %a.ptr31 = inttoptr i64 %fget28 to ptr, !dbg !11
  %call32 = call i64 @codegen_for_cond(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !11
  ret i64 %call32, !dbg !11

match.next23:                                     ; preds = %match.end
  %tag.val34 = call i64 @Option.None(), !dbg !11
  %match.cmp35 = icmp eq i64 %tag18, %tag.val34, !dbg !11
  br i1 %match.cmp35, label %match.arm33, label %match.end19, !dbg !11

match.arm33:                                      ; preds = %match.next23
  br label %match.end19, !dbg !11

match.end42:                                      ; preds = %match.arm56, %match.next46
  %match.val59 = load i64, ptr %match.res40, align 8, !dbg !12
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !13
  %s61 = load i64, ptr %s, align 8, !dbg !13
  %xm.ptr62 = inttoptr i64 %s61 to ptr, !dbg !13
  %fget63 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr62), !dbg !13
  %a.ptr64 = inttoptr i64 %ctx60 to ptr, !dbg !13
  %a.ptr65 = inttoptr i64 %fget63 to ptr, !dbg !13
  %call66 = call i64 @codegen_for_cond_infinite(ptr %a.ptr64, ptr %a.ptr65), !dbg !13
  ret i64 %call66, !dbg !13

match.arm43:                                      ; preds = %match.end19
  %payload47 = ashr i64 %fget39, 8, !dbg !11
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !12
  %s49 = load i64, ptr %s, align 8, !dbg !12
  %xm.ptr50 = inttoptr i64 %s49 to ptr, !dbg !12
  %fget51 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr50), !dbg !12
  %a.ptr52 = inttoptr i64 %ctx48 to ptr, !dbg !12
  %a.ptr53 = inttoptr i64 %payload47 to ptr, !dbg !12
  %a.ptr54 = inttoptr i64 %fget51 to ptr, !dbg !12
  %call55 = call i64 @codegen_for_iter(ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54), !dbg !12
  ret i64 %call55, !dbg !12

match.next46:                                     ; preds = %match.end19
  %tag.val57 = call i64 @Option.None(), !dbg !12
  %match.cmp58 = icmp eq i64 %tag41, %tag.val57, !dbg !12
  br i1 %match.cmp58, label %match.arm56, label %match.end42, !dbg !12

match.arm56:                                      ; preds = %match.next46
  br label %match.end42, !dbg !12
}

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @Option.Some()

define internal i64 @codegen_for_range(ptr %0, ptr %1, ptr %2) !dbg !14 {
entry:
  %ctx = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %ctx, align 8, !dbg !13
  %range = alloca ptr, align 8, !dbg !13
  store ptr %1, ptr %range, align 8, !dbg !13
  %body = alloca ptr, align 8, !dbg !13
  store ptr %2, ptr %body, align 8, !dbg !13
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !31
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !31
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !31
  %fn_val = alloca i64, align 8, !dbg !31
  store i64 %fget, ptr %fn_val, align 8, !dbg !31
    #dbg_declare(ptr %fn_val, !16, !DIExpression(), !32)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !33
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !33
  %b = alloca i64, align 8, !dbg !33
  store i64 %fget4, ptr %b, align 8, !dbg !33
    #dbg_declare(ptr %b, !17, !DIExpression(), !34)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !35
  %range6 = load i64, ptr %range, align 8, !dbg !35
  %xm.ptr7 = inttoptr i64 %range6 to ptr, !dbg !35
  %fget8 = call i64 @ForRange.__field_get_start(ptr %xm.ptr7), !dbg !35
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %fget8), !dbg !35
  %start_val = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %start_val, align 8, !dbg !35
    #dbg_declare(ptr %start_val, !18, !DIExpression(), !36)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !37
  %range10 = load i64, ptr %range, align 8, !dbg !37
  %xm.ptr11 = inttoptr i64 %range10 to ptr, !dbg !37
  %fget12 = call i64 @ForRange.__field_get_end(ptr %xm.ptr11), !dbg !37
  %call13 = call i64 @codegen_expr(i64 %ctx9, i64 %fget12), !dbg !37
  %end_val = alloca i64, align 8, !dbg !37
  store i64 %call13, ptr %end_val, align 8, !dbg !37
    #dbg_declare(ptr %end_val, !19, !DIExpression(), !38)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !39
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr15), !dbg !39
  %range17 = load i64, ptr %range, align 8, !dbg !39
  %xm.ptr18 = inttoptr i64 %range17 to ptr, !dbg !39
  %fget19 = call i64 @ForRange.__field_get_name(ptr %xm.ptr18), !dbg !39
  %a.ptr = inttoptr i64 %fget19 to ptr, !dbg !39
  %call20 = call i64 @LLVMBuildAlloca(i64 %fget4, i64 %fget16, ptr %a.ptr), !dbg !39
  %i_alloca = alloca i64, align 8, !dbg !39
  store i64 %call20, ptr %i_alloca, align 8, !dbg !39
    #dbg_declare(ptr %i_alloca, !20, !DIExpression(), !40)
  %call21 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call, i64 %call20), !dbg !39
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !41
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !41
  %fget24 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr23), !dbg !41
  %call25 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget24, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !41
  %cond_bb = alloca i64, align 8, !dbg !41
  store i64 %call25, ptr %cond_bb, align 8, !dbg !41
    #dbg_declare(ptr %cond_bb, !21, !DIExpression(), !42)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !43
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !43
  %fget28 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr27), !dbg !43
  %call29 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget28, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !43
  %body_bb = alloca i64, align 8, !dbg !43
  store i64 %call29, ptr %body_bb, align 8, !dbg !43
    #dbg_declare(ptr %body_bb, !22, !DIExpression(), !44)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !45
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !45
  %fget32 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr31), !dbg !45
  %call33 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget32, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !45
  %inc_bb = alloca i64, align 8, !dbg !45
  store i64 %call33, ptr %inc_bb, align 8, !dbg !45
    #dbg_declare(ptr %inc_bb, !23, !DIExpression(), !46)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !47
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !47
  %fget36 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr35), !dbg !47
  %call37 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget36, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %end_bb = alloca i64, align 8, !dbg !47
  store i64 %call37, ptr %end_bb, align 8, !dbg !47
    #dbg_declare(ptr %end_bb, !24, !DIExpression(), !48)
  %call38 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call25), !dbg !47
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call25), !dbg !47
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !49
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !49
  %fget41 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr40), !dbg !49
  %call42 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %fget41, i64 %call20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %i_val = alloca i64, align 8, !dbg !49
  store i64 %call42, ptr %i_val, align 8, !dbg !49
    #dbg_declare(ptr %i_val, !25, !DIExpression(), !50)
  %call43 = call i64 @LLVMBuildICmp(i64 %fget4, i64 40, i64 %call42, i64 %call13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !51
  %cmp = alloca i64, align 8, !dbg !51
  store i64 %call43, ptr %cmp, align 8, !dbg !51
    #dbg_declare(ptr %cmp, !26, !DIExpression(), !52)
  %call44 = call i64 @LLVMBuildCondBr(i64 %fget4, i64 %call43, i64 %call29, i64 %call37), !dbg !51
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call29), !dbg !51
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !51
  %call46 = call i64 @CodegenCtx.push_scope(i64 %ctx45), !dbg !51
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !51
  %range48 = load i64, ptr %range, align 8, !dbg !51
  %xm.ptr49 = inttoptr i64 %range48 to ptr, !dbg !51
  %fget50 = call i64 @ForRange.__field_get_name(ptr %xm.ptr49), !dbg !51
  %call51 = call i64 @CodegenCtx.define_sym(i64 %ctx47, i64 %fget50, i64 %call20, i64 1), !dbg !51
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !53
  %body53 = load i64, ptr %body, align 8, !dbg !53
  %call54 = call i64 @codegen_block(i64 %ctx52, i64 %body53), !dbg !53
  %_body_val = alloca i64, align 8, !dbg !53
  store i64 %call54, ptr %_body_val, align 8, !dbg !53
    #dbg_declare(ptr %_body_val, !27, !DIExpression(), !54)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !53
  %call56 = call i64 @CodegenCtx.pop_scope(i64 %ctx55), !dbg !53
  %call57 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call33), !dbg !53
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call33), !dbg !53
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !55
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !55
  %fget60 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr59), !dbg !55
  %call61 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %fget60, i64 %call20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !55
  %i_curr = alloca i64, align 8, !dbg !55
  store i64 %call61, ptr %i_curr, align 8, !dbg !55
    #dbg_declare(ptr %i_curr, !28, !DIExpression(), !56)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !57
  %fget64 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr63), !dbg !57
  %call65 = call i64 @LLVMConstInt(i64 %fget64, i64 1, i64 0), !dbg !57
  %one = alloca i64, align 8, !dbg !57
  store i64 %call65, ptr %one, align 8, !dbg !57
    #dbg_declare(ptr %one, !29, !DIExpression(), !58)
  %call66 = call i64 @LLVMBuildAdd(i64 %fget4, i64 %call61, i64 %call65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !59
  %i_next = alloca i64, align 8, !dbg !59
  store i64 %call66, ptr %i_next, align 8, !dbg !59
    #dbg_declare(ptr %i_next, !30, !DIExpression(), !60)
  %call67 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call66, i64 %call20), !dbg !59
  %call68 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call25), !dbg !59
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call37), !dbg !59
  ret i64 0, !dbg !61
}

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @Option.None()

declare i64 @ForStmt.__field_get_cond(i64)

define internal i64 @codegen_for_cond(ptr %0, ptr %1, ptr %2) !dbg !62 {
entry:
  %ctx = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %ctx, align 8, !dbg !73
  %cond = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %cond, align 8, !dbg !73
  %body = alloca ptr, align 8, !dbg !73
  store ptr %2, ptr %body, align 8, !dbg !73
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !110
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !110
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !110
  %fn_val = alloca i64, align 8, !dbg !110
  store i64 %fget, ptr %fn_val, align 8, !dbg !110
    #dbg_declare(ptr %fn_val, !64, !DIExpression(), !111)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !112
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !112
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !112
  %b = alloca i64, align 8, !dbg !112
  store i64 %fget4, ptr %b, align 8, !dbg !112
    #dbg_declare(ptr %b, !65, !DIExpression(), !113)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !114
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !114
  %fget7 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr6), !dbg !114
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %fget7, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %cond_bb = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %cond_bb, align 8, !dbg !114
    #dbg_declare(ptr %cond_bb, !66, !DIExpression(), !115)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !116
  %fget10 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr9), !dbg !116
  %call11 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget10, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %body_bb = alloca i64, align 8, !dbg !116
  store i64 %call11, ptr %body_bb, align 8, !dbg !116
    #dbg_declare(ptr %body_bb, !67, !DIExpression(), !117)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !118
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !118
  %fget14 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr13), !dbg !118
  %call15 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget14, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !118
  %end_bb = alloca i64, align 8, !dbg !118
  store i64 %call15, ptr %end_bb, align 8, !dbg !118
    #dbg_declare(ptr %end_bb, !68, !DIExpression(), !119)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !118
  %call17 = call i64 @CodegenCtx.push_loop(i64 %ctx16, i64 %call15, i64 %call), !dbg !118
  %call18 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !118
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call), !dbg !118
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !120
  %cond20 = load ptr, ptr %cond, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %cond20 to i64, !dbg !120
  %call21 = call i64 @codegen_expr(i64 %ctx19, i64 %v.i64), !dbg !120
  %cond_raw = alloca i64, align 8, !dbg !120
  store i64 %call21, ptr %cond_raw, align 8, !dbg !120
    #dbg_declare(ptr %cond_raw, !69, !DIExpression(), !121)
  %eq = icmp eq i64 %call21, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond22, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %call23 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call15), !dbg !120
  br label %merge, !dbg !120

else:                                             ; preds = %entry
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !122
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr25), !dbg !122
  %call27 = call i64 @LLVMBuildTrunc(i64 %fget4, i64 %call21, i64 %fget26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !122
  %cond_val = alloca i64, align 8, !dbg !122
  store i64 %call27, ptr %cond_val, align 8, !dbg !122
    #dbg_declare(ptr %cond_val, !70, !DIExpression(), !123)
  %call28 = call i64 @LLVMBuildCondBr(i64 %fget4, i64 %call27, i64 %call11, i64 %call15), !dbg !122
  br label %merge, !dbg !122

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ %call28, %else ], !dbg !122
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call11), !dbg !122
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !122
  %call30 = call i64 @CodegenCtx.push_scope(i64 %ctx29), !dbg !122
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !124
  %body32 = load i64, ptr %body, align 8, !dbg !124
  %call33 = call i64 @codegen_block(i64 %ctx31, i64 %body32), !dbg !124
  %_body_val = alloca i64, align 8, !dbg !124
  store i64 %call33, ptr %_body_val, align 8, !dbg !124
    #dbg_declare(ptr %_body_val, !71, !DIExpression(), !125)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !124
  %call35 = call i64 @CodegenCtx.pop_scope(i64 %ctx34), !dbg !124
  %call36 = call i64 @LLVMGetInsertBlock(i64 %fget4), !dbg !126
  %cur_bb2 = alloca i64, align 8, !dbg !126
  store i64 %call36, ptr %cur_bb2, align 8, !dbg !126
    #dbg_declare(ptr %cur_bb2, !72, !DIExpression(), !127)
  %call37 = call i64 @LLVMGetBasicBlockTerminator(i64 %call36), !dbg !126
  %eq38 = icmp eq i64 %call37, 0, !dbg !126
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !126
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !126
  br i1 %cond40, label %then41, label %else42, !dbg !126

then41:                                           ; preds = %merge
  %call44 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !126
  br label %merge43, !dbg !126

else42:                                           ; preds = %merge
  br label %merge43, !dbg !126

merge43:                                          ; preds = %else42, %then41
  %ifval45 = phi i64 [ %call44, %then41 ], [ 0, %else42 ], !dbg !126
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !126
  %call47 = call i64 @CodegenCtx.pop_loop(i64 %ctx46), !dbg !126
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call15), !dbg !126
  ret i64 0, !dbg !128
}

declare i64 @ForStmt.__field_get_iter(i64)

define internal i64 @codegen_for_iter(ptr %0, ptr %1, ptr %2) !dbg !74 {
entry:
  %ctx = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %ctx, align 8, !dbg !61
  %iter = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %iter, align 8, !dbg !61
  %body = alloca ptr, align 8, !dbg !61
  store ptr %2, ptr %body, align 8, !dbg !61
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !129
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !129
  %fn_val = alloca i64, align 8, !dbg !129
  store i64 %fget, ptr %fn_val, align 8, !dbg !129
    #dbg_declare(ptr %fn_val, !76, !DIExpression(), !130)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !131
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !131
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !131
  %b = alloca i64, align 8, !dbg !131
  store i64 %fget4, ptr %b, align 8, !dbg !131
    #dbg_declare(ptr %b, !77, !DIExpression(), !132)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !133
  %iter6 = load i64, ptr %iter, align 8, !dbg !133
  %xm.ptr7 = inttoptr i64 %iter6 to ptr, !dbg !133
  %fget8 = call i64 @ForIter.__field_get_expr(ptr %xm.ptr7), !dbg !133
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %fget8), !dbg !133
  %coll_val = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %coll_val, align 8, !dbg !133
    #dbg_declare(ptr %coll_val, !78, !DIExpression(), !134)
  %coll_is_str = alloca i64, align 8, !dbg !135
  store i64 0, ptr %coll_is_str, align 8, !dbg !135
    #dbg_declare(ptr %coll_is_str, !79, !DIExpression(), !136)
  %iter9 = load i64, ptr %iter, align 8, !dbg !135
  %xm.ptr10 = inttoptr i64 %iter9 to ptr, !dbg !135
  %fget11 = call i64 @ForIter.__field_get_expr(ptr %xm.ptr10), !dbg !135
  %match.res = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  %is.null = icmp eq i64 %fget11, 0, !dbg !135
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !135

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget11 to ptr, !dbg !135
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !135
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !135
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !135
  br label %tag.done, !dbg !135

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget11, 255, !dbg !135
  br label %tag.done, !dbg !135

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !135
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !135
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !135
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !135
  %ctag = zext i8 %ctag.i8 to i64, !dbg !135
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !135
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !135

match.end:                                        ; preds = %match.arm25, %merge, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !137
  %len_fn_name = alloca ptr, align 8, !dbg !138
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %len_fn_name, align 8, !dbg !138
    #dbg_declare(ptr %len_fn_name, !81, !DIExpression(), !139)
  %coll_is_str26 = load i64, ptr %coll_is_str, align 8, !dbg !138
  %cond27 = trunc i64 %coll_is_str26 to i1, !dbg !138
  br i1 %cond27, label %then28, label %else29, !dbg !138

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget11 to ptr, !dbg !135
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !135
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !135
  store i64 1, ptr %coll_is_str, align 8, !dbg !140
  store i64 1, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.next:                                       ; preds = %tag.done
  %ctor.ptr13 = call ptr @Expr.Ident(), !dbg !140
  %ctag.ptr14 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !140
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !140
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !140
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !140
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !140

match.arm12:                                      ; preds = %match.next
  %subj.ptr219 = inttoptr i64 %fget11 to ptr, !dbg !140
  %pay.ptr20 = getelementptr inbounds nuw %Expr, ptr %subj.ptr219, i32 0, i32 1, !dbg !140
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !140
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !141
  %call23 = call i64 @IdentExpr.__field_get_name(i64 %payload21), !dbg !141
  %call24 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx22, i64 %call23), !dbg !141
  %t = alloca i64, align 8, !dbg !141
  store i64 %call24, ptr %t, align 8, !dbg !141
    #dbg_declare(ptr %t, !80, !DIExpression(), !142)
  %streq = call i64 @str_eq(i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !141
  %cond = trunc i64 %streq to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

match.next18:                                     ; preds = %match.next
  br label %match.arm25, !dbg !137

then:                                             ; preds = %match.arm12
  store i64 1, ptr %coll_is_str, align 8, !dbg !137
  br label %merge, !dbg !137

else:                                             ; preds = %match.arm12
  br label %merge, !dbg !137

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !137
  store i64 %ifval, ptr %match.res, align 8, !dbg !137
  br label %match.end, !dbg !137

match.arm25:                                      ; preds = %match.next18
  br label %match.end, !dbg !137

then28:                                           ; preds = %match.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %len_fn_name, align 8, !dbg !143
  br label %merge30, !dbg !143

else29:                                           ; preds = %match.end
  br label %merge30, !dbg !143

merge30:                                          ; preds = %else29, %then28
  %ifval31 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), %then28 ], [ 0, %else29 ], !dbg !143
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !144
  %len_fn_name33 = load ptr, ptr %len_fn_name, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %len_fn_name33 to i64, !dbg !144
  %call34 = call i64 @stmt_get_or_declare_fn(i64 %ctx32, i64 %v.i64, i64 1), !dbg !144
  %len_fn = alloca i64, align 8, !dbg !144
  store i64 %call34, ptr %len_fn, align 8, !dbg !144
    #dbg_declare(ptr %len_fn, !82, !DIExpression(), !145)
  %len_args = alloca i64, align 8, !dbg !146
  %call35 = call i64 @List.new(), !dbg !146
  store i64 %call35, ptr %len_args, align 8, !dbg !146
    #dbg_declare(ptr %len_args, !83, !DIExpression(), !147)
  %len_args36 = load i64, ptr %len_args, align 8, !dbg !146
  %call37 = call i64 @List.push(i64 %len_args36, i64 %call), !dbg !146
  %len_val = alloca i64, align 8, !dbg !148
  store i64 0, ptr %len_val, align 8, !dbg !148
    #dbg_declare(ptr %len_val, !84, !DIExpression(), !149)
  %coll_is_str38 = load i64, ptr %coll_is_str, align 8, !dbg !148
  %and.l = trunc i64 %coll_is_str38 to i1, !dbg !148
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !148

and.rhs:                                          ; preds = %merge30
  %call39 = call i64 @abi_is_typed(), !dbg !148
  %ne = icmp ne i64 %call39, 0, !dbg !148
  %ne.i64 = zext i1 %ne to i64, !dbg !148
  %and.r = trunc i64 %ne.i64 to i1, !dbg !148
  br label %and.merge, !dbg !148

and.merge:                                        ; preds = %and.rhs, %merge30
  %and = phi i64 [ 0, %merge30 ], [ %ne.i64, %and.rhs ], !dbg !148
  %cond40 = trunc i64 %and to i1, !dbg !148
  br i1 %cond40, label %then41, label %else42, !dbg !148

then41:                                           ; preds = %and.merge
  %len_ptypes = alloca i64, align 8, !dbg !150
  %call44 = call i64 @List.new(), !dbg !150
  store i64 %call44, ptr %len_ptypes, align 8, !dbg !150
    #dbg_declare(ptr %len_ptypes, !85, !DIExpression(), !151)
  %len_ptypes45 = load i64, ptr %len_ptypes, align 8, !dbg !150
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !150
  %fget48 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr47), !dbg !150
  %call49 = call i64 @List.push(i64 %len_ptypes45, i64 %fget48), !dbg !150
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !152
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !152
  %fget52 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr51), !dbg !152
  %len_ptypes53 = load i64, ptr %len_ptypes, align 8, !dbg !152
  %call54 = call i64 @vela_make_fn_type_typed(i64 %fget52, i64 %len_ptypes53, i64 0), !dbg !152
  %typed_len_ty = alloca i64, align 8, !dbg !152
  store i64 %call54, ptr %typed_len_ty, align 8, !dbg !152
    #dbg_declare(ptr %typed_len_ty, !86, !DIExpression(), !153)
  %len_args55 = load i64, ptr %len_args, align 8, !dbg !154
  %call56 = call i64 @vela_build_call(i64 %fget4, i64 %call54, i64 %call34, i64 %len_args55, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !154
  store i64 %call56, ptr %len_val, align 8, !dbg !154
  br label %merge43, !dbg !154

else42:                                           ; preds = %and.merge
  br label %merge43, !dbg !154

merge43:                                          ; preds = %else42, %then41
  %ifval57 = phi i64 [ %call56, %then41 ], [ 0, %else42 ], !dbg !154
  %len_val58 = load i64, ptr %len_val, align 8, !dbg !154
  %eq = icmp eq i64 %len_val58, 0, !dbg !154
  %eq.i64 = zext i1 %eq to i64, !dbg !154
  %cond59 = trunc i64 %eq.i64 to i1, !dbg !154
  br i1 %cond59, label %then60, label %else61, !dbg !154

then60:                                           ; preds = %merge43
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !155
  %fget65 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr64), !dbg !155
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !155
  %fget68 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr67), !dbg !155
  %call69 = call i64 @vela_make_fn_type_i64(i64 %fget65, i64 %fget68, i64 1, i64 0), !dbg !155
  %len_ty = alloca i64, align 8, !dbg !155
  store i64 %call69, ptr %len_ty, align 8, !dbg !155
    #dbg_declare(ptr %len_ty, !87, !DIExpression(), !156)
  %len_args70 = load i64, ptr %len_args, align 8, !dbg !157
  %call71 = call i64 @vela_build_call(i64 %fget4, i64 %call69, i64 %call34, i64 %len_args70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !157
  store i64 %call71, ptr %len_val, align 8, !dbg !157
  br label %merge62, !dbg !157

else61:                                           ; preds = %merge43
  br label %merge62, !dbg !157

merge62:                                          ; preds = %else61, %then60
  %ifval72 = phi i64 [ %call71, %then60 ], [ 0, %else61 ], !dbg !157
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !158
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr74), !dbg !158
  %call76 = call i64 @LLVMBuildAlloca(i64 %fget4, i64 %fget75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !158
  %i_alloca = alloca i64, align 8, !dbg !158
  store i64 %call76, ptr %i_alloca, align 8, !dbg !158
    #dbg_declare(ptr %i_alloca, !88, !DIExpression(), !159)
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !160
  %xm.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !160
  %fget79 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr78), !dbg !160
  %iter80 = load i64, ptr %iter, align 8, !dbg !160
  %xm.ptr81 = inttoptr i64 %iter80 to ptr, !dbg !160
  %fget82 = call i64 @ForIter.__field_get_name(ptr %xm.ptr81), !dbg !160
  %a.ptr = inttoptr i64 %fget82 to ptr, !dbg !160
  %call83 = call i64 @LLVMBuildAlloca(i64 %fget4, i64 %fget79, ptr %a.ptr), !dbg !160
  %item_alloca = alloca i64, align 8, !dbg !160
  store i64 %call83, ptr %item_alloca, align 8, !dbg !160
    #dbg_declare(ptr %item_alloca, !89, !DIExpression(), !161)
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !162
  %xm.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !162
  %fget86 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr85), !dbg !162
  %call87 = call i64 @LLVMConstInt(i64 %fget86, i64 0, i64 0), !dbg !162
  %zero = alloca i64, align 8, !dbg !162
  store i64 %call87, ptr %zero, align 8, !dbg !162
    #dbg_declare(ptr %zero, !90, !DIExpression(), !163)
  %call88 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call87, i64 %call76), !dbg !162
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !164
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !164
  %fget91 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr90), !dbg !164
  %call92 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget91, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !164
  %cond_bb = alloca i64, align 8, !dbg !164
  store i64 %call92, ptr %cond_bb, align 8, !dbg !164
    #dbg_declare(ptr %cond_bb, !91, !DIExpression(), !165)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !166
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !166
  %fget95 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr94), !dbg !166
  %call96 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget95, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !166
  %body_bb = alloca i64, align 8, !dbg !166
  store i64 %call96, ptr %body_bb, align 8, !dbg !166
    #dbg_declare(ptr %body_bb, !92, !DIExpression(), !167)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !168
  %fget99 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr98), !dbg !168
  %call100 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget99, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !168
  %inc_bb = alloca i64, align 8, !dbg !168
  store i64 %call100, ptr %inc_bb, align 8, !dbg !168
    #dbg_declare(ptr %inc_bb, !93, !DIExpression(), !169)
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !170
  %fget103 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr102), !dbg !170
  %call104 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget103, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !170
  %end_bb = alloca i64, align 8, !dbg !170
  store i64 %call104, ptr %end_bb, align 8, !dbg !170
    #dbg_declare(ptr %end_bb, !94, !DIExpression(), !171)
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !170
  %call106 = call i64 @CodegenCtx.push_loop(i64 %ctx105, i64 %call104, i64 %call100), !dbg !170
  %call107 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call92), !dbg !170
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call92), !dbg !170
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !172
  %xm.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !172
  %fget110 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr109), !dbg !172
  %call111 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %fget110, i64 %call76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !172
  %i_val = alloca i64, align 8, !dbg !172
  store i64 %call111, ptr %i_val, align 8, !dbg !172
    #dbg_declare(ptr %i_val, !95, !DIExpression(), !173)
  %len_val112 = load i64, ptr %len_val, align 8, !dbg !174
  %call113 = call i64 @LLVMBuildICmp(i64 %fget4, i64 40, i64 %call111, i64 %len_val112, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !174
  %cmp = alloca i64, align 8, !dbg !174
  store i64 %call113, ptr %cmp, align 8, !dbg !174
    #dbg_declare(ptr %cmp, !96, !DIExpression(), !175)
  %call114 = call i64 @LLVMBuildCondBr(i64 %fget4, i64 %call113, i64 %call96, i64 %call104), !dbg !174
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call96), !dbg !174
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !174
  %call116 = call i64 @CodegenCtx.push_scope(i64 %ctx115), !dbg !174
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !176
  %fget119 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr118), !dbg !176
  %call120 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %fget119, i64 %call76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !176
  %i_cur = alloca i64, align 8, !dbg !176
  store i64 %call120, ptr %i_cur, align 8, !dbg !176
    #dbg_declare(ptr %i_cur, !97, !DIExpression(), !177)
  %idx_fn_name = alloca ptr, align 8, !dbg !178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %idx_fn_name, align 8, !dbg !178
    #dbg_declare(ptr %idx_fn_name, !98, !DIExpression(), !179)
  %coll_is_str121 = load i64, ptr %coll_is_str, align 8, !dbg !178
  %cond122 = trunc i64 %coll_is_str121 to i1, !dbg !178
  br i1 %cond122, label %then123, label %else124, !dbg !178

then123:                                          ; preds = %merge62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %idx_fn_name, align 8, !dbg !180
  br label %merge125, !dbg !180

else124:                                          ; preds = %merge62
  br label %merge125, !dbg !180

merge125:                                         ; preds = %else124, %then123
  %ifval126 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then123 ], [ 0, %else124 ], !dbg !180
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !181
  %idx_fn_name128 = load ptr, ptr %idx_fn_name, align 8, !dbg !181
  %v.i64129 = ptrtoint ptr %idx_fn_name128 to i64, !dbg !181
  %call130 = call i64 @stmt_get_or_declare_fn(i64 %ctx127, i64 %v.i64129, i64 2), !dbg !181
  %idx_fn = alloca i64, align 8, !dbg !181
  store i64 %call130, ptr %idx_fn, align 8, !dbg !181
    #dbg_declare(ptr %idx_fn, !99, !DIExpression(), !182)
  %idx_args = alloca i64, align 8, !dbg !183
  %call131 = call i64 @List.new(), !dbg !183
  store i64 %call131, ptr %idx_args, align 8, !dbg !183
    #dbg_declare(ptr %idx_args, !100, !DIExpression(), !184)
  %idx_args132 = load i64, ptr %idx_args, align 8, !dbg !183
  %call133 = call i64 @List.push(i64 %idx_args132, i64 %call), !dbg !183
  %idx_args134 = load i64, ptr %idx_args, align 8, !dbg !183
  %call135 = call i64 @List.push(i64 %idx_args134, i64 %call120), !dbg !183
  %elem_val = alloca i64, align 8, !dbg !185
  store i64 0, ptr %elem_val, align 8, !dbg !185
    #dbg_declare(ptr %elem_val, !101, !DIExpression(), !186)
  %coll_is_str136 = load i64, ptr %coll_is_str, align 8, !dbg !185
  %and.l137 = trunc i64 %coll_is_str136 to i1, !dbg !185
  br i1 %and.l137, label %and.rhs138, label %and.merge139, !dbg !185

and.rhs138:                                       ; preds = %merge125
  %call140 = call i64 @abi_is_typed(), !dbg !185
  %ne141 = icmp ne i64 %call140, 0, !dbg !185
  %ne.i64142 = zext i1 %ne141 to i64, !dbg !185
  %and.r143 = trunc i64 %ne.i64142 to i1, !dbg !185
  br label %and.merge139, !dbg !185

and.merge139:                                     ; preds = %and.rhs138, %merge125
  %and144 = phi i64 [ 0, %merge125 ], [ %ne.i64142, %and.rhs138 ], !dbg !185
  %cond145 = trunc i64 %and144 to i1, !dbg !185
  br i1 %cond145, label %then146, label %else147, !dbg !185

then146:                                          ; preds = %and.merge139
  %ba_ptypes = alloca i64, align 8, !dbg !187
  %call149 = call i64 @List.new(), !dbg !187
  store i64 %call149, ptr %ba_ptypes, align 8, !dbg !187
    #dbg_declare(ptr %ba_ptypes, !102, !DIExpression(), !188)
  %ba_ptypes150 = load i64, ptr %ba_ptypes, align 8, !dbg !187
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !187
  %fget153 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr152), !dbg !187
  %call154 = call i64 @List.push(i64 %ba_ptypes150, i64 %fget153), !dbg !187
  %ba_ptypes155 = load i64, ptr %ba_ptypes, align 8, !dbg !187
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !187
  %fget158 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr157), !dbg !187
  %call159 = call i64 @List.push(i64 %ba_ptypes155, i64 %fget158), !dbg !187
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !189
  %xm.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !189
  %fget162 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr161), !dbg !189
  %ba_ptypes163 = load i64, ptr %ba_ptypes, align 8, !dbg !189
  %call164 = call i64 @vela_make_fn_type_typed(i64 %fget162, i64 %ba_ptypes163, i64 0), !dbg !189
  %typed_ba_ty = alloca i64, align 8, !dbg !189
  store i64 %call164, ptr %typed_ba_ty, align 8, !dbg !189
    #dbg_declare(ptr %typed_ba_ty, !103, !DIExpression(), !190)
  %idx_args165 = load i64, ptr %idx_args, align 8, !dbg !191
  %call166 = call i64 @vela_build_call(i64 %fget4, i64 %call164, i64 %call130, i64 %idx_args165, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !191
  store i64 %call166, ptr %elem_val, align 8, !dbg !191
  br label %merge148, !dbg !191

else147:                                          ; preds = %and.merge139
  br label %merge148, !dbg !191

merge148:                                         ; preds = %else147, %then146
  %ifval167 = phi i64 [ %call166, %then146 ], [ 0, %else147 ], !dbg !191
  %elem_val168 = load i64, ptr %elem_val, align 8, !dbg !191
  %eq169 = icmp eq i64 %elem_val168, 0, !dbg !191
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !191
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !191
  br i1 %cond171, label %then172, label %else173, !dbg !191

then172:                                          ; preds = %merge148
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !192
  %xm.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !192
  %fget177 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr176), !dbg !192
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !192
  %xm.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !192
  %fget180 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr179), !dbg !192
  %call181 = call i64 @vela_make_fn_type_i64(i64 %fget177, i64 %fget180, i64 2, i64 0), !dbg !192
  %idx_ty = alloca i64, align 8, !dbg !192
  store i64 %call181, ptr %idx_ty, align 8, !dbg !192
    #dbg_declare(ptr %idx_ty, !104, !DIExpression(), !193)
  %idx_args182 = load i64, ptr %idx_args, align 8, !dbg !194
  %call183 = call i64 @vela_build_call(i64 %fget4, i64 %call181, i64 %call130, i64 %idx_args182, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !194
  store i64 %call183, ptr %elem_val, align 8, !dbg !194
  br label %merge174, !dbg !194

else173:                                          ; preds = %merge148
  br label %merge174, !dbg !194

merge174:                                         ; preds = %else173, %then172
  %ifval184 = phi i64 [ %call183, %then172 ], [ 0, %else173 ], !dbg !194
  %elem_val185 = load i64, ptr %elem_val, align 8, !dbg !194
  %call186 = call i64 @LLVMBuildStore(i64 %fget4, i64 %elem_val185, i64 %call83), !dbg !194
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !194
  %iter188 = load i64, ptr %iter, align 8, !dbg !194
  %xm.ptr189 = inttoptr i64 %iter188 to ptr, !dbg !194
  %fget190 = call i64 @ForIter.__field_get_name(ptr %xm.ptr189), !dbg !194
  %call191 = call i64 @CodegenCtx.define_sym(i64 %ctx187, i64 %fget190, i64 %call83, i64 1), !dbg !194
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !195
  %body193 = load i64, ptr %body, align 8, !dbg !195
  %call194 = call i64 @codegen_block(i64 %ctx192, i64 %body193), !dbg !195
  %_body_val = alloca i64, align 8, !dbg !195
  store i64 %call194, ptr %_body_val, align 8, !dbg !195
    #dbg_declare(ptr %_body_val, !105, !DIExpression(), !196)
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !195
  %call196 = call i64 @CodegenCtx.pop_scope(i64 %ctx195), !dbg !195
  %call197 = call i64 @LLVMGetInsertBlock(i64 %fget4), !dbg !197
  %cur_bb = alloca i64, align 8, !dbg !197
  store i64 %call197, ptr %cur_bb, align 8, !dbg !197
    #dbg_declare(ptr %cur_bb, !106, !DIExpression(), !198)
  %call198 = call i64 @LLVMGetBasicBlockTerminator(i64 %call197), !dbg !197
  %eq199 = icmp eq i64 %call198, 0, !dbg !197
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !197
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !197
  br i1 %cond201, label %then202, label %else203, !dbg !197

then202:                                          ; preds = %merge174
  %call205 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call100), !dbg !197
  br label %merge204, !dbg !197

else203:                                          ; preds = %merge174
  br label %merge204, !dbg !197

merge204:                                         ; preds = %else203, %then202
  %ifval206 = phi i64 [ %call205, %then202 ], [ 0, %else203 ], !dbg !197
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call100), !dbg !197
  %ctx207 = load i64, ptr %ctx, align 8, !dbg !199
  %xm.ptr208 = inttoptr i64 %ctx207 to ptr, !dbg !199
  %fget209 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr208), !dbg !199
  %call210 = call i64 @LLVMBuildLoad2(i64 %fget4, i64 %fget209, i64 %call76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !199
  %i_inc = alloca i64, align 8, !dbg !199
  store i64 %call210, ptr %i_inc, align 8, !dbg !199
    #dbg_declare(ptr %i_inc, !107, !DIExpression(), !200)
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr212 = inttoptr i64 %ctx211 to ptr, !dbg !201
  %fget213 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr212), !dbg !201
  %call214 = call i64 @LLVMConstInt(i64 %fget213, i64 1, i64 0), !dbg !201
  %one = alloca i64, align 8, !dbg !201
  store i64 %call214, ptr %one, align 8, !dbg !201
    #dbg_declare(ptr %one, !108, !DIExpression(), !202)
  %call215 = call i64 @LLVMBuildAdd(i64 %fget4, i64 %call210, i64 %call214, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !203
  %i_next = alloca i64, align 8, !dbg !203
  store i64 %call215, ptr %i_next, align 8, !dbg !203
    #dbg_declare(ptr %i_next, !109, !DIExpression(), !204)
  %call216 = call i64 @LLVMBuildStore(i64 %fget4, i64 %call215, i64 %call76), !dbg !203
  %call217 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call92), !dbg !203
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call104), !dbg !203
  %ctx218 = load i64, ptr %ctx, align 8, !dbg !203
  %call219 = call i64 @CodegenCtx.pop_loop(i64 %ctx218), !dbg !203
  ret i64 0, !dbg !73
}

define internal i64 @codegen_for_cond_infinite(ptr %0, ptr %1) !dbg !205 {
entry:
  %ctx = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %ctx, align 8, !dbg !128
  %body = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %body, align 8, !dbg !128
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !213
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !213
  %fget = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr), !dbg !213
  %fn_val = alloca i64, align 8, !dbg !213
  store i64 %fget, ptr %fn_val, align 8, !dbg !213
    #dbg_declare(ptr %fn_val, !207, !DIExpression(), !214)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !215
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !215
  %fget4 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr3), !dbg !215
  %b = alloca i64, align 8, !dbg !215
  store i64 %fget4, ptr %b, align 8, !dbg !215
    #dbg_declare(ptr %b, !208, !DIExpression(), !216)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !217
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !217
  %fget7 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr6), !dbg !217
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %fget7, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !217
  %body_bb = alloca i64, align 8, !dbg !217
  store i64 %call, ptr %body_bb, align 8, !dbg !217
    #dbg_declare(ptr %body_bb, !209, !DIExpression(), !218)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !219
  %fget10 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr9), !dbg !219
  %call11 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget10, i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %end_bb = alloca i64, align 8, !dbg !219
  store i64 %call11, ptr %end_bb, align 8, !dbg !219
    #dbg_declare(ptr %end_bb, !210, !DIExpression(), !220)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !219
  %call13 = call i64 @CodegenCtx.push_loop(i64 %ctx12, i64 %call11, i64 %call), !dbg !219
  %call14 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !219
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call), !dbg !219
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !219
  %call16 = call i64 @CodegenCtx.push_scope(i64 %ctx15), !dbg !219
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !221
  %body18 = load i64, ptr %body, align 8, !dbg !221
  %call19 = call i64 @codegen_block(i64 %ctx17, i64 %body18), !dbg !221
  %_val = alloca i64, align 8, !dbg !221
  store i64 %call19, ptr %_val, align 8, !dbg !221
    #dbg_declare(ptr %_val, !211, !DIExpression(), !222)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !221
  %call21 = call i64 @CodegenCtx.pop_scope(i64 %ctx20), !dbg !221
  %call22 = call i64 @LLVMGetInsertBlock(i64 %fget4), !dbg !223
  %cur_bb = alloca i64, align 8, !dbg !223
  store i64 %call22, ptr %cur_bb, align 8, !dbg !223
    #dbg_declare(ptr %cur_bb, !212, !DIExpression(), !224)
  %call23 = call i64 @LLVMGetBasicBlockTerminator(i64 %call22), !dbg !223
  %eq = icmp eq i64 %call23, 0, !dbg !223
  %eq.i64 = zext i1 %eq to i64, !dbg !223
  %cond = trunc i64 %eq.i64 to i1, !dbg !223
  br i1 %cond, label %then, label %else, !dbg !223

then:                                             ; preds = %entry
  %call24 = call i64 @LLVMBuildBr(i64 %fget4, i64 %call), !dbg !223
  br label %merge, !dbg !223

else:                                             ; preds = %entry
  br label %merge, !dbg !223

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !223
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !223
  %call26 = call i64 @CodegenCtx.pop_loop(i64 %ctx25), !dbg !223
  call void @LLVMPositionBuilderAtEnd(i64 %fget4, i64 %call11), !dbg !223
  ret i64 0, !dbg !225
}

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @ForRange.__field_get_name(i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @codegen_block(i64, i64)

declare i64 @CodegenCtx.pop_scope(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @Expr.StringLit()

declare i64 @Expr.Ident()

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @stmt_get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @CodegenCtx.push_loop(i64, i64, i64)

declare i64 @CodegenCtx.pop_loop(i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

define i64 @codegen_break(ptr %0) !dbg !226 {
entry:
  %ctx = alloca ptr, align 8, !dbg !225
  store ptr %0, ptr %ctx, align 8, !dbg !225
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !230
  %call = call i64 @CodegenCtx.loop_break_bb(i64 %ctx1), !dbg !230
  %bb = alloca i64, align 8, !dbg !230
  store i64 %call, ptr %bb, align 8, !dbg !230
    #dbg_declare(ptr %bb, !228, !DIExpression(), !231)
  %ne = icmp ne i64 %call, 0, !dbg !230
  %ne.i64 = zext i1 %ne to i64, !dbg !230
  %cond = trunc i64 %ne.i64 to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !230
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !230
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !230
  %call3 = call i64 @LLVMBuildBr(i64 %fget, i64 %call), !dbg !230
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !232
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !232
  %fget6 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr5), !dbg !232
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !232
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !232
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !232
  %call10 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !232
  %dead_bb = alloca i64, align 8, !dbg !232
  store i64 %call10, ptr %dead_bb, align 8, !dbg !232
    #dbg_declare(ptr %dead_bb, !229, !DIExpression(), !233)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !232
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !232
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !232
  call void @LLVMPositionBuilderAtEnd(i64 %fget13, i64 %call10), !dbg !232
  br label %merge, !dbg !232

else:                                             ; preds = %entry
  br label %merge, !dbg !232

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !232
  ret i64 0, !dbg !234
}

declare i64 @CodegenCtx.loop_break_bb(i64)

define i64 @codegen_continue(ptr %0) !dbg !235 {
entry:
  %ctx = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %ctx, align 8, !dbg !234
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !239
  %call = call i64 @CodegenCtx.loop_cont_bb(i64 %ctx1), !dbg !239
  %bb = alloca i64, align 8, !dbg !239
  store i64 %call, ptr %bb, align 8, !dbg !239
    #dbg_declare(ptr %bb, !237, !DIExpression(), !240)
  %ne = icmp ne i64 %call, 0, !dbg !239
  %ne.i64 = zext i1 %ne to i64, !dbg !239
  %cond = trunc i64 %ne.i64 to i1, !dbg !239
  br i1 %cond, label %then, label %else, !dbg !239

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !239
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !239
  %call3 = call i64 @LLVMBuildBr(i64 %fget, i64 %call), !dbg !239
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !241
  %fget6 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr5), !dbg !241
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !241
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !241
  %call10 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget6, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !241
  %dead_bb = alloca i64, align 8, !dbg !241
  store i64 %call10, ptr %dead_bb, align 8, !dbg !241
    #dbg_declare(ptr %dead_bb, !238, !DIExpression(), !242)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !241
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !241
  call void @LLVMPositionBuilderAtEnd(i64 %fget13, i64 %call10), !dbg !241
  br label %merge, !dbg !241

else:                                             ; preds = %entry
  br label %merge, !dbg !241

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !241
  ret i64 0, !dbg !243
}

declare i64 @CodegenCtx.loop_cont_bb(i64)

define i64 @codegen_defer_call(ptr %0, ptr %1, i1 %2) !dbg !244 {
entry:
  %ctx = alloca ptr, align 8, !dbg !243
  store ptr %0, ptr %ctx, align 8, !dbg !243
  %expr = alloca ptr, align 8, !dbg !243
  store ptr %1, ptr %expr, align 8, !dbg !243
  %is_err = alloca i64, align 8, !dbg !243
  %p.i64 = zext i1 %2 to i64, !dbg !243
  store i64 %p.i64, ptr %is_err, align 8, !dbg !243
  %expr1 = load ptr, ptr %expr, align 8, !dbg !243
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !243
  %match.res = alloca i64, align 8, !dbg !243
  store i64 0, ptr %match.res, align 8, !dbg !243
  %is.null = icmp eq i64 %v.i64, 0, !dbg !243
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !243

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !243
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !243
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !243
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !243
  br label %tag.done, !dbg !243

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !243
  br label %tag.done, !dbg !243

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !243
  %ctor.ptr = call ptr @Expr.Call(), !dbg !243
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !243
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !243
  %ctag = zext i8 %ctag.i8 to i64, !dbg !243
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !243
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !243

match.end:                                        ; preds = %match.arm5
  %match.val = load i64, ptr %match.res, align 8, !dbg !245
  ret i64 0, !dbg !246

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !243
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !243
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !243
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !245
  %is_err3 = load i64, ptr %is_err, align 8, !dbg !245
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !245
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !245
  %a.i1 = trunc i64 %is_err3 to i1, !dbg !245
  %call = call i64 @register_defer(ptr %a.ptr, ptr %a.ptr4, i1 %a.i1), !dbg !245
  ret i64 %call, !dbg !245

match.next:                                       ; preds = %tag.done
  br label %match.arm5, !dbg !245

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !245
}

declare i64 @Expr.Call()

define i64 @register_defer(ptr %0, ptr %1, i1 %2) !dbg !247 {
entry:
  %ctx = alloca ptr, align 8, !dbg !246
  store ptr %0, ptr %ctx, align 8, !dbg !246
  %c = alloca ptr, align 8, !dbg !246
  store ptr %1, ptr %c, align 8, !dbg !246
  %is_err = alloca i64, align 8, !dbg !246
  %p.i64 = zext i1 %2 to i64, !dbg !246
  store i64 %p.i64, ptr %is_err, align 8, !dbg !246
  %fn_val = alloca i64, align 8, !dbg !261
  store i64 0, ptr %fn_val, align 8, !dbg !261
    #dbg_declare(ptr %fn_val, !249, !DIExpression(), !262)
  %arg_al = alloca i64, align 8, !dbg !263
  store i64 0, ptr %arg_al, align 8, !dbg !263
    #dbg_declare(ptr %arg_al, !250, !DIExpression(), !264)
  %n_args = alloca i64, align 8, !dbg !265
  store i64 0, ptr %n_args, align 8, !dbg !265
    #dbg_declare(ptr %n_args, !251, !DIExpression(), !266)
  %c1 = load i64, ptr %c, align 8, !dbg !265
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !265
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !265
  %match.res = alloca i64, align 8, !dbg !265
  store i64 0, ptr %match.res, align 8, !dbg !265
  %is.null = icmp eq i64 %fget, 0, !dbg !265
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !265

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !265
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !265
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !265
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !265
  br label %tag.done, !dbg !265

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !265
  br label %tag.done, !dbg !265

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !265
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !265
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !265
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !265
  %ctag = zext i8 %ctag.i8 to i64, !dbg !265
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !265
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !265

match.end:                                        ; preds = %match.end33, %merge
  %match.val109 = load i64, ptr %match.res, align 8, !dbg !267
  %fn_val110 = load i64, ptr %fn_val, align 8, !dbg !267
  %eq = icmp eq i64 %fn_val110, 0, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond111 = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond111, label %then112, label %else113, !dbg !267

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !265
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !265
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !265
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !268
  %name = alloca i64, align 8, !dbg !268
  store i64 %call, ptr %name, align 8, !dbg !268
    #dbg_declare(ptr %name, !252, !DIExpression(), !269)
  %c2 = load i64, ptr %c, align 8, !dbg !270
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !270
  %fget4 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr3), !dbg !270
  %call5 = call i64 @List.len(i64 %fget4), !dbg !270
  store i64 %call5, ptr %n_args, align 8, !dbg !270
  %n_args6 = load i64, ptr %n_args, align 8, !dbg !270
  %gt = icmp sgt i64 %n_args6, 1, !dbg !270
  %gt.i64 = zext i1 %gt to i64, !dbg !270
  %cond = trunc i64 %gt.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

match.next:                                       ; preds = %tag.done
  %ctor.ptr11 = call ptr @Expr.Field(), !dbg !271
  %ctag.ptr12 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr11, i32 0, i32 0, !dbg !271
  %ctag.i813 = load i8, ptr %ctag.ptr12, align 1, !dbg !271
  %ctag14 = zext i8 %ctag.i813 to i64, !dbg !271
  %match.cmp15 = icmp eq i64 %tag, %ctag14, !dbg !271
  br i1 %match.cmp15, label %match.arm10, label %match.next16, !dbg !271

then:                                             ; preds = %match.arm
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !270
  ret i64 0, !dbg !272

else:                                             ; preds = %match.arm
  br label %merge, !dbg !272

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !271
  %n_args8 = load i64, ptr %n_args, align 8, !dbg !271
  %call9 = call i64 @stmt_get_or_declare_fn(i64 %ctx7, i64 %call, i64 %n_args8), !dbg !271
  store i64 %call9, ptr %fn_val, align 8, !dbg !271
  store i64 %call9, ptr %match.res, align 8, !dbg !271
  br label %match.end, !dbg !271

match.arm10:                                      ; preds = %match.next
  %subj.ptr217 = inttoptr i64 %fget to ptr, !dbg !271
  %pay.ptr18 = getelementptr inbounds nuw %Expr, ptr %subj.ptr217, i32 0, i32 1, !dbg !271
  %payload19 = load i64, ptr %pay.ptr18, align 8, !dbg !271
  %call20 = call i64 @FieldExpr.__field_get_field(i64 %payload19), !dbg !273
  %field = alloca i64, align 8, !dbg !273
  store i64 %call20, ptr %field, align 8, !dbg !273
    #dbg_declare(ptr %field, !253, !DIExpression(), !274)
  %call21 = call i64 @FieldExpr.__field_get_x(i64 %payload19), !dbg !275
  %rx = alloca i64, align 8, !dbg !275
  store i64 %call21, ptr %rx, align 8, !dbg !275
    #dbg_declare(ptr %rx, !254, !DIExpression(), !276)
  %match.res22 = alloca i64, align 8, !dbg !275
  store i64 0, ptr %match.res22, align 8, !dbg !275
  %is.null23 = icmp eq i64 %call21, 0, !dbg !275
  br i1 %is.null23, label %tag.null25, label %tag.gep24, !dbg !275

match.next16:                                     ; preds = %match.next
  br label %match.arm108, !dbg !277

tag.gep24:                                        ; preds = %match.arm10
  %subj.ptr27 = inttoptr i64 %call21 to ptr, !dbg !275
  %tag.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr27, i32 0, i32 0, !dbg !275
  %tag.i829 = load i8, ptr %tag.ptr28, align 1, !dbg !275
  %tag.ext30 = zext i8 %tag.i829 to i64, !dbg !275
  br label %tag.done26, !dbg !275

tag.null25:                                       ; preds = %match.arm10
  %tag.mask31 = and i64 %call21, 255, !dbg !275
  br label %tag.done26, !dbg !275

tag.done26:                                       ; preds = %tag.null25, %tag.gep24
  %tag32 = phi i64 [ %tag.ext30, %tag.gep24 ], [ %tag.mask31, %tag.null25 ], !dbg !275
  %ctor.ptr35 = call ptr @Expr.Ident(), !dbg !275
  %ctag.ptr36 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !275
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !275
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !275
  %match.cmp39 = icmp eq i64 %tag32, %ctag38, !dbg !275
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !275

match.end33:                                      ; preds = %merge103
  %match.val = load i64, ptr %match.res22, align 8, !dbg !277
  store i64 %match.val, ptr %match.res, align 8, !dbg !277
  br label %match.end, !dbg !277

match.arm34:                                      ; preds = %tag.done26
  %subj.ptr241 = inttoptr i64 %call21 to ptr, !dbg !275
  %pay.ptr42 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 1, !dbg !275
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !275
  %call44 = call i64 @IdentExpr.__field_get_name(i64 %payload43), !dbg !278
  %rn = alloca i64, align 8, !dbg !278
  store i64 %call44, ptr %rn, align 8, !dbg !278
    #dbg_declare(ptr %rn, !255, !DIExpression(), !279)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !280
  %call46 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx45, i64 %call44), !dbg !280
  %st = alloca i64, align 8, !dbg !280
  store i64 %call46, ptr %st, align 8, !dbg !280
    #dbg_declare(ptr %st, !256, !DIExpression(), !281)
  %streq = call i64 @str_eq(i64 %call46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !280
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !280
  %strne = zext i1 %strne.cmp to i64, !dbg !280
  %cond47 = trunc i64 %strne to i1, !dbg !280
  br i1 %cond47, label %then48, label %else49, !dbg !280

match.next40:                                     ; preds = %tag.done26
  br label %match.arm107, !dbg !282

then48:                                           ; preds = %match.arm34
  %c51 = load i64, ptr %c, align 8, !dbg !280
  %xm.ptr52 = inttoptr i64 %c51 to ptr, !dbg !280
  %fget53 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr52), !dbg !280
  %call54 = call i64 @List.len(i64 %fget53), !dbg !280
  %gt55 = icmp sgt i64 %call54, 0, !dbg !280
  %gt.i6456 = zext i1 %gt55 to i64, !dbg !280
  %cond57 = trunc i64 %gt.i6456 to i1, !dbg !280
  br i1 %cond57, label %then58, label %else59, !dbg !280

else49:                                           ; preds = %match.arm34
  br label %merge50, !dbg !283

merge50:                                          ; preds = %else49
  %a.ptr89 = inttoptr i64 %call44 to ptr, !dbg !284
  %a.ptr90 = inttoptr i64 %call20 to ptr, !dbg !284
  %call91 = call ptr @vela_str_concat3(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr %a.ptr90), !dbg !284
  %r.i6492 = ptrtoint ptr %call91 to i64, !dbg !284
  %qn = alloca i64, align 8, !dbg !284
  store i64 %r.i6492, ptr %qn, align 8, !dbg !284
    #dbg_declare(ptr %qn, !259, !DIExpression(), !285)
  %c93 = load i64, ptr %c, align 8, !dbg !286
  %xm.ptr94 = inttoptr i64 %c93 to ptr, !dbg !286
  %fget95 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr94), !dbg !286
  %call96 = call i64 @List.len(i64 %fget95), !dbg !286
  store i64 %call96, ptr %n_args, align 8, !dbg !286
  %n_args97 = load i64, ptr %n_args, align 8, !dbg !286
  %gt98 = icmp sgt i64 %n_args97, 1, !dbg !286
  %gt.i6499 = zext i1 %gt98 to i64, !dbg !286
  %cond100 = trunc i64 %gt.i6499 to i1, !dbg !286
  br i1 %cond100, label %then101, label %else102, !dbg !286

then58:                                           ; preds = %then48
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !280
  ret i64 0, !dbg !287

else59:                                           ; preds = %then48
  br label %merge60, !dbg !287

merge60:                                          ; preds = %else59
  %a.ptr = inttoptr i64 %call46 to ptr, !dbg !288
  %a.ptr61 = inttoptr i64 %call20 to ptr, !dbg !288
  %call62 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr61), !dbg !288
  %r.i64 = ptrtoint ptr %call62 to i64, !dbg !288
  %mn = alloca i64, align 8, !dbg !288
  store i64 %r.i64, ptr %mn, align 8, !dbg !288
    #dbg_declare(ptr %mn, !257, !DIExpression(), !289)
  %c63 = load i64, ptr %c, align 8, !dbg !290
  %xm.ptr64 = inttoptr i64 %c63 to ptr, !dbg !290
  %fget65 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr64), !dbg !290
  %call66 = call i64 @List.len(i64 %fget65), !dbg !290
  %add = add i64 %call66, 1, !dbg !290
  store i64 %add, ptr %n_args, align 8, !dbg !290
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !291
  %n_args68 = load i64, ptr %n_args, align 8, !dbg !291
  %call69 = call i64 @stmt_get_or_declare_fn(i64 %ctx67, i64 %r.i64, i64 %n_args68), !dbg !291
  store i64 %call69, ptr %fn_val, align 8, !dbg !291
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !292
  %call71 = call i64 @codegen_expr(i64 %ctx70, i64 %call21), !dbg !292
  %rv = alloca i64, align 8, !dbg !292
  store i64 %call71, ptr %rv, align 8, !dbg !292
    #dbg_declare(ptr %rv, !258, !DIExpression(), !293)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !294
  %xm.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !294
  %fget74 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr73), !dbg !294
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !294
  %xm.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !294
  %fget77 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr76), !dbg !294
  %call78 = call i64 @LLVMBuildAlloca(i64 %fget74, i64 %fget77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !294
  store i64 %call78, ptr %arg_al, align 8, !dbg !294
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !294
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !294
  %fget81 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr80), !dbg !294
  %arg_al82 = load i64, ptr %arg_al, align 8, !dbg !294
  %call83 = call i64 @LLVMBuildStore(i64 %fget81, i64 %call71, i64 %arg_al82), !dbg !294
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !294
  %fn_val85 = load i64, ptr %fn_val, align 8, !dbg !294
  %arg_al86 = load i64, ptr %arg_al, align 8, !dbg !294
  %is_err87 = load i64, ptr %is_err, align 8, !dbg !294
  %call88 = call i64 @CodegenCtx.push_defer(i64 %ctx84, i64 %fn_val85, i64 %arg_al86, i64 1, i64 %is_err87), !dbg !294
  ret i64 0, !dbg !283

then101:                                          ; preds = %merge50
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !286
  ret i64 0, !dbg !295

else102:                                          ; preds = %merge50
  br label %merge103, !dbg !295

merge103:                                         ; preds = %else102
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !282
  %n_args105 = load i64, ptr %n_args, align 8, !dbg !282
  %call106 = call i64 @stmt_get_or_declare_fn(i64 %ctx104, i64 %r.i6492, i64 %n_args105), !dbg !282
  store i64 %call106, ptr %fn_val, align 8, !dbg !282
  store i64 %call106, ptr %match.res22, align 8, !dbg !282
  br label %match.end33, !dbg !282

match.arm107:                                     ; preds = %match.next40
  ret i64 0, !dbg !277

match.arm108:                                     ; preds = %match.next16
  ret i64 0, !dbg !267

then112:                                          ; preds = %match.end
  ret i64 0, !dbg !296

else113:                                          ; preds = %match.end
  br label %merge114, !dbg !296

merge114:                                         ; preds = %else113
  %n_args115 = load i64, ptr %n_args, align 8, !dbg !296
  %gt116 = icmp sgt i64 %n_args115, 0, !dbg !296
  %gt.i64117 = zext i1 %gt116 to i64, !dbg !296
  %and.l = trunc i64 %gt.i64117 to i1, !dbg !296
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !296

and.rhs:                                          ; preds = %merge114
  %c118 = load i64, ptr %c, align 8, !dbg !296
  %xm.ptr119 = inttoptr i64 %c118 to ptr, !dbg !296
  %fget120 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr119), !dbg !296
  %call121 = call i64 @List.len(i64 %fget120), !dbg !296
  %gt122 = icmp sgt i64 %call121, 0, !dbg !296
  %gt.i64123 = zext i1 %gt122 to i64, !dbg !296
  %and.r = trunc i64 %gt.i64123 to i1, !dbg !296
  br label %and.merge, !dbg !296

and.merge:                                        ; preds = %and.rhs, %merge114
  %and = phi i64 [ 0, %merge114 ], [ %gt.i64123, %and.rhs ], !dbg !296
  %cond124 = trunc i64 %and to i1, !dbg !296
  br i1 %cond124, label %then125, label %else126, !dbg !296

then125:                                          ; preds = %and.merge
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !297
  %c129 = load i64, ptr %c, align 8, !dbg !297
  %xm.ptr130 = inttoptr i64 %c129 to ptr, !dbg !297
  %fget131 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr130), !dbg !297
  %idx = call i64 @List.__index(i64 %fget131, i64 0), !dbg !297
  %call132 = call i64 @codegen_expr(i64 %ctx128, i64 %idx), !dbg !297
  %av = alloca i64, align 8, !dbg !297
  store i64 %call132, ptr %av, align 8, !dbg !297
    #dbg_declare(ptr %av, !260, !DIExpression(), !298)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !299
  %xm.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !299
  %fget135 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr134), !dbg !299
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !299
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !299
  %fget138 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr137), !dbg !299
  %call139 = call i64 @LLVMBuildAlloca(i64 %fget135, i64 %fget138, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !299
  store i64 %call139, ptr %arg_al, align 8, !dbg !299
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !299
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !299
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !299
  %arg_al143 = load i64, ptr %arg_al, align 8, !dbg !299
  %call144 = call i64 @LLVMBuildStore(i64 %fget142, i64 %call132, i64 %arg_al143), !dbg !299
  br label %merge127, !dbg !299

else126:                                          ; preds = %and.merge
  br label %merge127, !dbg !299

merge127:                                         ; preds = %else126, %then125
  %ifval = phi i64 [ %call144, %then125 ], [ 0, %else126 ], !dbg !299
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !299
  %fn_val146 = load i64, ptr %fn_val, align 8, !dbg !299
  %arg_al147 = load i64, ptr %arg_al, align 8, !dbg !299
  %n_args148 = load i64, ptr %n_args, align 8, !dbg !299
  %is_err149 = load i64, ptr %is_err, align 8, !dbg !299
  %call150 = call i64 @CodegenCtx.push_defer(i64 %ctx145, i64 %fn_val146, i64 %arg_al147, i64 %n_args148, i64 %is_err149), !dbg !299
  ret i64 0, !dbg !300
}

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @List.len(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.push_defer(i64, i64, i64, i64, i64)

declare i64 @List.__index(i64, i64)

define void @emit_defer_cleanup(ptr %0, i64 %1) !dbg !301 {
entry:
  %ctx = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %ctx, align 8, !dbg !300
  %ret_val = alloca i64, align 8, !dbg !300
  store i64 %1, ptr %ret_val, align 8, !dbg !300
  %i = alloca i64, align 8, !dbg !315
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !315
  %fget = call i64 @CodegenCtx.__field_get_defer_fn_values(ptr %xm.ptr), !dbg !315
  %call = call i64 @List.len(i64 %fget), !dbg !315
  store i64 %call, ptr %i, align 8, !dbg !315
    #dbg_declare(ptr %i, !303, !DIExpression(), !316)
  %i2 = load i64, ptr %i, align 8, !dbg !315
  %eq = icmp eq i64 %i2, 0, !dbg !315
  %eq.i64 = zext i1 %eq to i64, !dbg !315
  %cond = trunc i64 %eq.i64 to i1, !dbg !315
  br i1 %cond, label %then, label %else, !dbg !315

then:                                             ; preds = %entry
  ret void, !dbg !317

else:                                             ; preds = %entry
  br label %merge, !dbg !317

merge:                                            ; preds = %else
  %fn_ret_is_ptr = alloca i64, align 8, !dbg !318
  store i64 0, ptr %fn_ret_is_ptr, align 8, !dbg !318
    #dbg_declare(ptr %fn_ret_is_ptr, !304, !DIExpression(), !319)
  %call3 = call i64 @abi_is_typed(), !dbg !318
  %ne = icmp ne i64 %call3, 0, !dbg !318
  %ne.i64 = zext i1 %ne to i64, !dbg !318
  %and.l = trunc i64 %ne.i64 to i1, !dbg !318
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !318

and.rhs:                                          ; preds = %merge
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !318
  %fget6 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr5), !dbg !318
  %ne7 = icmp ne i64 %fget6, 0, !dbg !318
  %ne.i648 = zext i1 %ne7 to i64, !dbg !318
  %and.r = trunc i64 %ne.i648 to i1, !dbg !318
  br label %and.merge, !dbg !318

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i648, %and.rhs ], !dbg !318
  %cond9 = trunc i64 %and to i1, !dbg !318
  br i1 %cond9, label %then10, label %else11, !dbg !318

then10:                                           ; preds = %and.merge
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !320
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !320
  %fget15 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr14), !dbg !320
  %call16 = call i64 @LLVMGlobalGetValueType(i64 %fget15), !dbg !320
  %fn_llvm_ty = alloca i64, align 8, !dbg !320
  store i64 %call16, ptr %fn_llvm_ty, align 8, !dbg !320
    #dbg_declare(ptr %fn_llvm_ty, !305, !DIExpression(), !321)
  %call17 = call i64 @LLVMGetReturnType(i64 %call16), !dbg !322
  %fn_ret_llvm = alloca i64, align 8, !dbg !322
  store i64 %call17, ptr %fn_ret_llvm, align 8, !dbg !322
    #dbg_declare(ptr %fn_ret_llvm, !306, !DIExpression(), !323)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !324
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !324
  %fget20 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr19), !dbg !324
  %eq21 = icmp eq i64 %call17, %fget20, !dbg !324
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !324
  store i64 %eq.i6422, ptr %fn_ret_is_ptr, align 8, !dbg !324
  br label %merge12, !dbg !324

else11:                                           ; preds = %and.merge
  br label %merge12, !dbg !324

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %eq.i6422, %then10 ], [ 0, %else11 ], !dbg !324
  br label %while.cond, !dbg !325

while.cond:                                       ; preds = %merge33, %merge12
  %i23 = load i64, ptr %i, align 8, !dbg !325
  %gt = icmp sgt i64 %i23, 0, !dbg !325
  %gt.i64 = zext i1 %gt to i64, !dbg !325
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !325
  br i1 %cond24, label %while.body, label %while.end, !dbg !325

while.body:                                       ; preds = %while.cond
  %i25 = load i64, ptr %i, align 8, !dbg !326
  %sub = sub i64 %i25, 1, !dbg !326
  store i64 %sub, ptr %i, align 8, !dbg !326
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !326
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !326
  %fget28 = call i64 @CodegenCtx.__field_get_defer_is_errdefer(ptr %xm.ptr27), !dbg !326
  %i29 = load i64, ptr %i, align 8, !dbg !326
  %idx = call i64 @List.__index(i64 %fget28, i64 %i29), !dbg !326
  %cond30 = trunc i64 %idx to i1, !dbg !326
  br i1 %cond30, label %then31, label %else32, !dbg !326

while.end:                                        ; preds = %while.cond
  ret void, !dbg !327

then31:                                           ; preds = %while.body
  %tag = alloca i64, align 8, !dbg !328
  store i64 0, ptr %tag, align 8, !dbg !328
    #dbg_declare(ptr %tag, !307, !DIExpression(), !329)
  %call34 = call i64 @abi_is_typed(), !dbg !328
  %ne35 = icmp ne i64 %call34, 0, !dbg !328
  %ne.i6436 = zext i1 %ne35 to i64, !dbg !328
  %and.l37 = trunc i64 %ne.i6436 to i1, !dbg !328
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !328

else32:                                           ; preds = %while.body
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !327
  %i120 = load i64, ptr %i, align 8, !dbg !327
  %a.ptr121 = inttoptr i64 %ctx119 to ptr, !dbg !327
  call void @emit_one_defer(ptr %a.ptr121, i64 %i120), !dbg !327
  br label %merge33, !dbg !327

merge33:                                          ; preds = %else32, %merge46
  %ifval122 = phi i64 [ 0, %merge46 ], [ 0, %else32 ], !dbg !327
  br label %while.cond, !dbg !327

and.rhs38:                                        ; preds = %then31
  %fn_ret_is_ptr40 = load i64, ptr %fn_ret_is_ptr, align 8, !dbg !328
  %and.r41 = trunc i64 %fn_ret_is_ptr40 to i1, !dbg !328
  br label %and.merge39, !dbg !328

and.merge39:                                      ; preds = %and.rhs38, %then31
  %and42 = phi i64 [ 0, %then31 ], [ %fn_ret_is_ptr40, %and.rhs38 ], !dbg !328
  %cond43 = trunc i64 %and42 to i1, !dbg !328
  br i1 %cond43, label %then44, label %else45, !dbg !328

then44:                                           ; preds = %and.merge39
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !330
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !330
  %fget49 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr48), !dbg !330
  %ret_val50 = load i64, ptr %ret_val, align 8, !dbg !330
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !330
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !330
  %fget53 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr52), !dbg !330
  %call54 = call i64 @LLVMBuildIntToPtr(i64 %fget49, i64 %ret_val50, i64 %fget53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !330
  %rv_ptr = alloca i64, align 8, !dbg !330
  store i64 %call54, ptr %rv_ptr, align 8, !dbg !330
    #dbg_declare(ptr %rv_ptr, !308, !DIExpression(), !331)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !332
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !332
  %fget57 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr56), !dbg !332
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !332
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !332
  %fget60 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr59), !dbg !332
  %call61 = call i64 @LLVMBuildLoad2(i64 %fget57, i64 %fget60, i64 %call54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !332
  %tag_i8 = alloca i64, align 8, !dbg !332
  store i64 %call61, ptr %tag_i8, align 8, !dbg !332
    #dbg_declare(ptr %tag_i8, !309, !DIExpression(), !333)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !334
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !334
  %fget64 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr63), !dbg !334
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !334
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !334
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr66), !dbg !334
  %call68 = call i64 @LLVMBuildZExt(i64 %fget64, i64 %call61, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !334
  store i64 %call68, ptr %tag, align 8, !dbg !334
  br label %merge46, !dbg !334

else45:                                           ; preds = %and.merge39
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !335
  %fget71 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr70), !dbg !335
  %call72 = call i64 @LLVMConstInt(i64 %fget71, i64 255, i64 0), !dbg !335
  %mask = alloca i64, align 8, !dbg !335
  store i64 %call72, ptr %mask, align 8, !dbg !335
    #dbg_declare(ptr %mask, !310, !DIExpression(), !336)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !337
  %fget75 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr74), !dbg !337
  %ret_val76 = load i64, ptr %ret_val, align 8, !dbg !337
  %call77 = call i64 @LLVMBuildAnd(i64 %fget75, i64 %ret_val76, i64 %call72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !337
  store i64 %call77, ptr %tag, align 8, !dbg !337
  br label %merge46, !dbg !337

merge46:                                          ; preds = %else45, %then44
  %ifval78 = phi i64 [ %call68, %then44 ], [ %call77, %else45 ], !dbg !337
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !338
  %fget81 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr80), !dbg !338
  %call82 = call i64 @LLVMConstInt(i64 %fget81, i64 0, i64 0), !dbg !338
  %zero = alloca i64, align 8, !dbg !338
  store i64 %call82, ptr %zero, align 8, !dbg !338
    #dbg_declare(ptr %zero, !311, !DIExpression(), !339)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !340
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !340
  %fget85 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr84), !dbg !340
  %tag86 = load i64, ptr %tag, align 8, !dbg !340
  %call87 = call i64 @LLVMBuildICmp(i64 %fget85, i64 33, i64 %tag86, i64 %call82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !340
  %cond88 = alloca i64, align 8, !dbg !340
  store i64 %call87, ptr %cond88, align 8, !dbg !340
    #dbg_declare(ptr %cond88, !312, !DIExpression(), !341)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !342
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !342
  %fget91 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr90), !dbg !342
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !342
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !342
  %fget94 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr93), !dbg !342
  %call95 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget91, i64 %fget94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !342
  %run_bb = alloca i64, align 8, !dbg !342
  store i64 %call95, ptr %run_bb, align 8, !dbg !342
    #dbg_declare(ptr %run_bb, !313, !DIExpression(), !343)
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !327
  %fget98 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr97), !dbg !327
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !327
  %fget101 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr100), !dbg !327
  %call102 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget98, i64 %fget101, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !327
  %skip_bb = alloca i64, align 8, !dbg !327
  store i64 %call102, ptr %skip_bb, align 8, !dbg !327
    #dbg_declare(ptr %skip_bb, !314, !DIExpression(), !344)
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !327
  %fget105 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr104), !dbg !327
  %call106 = call i64 @LLVMBuildCondBr(i64 %fget105, i64 %call87, i64 %call95, i64 %call102), !dbg !327
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !327
  %fget109 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr108), !dbg !327
  call void @LLVMPositionBuilderAtEnd(i64 %fget109, i64 %call95), !dbg !327
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !327
  %i111 = load i64, ptr %i, align 8, !dbg !327
  %a.ptr = inttoptr i64 %ctx110 to ptr, !dbg !327
  call void @emit_one_defer(ptr %a.ptr, i64 %i111), !dbg !327
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !327
  %fget114 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr113), !dbg !327
  %call115 = call i64 @LLVMBuildBr(i64 %fget114, i64 %call102), !dbg !327
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !327
  %fget118 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr117), !dbg !327
  call void @LLVMPositionBuilderAtEnd(i64 %fget118, i64 %call102), !dbg !327
  br label %merge33, !dbg !327
}

declare i64 @CodegenCtx.__field_get_defer_fn_values(i64)

declare i64 @CodegenCtx.__field_get_defer_is_errdefer(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

define void @emit_one_defer(ptr %0, i64 %1) !dbg !345 {
entry:
  %ctx = alloca ptr, align 8, !dbg !327
  store ptr %0, ptr %ctx, align 8, !dbg !327
  %idx = alloca i64, align 8, !dbg !327
  store i64 %1, ptr %idx, align 8, !dbg !327
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !353
  %fget = call i64 @CodegenCtx.__field_get_defer_fn_values(ptr %xm.ptr), !dbg !353
  %idx2 = load i64, ptr %idx, align 8, !dbg !353
  %idx3 = call i64 @List.__index(i64 %fget, i64 %idx2), !dbg !353
  %fn_val = alloca i64, align 8, !dbg !353
  store i64 %idx3, ptr %fn_val, align 8, !dbg !353
    #dbg_declare(ptr %fn_val, !347, !DIExpression(), !354)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !355
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !355
  %fget6 = call i64 @CodegenCtx.__field_get_defer_arg_counts(ptr %xm.ptr5), !dbg !355
  %idx7 = load i64, ptr %idx, align 8, !dbg !355
  %idx8 = call i64 @List.__index(i64 %fget6, i64 %idx7), !dbg !355
  %ac = alloca i64, align 8, !dbg !355
  store i64 %idx8, ptr %ac, align 8, !dbg !355
    #dbg_declare(ptr %ac, !348, !DIExpression(), !356)
  %args = alloca i64, align 8, !dbg !357
  %call = call i64 @List.new(), !dbg !357
  store i64 %call, ptr %args, align 8, !dbg !357
    #dbg_declare(ptr %args, !349, !DIExpression(), !358)
  %gt = icmp sgt i64 %idx8, 0, !dbg !357
  %gt.i64 = zext i1 %gt to i64, !dbg !357
  %cond = trunc i64 %gt.i64 to i1, !dbg !357
  br i1 %cond, label %then, label %else, !dbg !357

then:                                             ; preds = %entry
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !359
  %fget11 = call i64 @CodegenCtx.__field_get_defer_arg_allocas(ptr %xm.ptr10), !dbg !359
  %idx12 = load i64, ptr %idx, align 8, !dbg !359
  %idx13 = call i64 @List.__index(i64 %fget11, i64 %idx12), !dbg !359
  %ap = alloca i64, align 8, !dbg !359
  store i64 %idx13, ptr %ap, align 8, !dbg !359
    #dbg_declare(ptr %ap, !350, !DIExpression(), !360)
  %ne = icmp ne i64 %idx13, 0, !dbg !359
  %ne.i64 = zext i1 %ne to i64, !dbg !359
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !359
  br i1 %cond14, label %then15, label %else16, !dbg !359

else:                                             ; preds = %entry
  br label %merge, !dbg !361

merge:                                            ; preds = %else, %merge17
  %ifval27 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !361
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !362
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !362
  %fget30 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr29), !dbg !362
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !362
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !362
  %fget33 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr32), !dbg !362
  %call34 = call i64 @vela_make_fn_type_i64(i64 %fget30, i64 %fget33, i64 %idx8, i64 0), !dbg !362
  %ft = alloca i64, align 8, !dbg !362
  store i64 %call34, ptr %ft, align 8, !dbg !362
    #dbg_declare(ptr %ft, !352, !DIExpression(), !363)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !362
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !362
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !362
  %args38 = load i64, ptr %args, align 8, !dbg !362
  %call39 = call i64 @vela_build_call(i64 %fget37, i64 %call34, i64 %idx3, i64 %args38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !362
  ret void, !dbg !362

then15:                                           ; preds = %then
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !361
  %fget20 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr19), !dbg !361
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !361
  %fget23 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr22), !dbg !361
  %call24 = call i64 @LLVMBuildLoad2(i64 %fget20, i64 %fget23, i64 %idx13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %ld = alloca i64, align 8, !dbg !361
  store i64 %call24, ptr %ld, align 8, !dbg !361
    #dbg_declare(ptr %ld, !351, !DIExpression(), !364)
  %args25 = load i64, ptr %args, align 8, !dbg !361
  %call26 = call i64 @List.push(i64 %args25, i64 %call24), !dbg !361
  br label %merge17, !dbg !361

else16:                                           ; preds = %then
  br label %merge17, !dbg !361

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call26, %then15 ], [ 0, %else16 ], !dbg !361
  br label %merge, !dbg !361
}

declare i64 @CodegenCtx.__field_get_defer_arg_counts(i64)

declare i64 @CodegenCtx.__field_get_defer_arg_allocas(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stmt_control.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_for", linkageName: "codegen_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 79, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 79, column: 5, scope: !2)
!9 = !DILocation(line: 79, scope: !2)
!10 = !DILocation(line: 84, column: 13, scope: !2)
!11 = !DILocation(line: 92, column: 13, scope: !2)
!12 = !DILocation(line: 100, column: 13, scope: !2)
!13 = !DILocation(line: 106, column: 5, scope: !2)
!14 = distinct !DISubprogram(name: "codegen_for_range", linkageName: "codegen_for_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30}
!16 = !DILocalVariable(name: "fn_val", scope: !14, file: !1, line: 110, type: !7)
!17 = !DILocalVariable(name: "b", scope: !14, file: !1, line: 111, type: !7)
!18 = !DILocalVariable(name: "start_val", scope: !14, file: !1, line: 114, type: !7)
!19 = !DILocalVariable(name: "end_val", scope: !14, file: !1, line: 115, type: !7)
!20 = !DILocalVariable(name: "i_alloca", scope: !14, file: !1, line: 118, type: !7)
!21 = !DILocalVariable(name: "cond_bb", scope: !14, file: !1, line: 122, type: !7)
!22 = !DILocalVariable(name: "body_bb", scope: !14, file: !1, line: 123, type: !7)
!23 = !DILocalVariable(name: "inc_bb", scope: !14, file: !1, line: 124, type: !7)
!24 = !DILocalVariable(name: "end_bb", scope: !14, file: !1, line: 125, type: !7)
!25 = !DILocalVariable(name: "i_val", scope: !14, file: !1, line: 131, type: !7)
!26 = !DILocalVariable(name: "cmp", scope: !14, file: !1, line: 132, type: !7)
!27 = !DILocalVariable(name: "_body_val", scope: !14, file: !1, line: 139, type: !7)
!28 = !DILocalVariable(name: "i_curr", scope: !14, file: !1, line: 145, type: !7)
!29 = !DILocalVariable(name: "one", scope: !14, file: !1, line: 146, type: !7)
!30 = !DILocalVariable(name: "i_next", scope: !14, file: !1, line: 147, type: !7)
!31 = !DILocation(line: 110, column: 5, scope: !14)
!32 = !DILocation(line: 110, scope: !14)
!33 = !DILocation(line: 111, column: 5, scope: !14)
!34 = !DILocation(line: 111, scope: !14)
!35 = !DILocation(line: 114, column: 5, scope: !14)
!36 = !DILocation(line: 114, scope: !14)
!37 = !DILocation(line: 115, column: 5, scope: !14)
!38 = !DILocation(line: 115, scope: !14)
!39 = !DILocation(line: 118, column: 5, scope: !14)
!40 = !DILocation(line: 118, scope: !14)
!41 = !DILocation(line: 122, column: 5, scope: !14)
!42 = !DILocation(line: 122, scope: !14)
!43 = !DILocation(line: 123, column: 5, scope: !14)
!44 = !DILocation(line: 123, scope: !14)
!45 = !DILocation(line: 124, column: 5, scope: !14)
!46 = !DILocation(line: 124, scope: !14)
!47 = !DILocation(line: 125, column: 5, scope: !14)
!48 = !DILocation(line: 125, scope: !14)
!49 = !DILocation(line: 131, column: 5, scope: !14)
!50 = !DILocation(line: 131, scope: !14)
!51 = !DILocation(line: 132, column: 5, scope: !14)
!52 = !DILocation(line: 132, scope: !14)
!53 = !DILocation(line: 139, column: 5, scope: !14)
!54 = !DILocation(line: 139, scope: !14)
!55 = !DILocation(line: 145, column: 5, scope: !14)
!56 = !DILocation(line: 145, scope: !14)
!57 = !DILocation(line: 146, column: 5, scope: !14)
!58 = !DILocation(line: 146, scope: !14)
!59 = !DILocation(line: 147, column: 5, scope: !14)
!60 = !DILocation(line: 147, scope: !14)
!61 = !DILocation(line: 153, column: 5, scope: !14)
!62 = distinct !DISubprogram(name: "codegen_for_cond", linkageName: "codegen_for_cond", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67, !68, !69, !70, !71, !72}
!64 = !DILocalVariable(name: "fn_val", scope: !62, file: !1, line: 267, type: !7)
!65 = !DILocalVariable(name: "b", scope: !62, file: !1, line: 268, type: !7)
!66 = !DILocalVariable(name: "cond_bb", scope: !62, file: !1, line: 270, type: !7)
!67 = !DILocalVariable(name: "body_bb", scope: !62, file: !1, line: 271, type: !7)
!68 = !DILocalVariable(name: "end_bb", scope: !62, file: !1, line: 272, type: !7)
!69 = !DILocalVariable(name: "cond_raw", scope: !62, file: !1, line: 278, type: !7)
!70 = !DILocalVariable(name: "cond_val", scope: !62, file: !1, line: 282, type: !7)
!71 = !DILocalVariable(name: "_body_val", scope: !62, file: !1, line: 288, type: !7)
!72 = !DILocalVariable(name: "cur_bb2", scope: !62, file: !1, line: 291, type: !7)
!73 = !DILocation(line: 263, column: 5, scope: !74)
!74 = distinct !DISubprogram(name: "codegen_for_iter", linkageName: "codegen_for_iter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109}
!76 = !DILocalVariable(name: "fn_val", scope: !74, file: !1, line: 159, type: !7)
!77 = !DILocalVariable(name: "b", scope: !74, file: !1, line: 160, type: !7)
!78 = !DILocalVariable(name: "coll_val", scope: !74, file: !1, line: 163, type: !7)
!79 = !DILocalVariable(name: "coll_is_str", scope: !74, file: !1, line: 166, type: !7)
!80 = !DILocalVariable(name: "t", scope: !74, file: !1, line: 170, type: !7)
!81 = !DILocalVariable(name: "len_fn_name", scope: !74, file: !1, line: 177, type: !7)
!82 = !DILocalVariable(name: "len_fn", scope: !74, file: !1, line: 179, type: !7)
!83 = !DILocalVariable(name: "len_args", scope: !74, file: !1, line: 180, type: !7)
!84 = !DILocalVariable(name: "len_val", scope: !74, file: !1, line: 182, type: !7)
!85 = !DILocalVariable(name: "len_ptypes", scope: !74, file: !1, line: 184, type: !7)
!86 = !DILocalVariable(name: "typed_len_ty", scope: !74, file: !1, line: 186, type: !7)
!87 = !DILocalVariable(name: "len_ty", scope: !74, file: !1, line: 190, type: !7)
!88 = !DILocalVariable(name: "i_alloca", scope: !74, file: !1, line: 195, type: !7)
!89 = !DILocalVariable(name: "item_alloca", scope: !74, file: !1, line: 196, type: !7)
!90 = !DILocalVariable(name: "zero", scope: !74, file: !1, line: 197, type: !7)
!91 = !DILocalVariable(name: "cond_bb", scope: !74, file: !1, line: 201, type: !7)
!92 = !DILocalVariable(name: "body_bb", scope: !74, file: !1, line: 202, type: !7)
!93 = !DILocalVariable(name: "inc_bb", scope: !74, file: !1, line: 203, type: !7)
!94 = !DILocalVariable(name: "end_bb", scope: !74, file: !1, line: 204, type: !7)
!95 = !DILocalVariable(name: "i_val", scope: !74, file: !1, line: 211, type: !7)
!96 = !DILocalVariable(name: "cmp", scope: !74, file: !1, line: 212, type: !7)
!97 = !DILocalVariable(name: "i_cur", scope: !74, file: !1, line: 219, type: !7)
!98 = !DILocalVariable(name: "idx_fn_name", scope: !74, file: !1, line: 220, type: !7)
!99 = !DILocalVariable(name: "idx_fn", scope: !74, file: !1, line: 222, type: !7)
!100 = !DILocalVariable(name: "idx_args", scope: !74, file: !1, line: 223, type: !7)
!101 = !DILocalVariable(name: "elem_val", scope: !74, file: !1, line: 226, type: !7)
!102 = !DILocalVariable(name: "ba_ptypes", scope: !74, file: !1, line: 228, type: !7)
!103 = !DILocalVariable(name: "typed_ba_ty", scope: !74, file: !1, line: 231, type: !7)
!104 = !DILocalVariable(name: "idx_ty", scope: !74, file: !1, line: 235, type: !7)
!105 = !DILocalVariable(name: "_body_val", scope: !74, file: !1, line: 243, type: !7)
!106 = !DILocalVariable(name: "cur_bb", scope: !74, file: !1, line: 247, type: !7)
!107 = !DILocalVariable(name: "i_inc", scope: !74, file: !1, line: 254, type: !7)
!108 = !DILocalVariable(name: "one", scope: !74, file: !1, line: 255, type: !7)
!109 = !DILocalVariable(name: "i_next", scope: !74, file: !1, line: 256, type: !7)
!110 = !DILocation(line: 267, column: 5, scope: !62)
!111 = !DILocation(line: 267, scope: !62)
!112 = !DILocation(line: 268, column: 5, scope: !62)
!113 = !DILocation(line: 268, scope: !62)
!114 = !DILocation(line: 270, column: 5, scope: !62)
!115 = !DILocation(line: 270, scope: !62)
!116 = !DILocation(line: 271, column: 5, scope: !62)
!117 = !DILocation(line: 271, scope: !62)
!118 = !DILocation(line: 272, column: 5, scope: !62)
!119 = !DILocation(line: 272, scope: !62)
!120 = !DILocation(line: 278, column: 5, scope: !62)
!121 = !DILocation(line: 278, scope: !62)
!122 = !DILocation(line: 282, column: 9, scope: !62)
!123 = !DILocation(line: 282, scope: !62)
!124 = !DILocation(line: 288, column: 5, scope: !62)
!125 = !DILocation(line: 288, scope: !62)
!126 = !DILocation(line: 291, column: 5, scope: !62)
!127 = !DILocation(line: 291, scope: !62)
!128 = !DILocation(line: 298, column: 5, scope: !62)
!129 = !DILocation(line: 159, column: 5, scope: !74)
!130 = !DILocation(line: 159, scope: !74)
!131 = !DILocation(line: 160, column: 5, scope: !74)
!132 = !DILocation(line: 160, scope: !74)
!133 = !DILocation(line: 163, column: 5, scope: !74)
!134 = !DILocation(line: 163, scope: !74)
!135 = !DILocation(line: 166, column: 5, scope: !74)
!136 = !DILocation(line: 166, scope: !74)
!137 = !DILocation(line: 171, column: 44, scope: !74)
!138 = !DILocation(line: 177, column: 5, scope: !74)
!139 = !DILocation(line: 177, scope: !74)
!140 = !DILocation(line: 168, column: 44, scope: !74)
!141 = !DILocation(line: 170, column: 13, scope: !74)
!142 = !DILocation(line: 170, scope: !74)
!143 = !DILocation(line: 178, column: 34, scope: !74)
!144 = !DILocation(line: 179, column: 5, scope: !74)
!145 = !DILocation(line: 179, scope: !74)
!146 = !DILocation(line: 180, column: 5, scope: !74)
!147 = !DILocation(line: 180, scope: !74)
!148 = !DILocation(line: 182, column: 5, scope: !74)
!149 = !DILocation(line: 182, scope: !74)
!150 = !DILocation(line: 184, column: 9, scope: !74)
!151 = !DILocation(line: 184, scope: !74)
!152 = !DILocation(line: 186, column: 9, scope: !74)
!153 = !DILocation(line: 186, scope: !74)
!154 = !DILocation(line: 187, column: 17, scope: !74)
!155 = !DILocation(line: 190, column: 9, scope: !74)
!156 = !DILocation(line: 190, scope: !74)
!157 = !DILocation(line: 191, column: 17, scope: !74)
!158 = !DILocation(line: 195, column: 5, scope: !74)
!159 = !DILocation(line: 195, scope: !74)
!160 = !DILocation(line: 196, column: 5, scope: !74)
!161 = !DILocation(line: 196, scope: !74)
!162 = !DILocation(line: 197, column: 5, scope: !74)
!163 = !DILocation(line: 197, scope: !74)
!164 = !DILocation(line: 201, column: 5, scope: !74)
!165 = !DILocation(line: 201, scope: !74)
!166 = !DILocation(line: 202, column: 5, scope: !74)
!167 = !DILocation(line: 202, scope: !74)
!168 = !DILocation(line: 203, column: 5, scope: !74)
!169 = !DILocation(line: 203, scope: !74)
!170 = !DILocation(line: 204, column: 5, scope: !74)
!171 = !DILocation(line: 204, scope: !74)
!172 = !DILocation(line: 211, column: 5, scope: !74)
!173 = !DILocation(line: 211, scope: !74)
!174 = !DILocation(line: 212, column: 5, scope: !74)
!175 = !DILocation(line: 212, scope: !74)
!176 = !DILocation(line: 219, column: 5, scope: !74)
!177 = !DILocation(line: 219, scope: !74)
!178 = !DILocation(line: 220, column: 5, scope: !74)
!179 = !DILocation(line: 220, scope: !74)
!180 = !DILocation(line: 221, column: 34, scope: !74)
!181 = !DILocation(line: 222, column: 5, scope: !74)
!182 = !DILocation(line: 222, scope: !74)
!183 = !DILocation(line: 223, column: 5, scope: !74)
!184 = !DILocation(line: 223, scope: !74)
!185 = !DILocation(line: 226, column: 5, scope: !74)
!186 = !DILocation(line: 226, scope: !74)
!187 = !DILocation(line: 228, column: 9, scope: !74)
!188 = !DILocation(line: 228, scope: !74)
!189 = !DILocation(line: 231, column: 9, scope: !74)
!190 = !DILocation(line: 231, scope: !74)
!191 = !DILocation(line: 232, column: 18, scope: !74)
!192 = !DILocation(line: 235, column: 9, scope: !74)
!193 = !DILocation(line: 235, scope: !74)
!194 = !DILocation(line: 236, column: 18, scope: !74)
!195 = !DILocation(line: 243, column: 5, scope: !74)
!196 = !DILocation(line: 243, scope: !74)
!197 = !DILocation(line: 247, column: 5, scope: !74)
!198 = !DILocation(line: 247, scope: !74)
!199 = !DILocation(line: 254, column: 5, scope: !74)
!200 = !DILocation(line: 254, scope: !74)
!201 = !DILocation(line: 255, column: 5, scope: !74)
!202 = !DILocation(line: 255, scope: !74)
!203 = !DILocation(line: 256, column: 5, scope: !74)
!204 = !DILocation(line: 256, scope: !74)
!205 = distinct !DISubprogram(name: "codegen_for_cond_infinite", linkageName: "codegen_for_cond_infinite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211, !212}
!207 = !DILocalVariable(name: "fn_val", scope: !205, file: !1, line: 302, type: !7)
!208 = !DILocalVariable(name: "b", scope: !205, file: !1, line: 303, type: !7)
!209 = !DILocalVariable(name: "body_bb", scope: !205, file: !1, line: 305, type: !7)
!210 = !DILocalVariable(name: "end_bb", scope: !205, file: !1, line: 306, type: !7)
!211 = !DILocalVariable(name: "_val", scope: !205, file: !1, line: 312, type: !7)
!212 = !DILocalVariable(name: "cur_bb", scope: !205, file: !1, line: 315, type: !7)
!213 = !DILocation(line: 302, column: 5, scope: !205)
!214 = !DILocation(line: 302, scope: !205)
!215 = !DILocation(line: 303, column: 5, scope: !205)
!216 = !DILocation(line: 303, scope: !205)
!217 = !DILocation(line: 305, column: 5, scope: !205)
!218 = !DILocation(line: 305, scope: !205)
!219 = !DILocation(line: 306, column: 5, scope: !205)
!220 = !DILocation(line: 306, scope: !205)
!221 = !DILocation(line: 312, column: 5, scope: !205)
!222 = !DILocation(line: 312, scope: !205)
!223 = !DILocation(line: 315, column: 5, scope: !205)
!224 = !DILocation(line: 315, scope: !205)
!225 = !DILocation(line: 322, column: 5, scope: !205)
!226 = distinct !DISubprogram(name: "codegen_break", linkageName: "codegen_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228, !229}
!228 = !DILocalVariable(name: "bb", scope: !226, file: !1, line: 330, type: !7)
!229 = !DILocalVariable(name: "dead_bb", scope: !226, file: !1, line: 334, type: !7)
!230 = !DILocation(line: 330, column: 5, scope: !226)
!231 = !DILocation(line: 330, scope: !226)
!232 = !DILocation(line: 334, column: 9, scope: !226)
!233 = !DILocation(line: 334, scope: !226)
!234 = !DILocation(line: 337, column: 5, scope: !226)
!235 = distinct !DISubprogram(name: "codegen_continue", linkageName: "codegen_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238}
!237 = !DILocalVariable(name: "bb", scope: !235, file: !1, line: 341, type: !7)
!238 = !DILocalVariable(name: "dead_bb", scope: !235, file: !1, line: 345, type: !7)
!239 = !DILocation(line: 341, column: 5, scope: !235)
!240 = !DILocation(line: 341, scope: !235)
!241 = !DILocation(line: 345, column: 9, scope: !235)
!242 = !DILocation(line: 345, scope: !235)
!243 = !DILocation(line: 348, column: 5, scope: !235)
!244 = distinct !DISubprogram(name: "codegen_defer_call", linkageName: "codegen_defer_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!245 = !DILocation(line: 360, column: 13, scope: !244)
!246 = !DILocation(line: 364, column: 5, scope: !244)
!247 = distinct !DISubprogram(name: "register_defer", linkageName: "register_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260}
!249 = !DILocalVariable(name: "fn_val", scope: !247, file: !1, line: 370, type: !7)
!250 = !DILocalVariable(name: "arg_al", scope: !247, file: !1, line: 371, type: !7)
!251 = !DILocalVariable(name: "n_args", scope: !247, file: !1, line: 372, type: !7)
!252 = !DILocalVariable(name: "name", scope: !247, file: !1, line: 375, type: !7)
!253 = !DILocalVariable(name: "field", scope: !247, file: !1, line: 384, type: !7)
!254 = !DILocalVariable(name: "rx", scope: !247, file: !1, line: 385, type: !7)
!255 = !DILocalVariable(name: "rn", scope: !247, file: !1, line: 388, type: !7)
!256 = !DILocalVariable(name: "st", scope: !247, file: !1, line: 389, type: !7)
!257 = !DILocalVariable(name: "mn", scope: !247, file: !1, line: 396, type: !7)
!258 = !DILocalVariable(name: "rv", scope: !247, file: !1, line: 399, type: !7)
!259 = !DILocalVariable(name: "qn", scope: !247, file: !1, line: 406, type: !7)
!260 = !DILocalVariable(name: "av", scope: !247, file: !1, line: 421, type: !7)
!261 = !DILocation(line: 370, column: 5, scope: !247)
!262 = !DILocation(line: 370, scope: !247)
!263 = !DILocation(line: 371, column: 5, scope: !247)
!264 = !DILocation(line: 371, scope: !247)
!265 = !DILocation(line: 372, column: 5, scope: !247)
!266 = !DILocation(line: 372, scope: !247)
!267 = !DILocation(line: 417, column: 16, scope: !247)
!268 = !DILocation(line: 375, column: 13, scope: !247)
!269 = !DILocation(line: 375, scope: !247)
!270 = !DILocation(line: 376, column: 20, scope: !247)
!271 = !DILocation(line: 381, column: 20, scope: !247)
!272 = !DILocation(line: 379, column: 17, scope: !247)
!273 = !DILocation(line: 384, column: 13, scope: !247)
!274 = !DILocation(line: 384, scope: !247)
!275 = !DILocation(line: 385, column: 13, scope: !247)
!276 = !DILocation(line: 385, scope: !247)
!277 = !DILocation(line: 414, column: 24, scope: !247)
!278 = !DILocation(line: 388, column: 21, scope: !247)
!279 = !DILocation(line: 388, scope: !247)
!280 = !DILocation(line: 389, column: 21, scope: !247)
!281 = !DILocation(line: 389, scope: !247)
!282 = !DILocation(line: 412, column: 28, scope: !247)
!283 = !DILocation(line: 403, column: 25, scope: !247)
!284 = !DILocation(line: 406, column: 21, scope: !247)
!285 = !DILocation(line: 406, scope: !247)
!286 = !DILocation(line: 407, column: 28, scope: !247)
!287 = !DILocation(line: 394, column: 29, scope: !247)
!288 = !DILocation(line: 396, column: 25, scope: !247)
!289 = !DILocation(line: 396, scope: !247)
!290 = !DILocation(line: 397, column: 32, scope: !247)
!291 = !DILocation(line: 398, column: 32, scope: !247)
!292 = !DILocation(line: 399, column: 25, scope: !247)
!293 = !DILocation(line: 399, scope: !247)
!294 = !DILocation(line: 400, column: 32, scope: !247)
!295 = !DILocation(line: 410, column: 25, scope: !247)
!296 = !DILocation(line: 419, column: 22, scope: !247)
!297 = !DILocation(line: 421, column: 9, scope: !247)
!298 = !DILocation(line: 421, scope: !247)
!299 = !DILocation(line: 422, column: 16, scope: !247)
!300 = !DILocation(line: 426, column: 5, scope: !247)
!301 = distinct !DISubprogram(name: "emit_defer_cleanup", linkageName: "emit_defer_cleanup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !302)
!302 = !{!303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314}
!303 = !DILocalVariable(name: "i", scope: !301, file: !1, line: 433, type: !7)
!304 = !DILocalVariable(name: "fn_ret_is_ptr", scope: !301, file: !1, line: 436, type: !7)
!305 = !DILocalVariable(name: "fn_llvm_ty", scope: !301, file: !1, line: 438, type: !7)
!306 = !DILocalVariable(name: "fn_ret_llvm", scope: !301, file: !1, line: 439, type: !7)
!307 = !DILocalVariable(name: "tag", scope: !301, file: !1, line: 446, type: !7)
!308 = !DILocalVariable(name: "rv_ptr", scope: !301, file: !1, line: 449, type: !7)
!309 = !DILocalVariable(name: "tag_i8", scope: !301, file: !1, line: 450, type: !7)
!310 = !DILocalVariable(name: "mask", scope: !301, file: !1, line: 454, type: !7)
!311 = !DILocalVariable(name: "zero", scope: !301, file: !1, line: 457, type: !7)
!312 = !DILocalVariable(name: "cond", scope: !301, file: !1, line: 458, type: !7)
!313 = !DILocalVariable(name: "run_bb", scope: !301, file: !1, line: 459, type: !7)
!314 = !DILocalVariable(name: "skip_bb", scope: !301, file: !1, line: 460, type: !7)
!315 = !DILocation(line: 433, column: 5, scope: !301)
!316 = !DILocation(line: 433, scope: !301)
!317 = !DILocation(line: 434, column: 17, scope: !301)
!318 = !DILocation(line: 436, column: 5, scope: !301)
!319 = !DILocation(line: 436, scope: !301)
!320 = !DILocation(line: 438, column: 9, scope: !301)
!321 = !DILocation(line: 438, scope: !301)
!322 = !DILocation(line: 439, column: 9, scope: !301)
!323 = !DILocation(line: 439, scope: !301)
!324 = !DILocation(line: 440, column: 23, scope: !301)
!325 = !DILocation(line: 442, column: 5, scope: !301)
!326 = !DILocation(line: 443, column: 11, scope: !301)
!327 = !DILocation(line: 460, column: 13, scope: !301)
!328 = !DILocation(line: 446, column: 13, scope: !301)
!329 = !DILocation(line: 446, scope: !301)
!330 = !DILocation(line: 449, column: 17, scope: !301)
!331 = !DILocation(line: 449, scope: !301)
!332 = !DILocation(line: 450, column: 17, scope: !301)
!333 = !DILocation(line: 450, scope: !301)
!334 = !DILocation(line: 451, column: 21, scope: !301)
!335 = !DILocation(line: 454, column: 17, scope: !301)
!336 = !DILocation(line: 454, scope: !301)
!337 = !DILocation(line: 455, column: 21, scope: !301)
!338 = !DILocation(line: 457, column: 13, scope: !301)
!339 = !DILocation(line: 457, scope: !301)
!340 = !DILocation(line: 458, column: 13, scope: !301)
!341 = !DILocation(line: 458, scope: !301)
!342 = !DILocation(line: 459, column: 13, scope: !301)
!343 = !DILocation(line: 459, scope: !301)
!344 = !DILocation(line: 460, scope: !301)
!345 = distinct !DISubprogram(name: "emit_one_defer", linkageName: "emit_one_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !346)
!346 = !{!347, !348, !349, !350, !351, !352}
!347 = !DILocalVariable(name: "fn_val", scope: !345, file: !1, line: 474, type: !7)
!348 = !DILocalVariable(name: "ac", scope: !345, file: !1, line: 475, type: !7)
!349 = !DILocalVariable(name: "args", scope: !345, file: !1, line: 476, type: !7)
!350 = !DILocalVariable(name: "ap", scope: !345, file: !1, line: 478, type: !7)
!351 = !DILocalVariable(name: "ld", scope: !345, file: !1, line: 480, type: !7)
!352 = !DILocalVariable(name: "ft", scope: !345, file: !1, line: 484, type: !7)
!353 = !DILocation(line: 474, column: 5, scope: !345)
!354 = !DILocation(line: 474, scope: !345)
!355 = !DILocation(line: 475, column: 5, scope: !345)
!356 = !DILocation(line: 475, scope: !345)
!357 = !DILocation(line: 476, column: 5, scope: !345)
!358 = !DILocation(line: 476, scope: !345)
!359 = !DILocation(line: 478, column: 9, scope: !345)
!360 = !DILocation(line: 478, scope: !345)
!361 = !DILocation(line: 480, column: 13, scope: !345)
!362 = !DILocation(line: 484, column: 5, scope: !345)
!363 = !DILocation(line: 484, scope: !345)
!364 = !DILocation(line: 480, scope: !345)

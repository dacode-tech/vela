; ModuleID = 'bootstrap/stage2/src/codegen/stmt.vl'
source_filename = "bootstrap/stage2/src/codegen/stmt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Stmt = type { i8, i64 }
%Expr = type { i8, i64 }
%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"addaug\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"subaug\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mulaug\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"divaug\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remaug\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"andaug\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"oraug\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xoraug\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shlaug\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shraug\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cur\00" }>
@.vstr.18 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"undefined variable in assignment: (variable not found)\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcur\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ret.ptr0\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.54 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.55 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.56 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.57 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"substr\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @eprintln(ptr)

declare ptr @infer_field_expr_type(ptr, ptr)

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

define i64 @codegen_stmt(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %stmt = alloca ptr, align 8
  store ptr %1, ptr %stmt, align 8
  %stmt1 = load ptr, ptr %stmt, align 8
  %v.i64 = ptrtoint ptr %stmt1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Stmt.VarDecl()
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next156
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 0, !dbg !6

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %ctx2 = load i64, ptr %ctx, align 8
  %xm.ptr = inttoptr i64 %payload to ptr
  %fget = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr)
  %call = call i64 @pos_line(i64 %fget)
  %xm.ptr3 = inttoptr i64 %payload to ptr
  %fget4 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr3)
  %call5 = call i64 @pos_col(i64 %fget4)
  %call6 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx2, i64 %call, i64 %call5)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !7
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !7
  %a.ptr8 = inttoptr i64 %payload to ptr, !dbg !7
  %call9 = call i64 @codegen_var_decl(ptr %a.ptr, ptr %a.ptr8), !dbg !7
  ret i64 %call9, !dbg !7

match.next:                                       ; preds = %tag.done
  %ctor.ptr11 = call ptr @Stmt.ConstDecl(), !dbg !7
  %ctag.ptr12 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr11, i32 0, i32 0, !dbg !7
  %ctag.i813 = load i8, ptr %ctag.ptr12, align 1, !dbg !7
  %ctag14 = zext i8 %ctag.i813 to i64, !dbg !7
  %match.cmp15 = icmp eq i64 %tag, %ctag14, !dbg !7
  br i1 %match.cmp15, label %match.arm10, label %match.next16, !dbg !7

match.arm10:                                      ; preds = %match.next
  %subj.ptr217 = inttoptr i64 %v.i64 to ptr, !dbg !7
  %pay.ptr18 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr217, i32 0, i32 1, !dbg !7
  %payload19 = load i64, ptr %pay.ptr18, align 8, !dbg !7
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !7
  %xm.ptr21 = inttoptr i64 %payload19 to ptr, !dbg !7
  %fget22 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr21), !dbg !7
  %call23 = call i64 @pos_line(i64 %fget22), !dbg !7
  %xm.ptr24 = inttoptr i64 %payload19 to ptr, !dbg !7
  %fget25 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr24), !dbg !7
  %call26 = call i64 @pos_col(i64 %fget25), !dbg !7
  %call27 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx20, i64 %call23, i64 %call26), !dbg !7
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !8
  %a.ptr30 = inttoptr i64 %payload19 to ptr, !dbg !8
  %call31 = call i64 @codegen_const_decl(ptr %a.ptr29, ptr %a.ptr30), !dbg !8
  ret i64 %call31, !dbg !8

match.next16:                                     ; preds = %match.next
  %ctor.ptr33 = call ptr @Stmt.Assign(), !dbg !8
  %ctag.ptr34 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr33, i32 0, i32 0, !dbg !8
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !8
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !8
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !8
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !8

match.arm32:                                      ; preds = %match.next16
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr40 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr239, i32 0, i32 1, !dbg !8
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !8
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !8
  %xm.ptr43 = inttoptr i64 %payload41 to ptr, !dbg !8
  %fget44 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr43), !dbg !8
  %call45 = call i64 @pos_line(i64 %fget44), !dbg !8
  %xm.ptr46 = inttoptr i64 %payload41 to ptr, !dbg !8
  %fget47 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr46), !dbg !8
  %call48 = call i64 @pos_col(i64 %fget47), !dbg !8
  %call49 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx42, i64 %call45, i64 %call48), !dbg !8
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !9
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !9
  %a.ptr52 = inttoptr i64 %payload41 to ptr, !dbg !9
  %call53 = call i64 @codegen_assign(ptr %a.ptr51, ptr %a.ptr52), !dbg !9
  ret i64 %call53, !dbg !9

match.next38:                                     ; preds = %match.next16
  %ctor.ptr55 = call ptr @Stmt.Return(), !dbg !9
  %ctag.ptr56 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr55, i32 0, i32 0, !dbg !9
  %ctag.i857 = load i8, ptr %ctag.ptr56, align 1, !dbg !9
  %ctag58 = zext i8 %ctag.i857 to i64, !dbg !9
  %match.cmp59 = icmp eq i64 %tag, %ctag58, !dbg !9
  br i1 %match.cmp59, label %match.arm54, label %match.next60, !dbg !9

match.arm54:                                      ; preds = %match.next38
  %subj.ptr261 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr62 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr261, i32 0, i32 1, !dbg !9
  %payload63 = load i64, ptr %pay.ptr62, align 8, !dbg !9
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !9
  %xm.ptr65 = inttoptr i64 %payload63 to ptr, !dbg !9
  %fget66 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr65), !dbg !9
  %call67 = call i64 @pos_line(i64 %fget66), !dbg !9
  %xm.ptr68 = inttoptr i64 %payload63 to ptr, !dbg !9
  %fget69 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr68), !dbg !9
  %call70 = call i64 @pos_col(i64 %fget69), !dbg !9
  %call71 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx64, i64 %call67, i64 %call70), !dbg !9
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !10
  %a.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !10
  %a.ptr74 = inttoptr i64 %payload63 to ptr, !dbg !10
  %call75 = call i64 @codegen_return(ptr %a.ptr73, ptr %a.ptr74), !dbg !10
  ret i64 %call75, !dbg !10

match.next60:                                     ; preds = %match.next38
  %ctor.ptr77 = call ptr @Stmt.Expr(), !dbg !10
  %ctag.ptr78 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr77, i32 0, i32 0, !dbg !10
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !10
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !10
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !10
  br i1 %match.cmp81, label %match.arm76, label %match.next82, !dbg !10

match.arm76:                                      ; preds = %match.next60
  %subj.ptr283 = inttoptr i64 %v.i64 to ptr, !dbg !10
  %pay.ptr84 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr283, i32 0, i32 1, !dbg !10
  %payload85 = load i64, ptr %pay.ptr84, align 8, !dbg !10
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !11
  %xm.ptr87 = inttoptr i64 %payload85 to ptr, !dbg !11
  %fget88 = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr87), !dbg !11
  %call89 = call i64 @codegen_expr(i64 %ctx86, i64 %fget88), !dbg !11
  ret i64 %call89, !dbg !11

match.next82:                                     ; preds = %match.next60
  %ctor.ptr91 = call ptr @Stmt.For(), !dbg !11
  %ctag.ptr92 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr91, i32 0, i32 0, !dbg !11
  %ctag.i893 = load i8, ptr %ctag.ptr92, align 1, !dbg !11
  %ctag94 = zext i8 %ctag.i893 to i64, !dbg !11
  %match.cmp95 = icmp eq i64 %tag, %ctag94, !dbg !11
  br i1 %match.cmp95, label %match.arm90, label %match.next96, !dbg !11

match.arm90:                                      ; preds = %match.next82
  %subj.ptr297 = inttoptr i64 %v.i64 to ptr, !dbg !11
  %pay.ptr98 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr297, i32 0, i32 1, !dbg !11
  %payload99 = load i64, ptr %pay.ptr98, align 8, !dbg !11
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !11
  %xm.ptr101 = inttoptr i64 %payload99 to ptr, !dbg !11
  %fget102 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr101), !dbg !11
  %call103 = call i64 @pos_line(i64 %fget102), !dbg !11
  %xm.ptr104 = inttoptr i64 %payload99 to ptr, !dbg !11
  %fget105 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr104), !dbg !11
  %call106 = call i64 @pos_col(i64 %fget105), !dbg !11
  %call107 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx100, i64 %call103, i64 %call106), !dbg !11
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !12
  %call109 = call i64 @codegen_for(i64 %ctx108, i64 %payload99), !dbg !12
  ret i64 %call109, !dbg !12

match.next96:                                     ; preds = %match.next82
  %ctor.ptr111 = call ptr @Stmt.Break(), !dbg !12
  %ctag.ptr112 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr111, i32 0, i32 0, !dbg !12
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !12
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !12
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !12
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !12

match.arm110:                                     ; preds = %match.next96
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %pay.ptr118 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2117, i32 0, i32 1, !dbg !12
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !12
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !12
  %xm.ptr121 = inttoptr i64 %payload119 to ptr, !dbg !12
  %fget122 = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr121), !dbg !12
  %call123 = call i64 @pos_line(i64 %fget122), !dbg !12
  %xm.ptr124 = inttoptr i64 %payload119 to ptr, !dbg !12
  %fget125 = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr124), !dbg !12
  %call126 = call i64 @pos_col(i64 %fget125), !dbg !12
  %call127 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx120, i64 %call123, i64 %call126), !dbg !12
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !13
  %call129 = call i64 @codegen_break(i64 %ctx128), !dbg !13
  ret i64 %call129, !dbg !13

match.next116:                                    ; preds = %match.next96
  %ctor.ptr131 = call ptr @Stmt.Continue(), !dbg !13
  %ctag.ptr132 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr131, i32 0, i32 0, !dbg !13
  %ctag.i8133 = load i8, ptr %ctag.ptr132, align 1, !dbg !13
  %ctag134 = zext i8 %ctag.i8133 to i64, !dbg !13
  %match.cmp135 = icmp eq i64 %tag, %ctag134, !dbg !13
  br i1 %match.cmp135, label %match.arm130, label %match.next136, !dbg !13

match.arm130:                                     ; preds = %match.next116
  %subj.ptr2137 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr138 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2137, i32 0, i32 1, !dbg !13
  %payload139 = load i64, ptr %pay.ptr138, align 8, !dbg !13
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !13
  %xm.ptr141 = inttoptr i64 %payload139 to ptr, !dbg !13
  %fget142 = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr141), !dbg !13
  %call143 = call i64 @pos_line(i64 %fget142), !dbg !13
  %xm.ptr144 = inttoptr i64 %payload139 to ptr, !dbg !13
  %fget145 = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr144), !dbg !13
  %call146 = call i64 @pos_col(i64 %fget145), !dbg !13
  %call147 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx140, i64 %call143, i64 %call146), !dbg !13
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !14
  %call149 = call i64 @codegen_continue(i64 %ctx148), !dbg !14
  ret i64 %call149, !dbg !14

match.next136:                                    ; preds = %match.next116
  %ctor.ptr151 = call ptr @Stmt.Defer(), !dbg !14
  %ctag.ptr152 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr151, i32 0, i32 0, !dbg !14
  %ctag.i8153 = load i8, ptr %ctag.ptr152, align 1, !dbg !14
  %ctag154 = zext i8 %ctag.i8153 to i64, !dbg !14
  %match.cmp155 = icmp eq i64 %tag, %ctag154, !dbg !14
  br i1 %match.cmp155, label %match.arm150, label %match.next156, !dbg !14

match.arm150:                                     ; preds = %match.next136
  %subj.ptr2157 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr158 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2157, i32 0, i32 1, !dbg !14
  %payload159 = load i64, ptr %pay.ptr158, align 8, !dbg !14
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !14
  %xm.ptr161 = inttoptr i64 %payload159 to ptr, !dbg !14
  %fget162 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr161), !dbg !14
  %call163 = call i64 @pos_line(i64 %fget162), !dbg !14
  %xm.ptr164 = inttoptr i64 %payload159 to ptr, !dbg !14
  %fget165 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr164), !dbg !14
  %call166 = call i64 @pos_col(i64 %fget165), !dbg !14
  %call167 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx160, i64 %call163, i64 %call166), !dbg !14
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !15
  %xm.ptr169 = inttoptr i64 %payload159 to ptr, !dbg !15
  %fget170 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr169), !dbg !15
  %call171 = call i64 @codegen_defer_call(i64 %ctx168, i64 %fget170, i64 0), !dbg !15
  ret i64 %call171, !dbg !15

match.next156:                                    ; preds = %match.next136
  %ctor.ptr173 = call ptr @Stmt.Errdefer(), !dbg !15
  %ctag.ptr174 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr173, i32 0, i32 0, !dbg !15
  %ctag.i8175 = load i8, ptr %ctag.ptr174, align 1, !dbg !15
  %ctag176 = zext i8 %ctag.i8175 to i64, !dbg !15
  %match.cmp177 = icmp eq i64 %tag, %ctag176, !dbg !15
  br i1 %match.cmp177, label %match.arm172, label %match.end, !dbg !15

match.arm172:                                     ; preds = %match.next156
  %subj.ptr2178 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr179 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2178, i32 0, i32 1, !dbg !15
  %payload180 = load i64, ptr %pay.ptr179, align 8, !dbg !15
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !15
  %xm.ptr182 = inttoptr i64 %payload180 to ptr, !dbg !15
  %fget183 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr182), !dbg !15
  %call184 = call i64 @pos_line(i64 %fget183), !dbg !15
  %xm.ptr185 = inttoptr i64 %payload180 to ptr, !dbg !15
  %fget186 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr185), !dbg !15
  %call187 = call i64 @pos_col(i64 %fget186), !dbg !15
  %call188 = call i64 @CodegenCtx.set_debug_loc(i64 %ctx181, i64 %call184, i64 %call187), !dbg !15
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !5
  %xm.ptr190 = inttoptr i64 %payload180 to ptr, !dbg !5
  %fget191 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr190), !dbg !5
  %call192 = call i64 @codegen_defer_call(i64 %ctx189, i64 %fget191, i64 1), !dbg !5
  ret i64 %call192, !dbg !5
}

declare i64 @Stmt.VarDecl()

declare i64 @CodegenCtx.set_debug_loc(i64, i64, i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

define internal i64 @codegen_var_decl(ptr %0, ptr %1) !dbg !16 {
entry:
  %ctx = alloca ptr, align 8, !dbg !6
  store ptr %0, ptr %ctx, align 8, !dbg !6
  %s = alloca ptr, align 8, !dbg !6
  store ptr %1, ptr %s, align 8, !dbg !6
  %type_name = alloca ptr, align 8, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !23
    #dbg_declare(ptr %type_name, !18, !DIExpression(), !24)
  %s1 = load i64, ptr %s, align 8, !dbg !23
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !23
  %fget = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !23
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %fget, 255, !dbg !23
  %tag.val = call i64 @Option.Some(), !dbg !23
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; preds = %match.arm4, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  %type_name7 = load ptr, ptr %type_name, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %type_name7 to i64, !dbg !25
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !25
  %cond = trunc i64 %streq to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !23
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !25
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !25
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !25
  %call = call ptr @detect_expr_type(ptr %a.ptr, ptr %a.ptr3), !dbg !25
  %r.i64 = ptrtoint ptr %call to i64, !dbg !25
  store i64 %r.i64, ptr %type_name, align 8, !dbg !25
  store i64 %r.i64, ptr %match.res, align 8, !dbg !25
  br label %match.end, !dbg !25

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !25
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !25
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !25

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !25

then:                                             ; preds = %match.end
  %s8 = load i64, ptr %s, align 8, !dbg !26
  %xm.ptr9 = inttoptr i64 %s8 to ptr, !dbg !26
  %fget10 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr9), !dbg !26
  %a.ptr11 = inttoptr i64 %fget10 to ptr, !dbg !26
  %call12 = call ptr @extract_type_annotation(ptr %a.ptr11), !dbg !26
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !26
  store i64 %r.i6413, ptr %type_name, align 8, !dbg !26
  br label %merge, !dbg !26

else:                                             ; preds = %match.end
  br label %merge, !dbg !26

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i6413, %then ], [ 0, %else ], !dbg !26
  %alloca = alloca i64, align 8, !dbg !27
  store i64 0, ptr %alloca, align 8, !dbg !27
    #dbg_declare(ptr %alloca, !20, !DIExpression(), !28)
  %call14 = call i64 @abi_is_typed(), !dbg !27
  %ne = icmp ne i64 %call14, 0, !dbg !27
  %ne.i64 = zext i1 %ne to i64, !dbg !27
  %and.l = trunc i64 %ne.i64 to i1, !dbg !27
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !27

and.rhs:                                          ; preds = %merge
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !27
  %type_name16 = load ptr, ptr %type_name, align 8, !dbg !27
  %v.i6417 = ptrtoint ptr %type_name16 to i64, !dbg !27
  %call18 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx15, i64 %v.i6417), !dbg !27
  %ne19 = icmp ne i64 %call18, 0, !dbg !27
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !27
  %or.l = trunc i64 %ne.i6420 to i1, !dbg !27
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !27

and.merge:                                        ; preds = %or.merge29, %merge
  %and = phi i64 [ 0, %merge ], [ %or33, %or.merge29 ], !dbg !27
  %cond34 = trunc i64 %and to i1, !dbg !27
  br i1 %cond34, label %then35, label %else36, !dbg !27

or.rhs:                                           ; preds = %and.rhs
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !27
  %type_name22 = load ptr, ptr %type_name, align 8, !dbg !27
  %v.i6423 = ptrtoint ptr %type_name22 to i64, !dbg !27
  %call24 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx21, i64 %v.i6423), !dbg !27
  %ne25 = icmp ne i64 %call24, 0, !dbg !27
  %ne.i6426 = zext i1 %ne25 to i64, !dbg !27
  br label %or.merge, !dbg !27

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %ne.i6426, %or.rhs ], !dbg !27
  %or.l27 = trunc i64 %or to i1, !dbg !27
  br i1 %or.l27, label %or.merge29, label %or.rhs28, !dbg !27

or.rhs28:                                         ; preds = %or.merge
  %type_name30 = load ptr, ptr %type_name, align 8, !dbg !27
  %v.i6431 = ptrtoint ptr %type_name30 to i64, !dbg !27
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !27
  br label %or.merge29, !dbg !27

or.merge29:                                       ; preds = %or.rhs28, %or.merge
  %or33 = phi i64 [ 1, %or.merge ], [ %streq32, %or.rhs28 ], !dbg !27
  %and.r = trunc i64 %or33 to i1, !dbg !27
  br label %and.merge, !dbg !27

then35:                                           ; preds = %and.merge
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !29
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !29
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !29
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !29
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !29
  %fget43 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr42), !dbg !29
  %s44 = load i64, ptr %s, align 8, !dbg !29
  %xm.ptr45 = inttoptr i64 %s44 to ptr, !dbg !29
  %fget46 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr45), !dbg !29
  %a.ptr47 = inttoptr i64 %fget46 to ptr, !dbg !29
  %call48 = call i64 @LLVMBuildAlloca(i64 %fget40, i64 %fget43, ptr %a.ptr47), !dbg !29
  store i64 %call48, ptr %alloca, align 8, !dbg !29
  br label %merge37, !dbg !29

else36:                                           ; preds = %and.merge
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !30
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !30
  %fget51 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr50), !dbg !30
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !30
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !30
  %fget54 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr53), !dbg !30
  %s55 = load i64, ptr %s, align 8, !dbg !30
  %xm.ptr56 = inttoptr i64 %s55 to ptr, !dbg !30
  %fget57 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr56), !dbg !30
  %a.ptr58 = inttoptr i64 %fget57 to ptr, !dbg !30
  %call59 = call i64 @LLVMBuildAlloca(i64 %fget51, i64 %fget54, ptr %a.ptr58), !dbg !30
  store i64 %call59, ptr %alloca, align 8, !dbg !30
  br label %merge37, !dbg !30

merge37:                                          ; preds = %else36, %then35
  %ifval60 = phi i64 [ %call48, %then35 ], [ %call59, %else36 ], !dbg !30
  %call61 = call i64 @abi_is_typed(), !dbg !31
  %ne62 = icmp ne i64 %call61, 0, !dbg !31
  %ne.i6463 = zext i1 %ne62 to i64, !dbg !31
  %and.l64 = trunc i64 %ne.i6463 to i1, !dbg !31
  br i1 %and.l64, label %and.rhs65, label %and.merge66, !dbg !31

and.rhs65:                                        ; preds = %merge37
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !31
  %type_name68 = load ptr, ptr %type_name, align 8, !dbg !31
  %v.i6469 = ptrtoint ptr %type_name68 to i64, !dbg !31
  %call70 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx67, i64 %v.i6469), !dbg !31
  %ne71 = icmp ne i64 %call70, 0, !dbg !31
  %ne.i6472 = zext i1 %ne71 to i64, !dbg !31
  %or.l73 = trunc i64 %ne.i6472 to i1, !dbg !31
  br i1 %or.l73, label %or.merge75, label %or.rhs74, !dbg !31

and.merge66:                                      ; preds = %or.merge85, %merge37
  %and91 = phi i64 [ 0, %merge37 ], [ %or89, %or.merge85 ], !dbg !31
  %is_struct_alloca = alloca i64, align 8, !dbg !31
  store i64 %and91, ptr %is_struct_alloca, align 8, !dbg !31
    #dbg_declare(ptr %is_struct_alloca, !21, !DIExpression(), !32)
  %s92 = load i64, ptr %s, align 8, !dbg !31
  %xm.ptr93 = inttoptr i64 %s92 to ptr, !dbg !31
  %fget94 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr93), !dbg !31
  %match.res95 = alloca i64, align 8, !dbg !31
  store i64 0, ptr %match.res95, align 8, !dbg !31
  %tag96 = and i64 %fget94, 255, !dbg !31
  %tag.val99 = call i64 @Option.Some(), !dbg !31
  %match.cmp100 = icmp eq i64 %tag96, %tag.val99, !dbg !31
  br i1 %match.cmp100, label %match.arm98, label %match.next101, !dbg !31

or.rhs74:                                         ; preds = %and.rhs65
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !31
  %type_name77 = load ptr, ptr %type_name, align 8, !dbg !31
  %v.i6478 = ptrtoint ptr %type_name77 to i64, !dbg !31
  %call79 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx76, i64 %v.i6478), !dbg !31
  %ne80 = icmp ne i64 %call79, 0, !dbg !31
  %ne.i6481 = zext i1 %ne80 to i64, !dbg !31
  br label %or.merge75, !dbg !31

or.merge75:                                       ; preds = %or.rhs74, %and.rhs65
  %or82 = phi i64 [ 1, %and.rhs65 ], [ %ne.i6481, %or.rhs74 ], !dbg !31
  %or.l83 = trunc i64 %or82 to i1, !dbg !31
  br i1 %or.l83, label %or.merge85, label %or.rhs84, !dbg !31

or.rhs84:                                         ; preds = %or.merge75
  %type_name86 = load ptr, ptr %type_name, align 8, !dbg !31
  %v.i6487 = ptrtoint ptr %type_name86 to i64, !dbg !31
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !31
  br label %or.merge85, !dbg !31

or.merge85:                                       ; preds = %or.rhs84, %or.merge75
  %or89 = phi i64 [ 1, %or.merge75 ], [ %streq88, %or.rhs84 ], !dbg !31
  %and.r90 = trunc i64 %or89 to i1, !dbg !31
  br label %and.merge66, !dbg !31

match.end97:                                      ; preds = %merge146, %match.next101, %merge110
  %match.val166 = load i64, ptr %match.res95, align 8, !dbg !33
  %type_name167 = load ptr, ptr %type_name, align 8, !dbg !33
  %v.i64168 = ptrtoint ptr %type_name167 to i64, !dbg !33
  %streq169 = call i64 @str_eq(i64 %v.i64168, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !33
  %strne.cmp = icmp eq i64 %streq169, 0, !dbg !33
  %strne = zext i1 %strne.cmp to i64, !dbg !33
  %cond170 = trunc i64 %strne to i1, !dbg !33
  br i1 %cond170, label %then171, label %else172, !dbg !33

match.arm98:                                      ; preds = %and.merge66
  %payload102 = ashr i64 %fget94, 8, !dbg !31
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !33
  %call104 = call i64 @codegen_expr(i64 %ctx103, i64 %payload102), !dbg !33
  %init_val = alloca i64, align 8, !dbg !33
  store i64 %call104, ptr %init_val, align 8, !dbg !33
    #dbg_declare(ptr %init_val, !22, !DIExpression(), !34)
  %ne105 = icmp ne i64 %call104, 0, !dbg !33
  %ne.i64106 = zext i1 %ne105 to i64, !dbg !33
  %cond107 = trunc i64 %ne.i64106 to i1, !dbg !33
  br i1 %cond107, label %then108, label %else109, !dbg !33

match.next101:                                    ; preds = %and.merge66
  %tag.val141 = call i64 @Option.None(), !dbg !33
  %match.cmp142 = icmp eq i64 %tag96, %tag.val141, !dbg !33
  br i1 %match.cmp142, label %match.arm140, label %match.end97, !dbg !33

then108:                                          ; preds = %match.arm98
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !33
  %fget113 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr112), !dbg !33
  %alloca114 = load i64, ptr %alloca, align 8, !dbg !33
  %call115 = call i64 @LLVMBuildStore(i64 %fget113, i64 %call104, i64 %alloca114), !dbg !33
  br label %merge110, !dbg !33

else109:                                          ; preds = %match.arm98
  %cond116 = trunc i64 %and91 to i1, !dbg !33
  br i1 %cond116, label %then117, label %else118, !dbg !33

merge110:                                         ; preds = %merge119, %then108
  %ifval139 = phi i64 [ %call115, %then108 ], [ %ifval138, %merge119 ], !dbg !33
  store i64 %ifval139, ptr %match.res95, align 8, !dbg !33
  br label %match.end97, !dbg !33

then117:                                          ; preds = %else109
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !33
  %fget122 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr121), !dbg !33
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !33
  %fget125 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr124), !dbg !33
  %call126 = call i64 @LLVMConstNull(i64 %fget125), !dbg !33
  %alloca127 = load i64, ptr %alloca, align 8, !dbg !33
  %call128 = call i64 @LLVMBuildStore(i64 %fget122, i64 %call126, i64 %alloca127), !dbg !33
  br label %merge119, !dbg !33

else118:                                          ; preds = %else109
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !33
  %fget131 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr130), !dbg !33
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr133 = inttoptr i64 %ctx132 to ptr, !dbg !33
  %fget134 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr133), !dbg !33
  %call135 = call i64 @LLVMConstInt(i64 %fget134, i64 0, i64 0), !dbg !33
  %alloca136 = load i64, ptr %alloca, align 8, !dbg !33
  %call137 = call i64 @LLVMBuildStore(i64 %fget131, i64 %call135, i64 %alloca136), !dbg !33
  br label %merge119, !dbg !33

merge119:                                         ; preds = %else118, %then117
  %ifval138 = phi i64 [ %call128, %then117 ], [ %call137, %else118 ], !dbg !33
  br label %merge110, !dbg !33

match.arm140:                                     ; preds = %match.next101
  %cond143 = trunc i64 %and91 to i1, !dbg !33
  br i1 %cond143, label %then144, label %else145, !dbg !33

then144:                                          ; preds = %match.arm140
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr148 = inttoptr i64 %ctx147 to ptr, !dbg !33
  %fget149 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr148), !dbg !33
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !33
  %fget152 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr151), !dbg !33
  %call153 = call i64 @LLVMConstNull(i64 %fget152), !dbg !33
  %alloca154 = load i64, ptr %alloca, align 8, !dbg !33
  %call155 = call i64 @LLVMBuildStore(i64 %fget149, i64 %call153, i64 %alloca154), !dbg !33
  br label %merge146, !dbg !33

else145:                                          ; preds = %match.arm140
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !33
  %fget158 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr157), !dbg !33
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !33
  %fget161 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr160), !dbg !33
  %call162 = call i64 @LLVMConstInt(i64 %fget161, i64 0, i64 0), !dbg !33
  %alloca163 = load i64, ptr %alloca, align 8, !dbg !33
  %call164 = call i64 @LLVMBuildStore(i64 %fget158, i64 %call162, i64 %alloca163), !dbg !33
  br label %merge146, !dbg !33

merge146:                                         ; preds = %else145, %then144
  %ifval165 = phi i64 [ %call155, %then144 ], [ %call164, %else145 ], !dbg !33
  store i64 %ifval165, ptr %match.res95, align 8, !dbg !33
  br label %match.end97, !dbg !33

then171:                                          ; preds = %match.end97
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !33
  %s175 = load i64, ptr %s, align 8, !dbg !33
  %xm.ptr176 = inttoptr i64 %s175 to ptr, !dbg !33
  %fget177 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr176), !dbg !33
  %alloca178 = load i64, ptr %alloca, align 8, !dbg !33
  %type_name179 = load ptr, ptr %type_name, align 8, !dbg !33
  %v.i64180 = ptrtoint ptr %type_name179 to i64, !dbg !33
  %call181 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx174, i64 %fget177, i64 %alloca178, i64 1, i64 %v.i64180), !dbg !33
  br label %merge173, !dbg !33

else172:                                          ; preds = %match.end97
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !33
  %s183 = load i64, ptr %s, align 8, !dbg !33
  %xm.ptr184 = inttoptr i64 %s183 to ptr, !dbg !33
  %fget185 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr184), !dbg !33
  %alloca186 = load i64, ptr %alloca, align 8, !dbg !33
  %call187 = call i64 @CodegenCtx.define_sym(i64 %ctx182, i64 %fget185, i64 %alloca186, i64 1), !dbg !33
  br label %merge173, !dbg !33

merge173:                                         ; preds = %else172, %then171
  %ifval188 = phi i64 [ %call181, %then171 ], [ %call187, %else172 ], !dbg !33
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !33
  %s190 = load i64, ptr %s, align 8, !dbg !33
  %xm.ptr191 = inttoptr i64 %s190 to ptr, !dbg !33
  %fget192 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr191), !dbg !33
  %alloca193 = load i64, ptr %alloca, align 8, !dbg !33
  %s194 = load i64, ptr %s, align 8, !dbg !33
  %xm.ptr195 = inttoptr i64 %s194 to ptr, !dbg !33
  %fget196 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr195), !dbg !33
  %call197 = call i64 @pos_line(i64 %fget196), !dbg !33
  %call198 = call i64 @CodegenCtx.emit_var_debug(i64 %ctx189, i64 %fget192, i64 %alloca193, i64 %call197), !dbg !33
  %alloca199 = load i64, ptr %alloca, align 8, !dbg !35
  ret i64 %alloca199, !dbg !35
}

declare i64 @Stmt.ConstDecl()

declare i64 @ConstDeclStmt.__field_get_pos(i64)

define internal i64 @codegen_const_decl(ptr %0, ptr %1) !dbg !36 {
entry:
  %ctx = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %ctx, align 8, !dbg !35
  %s = alloca ptr, align 8, !dbg !35
  store ptr %1, ptr %s, align 8, !dbg !35
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !41
  %s2 = load i64, ptr %s, align 8, !dbg !41
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !41
  %fget = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !41
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !41
  %val = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %val, align 8, !dbg !41
    #dbg_declare(ptr %val, !38, !DIExpression(), !42)
  %type_name = alloca ptr, align 8, !dbg !43
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !43
  %s4 = load i64, ptr %s, align 8, !dbg !43
  %xm.ptr5 = inttoptr i64 %s4 to ptr, !dbg !43
  %fget6 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr5), !dbg !43
  %a.ptr = inttoptr i64 %ctx3 to ptr, !dbg !43
  %a.ptr7 = inttoptr i64 %fget6 to ptr, !dbg !43
  %call8 = call ptr @detect_expr_type(ptr %a.ptr, ptr %a.ptr7), !dbg !43
  %r.i64 = ptrtoint ptr %call8 to i64, !dbg !43
  store i64 %r.i64, ptr %type_name, align 8, !dbg !43
    #dbg_declare(ptr %type_name, !39, !DIExpression(), !44)
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %type_name9 to i64, !dbg !43
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !43
  %cond = trunc i64 %streq to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  %s10 = load i64, ptr %s, align 8, !dbg !45
  %xm.ptr11 = inttoptr i64 %s10 to ptr, !dbg !45
  %fget12 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr11), !dbg !45
  %a.ptr13 = inttoptr i64 %fget12 to ptr, !dbg !45
  %call14 = call ptr @extract_type_annotation(ptr %a.ptr13), !dbg !45
  %r.i6415 = ptrtoint ptr %call14 to i64, !dbg !45
  store i64 %r.i6415, ptr %type_name, align 8, !dbg !45
  br label %merge, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i6415, %then ], [ 0, %else ], !dbg !45
  %type_name16 = load ptr, ptr %type_name, align 8, !dbg !45
  %v.i6417 = ptrtoint ptr %type_name16 to i64, !dbg !45
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !45
  %strne.cmp = icmp eq i64 %streq18, 0, !dbg !45
  %strne = zext i1 %strne.cmp to i64, !dbg !45
  %cond19 = trunc i64 %strne to i1, !dbg !45
  br i1 %cond19, label %then20, label %else21, !dbg !45

then20:                                           ; preds = %merge
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !45
  %s24 = load i64, ptr %s, align 8, !dbg !45
  %xm.ptr25 = inttoptr i64 %s24 to ptr, !dbg !45
  %fget26 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr25), !dbg !45
  %type_name27 = load ptr, ptr %type_name, align 8, !dbg !45
  %v.i6428 = ptrtoint ptr %type_name27 to i64, !dbg !45
  %call29 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx23, i64 %fget26, i64 %call, i64 0, i64 %v.i6428), !dbg !45
  br label %merge22, !dbg !45

else21:                                           ; preds = %merge
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !45
  %s31 = load i64, ptr %s, align 8, !dbg !45
  %xm.ptr32 = inttoptr i64 %s31 to ptr, !dbg !45
  %fget33 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr32), !dbg !45
  %call34 = call i64 @CodegenCtx.define_sym(i64 %ctx30, i64 %fget33, i64 %call, i64 0), !dbg !45
  br label %merge22, !dbg !45

merge22:                                          ; preds = %else21, %then20
  %ifval35 = phi i64 [ %call29, %then20 ], [ %call34, %else21 ], !dbg !45
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !45
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !45
  %fget38 = call i64 @CodegenCtx.__field_get_enable_debug(ptr %xm.ptr37), !dbg !45
  %and.l = trunc i64 %fget38 to i1, !dbg !45
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !45

and.rhs:                                          ; preds = %merge22
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !45
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !45
  %fget41 = call i64 @CodegenCtx.__field_get_di_scope(ptr %xm.ptr40), !dbg !45
  %ne = icmp ne i64 %fget41, 0, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  %and.r = trunc i64 %ne.i64 to i1, !dbg !45
  br label %and.merge, !dbg !45

and.merge:                                        ; preds = %and.rhs, %merge22
  %and = phi i64 [ 0, %merge22 ], [ %ne.i64, %and.rhs ], !dbg !45
  %and.l42 = trunc i64 %and to i1, !dbg !45
  br i1 %and.l42, label %and.rhs43, label %and.merge44, !dbg !45

and.rhs43:                                        ; preds = %and.merge
  %ne45 = icmp ne i64 %call, 0, !dbg !45
  %ne.i6446 = zext i1 %ne45 to i64, !dbg !45
  %and.r47 = trunc i64 %ne.i6446 to i1, !dbg !45
  br label %and.merge44, !dbg !45

and.merge44:                                      ; preds = %and.rhs43, %and.merge
  %and48 = phi i64 [ 0, %and.merge ], [ %ne.i6446, %and.rhs43 ], !dbg !45
  %cond49 = trunc i64 %and48 to i1, !dbg !45
  br i1 %cond49, label %then50, label %else51, !dbg !45

then50:                                           ; preds = %and.merge44
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !46
  %fget55 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr54), !dbg !46
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !46
  %fget58 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr57), !dbg !46
  %s59 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr60 = inttoptr i64 %s59 to ptr, !dbg !46
  %fget61 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr60), !dbg !46
  %a.ptr62 = inttoptr i64 %fget61 to ptr, !dbg !46
  %call63 = call i64 @LLVMBuildAlloca(i64 %fget55, i64 %fget58, ptr %a.ptr62), !dbg !46
  %dbg_alloca = alloca i64, align 8, !dbg !46
  store i64 %call63, ptr %dbg_alloca, align 8, !dbg !46
    #dbg_declare(ptr %dbg_alloca, !40, !DIExpression(), !47)
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !46
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !46
  %call67 = call i64 @LLVMBuildStore(i64 %fget66, i64 %call, i64 %call63), !dbg !46
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !46
  %s69 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr70 = inttoptr i64 %s69 to ptr, !dbg !46
  %fget71 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr70), !dbg !46
  %s72 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr73 = inttoptr i64 %s72 to ptr, !dbg !46
  %fget74 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr73), !dbg !46
  %call75 = call i64 @pos_line(i64 %fget74), !dbg !46
  %call76 = call i64 @CodegenCtx.emit_var_debug(i64 %ctx68, i64 %fget71, i64 %call63, i64 %call75), !dbg !46
  br label %merge52, !dbg !46

else51:                                           ; preds = %and.merge44
  br label %merge52, !dbg !46

merge52:                                          ; preds = %else51, %then50
  %ifval77 = phi i64 [ %call76, %then50 ], [ 0, %else51 ], !dbg !46
  ret i64 %call, !dbg !48
}

declare i64 @Stmt.Assign()

declare i64 @AssignStmt.__field_get_op_pos(i64)

define internal i64 @codegen_assign(ptr %0, ptr %1) !dbg !49 {
entry:
  %ctx = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %ctx, align 8, !dbg !77
  %s = alloca ptr, align 8, !dbg !77
  store ptr %1, ptr %s, align 8, !dbg !77
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !79
  %s2 = load i64, ptr %s, align 8, !dbg !79
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !79
  %fget = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr), !dbg !79
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !79
  %rhs = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %rhs, align 8, !dbg !79
    #dbg_declare(ptr %rhs, !51, !DIExpression(), !80)
  %effective_rhs = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %effective_rhs, align 8, !dbg !81
    #dbg_declare(ptr %effective_rhs, !52, !DIExpression(), !82)
  %s3 = load i64, ptr %s, align 8, !dbg !81
  %xm.ptr4 = inttoptr i64 %s3 to ptr, !dbg !81
  %fget5 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr4), !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %is.null = icmp eq i64 %fget5, 0, !dbg !81
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !81

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget5 to ptr, !dbg !81
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !81
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !81
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !81
  br label %tag.done, !dbg !81

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget5, 255, !dbg !81
  br label %tag.done, !dbg !81

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !81
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !81
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !81
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !81
  %ctag = zext i8 %ctag.i8 to i64, !dbg !81
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; preds = %match.arm268, %match.end71, %merge
  %match.val275 = load i64, ptr %match.res, align 8, !dbg !83
  ret i64 %call, !dbg !84

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget5 to ptr, !dbg !81
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !81
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !81
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !85
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !85
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !85
  %call9 = call i64 @CodegenCtx.lookup_sym(i64 %ctx6, i64 %fget8), !dbg !85
  %ptr = alloca i64, align 8, !dbg !85
  store i64 %call9, ptr %ptr, align 8, !dbg !85
    #dbg_declare(ptr %ptr, !53, !DIExpression(), !86)
  %ne = icmp ne i64 %call9, 0, !dbg !85
  %ne.i64 = zext i1 %ne to i64, !dbg !85
  %cond = trunc i64 %ne.i64 to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

match.next:                                       ; preds = %tag.done
  %ctor.ptr49 = call ptr @Expr.Field(), !dbg !87
  %ctag.ptr50 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr49, i32 0, i32 0, !dbg !87
  %ctag.i851 = load i8, ptr %ctag.ptr50, align 1, !dbg !87
  %ctag52 = zext i8 %ctag.i851 to i64, !dbg !87
  %match.cmp53 = icmp eq i64 %tag, %ctag52, !dbg !87
  br i1 %match.cmp53, label %match.arm48, label %match.next54, !dbg !87

then:                                             ; preds = %match.arm
  %s10 = load i64, ptr %s, align 8, !dbg !85
  %xm.ptr11 = inttoptr i64 %s10 to ptr, !dbg !85
  %fget12 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr11), !dbg !85
  %call13 = call i64 @is_compound_assign(i64 %fget12), !dbg !85
  %ne14 = icmp ne i64 %call13, 0, !dbg !85
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !85
  %cond16 = trunc i64 %ne.i6415 to i1, !dbg !85
  br i1 %cond16, label %then17, label %else18, !dbg !85

else:                                             ; preds = %match.arm
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !87
  %call46 = call i64 @CodegenCtx.error(i64 %ctx45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !87
  br label %merge, !dbg !87

merge:                                            ; preds = %else, %merge38
  %ifval47 = phi i64 [ %ifval44, %merge38 ], [ %call46, %else ], !dbg !87
  store i64 %ifval47, ptr %match.res, align 8, !dbg !87
  br label %match.end, !dbg !87

then17:                                           ; preds = %then
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !88
  %fget22 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr21), !dbg !88
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !88
  %fget25 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr24), !dbg !88
  %call26 = call i64 @LLVMBuildLoad2(i64 %fget22, i64 %fget25, i64 %call9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %cur = alloca i64, align 8, !dbg !88
  store i64 %call26, ptr %cur, align 8, !dbg !88
    #dbg_declare(ptr %cur, !54, !DIExpression(), !89)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !87
  %s28 = load i64, ptr %s, align 8, !dbg !87
  %xm.ptr29 = inttoptr i64 %s28 to ptr, !dbg !87
  %fget30 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr29), !dbg !87
  %a.ptr = inttoptr i64 %ctx27 to ptr, !dbg !87
  %call31 = call i64 @apply_compound_op(ptr %a.ptr, i64 %fget30, i64 %call26, i64 %call), !dbg !87
  store i64 %call31, ptr %effective_rhs, align 8, !dbg !87
  br label %merge19, !dbg !87

else18:                                           ; preds = %then
  br label %merge19, !dbg !87

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call31, %then17 ], [ 0, %else18 ], !dbg !87
  %effective_rhs32 = load i64, ptr %effective_rhs, align 8, !dbg !87
  %ne33 = icmp ne i64 %effective_rhs32, 0, !dbg !87
  %ne.i6434 = zext i1 %ne33 to i64, !dbg !87
  %cond35 = trunc i64 %ne.i6434 to i1, !dbg !87
  br i1 %cond35, label %then36, label %else37, !dbg !87

then36:                                           ; preds = %merge19
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !87
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !87
  %fget41 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr40), !dbg !87
  %effective_rhs42 = load i64, ptr %effective_rhs, align 8, !dbg !87
  %call43 = call i64 @LLVMBuildStore(i64 %fget41, i64 %effective_rhs42, i64 %call9), !dbg !87
  br label %merge38, !dbg !87

else37:                                           ; preds = %merge19
  br label %merge38, !dbg !87

merge38:                                          ; preds = %else37, %then36
  %ifval44 = phi i64 [ %call43, %then36 ], [ 0, %else37 ], !dbg !87
  br label %merge, !dbg !87

match.arm48:                                      ; preds = %match.next
  %subj.ptr255 = inttoptr i64 %fget5 to ptr, !dbg !87
  %pay.ptr56 = getelementptr inbounds nuw %Expr, ptr %subj.ptr255, i32 0, i32 1, !dbg !87
  %payload57 = load i64, ptr %pay.ptr56, align 8, !dbg !87
  %call58 = call i64 @FieldExpr.__field_get_field(i64 %payload57), !dbg !90
  %fe_field = alloca i64, align 8, !dbg !90
  store i64 %call58, ptr %fe_field, align 8, !dbg !90
    #dbg_declare(ptr %fe_field, !55, !DIExpression(), !91)
  %call59 = call i64 @FieldExpr.__field_get_x(i64 %payload57), !dbg !90
  %match.res60 = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res60, align 8, !dbg !90
  %is.null61 = icmp eq i64 %call59, 0, !dbg !90
  br i1 %is.null61, label %tag.null63, label %tag.gep62, !dbg !90

match.next54:                                     ; preds = %match.next
  br label %match.arm268, !dbg !92

tag.gep62:                                        ; preds = %match.arm48
  %subj.ptr65 = inttoptr i64 %call59 to ptr, !dbg !90
  %tag.ptr66 = getelementptr inbounds nuw %Expr, ptr %subj.ptr65, i32 0, i32 0, !dbg !90
  %tag.i867 = load i8, ptr %tag.ptr66, align 1, !dbg !90
  %tag.ext68 = zext i8 %tag.i867 to i64, !dbg !90
  br label %tag.done64, !dbg !90

tag.null63:                                       ; preds = %match.arm48
  %tag.mask69 = and i64 %call59, 255, !dbg !90
  br label %tag.done64, !dbg !90

tag.done64:                                       ; preds = %tag.null63, %tag.gep62
  %tag70 = phi i64 [ %tag.ext68, %tag.gep62 ], [ %tag.mask69, %tag.null63 ], !dbg !90
  %ctor.ptr73 = call ptr @Expr.Ident(), !dbg !90
  %ctag.ptr74 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr73, i32 0, i32 0, !dbg !90
  %ctag.i875 = load i8, ptr %ctag.ptr74, align 1, !dbg !90
  %ctag76 = zext i8 %ctag.i875 to i64, !dbg !90
  %match.cmp77 = icmp eq i64 %tag70, %ctag76, !dbg !90
  br i1 %match.cmp77, label %match.arm72, label %match.next78, !dbg !90

match.end71:                                      ; preds = %match.arm262, %merge90
  %match.val = load i64, ptr %match.res60, align 8, !dbg !92
  store i64 %match.val, ptr %match.res, align 8, !dbg !92
  br label %match.end, !dbg !92

match.arm72:                                      ; preds = %tag.done64
  %subj.ptr279 = inttoptr i64 %call59 to ptr, !dbg !90
  %pay.ptr80 = getelementptr inbounds nuw %Expr, ptr %subj.ptr279, i32 0, i32 1, !dbg !90
  %payload81 = load i64, ptr %pay.ptr80, align 8, !dbg !90
  %call82 = call i64 @IdentExpr.__field_get_name(i64 %payload81), !dbg !93
  %id_name = alloca i64, align 8, !dbg !93
  store i64 %call82, ptr %id_name, align 8, !dbg !93
    #dbg_declare(ptr %id_name, !56, !DIExpression(), !94)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !95
  %call84 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx83, i64 %call82), !dbg !95
  %sym_type = alloca i64, align 8, !dbg !95
  store i64 %call84, ptr %sym_type, align 8, !dbg !95
    #dbg_declare(ptr %sym_type, !57, !DIExpression(), !96)
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !97
  %call86 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx85, i64 %call84), !dbg !97
  %fcount = alloca i64, align 8, !dbg !97
  store i64 %call86, ptr %fcount, align 8, !dbg !97
    #dbg_declare(ptr %fcount, !58, !DIExpression(), !98)
  %gt = icmp sgt i64 %call86, 0, !dbg !97
  %gt.i64 = zext i1 %gt to i64, !dbg !97
  %cond87 = trunc i64 %gt.i64 to i1, !dbg !97
  br i1 %cond87, label %then88, label %else89, !dbg !97

match.next78:                                     ; preds = %tag.done64
  br label %match.arm262, !dbg !99

then88:                                           ; preds = %match.arm72
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !100
  %call92 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx91, i64 %call84, i64 %call58), !dbg !100
  %fidx = alloca i64, align 8, !dbg !100
  store i64 %call92, ptr %fidx, align 8, !dbg !100
    #dbg_declare(ptr %fidx, !59, !DIExpression(), !101)
  %ne93 = icmp ne i64 %call92, -1, !dbg !100
  %ne.i6494 = zext i1 %ne93 to i64, !dbg !100
  %cond95 = trunc i64 %ne.i6494 to i1, !dbg !100
  br i1 %cond95, label %then96, label %else97, !dbg !100

else89:                                           ; preds = %match.arm72
  %streq = call i64 @str_eq(i64 %call84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !102
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !102
  %strne = zext i1 %strne.cmp to i64, !dbg !102
  %cond185 = trunc i64 %strne to i1, !dbg !102
  br i1 %cond185, label %then186, label %else187, !dbg !102

merge90:                                          ; preds = %merge188, %merge98
  %ifval261 = phi i64 [ %ifval184, %merge98 ], [ %ifval260, %merge188 ], !dbg !99
  store i64 %ifval261, ptr %match.res60, align 8, !dbg !99
  br label %match.end71, !dbg !99

then96:                                           ; preds = %then88
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !103
  %call100 = call i64 @FieldExpr.__field_get_x(i64 %payload57), !dbg !103
  %call101 = call i64 @codegen_expr(i64 %ctx99, i64 %call100), !dbg !103
  %obj_val = alloca i64, align 8, !dbg !103
  store i64 %call101, ptr %obj_val, align 8, !dbg !103
    #dbg_declare(ptr %obj_val, !60, !DIExpression(), !104)
  %call102 = call i64 @abi_is_typed(), !dbg !105
  %ne103 = icmp ne i64 %call102, 0, !dbg !105
  %ne.i64104 = zext i1 %ne103 to i64, !dbg !105
  %use_typed = alloca i64, align 8, !dbg !105
  store i64 %ne.i64104, ptr %use_typed, align 8, !dbg !105
    #dbg_declare(ptr %use_typed, !61, !DIExpression(), !106)
  %ptr_val = alloca i64, align 8, !dbg !107
  store i64 0, ptr %ptr_val, align 8, !dbg !107
    #dbg_declare(ptr %ptr_val, !62, !DIExpression(), !108)
  %struct_ty = alloca i64, align 8, !dbg !109
  store i64 0, ptr %struct_ty, align 8, !dbg !109
    #dbg_declare(ptr %struct_ty, !63, !DIExpression(), !110)
  %cond105 = trunc i64 %ne.i64104 to i1, !dbg !109
  br i1 %cond105, label %then106, label %else107, !dbg !109

else97:                                           ; preds = %then88
  br label %merge98, !dbg !102

merge98:                                          ; preds = %else97, %merge177
  %ifval184 = phi i64 [ %ifval183, %merge177 ], [ 0, %else97 ], !dbg !102
  br label %merge90, !dbg !102

then106:                                          ; preds = %then96
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !111
  %xm.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !111
  %fget111 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr110), !dbg !111
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !111
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !111
  %fget114 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr113), !dbg !111
  %call115 = call i64 @LLVMBuildIntToPtr(i64 %fget111, i64 %call101, i64 %fget114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !111
  store i64 %call115, ptr %ptr_val, align 8, !dbg !111
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !112
  %call117 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx116, i64 %call84), !dbg !112
  store i64 %call117, ptr %struct_ty, align 8, !dbg !112
  %struct_ty118 = load i64, ptr %struct_ty, align 8, !dbg !112
  %eq = icmp eq i64 %struct_ty118, 0, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond119 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond119, label %then120, label %else121, !dbg !112

else107:                                          ; preds = %then96
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !113
  %xm.ptr129 = inttoptr i64 %ctx128 to ptr, !dbg !113
  %fget130 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr129), !dbg !113
  %call131 = call i64 @vela_make_struct_type_i64(i64 %fget130, i64 %call86), !dbg !113
  store i64 %call131, ptr %struct_ty, align 8, !dbg !113
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !114
  %xm.ptr133 = inttoptr i64 %ctx132 to ptr, !dbg !114
  %fget134 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr133), !dbg !114
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !114
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !114
  %fget137 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr136), !dbg !114
  %call138 = call i64 @LLVMBuildIntToPtr(i64 %fget134, i64 %call101, i64 %fget137, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !114
  store i64 %call138, ptr %ptr_val, align 8, !dbg !114
  br label %merge108, !dbg !114

merge108:                                         ; preds = %else107, %merge122
  %ifval139 = phi i64 [ %ifval127, %merge122 ], [ %call138, %else107 ], !dbg !114
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !115
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !115
  %struct_ty143 = load i64, ptr %struct_ty, align 8, !dbg !115
  %ptr_val144 = load i64, ptr %ptr_val, align 8, !dbg !115
  %call145 = call i64 @vela_build_struct_gep(i64 %fget142, i64 %struct_ty143, i64 %ptr_val144, i64 %call92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !115
  %gep = alloca i64, align 8, !dbg !115
  store i64 %call145, ptr %gep, align 8, !dbg !115
    #dbg_declare(ptr %gep, !64, !DIExpression(), !116)
  %store_val = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %store_val, align 8, !dbg !117
    #dbg_declare(ptr %store_val, !65, !DIExpression(), !118)
  %s146 = load i64, ptr %s, align 8, !dbg !117
  %xm.ptr147 = inttoptr i64 %s146 to ptr, !dbg !117
  %fget148 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr147), !dbg !117
  %call149 = call i64 @is_compound_assign(i64 %fget148), !dbg !117
  %ne150 = icmp ne i64 %call149, 0, !dbg !117
  %ne.i64151 = zext i1 %ne150 to i64, !dbg !117
  %cond152 = trunc i64 %ne.i64151 to i1, !dbg !117
  br i1 %cond152, label %then153, label %else154, !dbg !117

then120:                                          ; preds = %then106
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !119
  %xm.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !119
  %fget125 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr124), !dbg !119
  %call126 = call i64 @vela_make_struct_type_i64(i64 %fget125, i64 %call86), !dbg !119
  store i64 %call126, ptr %struct_ty, align 8, !dbg !119
  br label %merge122, !dbg !119

else121:                                          ; preds = %then106
  br label %merge122, !dbg !119

merge122:                                         ; preds = %else121, %then120
  %ifval127 = phi i64 [ %call126, %then120 ], [ 0, %else121 ], !dbg !119
  br label %merge108, !dbg !119

then153:                                          ; preds = %merge108
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !120
  %fget158 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr157), !dbg !120
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !120
  %fget161 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr160), !dbg !120
  %call162 = call i64 @LLVMBuildLoad2(i64 %fget158, i64 %fget161, i64 %call145, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !120
  %cur163 = alloca i64, align 8, !dbg !120
  store i64 %call162, ptr %cur163, align 8, !dbg !120
    #dbg_declare(ptr %cur163, !66, !DIExpression(), !121)
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !102
  %s165 = load i64, ptr %s, align 8, !dbg !102
  %xm.ptr166 = inttoptr i64 %s165 to ptr, !dbg !102
  %fget167 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr166), !dbg !102
  %a.ptr168 = inttoptr i64 %ctx164 to ptr, !dbg !102
  %call169 = call i64 @apply_compound_op(ptr %a.ptr168, i64 %fget167, i64 %call162, i64 %call), !dbg !102
  store i64 %call169, ptr %store_val, align 8, !dbg !102
  br label %merge155, !dbg !102

else154:                                          ; preds = %merge108
  br label %merge155, !dbg !102

merge155:                                         ; preds = %else154, %then153
  %ifval170 = phi i64 [ %call169, %then153 ], [ 0, %else154 ], !dbg !102
  %store_val171 = load i64, ptr %store_val, align 8, !dbg !102
  %ne172 = icmp ne i64 %store_val171, 0, !dbg !102
  %ne.i64173 = zext i1 %ne172 to i64, !dbg !102
  %cond174 = trunc i64 %ne.i64173 to i1, !dbg !102
  br i1 %cond174, label %then175, label %else176, !dbg !102

then175:                                          ; preds = %merge155
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !102
  %fget180 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr179), !dbg !102
  %store_val181 = load i64, ptr %store_val, align 8, !dbg !102
  %call182 = call i64 @LLVMBuildStore(i64 %fget180, i64 %store_val181, i64 %call145), !dbg !102
  br label %merge177, !dbg !102

else176:                                          ; preds = %merge155
  br label %merge177, !dbg !102

merge177:                                         ; preds = %else176, %then175
  %ifval183 = phi i64 [ %call182, %then175 ], [ 0, %else176 ], !dbg !102
  br label %merge98, !dbg !102

then186:                                          ; preds = %else89
  %a.ptr189 = inttoptr i64 %call84 to ptr, !dbg !122
  %a.ptr190 = inttoptr i64 %call58 to ptr, !dbg !122
  %call191 = call ptr @vela_str_concat3(ptr %a.ptr189, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr190), !dbg !122
  %r.i64 = ptrtoint ptr %call191 to i64, !dbg !122
  %setter = alloca i64, align 8, !dbg !122
  store i64 %r.i64, ptr %setter, align 8, !dbg !122
    #dbg_declare(ptr %setter, !67, !DIExpression(), !123)
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !124
  %call193 = call i64 @FieldExpr.__field_get_x(i64 %payload57), !dbg !124
  %call194 = call i64 @codegen_expr(i64 %ctx192, i64 %call193), !dbg !124
  %obj_val195 = alloca i64, align 8, !dbg !124
  store i64 %call194, ptr %obj_val195, align 8, !dbg !124
    #dbg_declare(ptr %obj_val195, !68, !DIExpression(), !125)
  %rhs_safe = alloca i64, align 8, !dbg !126
  store i64 %call, ptr %rhs_safe, align 8, !dbg !126
    #dbg_declare(ptr %rhs_safe, !69, !DIExpression(), !127)
  %rhs_safe196 = load i64, ptr %rhs_safe, align 8, !dbg !126
  %eq197 = icmp eq i64 %rhs_safe196, 0, !dbg !126
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !126
  %cond199 = trunc i64 %eq.i64198 to i1, !dbg !126
  br i1 %cond199, label %then200, label %else201, !dbg !126

else187:                                          ; preds = %else89
  br label %merge188, !dbg !99

merge188:                                         ; preds = %else187, %merge224
  %ifval260 = phi i64 [ %ifval259, %merge224 ], [ 0, %else187 ], !dbg !99
  br label %merge90, !dbg !99

then200:                                          ; preds = %then186
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !128
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !128
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr204), !dbg !128
  %call206 = call i64 @LLVMConstInt(i64 %fget205, i64 0, i64 0), !dbg !128
  store i64 %call206, ptr %rhs_safe, align 8, !dbg !128
  br label %merge202, !dbg !128

else201:                                          ; preds = %then186
  br label %merge202, !dbg !128

merge202:                                         ; preds = %else201, %then200
  %ifval207 = phi i64 [ %call206, %then200 ], [ 0, %else201 ], !dbg !128
  %set_args = alloca i64, align 8, !dbg !129
  %call208 = call i64 @List.new(), !dbg !129
  store i64 %call208, ptr %set_args, align 8, !dbg !129
    #dbg_declare(ptr %set_args, !70, !DIExpression(), !130)
  %set_args209 = load i64, ptr %set_args, align 8, !dbg !129
  %call210 = call i64 @List.push(i64 %set_args209, i64 %call194), !dbg !129
  %set_args211 = load i64, ptr %set_args, align 8, !dbg !129
  %rhs_safe212 = load i64, ptr %rhs_safe, align 8, !dbg !129
  %call213 = call i64 @List.push(i64 %set_args211, i64 %rhs_safe212), !dbg !129
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !131
  %a.ptr215 = inttoptr i64 %ctx214 to ptr, !dbg !131
  %a.ptr216 = inttoptr i64 %r.i64 to ptr, !dbg !131
  %call217 = call i64 @stmt_get_or_declare_fn(ptr %a.ptr215, ptr %a.ptr216, i64 2), !dbg !131
  %fn_ref = alloca i64, align 8, !dbg !131
  store i64 %call217, ptr %fn_ref, align 8, !dbg !131
    #dbg_declare(ptr %fn_ref, !71, !DIExpression(), !132)
  %call218 = call i64 @abi_is_typed(), !dbg !131
  %ne219 = icmp ne i64 %call218, 0, !dbg !131
  %ne.i64220 = zext i1 %ne219 to i64, !dbg !131
  %cond221 = trunc i64 %ne.i64220 to i1, !dbg !131
  br i1 %cond221, label %then222, label %else223, !dbg !131

then222:                                          ; preds = %merge202
  %st = alloca i64, align 8, !dbg !133
  %call225 = call i64 @List.new(), !dbg !133
  store i64 %call225, ptr %st, align 8, !dbg !133
    #dbg_declare(ptr %st, !72, !DIExpression(), !134)
  %st226 = load i64, ptr %st, align 8, !dbg !133
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !133
  %xm.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !133
  %fget229 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr228), !dbg !133
  %call230 = call i64 @List.push(i64 %st226, i64 %fget229), !dbg !133
  %st231 = load i64, ptr %st, align 8, !dbg !133
  %ctx232 = load i64, ptr %ctx, align 8, !dbg !133
  %xm.ptr233 = inttoptr i64 %ctx232 to ptr, !dbg !133
  %fget234 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr233), !dbg !133
  %call235 = call i64 @List.push(i64 %st231, i64 %fget234), !dbg !133
  %ctx236 = load i64, ptr %ctx, align 8, !dbg !135
  %xm.ptr237 = inttoptr i64 %ctx236 to ptr, !dbg !135
  %fget238 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr237), !dbg !135
  %st239 = load i64, ptr %st, align 8, !dbg !135
  %call240 = call i64 @vela_make_fn_type_typed(i64 %fget238, i64 %st239, i64 0), !dbg !135
  %fn_ty = alloca i64, align 8, !dbg !135
  store i64 %call240, ptr %fn_ty, align 8, !dbg !135
    #dbg_declare(ptr %fn_ty, !73, !DIExpression(), !136)
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !135
  %xm.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !135
  %fget243 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr242), !dbg !135
  %set_args244 = load i64, ptr %set_args, align 8, !dbg !135
  %call245 = call i64 @vela_build_call(i64 %fget243, i64 %call240, i64 %call217, i64 %set_args244, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !135
  br label %merge224, !dbg !135

else223:                                          ; preds = %merge202
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !99
  %fget248 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr247), !dbg !99
  %ctx249 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr250 = inttoptr i64 %ctx249 to ptr, !dbg !99
  %fget251 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr250), !dbg !99
  %call252 = call i64 @vela_make_fn_type_i64(i64 %fget248, i64 %fget251, i64 2, i64 0), !dbg !99
  %fn_ty253 = alloca i64, align 8, !dbg !99
  store i64 %call252, ptr %fn_ty253, align 8, !dbg !99
    #dbg_declare(ptr %fn_ty253, !74, !DIExpression(), !137)
  %ctx254 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr255 = inttoptr i64 %ctx254 to ptr, !dbg !99
  %fget256 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr255), !dbg !99
  %set_args257 = load i64, ptr %set_args, align 8, !dbg !99
  %call258 = call i64 @vela_build_call(i64 %fget256, i64 %call252, i64 %call217, i64 %set_args257, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !99
  br label %merge224, !dbg !99

merge224:                                         ; preds = %else223, %then222
  %ifval259 = phi i64 [ %call245, %then222 ], [ %call258, %else223 ], !dbg !99
  br label %merge188, !dbg !99

match.arm262:                                     ; preds = %match.next78
  %ctx263 = load i64, ptr %ctx, align 8, !dbg !92
  %s264 = load i64, ptr %s, align 8, !dbg !92
  %xm.ptr265 = inttoptr i64 %s264 to ptr, !dbg !92
  %fget266 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr265), !dbg !92
  %call267 = call i64 @codegen_expr(i64 %ctx263, i64 %fget266), !dbg !92
  %_target = alloca i64, align 8, !dbg !92
  store i64 %call267, ptr %_target, align 8, !dbg !92
    #dbg_declare(ptr %_target, !75, !DIExpression(), !138)
  store i64 %call267, ptr %match.res60, align 8, !dbg !92
  br label %match.end71, !dbg !92

match.arm268:                                     ; preds = %match.next54
  %ctx269 = load i64, ptr %ctx, align 8, !dbg !83
  %s270 = load i64, ptr %s, align 8, !dbg !83
  %xm.ptr271 = inttoptr i64 %s270 to ptr, !dbg !83
  %fget272 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr271), !dbg !83
  %call273 = call i64 @codegen_expr(i64 %ctx269, i64 %fget272), !dbg !83
  %_target274 = alloca i64, align 8, !dbg !83
  store i64 %call273, ptr %_target274, align 8, !dbg !83
    #dbg_declare(ptr %_target274, !76, !DIExpression(), !139)
  store i64 %call273, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83
}

declare i64 @Stmt.Return()

declare i64 @ReturnStmt.__field_get_pos(i64)

define internal i64 @codegen_return(ptr %0, ptr %1) !dbg !140 {
entry:
  %ctx = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %ctx, align 8, !dbg !84
  %s = alloca ptr, align 8, !dbg !84
  store ptr %1, ptr %s, align 8, !dbg !84
  %s1 = load i64, ptr %s, align 8, !dbg !155
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !155
  %fget = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr), !dbg !155
  %ret_val = alloca i64, align 8, !dbg !155
  store i64 %fget, ptr %ret_val, align 8, !dbg !155
    #dbg_declare(ptr %ret_val, !142, !DIExpression(), !156)
  %call = call i64 @abi_is_typed(), !dbg !157
  %ne = icmp ne i64 %call, 0, !dbg !157
  %ne.i64 = zext i1 %ne to i64, !dbg !157
  %use_typed = alloca i64, align 8, !dbg !157
  store i64 %ne.i64, ptr %use_typed, align 8, !dbg !157
    #dbg_declare(ptr %use_typed, !143, !DIExpression(), !158)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !159
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !159
    #dbg_declare(ptr %actual_ret_is_ptr, !144, !DIExpression(), !160)
  %and.l = trunc i64 %ne.i64 to i1, !dbg !159
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !159

and.rhs:                                          ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !159
  %fget4 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr3), !dbg !159
  %ne5 = icmp ne i64 %fget4, 0, !dbg !159
  %ne.i646 = zext i1 %ne5 to i64, !dbg !159
  %and.r = trunc i64 %ne.i646 to i1, !dbg !159
  br label %and.merge, !dbg !159

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i646, %and.rhs ], !dbg !159
  %cond = trunc i64 %and to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

then:                                             ; preds = %and.merge
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !161
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !161
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !161
  %call10 = call i64 @LLVMGlobalGetValueType(i64 %fget9), !dbg !161
  %fn_llvm_ty = alloca i64, align 8, !dbg !161
  store i64 %call10, ptr %fn_llvm_ty, align 8, !dbg !161
    #dbg_declare(ptr %fn_llvm_ty, !145, !DIExpression(), !162)
  %call11 = call i64 @LLVMGetReturnType(i64 %call10), !dbg !163
  %fn_ret_llvm = alloca i64, align 8, !dbg !163
  store i64 %call11, ptr %fn_ret_llvm, align 8, !dbg !163
    #dbg_declare(ptr %fn_ret_llvm, !146, !DIExpression(), !164)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !165
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !165
  %fget14 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr13), !dbg !165
  %eq = icmp eq i64 %call11, %fget14, !dbg !165
  %eq.i64 = zext i1 %eq to i64, !dbg !165
  store i64 %eq.i64, ptr %actual_ret_is_ptr, align 8, !dbg !165
  br label %merge, !dbg !165

else:                                             ; preds = %and.merge
  br label %merge, !dbg !165

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %eq.i64, %then ], [ 0, %else ], !dbg !165
  %match.res = alloca i64, align 8, !dbg !165
  store i64 0, ptr %match.res, align 8, !dbg !165
  %tag = and i64 %fget, 255, !dbg !165
  %tag.val = call i64 @Option.Some(), !dbg !165
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !165
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !165

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !166
  ret i64 0, !dbg !167

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %fget, 8, !dbg !165
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !168
  %call16 = call i64 @codegen_expr(i64 %ctx15, i64 %payload), !dbg !168
  %val = alloca i64, align 8, !dbg !168
  store i64 %call16, ptr %val, align 8, !dbg !168
    #dbg_declare(ptr %val, !147, !DIExpression(), !169)
  %rv = alloca i64, align 8, !dbg !170
  store i64 %call16, ptr %rv, align 8, !dbg !170
    #dbg_declare(ptr %rv, !148, !DIExpression(), !171)
  %rv17 = load i64, ptr %rv, align 8, !dbg !170
  %eq18 = icmp eq i64 %rv17, 0, !dbg !170
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !170
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !170
  br i1 %cond20, label %then21, label %else22, !dbg !170

match.next:                                       ; preds = %merge
  %tag.val104 = call i64 @Option.None(), !dbg !172
  %match.cmp105 = icmp eq i64 %tag, %tag.val104, !dbg !172
  br i1 %match.cmp105, label %match.arm103, label %match.end, !dbg !172

then21:                                           ; preds = %match.arm
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !173
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr25), !dbg !173
  %call27 = call i64 @LLVMConstInt(i64 %fget26, i64 0, i64 0), !dbg !173
  store i64 %call27, ptr %rv, align 8, !dbg !173
  br label %merge23, !dbg !173

else22:                                           ; preds = %match.arm
  br label %merge23, !dbg !173

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ %call27, %then21 ], [ 0, %else22 ], !dbg !173
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !173
  %rv30 = load i64, ptr %rv, align 8, !dbg !173
  %call31 = call i64 @emit_defer_cleanup(i64 %ctx29, i64 %rv30), !dbg !173
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !173
  br i1 %cond32, label %then33, label %else34, !dbg !173

then33:                                           ; preds = %merge23
  %call36 = call ptr @abi_get_fn_ret(), !dbg !174
  %r.i64 = ptrtoint ptr %call36 to i64, !dbg !174
  %ret_name = alloca i64, align 8, !dbg !174
  store i64 %r.i64, ptr %ret_name, align 8, !dbg !174
    #dbg_declare(ptr %ret_name, !149, !DIExpression(), !175)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !174
  %cond37 = trunc i64 %streq to i1, !dbg !174
  br i1 %cond37, label %then38, label %else39, !dbg !174

else34:                                           ; preds = %merge23
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !176
  %fget99 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr98), !dbg !176
  %rv100 = load i64, ptr %rv, align 8, !dbg !176
  %call101 = call i64 @LLVMBuildRet(i64 %fget99, i64 %rv100), !dbg !176
  br label %merge35, !dbg !176

merge35:                                          ; preds = %else34, %merge40
  %ifval102 = phi i64 [ %ifval96, %merge40 ], [ %call101, %else34 ], !dbg !176
  ret i64 %call16, !dbg !172

then38:                                           ; preds = %then33
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !174
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !174
  %fget43 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr42), !dbg !174
  %call44 = call i64 @LLVMBuildRetVoid(i64 %fget43), !dbg !174
  br label %merge40, !dbg !174

else39:                                           ; preds = %then33
  %typed_rv = alloca i64, align 8, !dbg !177
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !177
  %fget47 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr46), !dbg !177
  %rv48 = load i64, ptr %rv, align 8, !dbg !177
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !177
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr50), !dbg !177
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !177
  %fget54 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr53), !dbg !177
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !177
  %fget57 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr56), !dbg !177
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !177
  %fget60 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr59), !dbg !177
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !177
  %fget63 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr62), !dbg !177
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !177
  %fget66 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr65), !dbg !177
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !177
  %call67 = call i64 @i64_to_typed_ret(i64 %fget47, i64 %rv48, ptr %a.ptr, i64 %fget51, i64 %fget54, i64 %fget57, i64 %fget60, i64 %fget63, i64 %fget66), !dbg !177
  store i64 %call67, ptr %typed_rv, align 8, !dbg !177
    #dbg_declare(ptr %typed_rv, !150, !DIExpression(), !178)
  %actual_ret_is_ptr68 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !177
  %and.l69 = trunc i64 %actual_ret_is_ptr68 to i1, !dbg !177
  br i1 %and.l69, label %and.rhs70, label %and.merge71, !dbg !177

merge40:                                          ; preds = %merge81, %then38
  %ifval96 = phi i64 [ %call44, %then38 ], [ %call95, %merge81 ], !dbg !176
  br label %merge35, !dbg !176

and.rhs70:                                        ; preds = %else39
  %typed_rv72 = load i64, ptr %typed_rv, align 8, !dbg !177
  %rv73 = load i64, ptr %rv, align 8, !dbg !177
  %eq74 = icmp eq i64 %typed_rv72, %rv73, !dbg !177
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !177
  %and.r76 = trunc i64 %eq.i6475 to i1, !dbg !177
  br label %and.merge71, !dbg !177

and.merge71:                                      ; preds = %and.rhs70, %else39
  %and77 = phi i64 [ 0, %else39 ], [ %eq.i6475, %and.rhs70 ], !dbg !177
  %cond78 = trunc i64 %and77 to i1, !dbg !177
  br i1 %cond78, label %then79, label %else80, !dbg !177

then79:                                           ; preds = %and.merge71
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !176
  %fget84 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr83), !dbg !176
  %rv85 = load i64, ptr %rv, align 8, !dbg !176
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !176
  %fget88 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr87), !dbg !176
  %call89 = call i64 @LLVMBuildIntToPtr(i64 %fget84, i64 %rv85, i64 %fget88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !176
  store i64 %call89, ptr %typed_rv, align 8, !dbg !176
  br label %merge81, !dbg !176

else80:                                           ; preds = %and.merge71
  br label %merge81, !dbg !176

merge81:                                          ; preds = %else80, %then79
  %ifval90 = phi i64 [ %call89, %then79 ], [ 0, %else80 ], !dbg !176
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !176
  %fget93 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr92), !dbg !176
  %typed_rv94 = load i64, ptr %typed_rv, align 8, !dbg !176
  %call95 = call i64 @LLVMBuildRet(i64 %fget93, i64 %typed_rv94), !dbg !176
  br label %merge40, !dbg !176

match.arm103:                                     ; preds = %match.next
  %cond106 = trunc i64 %ne.i64 to i1, !dbg !172
  br i1 %cond106, label %then107, label %else108, !dbg !172

then107:                                          ; preds = %match.arm103
  %call110 = call ptr @abi_get_fn_ret(), !dbg !179
  %r.i64111 = ptrtoint ptr %call110 to i64, !dbg !179
  %ret_name112 = alloca i64, align 8, !dbg !179
  store i64 %r.i64111, ptr %ret_name112, align 8, !dbg !179
    #dbg_declare(ptr %ret_name112, !151, !DIExpression(), !180)
  %streq113 = call i64 @str_eq(i64 %r.i64111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !179
  %cond114 = trunc i64 %streq113 to i1, !dbg !179
  br i1 %cond114, label %then115, label %else116, !dbg !179

else108:                                          ; preds = %match.arm103
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !181
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !181
  %fget182 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr181), !dbg !181
  %call183 = call i64 @LLVMConstInt(i64 %fget182, i64 0, i64 0), !dbg !181
  %zero184 = alloca i64, align 8, !dbg !181
  store i64 %call183, ptr %zero184, align 8, !dbg !181
    #dbg_declare(ptr %zero184, !154, !DIExpression(), !182)
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !181
  %call186 = call i64 @emit_defer_cleanup(i64 %ctx185, i64 %call183), !dbg !181
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !181
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !181
  %fget189 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr188), !dbg !181
  %call190 = call i64 @LLVMBuildRet(i64 %fget189, i64 %call183), !dbg !181
  br label %merge109, !dbg !181

merge109:                                         ; preds = %else108, %merge117
  %ifval191 = phi i64 [ %ifval179, %merge117 ], [ %call190, %else108 ], !dbg !181
  ret i64 0, !dbg !166

then115:                                          ; preds = %then107
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !179
  %call119 = call i64 @emit_defer_cleanup(i64 %ctx118, i64 0), !dbg !179
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !179
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !179
  %fget122 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr121), !dbg !179
  %call123 = call i64 @LLVMBuildRetVoid(i64 %fget122), !dbg !179
  br label %merge117, !dbg !179

else116:                                          ; preds = %then107
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !183
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !183
  %fget126 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr125), !dbg !183
  %call127 = call i64 @LLVMConstInt(i64 %fget126, i64 0, i64 0), !dbg !183
  %zero = alloca i64, align 8, !dbg !183
  store i64 %call127, ptr %zero, align 8, !dbg !183
    #dbg_declare(ptr %zero, !152, !DIExpression(), !184)
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !183
  %call129 = call i64 @emit_defer_cleanup(i64 %ctx128, i64 %call127), !dbg !183
  %typed_zero = alloca i64, align 8, !dbg !185
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !185
  %fget132 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr131), !dbg !185
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !185
  %fget135 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr134), !dbg !185
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !185
  %fget138 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr137), !dbg !185
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !185
  %fget141 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr140), !dbg !185
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !185
  %fget144 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr143), !dbg !185
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !185
  %fget147 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr146), !dbg !185
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !185
  %fget150 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr149), !dbg !185
  %a.ptr151 = inttoptr i64 %r.i64111 to ptr, !dbg !185
  %call152 = call i64 @i64_to_typed_ret(i64 %fget132, i64 %call127, ptr %a.ptr151, i64 %fget135, i64 %fget138, i64 %fget141, i64 %fget144, i64 %fget147, i64 %fget150), !dbg !185
  store i64 %call152, ptr %typed_zero, align 8, !dbg !185
    #dbg_declare(ptr %typed_zero, !153, !DIExpression(), !186)
  %actual_ret_is_ptr153 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !185
  %and.l154 = trunc i64 %actual_ret_is_ptr153 to i1, !dbg !185
  br i1 %and.l154, label %and.rhs155, label %and.merge156, !dbg !185

merge117:                                         ; preds = %merge165, %then115
  %ifval179 = phi i64 [ %call123, %then115 ], [ %call178, %merge165 ], !dbg !187
  br label %merge109, !dbg !187

and.rhs155:                                       ; preds = %else116
  %typed_zero157 = load i64, ptr %typed_zero, align 8, !dbg !185
  %eq158 = icmp eq i64 %typed_zero157, %call127, !dbg !185
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !185
  %and.r160 = trunc i64 %eq.i64159 to i1, !dbg !185
  br label %and.merge156, !dbg !185

and.merge156:                                     ; preds = %and.rhs155, %else116
  %and161 = phi i64 [ 0, %else116 ], [ %eq.i64159, %and.rhs155 ], !dbg !185
  %cond162 = trunc i64 %and161 to i1, !dbg !185
  br i1 %cond162, label %then163, label %else164, !dbg !185

then163:                                          ; preds = %and.merge156
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !187
  %fget168 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr167), !dbg !187
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr170 = inttoptr i64 %ctx169 to ptr, !dbg !187
  %fget171 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr170), !dbg !187
  %call172 = call i64 @LLVMBuildIntToPtr(i64 %fget168, i64 %call127, i64 %fget171, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !187
  store i64 %call172, ptr %typed_zero, align 8, !dbg !187
  br label %merge165, !dbg !187

else164:                                          ; preds = %and.merge156
  br label %merge165, !dbg !187

merge165:                                         ; preds = %else164, %then163
  %ifval173 = phi i64 [ %call172, %then163 ], [ 0, %else164 ], !dbg !187
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !187
  %fget176 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr175), !dbg !187
  %typed_zero177 = load i64, ptr %typed_zero, align 8, !dbg !187
  %call178 = call i64 @LLVMBuildRet(i64 %fget176, i64 %typed_zero177), !dbg !187
  br label %merge117, !dbg !187
}

declare i64 @Stmt.Expr()

declare i64 @codegen_expr(i64, i64)

declare i64 @ExprStmt.__field_get_expr(i64)

declare i64 @Stmt.For()

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @codegen_for(i64, i64)

declare i64 @Stmt.Break()

declare i64 @BreakStmt.__field_get_pos(i64)

declare i64 @codegen_break(i64)

declare i64 @Stmt.Continue()

declare i64 @ContinueStmt.__field_get_pos(i64)

declare i64 @codegen_continue(i64)

declare i64 @Stmt.Defer()

declare i64 @DeferStmt.__field_get_pos(i64)

declare i64 @codegen_defer_call(i64, i64, i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @Stmt.Errdefer()

declare i64 @ErrdeferStmt.__field_get_pos(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @Option.Some()

define ptr @detect_expr_type(ptr %0, ptr %1) !dbg !188 {
entry:
  %ctx = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %ctx, align 8, !dbg !203
  %expr = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %expr, align 8, !dbg !203
  %expr1 = load ptr, ptr %expr, align 8, !dbg !207
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !207
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !207
  %call = call ptr @detect_struct_type(ptr %a.ptr), !dbg !207
  %r.i64 = ptrtoint ptr %call to i64, !dbg !207
  %st = alloca i64, align 8, !dbg !207
  store i64 %r.i64, ptr %st, align 8, !dbg !207
    #dbg_declare(ptr %st, !190, !DIExpression(), !208)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !207
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !207
  %strne = zext i1 %strne.cmp to i64, !dbg !207
  %cond = trunc i64 %strne to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !209
  ret ptr %ret.ptr, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %expr2 = load ptr, ptr %expr, align 8, !dbg !209
  %v.i643 = ptrtoint ptr %expr2 to i64, !dbg !209
  %match.res = alloca i64, align 8, !dbg !209
  store i64 0, ptr %match.res, align 8, !dbg !209
  %is.null = icmp eq i64 %v.i643, 0, !dbg !209
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !209

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !209
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !209
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !209
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !209
  br label %tag.done, !dbg !209

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !209
  br label %tag.done, !dbg !209

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !209
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !209
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !209
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !209
  %ctag = zext i8 %ctag.i8 to i64, !dbg !209
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !209
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !209

match.end:                                        ; preds = %match.arm274, %merge186, %match.end82, %merge58, %merge33
  %match.val275 = load i64, ptr %match.res, align 8, !dbg !210
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !211

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !209
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !209
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !209
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !212

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.FloatLit(), !dbg !212
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !212
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !212
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !212
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !212
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !212

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i643 to ptr, !dbg !212
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !212
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !212
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !213

match.next10:                                     ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !213
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !213
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !213
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !213
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !213
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !213

match.arm14:                                      ; preds = %match.next10
  %subj.ptr221 = inttoptr i64 %v.i643 to ptr, !dbg !213
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !213
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !213
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !214
  %call25 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !214
  %call26 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx24, i64 %call25), !dbg !214
  %t = alloca i64, align 8, !dbg !214
  store i64 %call26, ptr %t, align 8, !dbg !214
    #dbg_declare(ptr %t, !191, !DIExpression(), !215)
  %streq27 = call i64 @str_eq(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !214
  %strne.cmp28 = icmp eq i64 %streq27, 0, !dbg !214
  %strne29 = zext i1 %strne.cmp28 to i64, !dbg !214
  %cond30 = trunc i64 %strne29 to i1, !dbg !214
  br i1 %cond30, label %then31, label %else32, !dbg !214

match.next20:                                     ; preds = %match.next10
  %ctor.ptr36 = call ptr @Expr.Field(), !dbg !216
  %ctag.ptr37 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !216
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !216
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !216
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !216
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !216

then31:                                           ; preds = %match.arm14
  %ret.ptr34 = inttoptr i64 %call26 to ptr, !dbg !216
  ret ptr %ret.ptr34, !dbg !216

else32:                                           ; preds = %match.arm14
  br label %merge33, !dbg !216

merge33:                                          ; preds = %else32
  store i64 0, ptr %match.res, align 8, !dbg !216
  br label %match.end, !dbg !216

match.arm35:                                      ; preds = %match.next20
  %subj.ptr242 = inttoptr i64 %v.i643 to ptr, !dbg !216
  %pay.ptr43 = getelementptr inbounds nuw %Expr, ptr %subj.ptr242, i32 0, i32 1, !dbg !216
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !216
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !217
  %expr46 = load ptr, ptr %expr, align 8, !dbg !217
  %v.i6447 = ptrtoint ptr %expr46 to i64, !dbg !217
  %a.ptr48 = inttoptr i64 %ctx45 to ptr, !dbg !217
  %a.ptr49 = inttoptr i64 %v.i6447 to ptr, !dbg !217
  %call50 = call ptr @infer_field_expr_type(ptr %a.ptr48, ptr %a.ptr49), !dbg !217
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !217
  %ft = alloca i64, align 8, !dbg !217
  store i64 %r.i6451, ptr %ft, align 8, !dbg !217
    #dbg_declare(ptr %ft, !192, !DIExpression(), !218)
  %streq52 = call i64 @str_eq(i64 %r.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !217
  %strne.cmp53 = icmp eq i64 %streq52, 0, !dbg !217
  %strne54 = zext i1 %strne.cmp53 to i64, !dbg !217
  %cond55 = trunc i64 %strne54 to i1, !dbg !217
  br i1 %cond55, label %then56, label %else57, !dbg !217

match.next41:                                     ; preds = %match.next20
  %ctor.ptr61 = call ptr @Expr.Call(), !dbg !219
  %ctag.ptr62 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr61, i32 0, i32 0, !dbg !219
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !219
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !219
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !219
  br i1 %match.cmp65, label %match.arm60, label %match.next66, !dbg !219

then56:                                           ; preds = %match.arm35
  %ret.ptr59 = inttoptr i64 %r.i6451 to ptr, !dbg !219
  ret ptr %ret.ptr59, !dbg !219

else57:                                           ; preds = %match.arm35
  br label %merge58, !dbg !219

merge58:                                          ; preds = %else57
  store i64 0, ptr %match.res, align 8, !dbg !219
  br label %match.end, !dbg !219

match.arm60:                                      ; preds = %match.next41
  %subj.ptr267 = inttoptr i64 %v.i643 to ptr, !dbg !219
  %pay.ptr68 = getelementptr inbounds nuw %Expr, ptr %subj.ptr267, i32 0, i32 1, !dbg !219
  %payload69 = load i64, ptr %pay.ptr68, align 8, !dbg !219
  %call70 = call i64 @CallExpr.__field_get_func(i64 %payload69), !dbg !220
  %callee = alloca i64, align 8, !dbg !220
  store i64 %call70, ptr %callee, align 8, !dbg !220
    #dbg_declare(ptr %callee, !193, !DIExpression(), !221)
  %match.res71 = alloca i64, align 8, !dbg !220
  store i64 0, ptr %match.res71, align 8, !dbg !220
  %is.null72 = icmp eq i64 %call70, 0, !dbg !220
  br i1 %is.null72, label %tag.null74, label %tag.gep73, !dbg !220

match.next66:                                     ; preds = %match.next41
  %ctor.ptr173 = call ptr @Expr.Binary(), !dbg !222
  %ctag.ptr174 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr173, i32 0, i32 0, !dbg !222
  %ctag.i8175 = load i8, ptr %ctag.ptr174, align 1, !dbg !222
  %ctag176 = zext i8 %ctag.i8175 to i64, !dbg !222
  %match.cmp177 = icmp eq i64 %tag, %ctag176, !dbg !222
  br i1 %match.cmp177, label %match.arm172, label %match.next178, !dbg !222

tag.gep73:                                        ; preds = %match.arm60
  %subj.ptr76 = inttoptr i64 %call70 to ptr, !dbg !220
  %tag.ptr77 = getelementptr inbounds nuw %Expr, ptr %subj.ptr76, i32 0, i32 0, !dbg !220
  %tag.i878 = load i8, ptr %tag.ptr77, align 1, !dbg !220
  %tag.ext79 = zext i8 %tag.i878 to i64, !dbg !220
  br label %tag.done75, !dbg !220

tag.null74:                                       ; preds = %match.arm60
  %tag.mask80 = and i64 %call70, 255, !dbg !220
  br label %tag.done75, !dbg !220

tag.done75:                                       ; preds = %tag.null74, %tag.gep73
  %tag81 = phi i64 [ %tag.ext79, %tag.gep73 ], [ %tag.mask80, %tag.null74 ], !dbg !220
  %ctor.ptr84 = call ptr @Expr.Ident(), !dbg !220
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !220
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !220
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !220
  %match.cmp88 = icmp eq i64 %tag81, %ctag87, !dbg !220
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !220

match.end82:                                      ; preds = %match.arm170, %merge169, %merge102
  %match.val171 = load i64, ptr %match.res71, align 8, !dbg !222
  store i64 %match.val171, ptr %match.res, align 8, !dbg !222
  br label %match.end, !dbg !222

match.arm83:                                      ; preds = %tag.done75
  %subj.ptr290 = inttoptr i64 %call70 to ptr, !dbg !220
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !220
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !220
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !223
  %call94 = call i64 @IdentExpr.__field_get_name(i64 %payload92), !dbg !223
  %call95 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx93, i64 %call94), !dbg !223
  %ret = alloca i64, align 8, !dbg !223
  store i64 %call95, ptr %ret, align 8, !dbg !223
    #dbg_declare(ptr %ret, !194, !DIExpression(), !224)
  %streq96 = call i64 @str_eq(i64 %call95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !223
  %strne.cmp97 = icmp eq i64 %streq96, 0, !dbg !223
  %strne98 = zext i1 %strne.cmp97 to i64, !dbg !223
  %cond99 = trunc i64 %strne98 to i1, !dbg !223
  br i1 %cond99, label %then100, label %else101, !dbg !223

match.next89:                                     ; preds = %tag.done75
  %ctor.ptr105 = call ptr @Expr.Field(), !dbg !225
  %ctag.ptr106 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr105, i32 0, i32 0, !dbg !225
  %ctag.i8107 = load i8, ptr %ctag.ptr106, align 1, !dbg !225
  %ctag108 = zext i8 %ctag.i8107 to i64, !dbg !225
  %match.cmp109 = icmp eq i64 %tag81, %ctag108, !dbg !225
  br i1 %match.cmp109, label %match.arm104, label %match.next110, !dbg !225

then100:                                          ; preds = %match.arm83
  %ret.ptr103 = inttoptr i64 %call95 to ptr, !dbg !225
  ret ptr %ret.ptr103, !dbg !225

else101:                                          ; preds = %match.arm83
  br label %merge102, !dbg !225

merge102:                                         ; preds = %else101
  store i64 0, ptr %match.res71, align 8, !dbg !225
  br label %match.end82, !dbg !225

match.arm104:                                     ; preds = %match.next89
  %subj.ptr2111 = inttoptr i64 %call70 to ptr, !dbg !225
  %pay.ptr112 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2111, i32 0, i32 1, !dbg !225
  %payload113 = load i64, ptr %pay.ptr112, align 8, !dbg !225
  %call114 = call i64 @FieldExpr.__field_get_field(i64 %payload113), !dbg !226
  %field_name = alloca i64, align 8, !dbg !226
  store i64 %call114, ptr %field_name, align 8, !dbg !226
    #dbg_declare(ptr %field_name, !195, !DIExpression(), !227)
  %call115 = call i64 @FieldExpr.__field_get_x(i64 %payload113), !dbg !228
  %x = alloca i64, align 8, !dbg !228
  store i64 %call115, ptr %x, align 8, !dbg !228
    #dbg_declare(ptr %x, !196, !DIExpression(), !229)
  %match.res116 = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res116, align 8, !dbg !228
  %is.null117 = icmp eq i64 %call115, 0, !dbg !228
  br i1 %is.null117, label %tag.null119, label %tag.gep118, !dbg !228

match.next110:                                    ; preds = %match.next89
  br label %match.arm170, !dbg !222

tag.gep118:                                       ; preds = %match.arm104
  %subj.ptr121 = inttoptr i64 %call115 to ptr, !dbg !228
  %tag.ptr122 = getelementptr inbounds nuw %Expr, ptr %subj.ptr121, i32 0, i32 0, !dbg !228
  %tag.i8123 = load i8, ptr %tag.ptr122, align 1, !dbg !228
  %tag.ext124 = zext i8 %tag.i8123 to i64, !dbg !228
  br label %tag.done120, !dbg !228

tag.null119:                                      ; preds = %match.arm104
  %tag.mask125 = and i64 %call115, 255, !dbg !228
  br label %tag.done120, !dbg !228

tag.done120:                                      ; preds = %tag.null119, %tag.gep118
  %tag126 = phi i64 [ %tag.ext124, %tag.gep118 ], [ %tag.mask125, %tag.null119 ], !dbg !228
  %ctor.ptr129 = call ptr @Expr.Ident(), !dbg !228
  %ctag.ptr130 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr129, i32 0, i32 0, !dbg !228
  %ctag.i8131 = load i8, ptr %ctag.ptr130, align 1, !dbg !228
  %ctag132 = zext i8 %ctag.i8131 to i64, !dbg !228
  %match.cmp133 = icmp eq i64 %tag126, %ctag132, !dbg !228
  br i1 %match.cmp133, label %match.arm128, label %match.next134, !dbg !228

match.end127:                                     ; preds = %match.arm163, %merge147
  %match.val = load i64, ptr %match.res116, align 8, !dbg !230
  %a.ptr164 = inttoptr i64 %call114 to ptr, !dbg !230
  %call165 = call i1 @is_string_method(ptr %a.ptr164), !dbg !230
  %p.i64 = zext i1 %call165 to i64, !dbg !230
  %cond166 = trunc i64 %p.i64 to i1, !dbg !230
  br i1 %cond166, label %then167, label %else168, !dbg !230

match.arm128:                                     ; preds = %tag.done120
  %subj.ptr2135 = inttoptr i64 %call115 to ptr, !dbg !228
  %pay.ptr136 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2135, i32 0, i32 1, !dbg !228
  %payload137 = load i64, ptr %pay.ptr136, align 8, !dbg !228
  %call138 = call i64 @IdentExpr.__field_get_name(i64 %payload137), !dbg !231
  %obj_name = alloca i64, align 8, !dbg !231
  store i64 %call138, ptr %obj_name, align 8, !dbg !231
    #dbg_declare(ptr %obj_name, !197, !DIExpression(), !232)
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !233
  %call140 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx139, i64 %call138), !dbg !233
  %obj_type = alloca i64, align 8, !dbg !233
  store i64 %call140, ptr %obj_type, align 8, !dbg !233
    #dbg_declare(ptr %obj_type, !198, !DIExpression(), !234)
  %streq141 = call i64 @str_eq(i64 %call140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !233
  %strne.cmp142 = icmp eq i64 %streq141, 0, !dbg !233
  %strne143 = zext i1 %strne.cmp142 to i64, !dbg !233
  %cond144 = trunc i64 %strne143 to i1, !dbg !233
  br i1 %cond144, label %then145, label %else146, !dbg !233

match.next134:                                    ; preds = %tag.done120
  br label %match.arm163, !dbg !230

then145:                                          ; preds = %match.arm128
  %a.ptr148 = inttoptr i64 %call140 to ptr, !dbg !235
  %a.ptr149 = inttoptr i64 %call114 to ptr, !dbg !235
  %call150 = call ptr @vela_str_concat3(ptr %a.ptr148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr %a.ptr149), !dbg !235
  %r.i64151 = ptrtoint ptr %call150 to i64, !dbg !235
  %mangled = alloca i64, align 8, !dbg !235
  store i64 %r.i64151, ptr %mangled, align 8, !dbg !235
    #dbg_declare(ptr %mangled, !199, !DIExpression(), !236)
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !237
  %call153 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx152, i64 %r.i64151), !dbg !237
  %ret154 = alloca i64, align 8, !dbg !237
  store i64 %call153, ptr %ret154, align 8, !dbg !237
    #dbg_declare(ptr %ret154, !200, !DIExpression(), !238)
  %streq155 = call i64 @str_eq(i64 %call153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !237
  %strne.cmp156 = icmp eq i64 %streq155, 0, !dbg !237
  %strne157 = zext i1 %strne.cmp156 to i64, !dbg !237
  %cond158 = trunc i64 %strne157 to i1, !dbg !237
  br i1 %cond158, label %then159, label %else160, !dbg !237

else146:                                          ; preds = %match.arm128
  br label %merge147, !dbg !230

merge147:                                         ; preds = %else146, %merge161
  %ifval = phi i64 [ 0, %merge161 ], [ 0, %else146 ], !dbg !230
  store i64 %ifval, ptr %match.res116, align 8, !dbg !230
  br label %match.end127, !dbg !230

then159:                                          ; preds = %then145
  %ret.ptr162 = inttoptr i64 %call153 to ptr, !dbg !230
  ret ptr %ret.ptr162, !dbg !230

else160:                                          ; preds = %then145
  br label %merge161, !dbg !230

merge161:                                         ; preds = %else160
  br label %merge147, !dbg !230

match.arm163:                                     ; preds = %match.next134
  br label %match.end127, !dbg !230

then167:                                          ; preds = %match.end127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !222

else168:                                          ; preds = %match.end127
  br label %merge169, !dbg !222

merge169:                                         ; preds = %else168
  store i64 0, ptr %match.res71, align 8, !dbg !222
  br label %match.end82, !dbg !222

match.arm170:                                     ; preds = %match.next110
  br label %match.end82, !dbg !222

match.arm172:                                     ; preds = %match.next66
  %subj.ptr2179 = inttoptr i64 %v.i643 to ptr, !dbg !222
  %pay.ptr180 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2179, i32 0, i32 1, !dbg !222
  %payload181 = load i64, ptr %pay.ptr180, align 8, !dbg !222
  %call182 = call i64 @BinaryExpr.__field_get_op(i64 %payload181), !dbg !222
  %etag = call i64 @TokenKind.Plus(), !dbg !222
  %eq = icmp eq i64 %call182, %etag, !dbg !222
  %eq.i64 = zext i1 %eq to i64, !dbg !222
  %cond183 = trunc i64 %eq.i64 to i1, !dbg !222
  br i1 %cond183, label %then184, label %else185, !dbg !222

match.next178:                                    ; preds = %match.next66
  br label %match.arm274, !dbg !210

then184:                                          ; preds = %match.arm172
  %call187 = call i64 @BinaryExpr.__field_get_left(i64 %payload181), !dbg !239
  %left = alloca i64, align 8, !dbg !239
  store i64 %call187, ptr %left, align 8, !dbg !239
    #dbg_declare(ptr %left, !201, !DIExpression(), !240)
  %match.res188 = alloca i64, align 8, !dbg !239
  store i64 0, ptr %match.res188, align 8, !dbg !239
  %is.null189 = icmp eq i64 %call187, 0, !dbg !239
  br i1 %is.null189, label %tag.null191, label %tag.gep190, !dbg !239

else185:                                          ; preds = %match.arm172
  br label %merge186, !dbg !210

merge186:                                         ; preds = %else185, %match.end242
  %ifval273 = phi i64 [ %match.val272, %match.end242 ], [ 0, %else185 ], !dbg !210
  store i64 %ifval273, ptr %match.res, align 8, !dbg !210
  br label %match.end, !dbg !210

tag.gep190:                                       ; preds = %then184
  %subj.ptr193 = inttoptr i64 %call187 to ptr, !dbg !239
  %tag.ptr194 = getelementptr inbounds nuw %Expr, ptr %subj.ptr193, i32 0, i32 0, !dbg !239
  %tag.i8195 = load i8, ptr %tag.ptr194, align 1, !dbg !239
  %tag.ext196 = zext i8 %tag.i8195 to i64, !dbg !239
  br label %tag.done192, !dbg !239

tag.null191:                                      ; preds = %then184
  %tag.mask197 = and i64 %call187, 255, !dbg !239
  br label %tag.done192, !dbg !239

tag.done192:                                      ; preds = %tag.null191, %tag.gep190
  %tag198 = phi i64 [ %tag.ext196, %tag.gep190 ], [ %tag.mask197, %tag.null191 ], !dbg !239
  %ctor.ptr201 = call ptr @Expr.StringLit(), !dbg !239
  %ctag.ptr202 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr201, i32 0, i32 0, !dbg !239
  %ctag.i8203 = load i8, ptr %ctag.ptr202, align 1, !dbg !239
  %ctag204 = zext i8 %ctag.i8203 to i64, !dbg !239
  %match.cmp205 = icmp eq i64 %tag198, %ctag204, !dbg !239
  br i1 %match.cmp205, label %match.arm200, label %match.next206, !dbg !239

match.end199:                                     ; preds = %match.arm228, %merge227
  %match.val229 = load i64, ptr %match.res188, align 8, !dbg !241
  %call230 = call i64 @BinaryExpr.__field_get_right(i64 %payload181), !dbg !242
  %right = alloca i64, align 8, !dbg !242
  store i64 %call230, ptr %right, align 8, !dbg !242
    #dbg_declare(ptr %right, !202, !DIExpression(), !243)
  %match.res231 = alloca i64, align 8, !dbg !242
  store i64 0, ptr %match.res231, align 8, !dbg !242
  %is.null232 = icmp eq i64 %call230, 0, !dbg !242
  br i1 %is.null232, label %tag.null234, label %tag.gep233, !dbg !242

match.arm200:                                     ; preds = %tag.done192
  %subj.ptr2207 = inttoptr i64 %call187 to ptr, !dbg !239
  %pay.ptr208 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2207, i32 0, i32 1, !dbg !239
  %payload209 = load i64, ptr %pay.ptr208, align 8, !dbg !239
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !244

match.next206:                                    ; preds = %tag.done192
  %ctor.ptr211 = call ptr @Expr.Ident(), !dbg !244
  %ctag.ptr212 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr211, i32 0, i32 0, !dbg !244
  %ctag.i8213 = load i8, ptr %ctag.ptr212, align 1, !dbg !244
  %ctag214 = zext i8 %ctag.i8213 to i64, !dbg !244
  %match.cmp215 = icmp eq i64 %tag198, %ctag214, !dbg !244
  br i1 %match.cmp215, label %match.arm210, label %match.next216, !dbg !244

match.arm210:                                     ; preds = %match.next206
  %subj.ptr2217 = inttoptr i64 %call187 to ptr, !dbg !244
  %pay.ptr218 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2217, i32 0, i32 1, !dbg !244
  %payload219 = load i64, ptr %pay.ptr218, align 8, !dbg !244
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !244
  %call221 = call i64 @IdentExpr.__field_get_name(i64 %payload219), !dbg !244
  %call222 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx220, i64 %call221), !dbg !244
  %streq223 = call i64 @str_eq(i64 %call222, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !244
  %cond224 = trunc i64 %streq223 to i1, !dbg !244
  br i1 %cond224, label %then225, label %else226, !dbg !244

match.next216:                                    ; preds = %match.next206
  br label %match.arm228, !dbg !241

then225:                                          ; preds = %match.arm210
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !241

else226:                                          ; preds = %match.arm210
  br label %merge227, !dbg !241

merge227:                                         ; preds = %else226
  store i64 0, ptr %match.res188, align 8, !dbg !241
  br label %match.end199, !dbg !241

match.arm228:                                     ; preds = %match.next216
  br label %match.end199, !dbg !241

tag.gep233:                                       ; preds = %match.end199
  %subj.ptr236 = inttoptr i64 %call230 to ptr, !dbg !242
  %tag.ptr237 = getelementptr inbounds nuw %Expr, ptr %subj.ptr236, i32 0, i32 0, !dbg !242
  %tag.i8238 = load i8, ptr %tag.ptr237, align 1, !dbg !242
  %tag.ext239 = zext i8 %tag.i8238 to i64, !dbg !242
  br label %tag.done235, !dbg !242

tag.null234:                                      ; preds = %match.end199
  %tag.mask240 = and i64 %call230, 255, !dbg !242
  br label %tag.done235, !dbg !242

tag.done235:                                      ; preds = %tag.null234, %tag.gep233
  %tag241 = phi i64 [ %tag.ext239, %tag.gep233 ], [ %tag.mask240, %tag.null234 ], !dbg !242
  %ctor.ptr244 = call ptr @Expr.StringLit(), !dbg !242
  %ctag.ptr245 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr244, i32 0, i32 0, !dbg !242
  %ctag.i8246 = load i8, ptr %ctag.ptr245, align 1, !dbg !242
  %ctag247 = zext i8 %ctag.i8246 to i64, !dbg !242
  %match.cmp248 = icmp eq i64 %tag241, %ctag247, !dbg !242
  br i1 %match.cmp248, label %match.arm243, label %match.next249, !dbg !242

match.end242:                                     ; preds = %match.arm271, %merge270
  %match.val272 = load i64, ptr %match.res231, align 8, !dbg !210
  br label %merge186, !dbg !210

match.arm243:                                     ; preds = %tag.done235
  %subj.ptr2250 = inttoptr i64 %call230 to ptr, !dbg !242
  %pay.ptr251 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2250, i32 0, i32 1, !dbg !242
  %payload252 = load i64, ptr %pay.ptr251, align 8, !dbg !242
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !245

match.next249:                                    ; preds = %tag.done235
  %ctor.ptr254 = call ptr @Expr.Ident(), !dbg !245
  %ctag.ptr255 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr254, i32 0, i32 0, !dbg !245
  %ctag.i8256 = load i8, ptr %ctag.ptr255, align 1, !dbg !245
  %ctag257 = zext i8 %ctag.i8256 to i64, !dbg !245
  %match.cmp258 = icmp eq i64 %tag241, %ctag257, !dbg !245
  br i1 %match.cmp258, label %match.arm253, label %match.next259, !dbg !245

match.arm253:                                     ; preds = %match.next249
  %subj.ptr2260 = inttoptr i64 %call230 to ptr, !dbg !245
  %pay.ptr261 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2260, i32 0, i32 1, !dbg !245
  %payload262 = load i64, ptr %pay.ptr261, align 8, !dbg !245
  %ctx263 = load i64, ptr %ctx, align 8, !dbg !245
  %call264 = call i64 @IdentExpr.__field_get_name(i64 %payload262), !dbg !245
  %call265 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx263, i64 %call264), !dbg !245
  %streq266 = call i64 @str_eq(i64 %call265, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !245
  %cond267 = trunc i64 %streq266 to i1, !dbg !245
  br i1 %cond267, label %then268, label %else269, !dbg !245

match.next259:                                    ; preds = %match.next249
  br label %match.arm271, !dbg !210

then268:                                          ; preds = %match.arm253
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !210

else269:                                          ; preds = %match.arm253
  br label %merge270, !dbg !210

merge270:                                         ; preds = %else269
  store i64 0, ptr %match.res231, align 8, !dbg !210
  br label %match.end242, !dbg !210

match.arm271:                                     ; preds = %match.next259
  br label %match.end242, !dbg !210

match.arm274:                                     ; preds = %match.next178
  br label %match.end, !dbg !210
}

declare i64 @Option.None()

declare i64 @str_eq(ptr, ptr)

define ptr @extract_type_annotation(ptr %0) !dbg !246 {
entry:
  %te_opt = alloca ptr, align 8, !dbg !247
  store ptr %0, ptr %te_opt, align 8, !dbg !247
  %te_opt1 = load i64, ptr %te_opt, align 8, !dbg !247
  %match.res = alloca i64, align 8, !dbg !247
  store i64 0, ptr %match.res, align 8, !dbg !247
  %tag = and i64 %te_opt1, 255, !dbg !247
  %tag.val = call i64 @Option.Some(), !dbg !247
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !247
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !247

match.end:                                        ; preds = %match.next, %match.end4
  %match.val36 = load i64, ptr %match.res, align 8, !dbg !255
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !256

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te_opt1, 8, !dbg !247
  %match.res2 = alloca i64, align 8, !dbg !247
  store i64 0, ptr %match.res2, align 8, !dbg !247
  %is.null = icmp eq i64 %payload, 0, !dbg !247
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !247

match.next:                                       ; preds = %entry
  %tag.val34 = call i64 @Option.None(), !dbg !257
  %match.cmp35 = icmp eq i64 %tag, %tag.val34, !dbg !257
  br i1 %match.cmp35, label %match.arm33, label %match.end, !dbg !257

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !247
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !247
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !247
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !247
  br label %tag.done, !dbg !247

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %payload, 255, !dbg !247
  br label %tag.done, !dbg !247

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag3 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !247
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !247
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !247
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !247
  %ctag = zext i8 %ctag.i8 to i64, !dbg !247
  %match.cmp6 = icmp eq i64 %tag3, %ctag, !dbg !247
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !247

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !257
  store i64 %match.val, ptr %match.res, align 8, !dbg !257
  br label %match.end, !dbg !257

match.arm5:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !247
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !247
  %payload8 = load i64, ptr %pay.ptr, align 8, !dbg !247
  %xm.ptr = inttoptr i64 %payload8 to ptr, !dbg !258
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !258
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !258
  ret ptr %ret.ptr, !dbg !258

match.next7:                                      ; preds = %tag.done
  %ctor.ptr10 = call ptr @TypeExpr.Ref(), !dbg !258
  %ctag.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr10, i32 0, i32 0, !dbg !258
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !258
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !258
  %match.cmp14 = icmp eq i64 %tag3, %ctag13, !dbg !258
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !258

match.arm9:                                       ; preds = %match.next7
  %subj.ptr216 = inttoptr i64 %payload to ptr, !dbg !258
  %pay.ptr17 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr216, i32 0, i32 1, !dbg !258
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !258
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !259

match.next15:                                     ; preds = %match.next7
  %ctor.ptr20 = call ptr @TypeExpr.Generic(), !dbg !259
  %ctag.ptr21 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !259
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !259
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !259
  %match.cmp24 = icmp eq i64 %tag3, %ctag23, !dbg !259
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !259

match.arm19:                                      ; preds = %match.next15
  %subj.ptr226 = inttoptr i64 %payload to ptr, !dbg !259
  %pay.ptr27 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr226, i32 0, i32 1, !dbg !259
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !259
  %xm.ptr29 = inttoptr i64 %payload28 to ptr, !dbg !260
  %fget30 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr29), !dbg !260
  %ret.ptr31 = inttoptr i64 %fget30 to ptr, !dbg !260
  ret ptr %ret.ptr31, !dbg !260

match.next25:                                     ; preds = %match.next15
  br label %match.arm32, !dbg !260

match.arm32:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !257

match.arm33:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !255
}

declare i64 @VarDeclStmt.__field_get_type_expr(i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @CodegenCtx.emit_var_debug(i64, i64, i64, i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_type_expr(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @CodegenCtx.__field_get_enable_debug(i64)

declare i64 @CodegenCtx.__field_get_di_scope(i64)

define internal i64 @apply_compound_op(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !261 {
entry:
  %ctx = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %ctx, align 8, !dbg !48
  %op = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %op, align 8, !dbg !48
  %lhs = alloca i64, align 8, !dbg !48
  store i64 %2, ptr %lhs, align 8, !dbg !48
  %rhs = alloca i64, align 8, !dbg !48
  store i64 %3, ptr %rhs, align 8, !dbg !48
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !264
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !264
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !264
  %b = alloca i64, align 8, !dbg !264
  store i64 %fget, ptr %b, align 8, !dbg !264
    #dbg_declare(ptr %b, !263, !DIExpression(), !265)
  %op2 = load i64, ptr %op, align 8, !dbg !264
  %match.res = alloca i64, align 8, !dbg !264
  store i64 0, ptr %match.res, align 8, !dbg !264
  %tag = and i64 %op2, 255, !dbg !264
  %tag.val = call i64 @TokenKind.PlusEq(), !dbg !264
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !264
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !264

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !266
  %rhs70 = load i64, ptr %rhs, align 8, !dbg !267
  ret i64 %rhs70, !dbg !267

match.arm:                                        ; preds = %entry
  %lhs3 = load i64, ptr %lhs, align 8, !dbg !268
  %rhs4 = load i64, ptr %rhs, align 8, !dbg !268
  %call = call i64 @LLVMBuildAdd(i64 %fget, i64 %lhs3, i64 %rhs4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !268
  ret i64 %call, !dbg !268

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @TokenKind.MinusEq(), !dbg !268
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !268
  br i1 %match.cmp7, label %match.arm5, label %match.next8, !dbg !268

match.arm5:                                       ; preds = %match.next
  %lhs9 = load i64, ptr %lhs, align 8, !dbg !269
  %rhs10 = load i64, ptr %rhs, align 8, !dbg !269
  %call11 = call i64 @LLVMBuildSub(i64 %fget, i64 %lhs9, i64 %rhs10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !269
  ret i64 %call11, !dbg !269

match.next8:                                      ; preds = %match.next
  %tag.val13 = call i64 @TokenKind.StarEq(), !dbg !269
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !269
  br i1 %match.cmp14, label %match.arm12, label %match.next15, !dbg !269

match.arm12:                                      ; preds = %match.next8
  %lhs16 = load i64, ptr %lhs, align 8, !dbg !270
  %rhs17 = load i64, ptr %rhs, align 8, !dbg !270
  %call18 = call i64 @LLVMBuildMul(i64 %fget, i64 %lhs16, i64 %rhs17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !270
  ret i64 %call18, !dbg !270

match.next15:                                     ; preds = %match.next8
  %tag.val20 = call i64 @TokenKind.SlashEq(), !dbg !270
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !270
  br i1 %match.cmp21, label %match.arm19, label %match.next22, !dbg !270

match.arm19:                                      ; preds = %match.next15
  %lhs23 = load i64, ptr %lhs, align 8, !dbg !271
  %rhs24 = load i64, ptr %rhs, align 8, !dbg !271
  %call25 = call i64 @LLVMBuildSDiv(i64 %fget, i64 %lhs23, i64 %rhs24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !271
  ret i64 %call25, !dbg !271

match.next22:                                     ; preds = %match.next15
  %tag.val27 = call i64 @TokenKind.PercentEq(), !dbg !271
  %match.cmp28 = icmp eq i64 %tag, %tag.val27, !dbg !271
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !271

match.arm26:                                      ; preds = %match.next22
  %lhs30 = load i64, ptr %lhs, align 8, !dbg !272
  %rhs31 = load i64, ptr %rhs, align 8, !dbg !272
  %call32 = call i64 @LLVMBuildSRem(i64 %fget, i64 %lhs30, i64 %rhs31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !272
  ret i64 %call32, !dbg !272

match.next29:                                     ; preds = %match.next22
  %tag.val34 = call i64 @TokenKind.AmpEq(), !dbg !272
  %match.cmp35 = icmp eq i64 %tag, %tag.val34, !dbg !272
  br i1 %match.cmp35, label %match.arm33, label %match.next36, !dbg !272

match.arm33:                                      ; preds = %match.next29
  %lhs37 = load i64, ptr %lhs, align 8, !dbg !273
  %rhs38 = load i64, ptr %rhs, align 8, !dbg !273
  %call39 = call i64 @LLVMBuildAnd(i64 %fget, i64 %lhs37, i64 %rhs38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !273
  ret i64 %call39, !dbg !273

match.next36:                                     ; preds = %match.next29
  %tag.val41 = call i64 @TokenKind.PipeEq(), !dbg !273
  %match.cmp42 = icmp eq i64 %tag, %tag.val41, !dbg !273
  br i1 %match.cmp42, label %match.arm40, label %match.next43, !dbg !273

match.arm40:                                      ; preds = %match.next36
  %lhs44 = load i64, ptr %lhs, align 8, !dbg !274
  %rhs45 = load i64, ptr %rhs, align 8, !dbg !274
  %call46 = call i64 @LLVMBuildOr(i64 %fget, i64 %lhs44, i64 %rhs45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !274
  ret i64 %call46, !dbg !274

match.next43:                                     ; preds = %match.next36
  %tag.val48 = call i64 @TokenKind.CaretEq(), !dbg !274
  %match.cmp49 = icmp eq i64 %tag, %tag.val48, !dbg !274
  br i1 %match.cmp49, label %match.arm47, label %match.next50, !dbg !274

match.arm47:                                      ; preds = %match.next43
  %lhs51 = load i64, ptr %lhs, align 8, !dbg !275
  %rhs52 = load i64, ptr %rhs, align 8, !dbg !275
  %call53 = call i64 @LLVMBuildXor(i64 %fget, i64 %lhs51, i64 %rhs52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !275
  ret i64 %call53, !dbg !275

match.next50:                                     ; preds = %match.next43
  %tag.val55 = call i64 @TokenKind.ShlEq(), !dbg !275
  %match.cmp56 = icmp eq i64 %tag, %tag.val55, !dbg !275
  br i1 %match.cmp56, label %match.arm54, label %match.next57, !dbg !275

match.arm54:                                      ; preds = %match.next50
  %lhs58 = load i64, ptr %lhs, align 8, !dbg !276
  %rhs59 = load i64, ptr %rhs, align 8, !dbg !276
  %call60 = call i64 @LLVMBuildShl(i64 %fget, i64 %lhs58, i64 %rhs59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !276
  ret i64 %call60, !dbg !276

match.next57:                                     ; preds = %match.next50
  %tag.val62 = call i64 @TokenKind.ShrEq(), !dbg !276
  %match.cmp63 = icmp eq i64 %tag, %tag.val62, !dbg !276
  br i1 %match.cmp63, label %match.arm61, label %match.next64, !dbg !276

match.arm61:                                      ; preds = %match.next57
  %lhs65 = load i64, ptr %lhs, align 8, !dbg !277
  %rhs66 = load i64, ptr %rhs, align 8, !dbg !277
  %call67 = call i64 @LLVMBuildAShr(i64 %fget, i64 %lhs65, i64 %rhs66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !277
  ret i64 %call67, !dbg !277

match.next64:                                     ; preds = %match.next57
  br label %match.arm68, !dbg !277

match.arm68:                                      ; preds = %match.next64
  %rhs69 = load i64, ptr %rhs, align 8, !dbg !266
  ret i64 %rhs69, !dbg !266
}

declare i64 @TokenKind.PlusEq()

declare i64 @TokenKind.MinusEq()

declare i64 @TokenKind.StarEq()

declare i64 @TokenKind.SlashEq()

declare i64 @TokenKind.PercentEq()

declare i64 @TokenKind.AmpEq()

declare i64 @TokenKind.PipeEq()

declare i64 @TokenKind.CaretEq()

declare i64 @TokenKind.ShlEq()

declare i64 @TokenKind.ShrEq()

define internal i64 @is_compound_assign(i64 %0) !dbg !78 {
entry:
  %op = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %op, align 8, !dbg !267
  %op1 = load i64, ptr %op, align 8, !dbg !267
  %etag = call i64 @TokenKind.Assign(), !dbg !267
  %eq = icmp eq i64 %op1, %etag, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  ret i64 0, !dbg !278

else:                                             ; preds = %entry
  br label %merge, !dbg !278

merge:                                            ; preds = %else
  ret i64 1, !dbg !77
}

declare i64 @TokenKind.Assign()

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @Expr.Ident()

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @stmt_get_or_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !279 {
entry:
  %ctx = alloca ptr, align 8, !dbg !256
  store ptr %0, ptr %ctx, align 8, !dbg !256
  %name = alloca ptr, align 8, !dbg !256
  store ptr %1, ptr %name, align 8, !dbg !256
  %arg_count = alloca i64, align 8, !dbg !256
  store i64 %2, ptr %arg_count, align 8, !dbg !256
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !283
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !283
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !283
  %name2 = load ptr, ptr %name, align 8, !dbg !283
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !283
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !283
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !283
  %existing = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %existing, align 8, !dbg !283
    #dbg_declare(ptr %existing, !281, !DIExpression(), !284)
  %ne = icmp ne i64 %call, 0, !dbg !283
  %ne.i64 = zext i1 %ne to i64, !dbg !283
  %cond = trunc i64 %ne.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret i64 %call, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !286
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !286
  %fget5 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr4), !dbg !286
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !286
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !286
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !286
  %arg_count9 = load i64, ptr %arg_count, align 8, !dbg !286
  %call10 = call i64 @vela_make_fn_type_i64(i64 %fget5, i64 %fget8, i64 %arg_count9, i64 0), !dbg !286
  %fn_ty = alloca i64, align 8, !dbg !286
  store i64 %call10, ptr %fn_ty, align 8, !dbg !286
    #dbg_declare(ptr %fn_ty, !282, !DIExpression(), !287)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !288
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !288
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !288
  %name14 = load ptr, ptr %name, align 8, !dbg !288
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !288
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !288
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !288
  ret i64 %call17, !dbg !288
}

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @emit_defer_cleanup(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

define ptr @detect_struct_type(ptr %0) !dbg !204 {
entry:
  %expr = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %expr, align 8, !dbg !167
  %expr1 = load ptr, ptr %expr, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !167
  %match.res = alloca i64, align 8, !dbg !167
  store i64 0, ptr %match.res, align 8, !dbg !167
  %is.null = icmp eq i64 %v.i64, 0, !dbg !167
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !167

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !167
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !167
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !167
  br label %tag.done, !dbg !167

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !167
  br label %tag.done, !dbg !167

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !167
  %ctor.ptr = call ptr @Expr.StructLiteral(), !dbg !167
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !167
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !167
  %ctag = zext i8 %ctag.i8 to i64, !dbg !167
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !167
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !167

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !289
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !203

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !167
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !167
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !167
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !290
  %fget = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr), !dbg !290
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !290
  ret ptr %ret.ptr, !dbg !290

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.StringLit(), !dbg !290
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !290
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !290
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !290
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !290
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !290

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !290
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !290
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !290
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !291

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @Expr.BoolLit(), !dbg !291
  %ctag.ptr14 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !291
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !291
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !291
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !291
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !291

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !291
  %pay.ptr20 = getelementptr inbounds nuw %Expr, ptr %subj.ptr219, i32 0, i32 1, !dbg !291
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !291
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !292

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @Expr.Call(), !dbg !292
  %ctag.ptr24 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !292
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !292
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !292
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !292
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !292

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !292
  %pay.ptr30 = getelementptr inbounds nuw %Expr, ptr %subj.ptr229, i32 0, i32 1, !dbg !292
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !292
  %call = call i64 @CallExpr.__field_get_func(i64 %payload31), !dbg !293
  %func = alloca i64, align 8, !dbg !293
  store i64 %call, ptr %func, align 8, !dbg !293
    #dbg_declare(ptr %func, !206, !DIExpression(), !294)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !295
  %call32 = call ptr @detect_type_from_callee(ptr %a.ptr), !dbg !295
  %r.i64 = ptrtoint ptr %call32 to i64, !dbg !295
  %ret.ptr33 = inttoptr i64 %r.i64 to ptr, !dbg !295
  ret ptr %ret.ptr33, !dbg !295

match.next28:                                     ; preds = %match.next18
  br label %match.arm34, !dbg !295

match.arm34:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !289
}

declare i64 @Expr.StructLiteral()

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @Expr.StringLit()

declare i64 @Expr.BoolLit()

declare i64 @Expr.Call()

declare i64 @CallExpr.__field_get_func(i64)

define ptr @detect_type_from_callee(ptr %0) !dbg !248 {
entry:
  %expr = alloca ptr, align 8, !dbg !296
  store ptr %0, ptr %expr, align 8, !dbg !296
  %expr1 = load ptr, ptr %expr, align 8, !dbg !296
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !296
  %match.res = alloca i64, align 8, !dbg !296
  store i64 0, ptr %match.res, align 8, !dbg !296
  %is.null = icmp eq i64 %v.i64, 0, !dbg !296
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !296

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !296
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !296
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !296
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !296
  br label %tag.done, !dbg !296

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !296
  br label %tag.done, !dbg !296

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !296
  %ctor.ptr = call ptr @Expr.Field(), !dbg !296
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !296
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !296
  %ctag = zext i8 %ctag.i8 to i64, !dbg !296
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !296
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !296

match.end:                                        ; preds = %match.arm34, %match.end15
  %match.val35 = load i64, ptr %match.res, align 8, !dbg !298
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !247

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !296
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !296
  %call = call i64 @FieldExpr.__field_get_field(i64 %payload), !dbg !299
  %field_name = alloca i64, align 8, !dbg !299
  store i64 %call, ptr %field_name, align 8, !dbg !299
    #dbg_declare(ptr %field_name, !250, !DIExpression(), !300)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !301
  %call2 = call i64 @byte_at(ptr %a.ptr, i64 0), !dbg !301
  %fc = alloca i64, align 8, !dbg !301
  store i64 %call2, ptr %fc, align 8, !dbg !301
    #dbg_declare(ptr %fc, !251, !DIExpression(), !302)
  %eq = icmp eq i64 %call2, 95, !dbg !301
  %eq.i64 = zext i1 %eq to i64, !dbg !301
  %cond = trunc i64 %eq.i64 to i1, !dbg !301
  br i1 %cond, label %then, label %else, !dbg !301

match.next:                                       ; preds = %tag.done
  br label %match.arm34, !dbg !298

then:                                             ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !303

else:                                             ; preds = %match.arm
  br label %merge, !dbg !303

merge:                                            ; preds = %else
  %call3 = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !304
  %x = alloca i64, align 8, !dbg !304
  store i64 %call3, ptr %x, align 8, !dbg !304
    #dbg_declare(ptr %x, !252, !DIExpression(), !305)
  %match.res4 = alloca i64, align 8, !dbg !304
  store i64 0, ptr %match.res4, align 8, !dbg !304
  %is.null5 = icmp eq i64 %call3, 0, !dbg !304
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !304

tag.gep6:                                         ; preds = %merge
  %subj.ptr9 = inttoptr i64 %call3 to ptr, !dbg !304
  %tag.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr9, i32 0, i32 0, !dbg !304
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !304
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !304
  br label %tag.done8, !dbg !304

tag.null7:                                        ; preds = %merge
  %tag.mask13 = and i64 %call3, 255, !dbg !304
  br label %tag.done8, !dbg !304

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !304
  %ctor.ptr17 = call ptr @Expr.Ident(), !dbg !304
  %ctag.ptr18 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !304
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !304
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !304
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !304
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !304

match.end15:                                      ; preds = %match.arm33, %merge32
  %match.val = load i64, ptr %match.res4, align 8, !dbg !298
  store i64 %match.val, ptr %match.res, align 8, !dbg !298
  br label %match.end, !dbg !298

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %call3 to ptr, !dbg !304
  %pay.ptr24 = getelementptr inbounds nuw %Expr, ptr %subj.ptr223, i32 0, i32 1, !dbg !304
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !304
  %call26 = call i64 @IdentExpr.__field_get_name(i64 %payload25), !dbg !306
  %name = alloca i64, align 8, !dbg !306
  store i64 %call26, ptr %name, align 8, !dbg !306
    #dbg_declare(ptr %name, !253, !DIExpression(), !307)
  %a.ptr27 = inttoptr i64 %call26 to ptr, !dbg !308
  %call28 = call i64 @byte_at(ptr %a.ptr27, i64 0), !dbg !308
  %ch = alloca i64, align 8, !dbg !308
  store i64 %call28, ptr %ch, align 8, !dbg !308
    #dbg_declare(ptr %ch, !254, !DIExpression(), !309)
  %ge = icmp sge i64 %call28, 65, !dbg !308
  %ge.i64 = zext i1 %ge to i64, !dbg !308
  %and.l = trunc i64 %ge.i64 to i1, !dbg !308
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !308

match.next22:                                     ; preds = %tag.done8
  br label %match.arm33, !dbg !298

and.rhs:                                          ; preds = %match.arm16
  %le = icmp sle i64 %call28, 90, !dbg !308
  %le.i64 = zext i1 %le to i64, !dbg !308
  %and.r = trunc i64 %le.i64 to i1, !dbg !308
  br label %and.merge, !dbg !308

and.merge:                                        ; preds = %and.rhs, %match.arm16
  %and = phi i64 [ 0, %match.arm16 ], [ %le.i64, %and.rhs ], !dbg !308
  %cond29 = trunc i64 %and to i1, !dbg !308
  br i1 %cond29, label %then30, label %else31, !dbg !308

then30:                                           ; preds = %and.merge
  %ret.ptr = inttoptr i64 %call26 to ptr, !dbg !298
  ret ptr %ret.ptr, !dbg !298

else31:                                           ; preds = %and.merge
  br label %merge32, !dbg !298

merge32:                                          ; preds = %else31
  store i64 0, ptr %match.res4, align 8, !dbg !298
  br label %match.end15, !dbg !298

match.arm33:                                      ; preds = %match.next22
  br label %match.end15, !dbg !298

match.arm34:                                      ; preds = %match.next
  br label %match.end, !dbg !298
}

declare i64 @Expr.FloatLit()

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define i1 @is_string_method(ptr %0) !dbg !297 {
entry:
  %name = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %name, align 8, !dbg !211
  %name1 = load ptr, ptr %name, align 8, !dbg !211
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !211
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !211
  %cond = trunc i64 %streq to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

then:                                             ; preds = %entry
  ret i1 true, !dbg !310

else:                                             ; preds = %entry
  br label %merge, !dbg !310

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !310
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !310
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !310
  %cond5 = trunc i64 %streq4 to i1, !dbg !310
  br i1 %cond5, label %then6, label %else7, !dbg !310

then6:                                            ; preds = %merge
  ret i1 true, !dbg !311

else7:                                            ; preds = %merge
  br label %merge8, !dbg !311

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !311
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !311
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !311
  %cond12 = trunc i64 %streq11 to i1, !dbg !311
  br i1 %cond12, label %then13, label %else14, !dbg !311

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !312

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !312

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !312
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !312
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !312
  %cond19 = trunc i64 %streq18 to i1, !dbg !312
  br i1 %cond19, label %then20, label %else21, !dbg !312

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !313

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !313

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !313
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !313
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !313
  %cond26 = trunc i64 %streq25 to i1, !dbg !313
  br i1 %cond26, label %then27, label %else28, !dbg !313

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !314

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !314

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !314
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !314
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !314
  %cond33 = trunc i64 %streq32 to i1, !dbg !314
  br i1 %cond33, label %then34, label %else35, !dbg !314

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !315

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !315

merge36:                                          ; preds = %else35
  ret i1 false, !dbg !296
}

declare i64 @Expr.Binary()

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Plus()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @TypeExpr.Ref()

declare i64 @TypeExpr.Generic()

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @CodegenCtx.__field_get_module(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_stmt", linkageName: "codegen_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 119, column: 13, scope: !2)
!6 = !DILocation(line: 122, column: 5, scope: !2)
!7 = !DILocation(line: 83, column: 13, scope: !2)
!8 = !DILocation(line: 87, column: 13, scope: !2)
!9 = !DILocation(line: 91, column: 13, scope: !2)
!10 = !DILocation(line: 95, column: 13, scope: !2)
!11 = !DILocation(line: 99, column: 13, scope: !2)
!12 = !DILocation(line: 103, column: 13, scope: !2)
!13 = !DILocation(line: 107, column: 13, scope: !2)
!14 = !DILocation(line: 111, column: 13, scope: !2)
!15 = !DILocation(line: 115, column: 13, scope: !2)
!16 = distinct !DISubprogram(name: "codegen_var_decl", linkageName: "codegen_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !20, !21, !22}
!18 = !DILocalVariable(name: "type_name", scope: !16, file: !1, line: 131, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocalVariable(name: "alloca", scope: !16, file: !1, line: 143, type: !19)
!21 = !DILocalVariable(name: "is_struct_alloca", scope: !16, file: !1, line: 151, type: !19)
!22 = !DILocalVariable(name: "init_val", scope: !16, file: !1, line: 156, type: !19)
!23 = !DILocation(line: 131, column: 5, scope: !16)
!24 = !DILocation(line: 131, scope: !16)
!25 = !DILocation(line: 134, column: 23, scope: !16)
!26 = !DILocation(line: 139, column: 19, scope: !16)
!27 = !DILocation(line: 143, column: 5, scope: !16)
!28 = !DILocation(line: 143, scope: !16)
!29 = !DILocation(line: 145, column: 16, scope: !16)
!30 = !DILocation(line: 147, column: 16, scope: !16)
!31 = !DILocation(line: 151, column: 5, scope: !16)
!32 = !DILocation(line: 151, scope: !16)
!33 = !DILocation(line: 156, column: 13, scope: !16)
!34 = !DILocation(line: 156, scope: !16)
!35 = !DILocation(line: 187, column: 5, scope: !16)
!36 = distinct !DISubprogram(name: "codegen_const_decl", linkageName: "codegen_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40}
!38 = !DILocalVariable(name: "val", scope: !36, file: !1, line: 193, type: !19)
!39 = !DILocalVariable(name: "type_name", scope: !36, file: !1, line: 196, type: !19)
!40 = !DILocalVariable(name: "dbg_alloca", scope: !36, file: !1, line: 209, type: !19)
!41 = !DILocation(line: 193, column: 5, scope: !36)
!42 = !DILocation(line: 193, scope: !36)
!43 = !DILocation(line: 196, column: 5, scope: !36)
!44 = !DILocation(line: 196, scope: !36)
!45 = !DILocation(line: 198, column: 19, scope: !36)
!46 = !DILocation(line: 209, column: 9, scope: !36)
!47 = !DILocation(line: 209, scope: !36)
!48 = !DILocation(line: 214, column: 5, scope: !36)
!49 = distinct !DISubprogram(name: "codegen_assign", linkageName: "codegen_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76}
!51 = !DILocalVariable(name: "rhs", scope: !49, file: !1, line: 246, type: !19)
!52 = !DILocalVariable(name: "effective_rhs", scope: !49, file: !1, line: 249, type: !19)
!53 = !DILocalVariable(name: "ptr", scope: !49, file: !1, line: 253, type: !19)
!54 = !DILocalVariable(name: "cur", scope: !49, file: !1, line: 256, type: !19)
!55 = !DILocalVariable(name: "fe_field", scope: !49, file: !1, line: 268, type: !19)
!56 = !DILocalVariable(name: "id_name", scope: !49, file: !1, line: 271, type: !19)
!57 = !DILocalVariable(name: "sym_type", scope: !49, file: !1, line: 272, type: !19)
!58 = !DILocalVariable(name: "fcount", scope: !49, file: !1, line: 273, type: !19)
!59 = !DILocalVariable(name: "fidx", scope: !49, file: !1, line: 275, type: !19)
!60 = !DILocalVariable(name: "obj_val", scope: !49, file: !1, line: 277, type: !19)
!61 = !DILocalVariable(name: "use_typed", scope: !49, file: !1, line: 278, type: !19)
!62 = !DILocalVariable(name: "ptr_val", scope: !49, file: !1, line: 279, type: !19)
!63 = !DILocalVariable(name: "struct_ty", scope: !49, file: !1, line: 280, type: !19)
!64 = !DILocalVariable(name: "gep", scope: !49, file: !1, line: 292, type: !19)
!65 = !DILocalVariable(name: "store_val", scope: !49, file: !1, line: 293, type: !19)
!66 = !DILocalVariable(name: "cur", scope: !49, file: !1, line: 295, type: !19)
!67 = !DILocalVariable(name: "setter", scope: !49, file: !1, line: 304, type: !19)
!68 = !DILocalVariable(name: "obj_val", scope: !49, file: !1, line: 305, type: !19)
!69 = !DILocalVariable(name: "rhs_safe", scope: !49, file: !1, line: 306, type: !19)
!70 = !DILocalVariable(name: "set_args", scope: !49, file: !1, line: 310, type: !19)
!71 = !DILocalVariable(name: "fn_ref", scope: !49, file: !1, line: 313, type: !19)
!72 = !DILocalVariable(name: "st", scope: !49, file: !1, line: 316, type: !19)
!73 = !DILocalVariable(name: "fn_ty", scope: !49, file: !1, line: 319, type: !19)
!74 = !DILocalVariable(name: "fn_ty", scope: !49, file: !1, line: 322, type: !19)
!75 = !DILocalVariable(name: "_target", scope: !49, file: !1, line: 330, type: !19)
!76 = !DILocalVariable(name: "_target", scope: !49, file: !1, line: 336, type: !19)
!77 = !DILocation(line: 241, column: 5, scope: !78)
!78 = distinct !DISubprogram(name: "is_compound_assign", linkageName: "is_compound_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 246, column: 5, scope: !49)
!80 = !DILocation(line: 246, scope: !49)
!81 = !DILocation(line: 249, column: 5, scope: !49)
!82 = !DILocation(line: 249, scope: !49)
!83 = !DILocation(line: 336, column: 13, scope: !49)
!84 = !DILocation(line: 339, column: 5, scope: !49)
!85 = !DILocation(line: 253, column: 13, scope: !49)
!86 = !DILocation(line: 253, scope: !49)
!87 = !DILocation(line: 257, column: 35, scope: !49)
!88 = !DILocation(line: 256, column: 21, scope: !49)
!89 = !DILocation(line: 256, scope: !49)
!90 = !DILocation(line: 268, column: 13, scope: !49)
!91 = !DILocation(line: 268, scope: !49)
!92 = !DILocation(line: 330, column: 21, scope: !49)
!93 = !DILocation(line: 271, column: 21, scope: !49)
!94 = !DILocation(line: 271, scope: !49)
!95 = !DILocation(line: 272, column: 21, scope: !49)
!96 = !DILocation(line: 272, scope: !49)
!97 = !DILocation(line: 273, column: 21, scope: !49)
!98 = !DILocation(line: 273, scope: !49)
!99 = !DILocation(line: 322, column: 29, scope: !49)
!100 = !DILocation(line: 275, column: 25, scope: !49)
!101 = !DILocation(line: 275, scope: !49)
!102 = !DILocation(line: 296, column: 43, scope: !49)
!103 = !DILocation(line: 277, column: 29, scope: !49)
!104 = !DILocation(line: 277, scope: !49)
!105 = !DILocation(line: 278, column: 29, scope: !49)
!106 = !DILocation(line: 278, scope: !49)
!107 = !DILocation(line: 279, column: 29, scope: !49)
!108 = !DILocation(line: 279, scope: !49)
!109 = !DILocation(line: 280, column: 29, scope: !49)
!110 = !DILocation(line: 280, scope: !49)
!111 = !DILocation(line: 283, column: 41, scope: !49)
!112 = !DILocation(line: 284, column: 43, scope: !49)
!113 = !DILocation(line: 289, column: 43, scope: !49)
!114 = !DILocation(line: 290, column: 41, scope: !49)
!115 = !DILocation(line: 292, column: 29, scope: !49)
!116 = !DILocation(line: 292, scope: !49)
!117 = !DILocation(line: 293, column: 29, scope: !49)
!118 = !DILocation(line: 293, scope: !49)
!119 = !DILocation(line: 286, column: 47, scope: !49)
!120 = !DILocation(line: 295, column: 33, scope: !49)
!121 = !DILocation(line: 295, scope: !49)
!122 = !DILocation(line: 304, column: 25, scope: !49)
!123 = !DILocation(line: 304, scope: !49)
!124 = !DILocation(line: 305, column: 25, scope: !49)
!125 = !DILocation(line: 305, scope: !49)
!126 = !DILocation(line: 306, column: 25, scope: !49)
!127 = !DILocation(line: 306, scope: !49)
!128 = !DILocation(line: 308, column: 38, scope: !49)
!129 = !DILocation(line: 310, column: 25, scope: !49)
!130 = !DILocation(line: 310, scope: !49)
!131 = !DILocation(line: 313, column: 25, scope: !49)
!132 = !DILocation(line: 313, scope: !49)
!133 = !DILocation(line: 316, column: 29, scope: !49)
!134 = !DILocation(line: 316, scope: !49)
!135 = !DILocation(line: 319, column: 29, scope: !49)
!136 = !DILocation(line: 319, scope: !49)
!137 = !DILocation(line: 322, scope: !49)
!138 = !DILocation(line: 330, scope: !49)
!139 = !DILocation(line: 336, scope: !49)
!140 = distinct !DISubprogram(name: "codegen_return", linkageName: "codegen_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154}
!142 = !DILocalVariable(name: "ret_val", scope: !140, file: !1, line: 347, type: !19)
!143 = !DILocalVariable(name: "use_typed", scope: !140, file: !1, line: 348, type: !19)
!144 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !140, file: !1, line: 351, type: !19)
!145 = !DILocalVariable(name: "fn_llvm_ty", scope: !140, file: !1, line: 353, type: !19)
!146 = !DILocalVariable(name: "fn_ret_llvm", scope: !140, file: !1, line: 354, type: !19)
!147 = !DILocalVariable(name: "val", scope: !140, file: !1, line: 359, type: !19)
!148 = !DILocalVariable(name: "rv", scope: !140, file: !1, line: 360, type: !19)
!149 = !DILocalVariable(name: "ret_name", scope: !140, file: !1, line: 364, type: !19)
!150 = !DILocalVariable(name: "typed_rv", scope: !140, file: !1, line: 369, type: !19)
!151 = !DILocalVariable(name: "ret_name", scope: !140, file: !1, line: 383, type: !19)
!152 = !DILocalVariable(name: "zero", scope: !140, file: !1, line: 388, type: !19)
!153 = !DILocalVariable(name: "typed_zero", scope: !140, file: !1, line: 390, type: !19)
!154 = !DILocalVariable(name: "zero", scope: !140, file: !1, line: 397, type: !19)
!155 = !DILocation(line: 347, column: 5, scope: !140)
!156 = !DILocation(line: 347, scope: !140)
!157 = !DILocation(line: 348, column: 5, scope: !140)
!158 = !DILocation(line: 348, scope: !140)
!159 = !DILocation(line: 351, column: 5, scope: !140)
!160 = !DILocation(line: 351, scope: !140)
!161 = !DILocation(line: 353, column: 9, scope: !140)
!162 = !DILocation(line: 353, scope: !140)
!163 = !DILocation(line: 354, column: 9, scope: !140)
!164 = !DILocation(line: 354, scope: !140)
!165 = !DILocation(line: 355, column: 27, scope: !140)
!166 = !DILocation(line: 401, column: 13, scope: !140)
!167 = !DILocation(line: 404, column: 5, scope: !140)
!168 = !DILocation(line: 359, column: 13, scope: !140)
!169 = !DILocation(line: 359, scope: !140)
!170 = !DILocation(line: 360, column: 13, scope: !140)
!171 = !DILocation(line: 360, scope: !140)
!172 = !DILocation(line: 379, column: 13, scope: !140)
!173 = !DILocation(line: 361, column: 29, scope: !140)
!174 = !DILocation(line: 364, column: 17, scope: !140)
!175 = !DILocation(line: 364, scope: !140)
!176 = !DILocation(line: 372, column: 34, scope: !140)
!177 = !DILocation(line: 369, column: 21, scope: !140)
!178 = !DILocation(line: 369, scope: !140)
!179 = !DILocation(line: 383, column: 17, scope: !140)
!180 = !DILocation(line: 383, scope: !140)
!181 = !DILocation(line: 397, column: 17, scope: !140)
!182 = !DILocation(line: 397, scope: !140)
!183 = !DILocation(line: 388, column: 21, scope: !140)
!184 = !DILocation(line: 388, scope: !140)
!185 = !DILocation(line: 390, column: 21, scope: !140)
!186 = !DILocation(line: 390, scope: !140)
!187 = !DILocation(line: 392, column: 36, scope: !140)
!188 = distinct !DISubprogram(name: "detect_expr_type", linkageName: "detect_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202}
!190 = !DILocalVariable(name: "st", scope: !188, file: !1, line: 425, type: !19)
!191 = !DILocalVariable(name: "t", scope: !188, file: !1, line: 433, type: !19)
!192 = !DILocalVariable(name: "ft", scope: !188, file: !1, line: 439, type: !19)
!193 = !DILocalVariable(name: "callee", scope: !188, file: !1, line: 443, type: !19)
!194 = !DILocalVariable(name: "ret", scope: !188, file: !1, line: 446, type: !19)
!195 = !DILocalVariable(name: "field_name", scope: !188, file: !1, line: 451, type: !19)
!196 = !DILocalVariable(name: "x", scope: !188, file: !1, line: 452, type: !19)
!197 = !DILocalVariable(name: "obj_name", scope: !188, file: !1, line: 455, type: !19)
!198 = !DILocalVariable(name: "obj_type", scope: !188, file: !1, line: 456, type: !19)
!199 = !DILocalVariable(name: "mangled", scope: !188, file: !1, line: 458, type: !19)
!200 = !DILocalVariable(name: "ret", scope: !188, file: !1, line: 459, type: !19)
!201 = !DILocalVariable(name: "left", scope: !188, file: !1, line: 474, type: !19)
!202 = !DILocalVariable(name: "right", scope: !188, file: !1, line: 484, type: !19)
!203 = !DILocation(line: 419, column: 5, scope: !204)
!204 = distinct !DISubprogram(name: "detect_struct_type", linkageName: "detect_struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206}
!206 = !DILocalVariable(name: "func", scope: !204, file: !1, line: 414, type: !19)
!207 = !DILocation(line: 425, column: 5, scope: !188)
!208 = !DILocation(line: 425, scope: !188)
!209 = !DILocation(line: 426, column: 19, scope: !188)
!210 = !DILocation(line: 489, column: 29, scope: !188)
!211 = !DILocation(line: 498, column: 5, scope: !188)
!212 = !DILocation(line: 429, column: 32, scope: !188)
!213 = !DILocation(line: 430, column: 31, scope: !188)
!214 = !DILocation(line: 433, column: 13, scope: !188)
!215 = !DILocation(line: 433, scope: !188)
!216 = !DILocation(line: 434, column: 26, scope: !188)
!217 = !DILocation(line: 439, column: 13, scope: !188)
!218 = !DILocation(line: 439, scope: !188)
!219 = !DILocation(line: 440, column: 27, scope: !188)
!220 = !DILocation(line: 443, column: 13, scope: !188)
!221 = !DILocation(line: 443, scope: !188)
!222 = !DILocation(line: 466, column: 55, scope: !188)
!223 = !DILocation(line: 446, column: 21, scope: !188)
!224 = !DILocation(line: 446, scope: !188)
!225 = !DILocation(line: 447, column: 36, scope: !188)
!226 = !DILocation(line: 451, column: 21, scope: !188)
!227 = !DILocation(line: 451, scope: !188)
!228 = !DILocation(line: 452, column: 21, scope: !188)
!229 = !DILocation(line: 452, scope: !188)
!230 = !DILocation(line: 460, column: 48, scope: !188)
!231 = !DILocation(line: 455, column: 29, scope: !188)
!232 = !DILocation(line: 455, scope: !188)
!233 = !DILocation(line: 456, column: 29, scope: !188)
!234 = !DILocation(line: 456, scope: !188)
!235 = !DILocation(line: 458, column: 33, scope: !188)
!236 = !DILocation(line: 458, scope: !188)
!237 = !DILocation(line: 459, column: 33, scope: !188)
!238 = !DILocation(line: 459, scope: !188)
!239 = !DILocation(line: 474, column: 17, scope: !188)
!240 = !DILocation(line: 474, scope: !188)
!241 = !DILocation(line: 479, column: 29, scope: !188)
!242 = !DILocation(line: 484, column: 17, scope: !188)
!243 = !DILocation(line: 484, scope: !188)
!244 = !DILocation(line: 476, column: 44, scope: !188)
!245 = !DILocation(line: 486, column: 44, scope: !188)
!246 = distinct !DISubprogram(name: "extract_type_annotation", linkageName: "extract_type_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!247 = !DILocation(line: 533, column: 5, scope: !248)
!248 = distinct !DISubprogram(name: "detect_type_from_callee", linkageName: "detect_type_from_callee", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251, !252, !253, !254}
!250 = !DILocalVariable(name: "field_name", scope: !248, file: !1, line: 516, type: !19)
!251 = !DILocalVariable(name: "fc", scope: !248, file: !1, line: 518, type: !19)
!252 = !DILocalVariable(name: "x", scope: !248, file: !1, line: 520, type: !19)
!253 = !DILocalVariable(name: "name", scope: !248, file: !1, line: 523, type: !19)
!254 = !DILocalVariable(name: "ch", scope: !248, file: !1, line: 525, type: !19)
!255 = !DILocation(line: 553, column: 26, scope: !246)
!256 = !DILocation(line: 555, column: 5, scope: !246)
!257 = !DILocation(line: 550, column: 24, scope: !246)
!258 = !DILocation(line: 541, column: 40, scope: !246)
!259 = !DILocation(line: 544, column: 21, scope: !246)
!260 = !DILocation(line: 548, column: 21, scope: !246)
!261 = distinct !DISubprogram(name: "apply_compound_op", linkageName: "apply_compound_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263}
!263 = !DILocalVariable(name: "b", scope: !261, file: !1, line: 222, type: !19)
!264 = !DILocation(line: 222, column: 5, scope: !261)
!265 = !DILocation(line: 222, scope: !261)
!266 = !DILocation(line: 234, column: 16, scope: !261)
!267 = !DILocation(line: 236, column: 5, scope: !261)
!268 = !DILocation(line: 224, column: 31, scope: !261)
!269 = !DILocation(line: 225, column: 32, scope: !261)
!270 = !DILocation(line: 226, column: 31, scope: !261)
!271 = !DILocation(line: 227, column: 32, scope: !261)
!272 = !DILocation(line: 228, column: 34, scope: !261)
!273 = !DILocation(line: 229, column: 30, scope: !261)
!274 = !DILocation(line: 230, column: 31, scope: !261)
!275 = !DILocation(line: 231, column: 32, scope: !261)
!276 = !DILocation(line: 232, column: 30, scope: !261)
!277 = !DILocation(line: 233, column: 30, scope: !261)
!278 = !DILocation(line: 240, column: 33, scope: !78)
!279 = distinct !DISubprogram(name: "stmt_get_or_declare_fn", linkageName: "stmt_get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !280)
!280 = !{!281, !282}
!281 = !DILocalVariable(name: "existing", scope: !279, file: !1, line: 560, type: !19)
!282 = !DILocalVariable(name: "fn_ty", scope: !279, file: !1, line: 562, type: !19)
!283 = !DILocation(line: 560, column: 5, scope: !279)
!284 = !DILocation(line: 560, scope: !279)
!285 = !DILocation(line: 561, column: 24, scope: !279)
!286 = !DILocation(line: 562, column: 5, scope: !279)
!287 = !DILocation(line: 562, scope: !279)
!288 = !DILocation(line: 563, column: 5, scope: !279)
!289 = !DILocation(line: 417, column: 16, scope: !204)
!290 = !DILocation(line: 409, column: 36, scope: !204)
!291 = !DILocation(line: 410, column: 32, scope: !204)
!292 = !DILocation(line: 411, column: 30, scope: !204)
!293 = !DILocation(line: 414, column: 13, scope: !204)
!294 = !DILocation(line: 414, scope: !204)
!295 = !DILocation(line: 415, column: 13, scope: !204)
!296 = !DILocation(line: 509, column: 5, scope: !297)
!297 = distinct !DISubprogram(name: "is_string_method", linkageName: "is_string_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!298 = !DILocation(line: 526, column: 48, scope: !248)
!299 = !DILocation(line: 516, column: 13, scope: !248)
!300 = !DILocation(line: 516, scope: !248)
!301 = !DILocation(line: 518, column: 13, scope: !248)
!302 = !DILocation(line: 518, scope: !248)
!303 = !DILocation(line: 519, column: 27, scope: !248)
!304 = !DILocation(line: 520, column: 13, scope: !248)
!305 = !DILocation(line: 520, scope: !248)
!306 = !DILocation(line: 523, column: 21, scope: !248)
!307 = !DILocation(line: 523, scope: !248)
!308 = !DILocation(line: 525, column: 21, scope: !248)
!309 = !DILocation(line: 525, scope: !248)
!310 = !DILocation(line: 503, column: 26, scope: !297)
!311 = !DILocation(line: 504, column: 25, scope: !297)
!312 = !DILocation(line: 505, column: 29, scope: !297)
!313 = !DILocation(line: 506, column: 29, scope: !297)
!314 = !DILocation(line: 507, column: 28, scope: !297)
!315 = !DILocation(line: 508, column: 27, scope: !297)

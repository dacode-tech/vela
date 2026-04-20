; ModuleID = 'bootstrap/stage2/src/codegen/stmt.vl'
source_filename = "bootstrap/stage2/src/codegen/stmt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Stmt = type { i8, i64 }
%Expr = type { i8, i64 }
%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"addaug\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"subaug\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mulaug\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"divaug\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remaug\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"andaug\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"oraug\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xoraug\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shlaug\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shraug\00" }>
@.vstr.20 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"field assignment not supported in stackless pre-stack mode\00" }>
@.vstr.21 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"cannot assign to register-only variable after __vela_enable_stack()\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cur\00" }>
@.vstr.23 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"undefined variable in assignment: (variable not found)\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcur\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.32 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c"compound assignment (+=, -=, etc.) not supported on bit-slice targets\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.cur\00" }>
@.vstr.34 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"bit-slice assignment requires a variable on the left-hand side\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ret.ptr0\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.56 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.57 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.58 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.59 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.60 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.61 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.62 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"substr\00" }>
@.vstr.66 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.72 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.diff\00" }>
@.vstr.73 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.width\00" }>
@.vstr.74 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.full\00" }>
@.vstr.75 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bsi.shl\00" }>
@.vstr.76 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.nmask\00" }>
@.vstr.77 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.mask\00" }>
@.vstr.78 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.smask\00" }>
@.vstr.79 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bsi.inv\00" }>
@.vstr.80 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.clear\00" }>
@.vstr.81 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.vmask\00" }>
@.vstr.82 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.vshl\00" }>
@.vstr.83 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bsi.insert\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare ptr @infer_field_expr_type(ptr, ptr)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

declare i64 @stackless_pre_stack_get()

declare void @stackless_pre_stack_set(i64)

declare i64 @mmio_lookup_register(ptr)

declare i64 @mmio_lookup_periph(ptr)

declare void @mmio_codegen_reg_write(ptr, i64, ptr, i64)

declare void @mmio_codegen_reg_write_full(ptr, i64, i64)

declare void @mmio_codegen_periph_write(ptr, i64, ptr, ptr, i64)

declare i64 @vela_is_addressable(i64)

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

declare i64 @LLVMBuildNot(i64, i64, ptr)

declare i64 @LLVMBuildShl(i64, i64, i64, ptr)

declare i64 @LLVMBuildAShr(i64, i64, i64, ptr)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildSelect(i64, i64, i64, i64, ptr)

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

declare i64 @i64_to_typed_ret(i64, i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @pos_line(i64)

declare i64 @pos_col(i64)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_target_ptr_bits(ptr)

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
  %call = call i64 @stackless_pre_stack_get(), !dbg !6
  %ne = icmp ne i64 %call, 0, !dbg !6
  %ne.i64 = zext i1 %ne to i64, !dbg !6
  %cond = trunc i64 %ne.i64 to i1, !dbg !6
  br i1 %cond, label %then, label %else, !dbg !6

then:                                             ; preds = %entry
  %val = alloca i64, align 8, !dbg !26
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !26
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !26
  %call2 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !26
  %call3 = call i64 @LLVMConstInt(i64 %call2, i64 0, i64 0), !dbg !26
  store i64 %call3, ptr %val, align 8, !dbg !26
    #dbg_declare(ptr %val, !18, !DIExpression(), !27)
  %s4 = load i64, ptr %s, align 8, !dbg !26
  %xm.ptr = inttoptr i64 %s4 to ptr, !dbg !26
  %fget = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %tag = and i64 %fget, 255, !dbg !26
  %tag.val = call i64 @Option.Some(), !dbg !26
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %type_name70 = alloca ptr, align 8, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %type_name70, align 8, !dbg !29
    #dbg_declare(ptr %type_name70, !22, !DIExpression(), !30)
  %s71 = load i64, ptr %s, align 8, !dbg !29
  %xm.ptr72 = inttoptr i64 %s71 to ptr, !dbg !29
  %fget73 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr72), !dbg !29
  %match.res74 = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res74, align 8, !dbg !29
  %tag75 = and i64 %fget73, 255, !dbg !29
  %tag.val78 = call i64 @Option.Some(), !dbg !29
  %match.cmp79 = icmp eq i64 %tag75, %tag.val78, !dbg !29
  br i1 %match.cmp79, label %match.arm77, label %match.next80, !dbg !29

match.end:                                        ; preds = %match.arm13, %match.next, %merge12
  %match.val = load i64, ptr %match.res, align 8, !dbg !31
  %type_name = alloca ptr, align 8, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !32
    #dbg_declare(ptr %type_name, !21, !DIExpression(), !33)
  %s16 = load i64, ptr %s, align 8, !dbg !32
  %xm.ptr17 = inttoptr i64 %s16 to ptr, !dbg !32
  %fget18 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr17), !dbg !32
  %match.res19 = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res19, align 8, !dbg !32
  %tag20 = and i64 %fget18, 255, !dbg !32
  %tag.val23 = call i64 @Option.Some(), !dbg !32
  %match.cmp24 = icmp eq i64 %tag20, %tag.val23, !dbg !32
  br i1 %match.cmp24, label %match.arm22, label %match.next25, !dbg !32

match.arm:                                        ; preds = %then
  %payload = ashr i64 %fget, 8, !dbg !26
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !34
  %call6 = call i64 @codegen_expr(i64 %ctx5, i64 %payload), !dbg !34
  %init_val = alloca i64, align 8, !dbg !34
  store i64 %call6, ptr %init_val, align 8, !dbg !34
    #dbg_declare(ptr %init_val, !20, !DIExpression(), !35)
  %ne7 = icmp ne i64 %call6, 0, !dbg !34
  %ne.i648 = zext i1 %ne7 to i64, !dbg !34
  %cond9 = trunc i64 %ne.i648 to i1, !dbg !34
  br i1 %cond9, label %then10, label %else11, !dbg !34

match.next:                                       ; preds = %then
  %tag.val14 = call i64 @Option.None(), !dbg !31
  %match.cmp15 = icmp eq i64 %tag, %tag.val14, !dbg !31
  br i1 %match.cmp15, label %match.arm13, label %match.end, !dbg !31

then10:                                           ; preds = %match.arm
  store i64 %call6, ptr %val, align 8, !dbg !31
  br label %merge12, !dbg !31

else11:                                           ; preds = %match.arm
  br label %merge12, !dbg !31

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call6, %then10 ], [ 0, %else11 ], !dbg !31
  store i64 %ifval, ptr %match.res, align 8, !dbg !31
  br label %match.end, !dbg !31

match.arm13:                                      ; preds = %match.next
  br label %match.end, !dbg !31

match.end21:                                      ; preds = %match.arm31, %match.next25, %match.arm22
  %match.val34 = load i64, ptr %match.res19, align 8, !dbg !36
  %type_name35 = load ptr, ptr %type_name, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %type_name35 to i64, !dbg !36
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !36
  %cond36 = trunc i64 %streq to i1, !dbg !36
  br i1 %cond36, label %then37, label %else38, !dbg !36

match.arm22:                                      ; preds = %match.end
  %payload26 = ashr i64 %fget18, 8, !dbg !32
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !36
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !36
  %a.ptr29 = inttoptr i64 %payload26 to ptr, !dbg !36
  %call30 = call ptr @detect_expr_type(ptr %a.ptr28, ptr %a.ptr29), !dbg !36
  %r.nat = ptrtoint ptr %call30 to i64, !dbg !36
  store i64 %r.nat, ptr %type_name, align 8, !dbg !36
  store i64 %r.nat, ptr %match.res19, align 8, !dbg !36
  br label %match.end21, !dbg !36

match.next25:                                     ; preds = %match.end
  %tag.val32 = call i64 @Option.None(), !dbg !36
  %match.cmp33 = icmp eq i64 %tag20, %tag.val32, !dbg !36
  br i1 %match.cmp33, label %match.arm31, label %match.end21, !dbg !36

match.arm31:                                      ; preds = %match.next25
  br label %match.end21, !dbg !36

then37:                                           ; preds = %match.end21
  %s40 = load i64, ptr %s, align 8, !dbg !37
  %xm.ptr41 = inttoptr i64 %s40 to ptr, !dbg !37
  %fget42 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr41), !dbg !37
  %a.ptr43 = inttoptr i64 %fget42 to ptr, !dbg !37
  %call44 = call ptr @extract_type_annotation(ptr %a.ptr43), !dbg !37
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !37
  store i64 %r.nat45, ptr %type_name, align 8, !dbg !37
  br label %merge39, !dbg !37

else38:                                           ; preds = %match.end21
  br label %merge39, !dbg !37

merge39:                                          ; preds = %else38, %then37
  %ifval46 = phi i64 [ %r.nat45, %then37 ], [ 0, %else38 ], !dbg !37
  %type_name47 = load ptr, ptr %type_name, align 8, !dbg !37
  %v.i6448 = ptrtoint ptr %type_name47 to i64, !dbg !37
  %streq49 = call i64 @str_eq(i64 %v.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !37
  %strne.cmp = icmp eq i64 %streq49, 0, !dbg !37
  %strne = zext i1 %strne.cmp to i64, !dbg !37
  %cond50 = trunc i64 %strne to i1, !dbg !37
  br i1 %cond50, label %then51, label %else52, !dbg !37

then51:                                           ; preds = %merge39
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !37
  %s55 = load i64, ptr %s, align 8, !dbg !37
  %xm.ptr56 = inttoptr i64 %s55 to ptr, !dbg !37
  %fget57 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr56), !dbg !37
  %val58 = load i64, ptr %val, align 8, !dbg !37
  %type_name59 = load ptr, ptr %type_name, align 8, !dbg !37
  %v.i6460 = ptrtoint ptr %type_name59 to i64, !dbg !37
  %call61 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx54, i64 %fget57, i64 %val58, i64 0, i64 %v.i6460), !dbg !37
  br label %merge53, !dbg !37

else52:                                           ; preds = %merge39
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !37
  %s63 = load i64, ptr %s, align 8, !dbg !37
  %xm.ptr64 = inttoptr i64 %s63 to ptr, !dbg !37
  %fget65 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr64), !dbg !37
  %val66 = load i64, ptr %val, align 8, !dbg !37
  %call67 = call i64 @CodegenCtx.define_sym(i64 %ctx62, i64 %fget65, i64 %val66, i64 0), !dbg !37
  br label %merge53, !dbg !37

merge53:                                          ; preds = %else52, %then51
  %ifval68 = phi i64 [ %call61, %then51 ], [ %call67, %else52 ], !dbg !37
  %val69 = load i64, ptr %val, align 8, !dbg !28
  ret i64 %val69, !dbg !28

match.end76:                                      ; preds = %match.arm87, %match.next80, %match.arm77
  %match.val90 = load i64, ptr %match.res74, align 8, !dbg !38
  %type_name91 = load ptr, ptr %type_name70, align 8, !dbg !38
  %v.i6492 = ptrtoint ptr %type_name91 to i64, !dbg !38
  %streq93 = call i64 @str_eq(i64 %v.i6492, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !38
  %cond94 = trunc i64 %streq93 to i1, !dbg !38
  br i1 %cond94, label %then95, label %else96, !dbg !38

match.arm77:                                      ; preds = %merge
  %payload81 = ashr i64 %fget73, 8, !dbg !29
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !38
  %a.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !38
  %a.ptr84 = inttoptr i64 %payload81 to ptr, !dbg !38
  %call85 = call ptr @detect_expr_type(ptr %a.ptr83, ptr %a.ptr84), !dbg !38
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !38
  store i64 %r.nat86, ptr %type_name70, align 8, !dbg !38
  store i64 %r.nat86, ptr %match.res74, align 8, !dbg !38
  br label %match.end76, !dbg !38

match.next80:                                     ; preds = %merge
  %tag.val88 = call i64 @Option.None(), !dbg !38
  %match.cmp89 = icmp eq i64 %tag75, %tag.val88, !dbg !38
  br i1 %match.cmp89, label %match.arm87, label %match.end76, !dbg !38

match.arm87:                                      ; preds = %match.next80
  br label %match.end76, !dbg !38

then95:                                           ; preds = %match.end76
  %s98 = load i64, ptr %s, align 8, !dbg !39
  %xm.ptr99 = inttoptr i64 %s98 to ptr, !dbg !39
  %fget100 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr99), !dbg !39
  %a.ptr101 = inttoptr i64 %fget100 to ptr, !dbg !39
  %call102 = call ptr @extract_type_annotation(ptr %a.ptr101), !dbg !39
  %r.nat103 = ptrtoint ptr %call102 to i64, !dbg !39
  store i64 %r.nat103, ptr %type_name70, align 8, !dbg !39
  br label %merge97, !dbg !39

else96:                                           ; preds = %match.end76
  br label %merge97, !dbg !39

merge97:                                          ; preds = %else96, %then95
  %ifval104 = phi i64 [ %r.nat103, %then95 ], [ 0, %else96 ], !dbg !39
  %alloca = alloca i64, align 8, !dbg !40
  store i64 0, ptr %alloca, align 8, !dbg !40
    #dbg_declare(ptr %alloca, !23, !DIExpression(), !41)
  %call105 = call i64 @abi_is_typed(), !dbg !40
  %ne106 = icmp ne i64 %call105, 0, !dbg !40
  %ne.i64107 = zext i1 %ne106 to i64, !dbg !40
  %and.l = trunc i64 %ne.i64107 to i1, !dbg !40
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !40

and.rhs:                                          ; preds = %merge97
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !40
  %type_name109 = load ptr, ptr %type_name70, align 8, !dbg !40
  %v.i64110 = ptrtoint ptr %type_name109 to i64, !dbg !40
  %call111 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx108, i64 %v.i64110), !dbg !40
  %ne112 = icmp ne i64 %call111, 0, !dbg !40
  %ne.i64113 = zext i1 %ne112 to i64, !dbg !40
  %or.l = trunc i64 %ne.i64113 to i1, !dbg !40
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !40

and.merge:                                        ; preds = %or.merge122, %merge97
  %and = phi i64 [ 0, %merge97 ], [ %or126, %or.merge122 ], !dbg !40
  %cond127 = trunc i64 %and to i1, !dbg !40
  br i1 %cond127, label %then128, label %else129, !dbg !40

or.rhs:                                           ; preds = %and.rhs
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !40
  %type_name115 = load ptr, ptr %type_name70, align 8, !dbg !40
  %v.i64116 = ptrtoint ptr %type_name115 to i64, !dbg !40
  %call117 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx114, i64 %v.i64116), !dbg !40
  %ne118 = icmp ne i64 %call117, 0, !dbg !40
  %ne.i64119 = zext i1 %ne118 to i64, !dbg !40
  br label %or.merge, !dbg !40

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %ne.i64119, %or.rhs ], !dbg !40
  %or.l120 = trunc i64 %or to i1, !dbg !40
  br i1 %or.l120, label %or.merge122, label %or.rhs121, !dbg !40

or.rhs121:                                        ; preds = %or.merge
  %type_name123 = load ptr, ptr %type_name70, align 8, !dbg !40
  %v.i64124 = ptrtoint ptr %type_name123 to i64, !dbg !40
  %streq125 = call i64 @str_eq(i64 %v.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !40
  br label %or.merge122, !dbg !40

or.merge122:                                      ; preds = %or.rhs121, %or.merge
  %or126 = phi i64 [ 1, %or.merge ], [ %streq125, %or.rhs121 ], !dbg !40
  %and.r = trunc i64 %or126 to i1, !dbg !40
  br label %and.merge, !dbg !40

then128:                                          ; preds = %and.merge
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !42
  %xm.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !42
  %fget133 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr132), !dbg !42
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !42
  %xm.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !42
  %fget136 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr135), !dbg !42
  %s137 = load i64, ptr %s, align 8, !dbg !42
  %xm.ptr138 = inttoptr i64 %s137 to ptr, !dbg !42
  %fget139 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr138), !dbg !42
  %a.ptr140 = inttoptr i64 %fget139 to ptr, !dbg !42
  %call141 = call i64 @LLVMBuildAlloca(i64 %fget133, i64 %fget136, ptr %a.ptr140), !dbg !42
  store i64 %call141, ptr %alloca, align 8, !dbg !42
  br label %merge130, !dbg !42

else129:                                          ; preds = %and.merge
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !43
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !43
  %fget144 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr143), !dbg !43
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !43
  %a.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !43
  %call147 = call i64 @codegen_target_ty_size(ptr %a.ptr146), !dbg !43
  %s148 = load i64, ptr %s, align 8, !dbg !43
  %xm.ptr149 = inttoptr i64 %s148 to ptr, !dbg !43
  %fget150 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr149), !dbg !43
  %a.ptr151 = inttoptr i64 %fget150 to ptr, !dbg !43
  %call152 = call i64 @LLVMBuildAlloca(i64 %fget144, i64 %call147, ptr %a.ptr151), !dbg !43
  store i64 %call152, ptr %alloca, align 8, !dbg !43
  br label %merge130, !dbg !43

merge130:                                         ; preds = %else129, %then128
  %ifval153 = phi i64 [ %call141, %then128 ], [ %call152, %else129 ], !dbg !43
  %call154 = call i64 @abi_is_typed(), !dbg !44
  %ne155 = icmp ne i64 %call154, 0, !dbg !44
  %ne.i64156 = zext i1 %ne155 to i64, !dbg !44
  %and.l157 = trunc i64 %ne.i64156 to i1, !dbg !44
  br i1 %and.l157, label %and.rhs158, label %and.merge159, !dbg !44

and.rhs158:                                       ; preds = %merge130
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !44
  %type_name161 = load ptr, ptr %type_name70, align 8, !dbg !44
  %v.i64162 = ptrtoint ptr %type_name161 to i64, !dbg !44
  %call163 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx160, i64 %v.i64162), !dbg !44
  %ne164 = icmp ne i64 %call163, 0, !dbg !44
  %ne.i64165 = zext i1 %ne164 to i64, !dbg !44
  %or.l166 = trunc i64 %ne.i64165 to i1, !dbg !44
  br i1 %or.l166, label %or.merge168, label %or.rhs167, !dbg !44

and.merge159:                                     ; preds = %or.merge178, %merge130
  %and184 = phi i64 [ 0, %merge130 ], [ %or182, %or.merge178 ], !dbg !44
  %is_struct_alloca = alloca i64, align 8, !dbg !44
  store i64 %and184, ptr %is_struct_alloca, align 8, !dbg !44
    #dbg_declare(ptr %is_struct_alloca, !24, !DIExpression(), !45)
  %s185 = load i64, ptr %s, align 8, !dbg !44
  %xm.ptr186 = inttoptr i64 %s185 to ptr, !dbg !44
  %fget187 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr186), !dbg !44
  %match.res188 = alloca i64, align 8, !dbg !44
  store i64 0, ptr %match.res188, align 8, !dbg !44
  %tag189 = and i64 %fget187, 255, !dbg !44
  %tag.val192 = call i64 @Option.Some(), !dbg !44
  %match.cmp193 = icmp eq i64 %tag189, %tag.val192, !dbg !44
  br i1 %match.cmp193, label %match.arm191, label %match.next194, !dbg !44

or.rhs167:                                        ; preds = %and.rhs158
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !44
  %type_name170 = load ptr, ptr %type_name70, align 8, !dbg !44
  %v.i64171 = ptrtoint ptr %type_name170 to i64, !dbg !44
  %call172 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx169, i64 %v.i64171), !dbg !44
  %ne173 = icmp ne i64 %call172, 0, !dbg !44
  %ne.i64174 = zext i1 %ne173 to i64, !dbg !44
  br label %or.merge168, !dbg !44

or.merge168:                                      ; preds = %or.rhs167, %and.rhs158
  %or175 = phi i64 [ 1, %and.rhs158 ], [ %ne.i64174, %or.rhs167 ], !dbg !44
  %or.l176 = trunc i64 %or175 to i1, !dbg !44
  br i1 %or.l176, label %or.merge178, label %or.rhs177, !dbg !44

or.rhs177:                                        ; preds = %or.merge168
  %type_name179 = load ptr, ptr %type_name70, align 8, !dbg !44
  %v.i64180 = ptrtoint ptr %type_name179 to i64, !dbg !44
  %streq181 = call i64 @str_eq(i64 %v.i64180, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !44
  br label %or.merge178, !dbg !44

or.merge178:                                      ; preds = %or.rhs177, %or.merge168
  %or182 = phi i64 [ 1, %or.merge168 ], [ %streq181, %or.rhs177 ], !dbg !44
  %and.r183 = trunc i64 %or182 to i1, !dbg !44
  br label %and.merge159, !dbg !44

match.end190:                                     ; preds = %merge240, %match.next194, %merge204
  %match.val260 = load i64, ptr %match.res188, align 8, !dbg !46
  %type_name261 = load ptr, ptr %type_name70, align 8, !dbg !46
  %v.i64262 = ptrtoint ptr %type_name261 to i64, !dbg !46
  %streq263 = call i64 @str_eq(i64 %v.i64262, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !46
  %strne.cmp264 = icmp eq i64 %streq263, 0, !dbg !46
  %strne265 = zext i1 %strne.cmp264 to i64, !dbg !46
  %cond266 = trunc i64 %strne265 to i1, !dbg !46
  br i1 %cond266, label %then267, label %else268, !dbg !46

match.arm191:                                     ; preds = %and.merge159
  %payload195 = ashr i64 %fget187, 8, !dbg !44
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !46
  %call197 = call i64 @codegen_expr(i64 %ctx196, i64 %payload195), !dbg !46
  %init_val198 = alloca i64, align 8, !dbg !46
  store i64 %call197, ptr %init_val198, align 8, !dbg !46
    #dbg_declare(ptr %init_val198, !25, !DIExpression(), !47)
  %ne199 = icmp ne i64 %call197, 0, !dbg !46
  %ne.i64200 = zext i1 %ne199 to i64, !dbg !46
  %cond201 = trunc i64 %ne.i64200 to i1, !dbg !46
  br i1 %cond201, label %then202, label %else203, !dbg !46

match.next194:                                    ; preds = %and.merge159
  %tag.val235 = call i64 @Option.None(), !dbg !46
  %match.cmp236 = icmp eq i64 %tag189, %tag.val235, !dbg !46
  br i1 %match.cmp236, label %match.arm234, label %match.end190, !dbg !46

then202:                                          ; preds = %match.arm191
  %ctx205 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr206 = inttoptr i64 %ctx205 to ptr, !dbg !46
  %fget207 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr206), !dbg !46
  %alloca208 = load i64, ptr %alloca, align 8, !dbg !46
  %call209 = call i64 @LLVMBuildStore(i64 %fget207, i64 %call197, i64 %alloca208), !dbg !46
  br label %merge204, !dbg !46

else203:                                          ; preds = %match.arm191
  %cond210 = trunc i64 %and184 to i1, !dbg !46
  br i1 %cond210, label %then211, label %else212, !dbg !46

merge204:                                         ; preds = %merge213, %then202
  %ifval233 = phi i64 [ %call209, %then202 ], [ %ifval232, %merge213 ], !dbg !46
  store i64 %ifval233, ptr %match.res188, align 8, !dbg !46
  br label %match.end190, !dbg !46

then211:                                          ; preds = %else203
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr215 = inttoptr i64 %ctx214 to ptr, !dbg !46
  %fget216 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr215), !dbg !46
  %ctx217 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr218 = inttoptr i64 %ctx217 to ptr, !dbg !46
  %fget219 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr218), !dbg !46
  %call220 = call i64 @LLVMConstNull(i64 %fget219), !dbg !46
  %alloca221 = load i64, ptr %alloca, align 8, !dbg !46
  %call222 = call i64 @LLVMBuildStore(i64 %fget216, i64 %call220, i64 %alloca221), !dbg !46
  br label %merge213, !dbg !46

else212:                                          ; preds = %else203
  %ctx223 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr224 = inttoptr i64 %ctx223 to ptr, !dbg !46
  %fget225 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr224), !dbg !46
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !46
  %a.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !46
  %call228 = call i64 @codegen_target_ty_size(ptr %a.ptr227), !dbg !46
  %call229 = call i64 @LLVMConstInt(i64 %call228, i64 0, i64 0), !dbg !46
  %alloca230 = load i64, ptr %alloca, align 8, !dbg !46
  %call231 = call i64 @LLVMBuildStore(i64 %fget225, i64 %call229, i64 %alloca230), !dbg !46
  br label %merge213, !dbg !46

merge213:                                         ; preds = %else212, %then211
  %ifval232 = phi i64 [ %call222, %then211 ], [ %call231, %else212 ], !dbg !46
  br label %merge204, !dbg !46

match.arm234:                                     ; preds = %match.next194
  %cond237 = trunc i64 %and184 to i1, !dbg !46
  br i1 %cond237, label %then238, label %else239, !dbg !46

then238:                                          ; preds = %match.arm234
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !46
  %fget243 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr242), !dbg !46
  %ctx244 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr245 = inttoptr i64 %ctx244 to ptr, !dbg !46
  %fget246 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr245), !dbg !46
  %call247 = call i64 @LLVMConstNull(i64 %fget246), !dbg !46
  %alloca248 = load i64, ptr %alloca, align 8, !dbg !46
  %call249 = call i64 @LLVMBuildStore(i64 %fget243, i64 %call247, i64 %alloca248), !dbg !46
  br label %merge240, !dbg !46

else239:                                          ; preds = %match.arm234
  %ctx250 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr251 = inttoptr i64 %ctx250 to ptr, !dbg !46
  %fget252 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr251), !dbg !46
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !46
  %a.ptr254 = inttoptr i64 %ctx253 to ptr, !dbg !46
  %call255 = call i64 @codegen_target_ty_size(ptr %a.ptr254), !dbg !46
  %call256 = call i64 @LLVMConstInt(i64 %call255, i64 0, i64 0), !dbg !46
  %alloca257 = load i64, ptr %alloca, align 8, !dbg !46
  %call258 = call i64 @LLVMBuildStore(i64 %fget252, i64 %call256, i64 %alloca257), !dbg !46
  br label %merge240, !dbg !46

merge240:                                         ; preds = %else239, %then238
  %ifval259 = phi i64 [ %call249, %then238 ], [ %call258, %else239 ], !dbg !46
  store i64 %ifval259, ptr %match.res188, align 8, !dbg !46
  br label %match.end190, !dbg !46

then267:                                          ; preds = %match.end190
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !46
  %s271 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr272 = inttoptr i64 %s271 to ptr, !dbg !46
  %fget273 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr272), !dbg !46
  %alloca274 = load i64, ptr %alloca, align 8, !dbg !46
  %type_name275 = load ptr, ptr %type_name70, align 8, !dbg !46
  %v.i64276 = ptrtoint ptr %type_name275 to i64, !dbg !46
  %call277 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx270, i64 %fget273, i64 %alloca274, i64 1, i64 %v.i64276), !dbg !46
  br label %merge269, !dbg !46

else268:                                          ; preds = %match.end190
  %ctx278 = load i64, ptr %ctx, align 8, !dbg !46
  %s279 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr280 = inttoptr i64 %s279 to ptr, !dbg !46
  %fget281 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr280), !dbg !46
  %alloca282 = load i64, ptr %alloca, align 8, !dbg !46
  %call283 = call i64 @CodegenCtx.define_sym(i64 %ctx278, i64 %fget281, i64 %alloca282, i64 1), !dbg !46
  br label %merge269, !dbg !46

merge269:                                         ; preds = %else268, %then267
  %ifval284 = phi i64 [ %call277, %then267 ], [ %call283, %else268 ], !dbg !46
  %ctx285 = load i64, ptr %ctx, align 8, !dbg !46
  %s286 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr287 = inttoptr i64 %s286 to ptr, !dbg !46
  %fget288 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr287), !dbg !46
  %alloca289 = load i64, ptr %alloca, align 8, !dbg !46
  %s290 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr291 = inttoptr i64 %s290 to ptr, !dbg !46
  %fget292 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr291), !dbg !46
  %call293 = call i64 @pos_line(i64 %fget292), !dbg !46
  %call294 = call i64 @CodegenCtx.emit_var_debug(i64 %ctx285, i64 %fget288, i64 %alloca289, i64 %call293), !dbg !46
  %alloca295 = load i64, ptr %alloca, align 8, !dbg !48
  ret i64 %alloca295, !dbg !48
}

declare i64 @Stmt.ConstDecl()

declare i64 @ConstDeclStmt.__field_get_pos(i64)

define internal i64 @codegen_const_decl(ptr %0, ptr %1) !dbg !49 {
entry:
  %ctx = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %ctx, align 8, !dbg !48
  %s = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %s, align 8, !dbg !48
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !54
  %s2 = load i64, ptr %s, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !54
  %fget = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !54
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !54
  %val = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %val, align 8, !dbg !54
    #dbg_declare(ptr %val, !51, !DIExpression(), !55)
  %type_name = alloca ptr, align 8, !dbg !56
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !56
  %s4 = load i64, ptr %s, align 8, !dbg !56
  %xm.ptr5 = inttoptr i64 %s4 to ptr, !dbg !56
  %fget6 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr5), !dbg !56
  %a.ptr = inttoptr i64 %ctx3 to ptr, !dbg !56
  %a.ptr7 = inttoptr i64 %fget6 to ptr, !dbg !56
  %call8 = call ptr @detect_expr_type(ptr %a.ptr, ptr %a.ptr7), !dbg !56
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !56
  store i64 %r.nat, ptr %type_name, align 8, !dbg !56
    #dbg_declare(ptr %type_name, !52, !DIExpression(), !57)
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %type_name9 to i64, !dbg !56
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !56
  %cond = trunc i64 %streq to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %s10 = load i64, ptr %s, align 8, !dbg !58
  %xm.ptr11 = inttoptr i64 %s10 to ptr, !dbg !58
  %fget12 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr11), !dbg !58
  %a.ptr13 = inttoptr i64 %fget12 to ptr, !dbg !58
  %call14 = call ptr @extract_type_annotation(ptr %a.ptr13), !dbg !58
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !58
  store i64 %r.nat15, ptr %type_name, align 8, !dbg !58
  br label %merge, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat15, %then ], [ 0, %else ], !dbg !58
  %type_name16 = load ptr, ptr %type_name, align 8, !dbg !58
  %v.i6417 = ptrtoint ptr %type_name16 to i64, !dbg !58
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !58
  %strne.cmp = icmp eq i64 %streq18, 0, !dbg !58
  %strne = zext i1 %strne.cmp to i64, !dbg !58
  %cond19 = trunc i64 %strne to i1, !dbg !58
  br i1 %cond19, label %then20, label %else21, !dbg !58

then20:                                           ; preds = %merge
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !58
  %s24 = load i64, ptr %s, align 8, !dbg !58
  %xm.ptr25 = inttoptr i64 %s24 to ptr, !dbg !58
  %fget26 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr25), !dbg !58
  %type_name27 = load ptr, ptr %type_name, align 8, !dbg !58
  %v.i6428 = ptrtoint ptr %type_name27 to i64, !dbg !58
  %call29 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx23, i64 %fget26, i64 %call, i64 0, i64 %v.i6428), !dbg !58
  br label %merge22, !dbg !58

else21:                                           ; preds = %merge
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !58
  %s31 = load i64, ptr %s, align 8, !dbg !58
  %xm.ptr32 = inttoptr i64 %s31 to ptr, !dbg !58
  %fget33 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr32), !dbg !58
  %call34 = call i64 @CodegenCtx.define_sym(i64 %ctx30, i64 %fget33, i64 %call, i64 0), !dbg !58
  br label %merge22, !dbg !58

merge22:                                          ; preds = %else21, %then20
  %ifval35 = phi i64 [ %call29, %then20 ], [ %call34, %else21 ], !dbg !58
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !58
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !58
  %fget38 = call i64 @CodegenCtx.__field_get_enable_debug(ptr %xm.ptr37), !dbg !58
  %and.l = trunc i64 %fget38 to i1, !dbg !58
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !58

and.rhs:                                          ; preds = %merge22
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !58
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !58
  %fget41 = call i64 @CodegenCtx.__field_get_di_scope(ptr %xm.ptr40), !dbg !58
  %ne = icmp ne i64 %fget41, 0, !dbg !58
  %ne.i64 = zext i1 %ne to i64, !dbg !58
  %and.r = trunc i64 %ne.i64 to i1, !dbg !58
  br label %and.merge, !dbg !58

and.merge:                                        ; preds = %and.rhs, %merge22
  %and = phi i64 [ 0, %merge22 ], [ %ne.i64, %and.rhs ], !dbg !58
  %and.l42 = trunc i64 %and to i1, !dbg !58
  br i1 %and.l42, label %and.rhs43, label %and.merge44, !dbg !58

and.rhs43:                                        ; preds = %and.merge
  %ne45 = icmp ne i64 %call, 0, !dbg !58
  %ne.i6446 = zext i1 %ne45 to i64, !dbg !58
  %and.r47 = trunc i64 %ne.i6446 to i1, !dbg !58
  br label %and.merge44, !dbg !58

and.merge44:                                      ; preds = %and.rhs43, %and.merge
  %and48 = phi i64 [ 0, %and.merge ], [ %ne.i6446, %and.rhs43 ], !dbg !58
  %and.l49 = trunc i64 %and48 to i1, !dbg !58
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !58

and.rhs50:                                        ; preds = %and.merge44
  %call52 = call i64 @stackless_pre_stack_get(), !dbg !58
  %eq = icmp eq i64 %call52, 0, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %and.r53 = trunc i64 %eq.i64 to i1, !dbg !58
  br label %and.merge51, !dbg !58

and.merge51:                                      ; preds = %and.rhs50, %and.merge44
  %and54 = phi i64 [ 0, %and.merge44 ], [ %eq.i64, %and.rhs50 ], !dbg !58
  %cond55 = trunc i64 %and54 to i1, !dbg !58
  br i1 %cond55, label %then56, label %else57, !dbg !58

then56:                                           ; preds = %and.merge51
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !59
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !59
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !59
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !59
  %call64 = call i64 @codegen_target_ty_size(ptr %a.ptr63), !dbg !59
  %s65 = load i64, ptr %s, align 8, !dbg !59
  %xm.ptr66 = inttoptr i64 %s65 to ptr, !dbg !59
  %fget67 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr66), !dbg !59
  %a.ptr68 = inttoptr i64 %fget67 to ptr, !dbg !59
  %call69 = call i64 @LLVMBuildAlloca(i64 %fget61, i64 %call64, ptr %a.ptr68), !dbg !59
  %dbg_alloca = alloca i64, align 8, !dbg !59
  store i64 %call69, ptr %dbg_alloca, align 8, !dbg !59
    #dbg_declare(ptr %dbg_alloca, !53, !DIExpression(), !60)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !59
  %fget72 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr71), !dbg !59
  %call73 = call i64 @LLVMBuildStore(i64 %fget72, i64 %call, i64 %call69), !dbg !59
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !59
  %s75 = load i64, ptr %s, align 8, !dbg !59
  %xm.ptr76 = inttoptr i64 %s75 to ptr, !dbg !59
  %fget77 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr76), !dbg !59
  %s78 = load i64, ptr %s, align 8, !dbg !59
  %xm.ptr79 = inttoptr i64 %s78 to ptr, !dbg !59
  %fget80 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr79), !dbg !59
  %call81 = call i64 @pos_line(i64 %fget80), !dbg !59
  %call82 = call i64 @CodegenCtx.emit_var_debug(i64 %ctx74, i64 %fget77, i64 %call69, i64 %call81), !dbg !59
  br label %merge58, !dbg !59

else57:                                           ; preds = %and.merge51
  br label %merge58, !dbg !59

merge58:                                          ; preds = %else57, %then56
  %ifval83 = phi i64 [ %call82, %then56 ], [ 0, %else57 ], !dbg !59
  ret i64 %call, !dbg !61
}

declare i64 @Stmt.Assign()

declare i64 @AssignStmt.__field_get_op_pos(i64)

define internal i64 @codegen_assign(ptr %0, ptr %1) !dbg !62 {
entry:
  %ctx = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %ctx, align 8, !dbg !104
  %s = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %s, align 8, !dbg !104
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !106
  %s2 = load i64, ptr %s, align 8, !dbg !106
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !106
  %fget = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr), !dbg !106
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !106
  %rhs = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %rhs, align 8, !dbg !106
    #dbg_declare(ptr %rhs, !64, !DIExpression(), !107)
  %call3 = call i64 @stackless_pre_stack_get(), !dbg !106
  %ne = icmp ne i64 %call3, 0, !dbg !106
  %ne.i64 = zext i1 %ne to i64, !dbg !106
  %cond = trunc i64 %ne.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  %s4 = load i64, ptr %s, align 8, !dbg !106
  %xm.ptr5 = inttoptr i64 %s4 to ptr, !dbg !106
  %fget6 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr5), !dbg !106
  %match.res = alloca i64, align 8, !dbg !106
  store i64 0, ptr %match.res, align 8, !dbg !106
  %is.null = icmp eq i64 %fget6, 0, !dbg !106
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %match.end
  %ifval69 = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !108
  %effective_rhs70 = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %effective_rhs70, align 8, !dbg !109
    #dbg_declare(ptr %effective_rhs70, !69, !DIExpression(), !110)
  %s71 = load i64, ptr %s, align 8, !dbg !109
  %xm.ptr72 = inttoptr i64 %s71 to ptr, !dbg !109
  %fget73 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr72), !dbg !109
  %match.res74 = alloca i64, align 8, !dbg !109
  store i64 0, ptr %match.res74, align 8, !dbg !109
  %is.null75 = icmp eq i64 %fget73, 0, !dbg !109
  br i1 %is.null75, label %tag.null77, label %tag.gep76, !dbg !109

tag.gep:                                          ; preds = %then
  %subj.ptr = inttoptr i64 %fget6 to ptr, !dbg !106
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !106
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !106
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !106
  br label %tag.done, !dbg !106

tag.null:                                         ; preds = %then
  %tag.mask = and i64 %fget6, 255, !dbg !106
  br label %tag.done, !dbg !106

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !106
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !106
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !106
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !106
  %ctag = zext i8 %ctag.i8 to i64, !dbg !106
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !106
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !106

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !108
  br label %merge, !dbg !108

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget6 to ptr, !dbg !106
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !106
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !106
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !111
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !111
  %a.ptr = inttoptr i64 %fget8 to ptr, !dbg !111
  %call9 = call i64 @mmio_lookup_register(ptr %a.ptr), !dbg !111
  %sl_reg_idx = alloca i64, align 8, !dbg !111
  store i64 %call9, ptr %sl_reg_idx, align 8, !dbg !111
    #dbg_declare(ptr %sl_reg_idx, !65, !DIExpression(), !112)
  %ne10 = icmp ne i64 %call9, -1, !dbg !111
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !111
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !111
  br i1 %cond12, label %then13, label %else14, !dbg !111

match.next:                                       ; preds = %tag.done
  br label %match.arm66, !dbg !113

then13:                                           ; preds = %match.arm
  %sl_rhs = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %sl_rhs, align 8, !dbg !114
    #dbg_declare(ptr %sl_rhs, !66, !DIExpression(), !115)
  %s16 = load i64, ptr %s, align 8, !dbg !114
  %xm.ptr17 = inttoptr i64 %s16 to ptr, !dbg !114
  %fget18 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr17), !dbg !114
  %call19 = call i64 @is_compound_assign(i64 %fget18), !dbg !114
  %ne20 = icmp ne i64 %call19, 0, !dbg !114
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !114
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !114
  br i1 %cond22, label %then23, label %else24, !dbg !114

else14:                                           ; preds = %match.arm
  br label %merge15, !dbg !116

merge15:                                          ; preds = %else14
  %effective_rhs = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %effective_rhs, align 8, !dbg !117
    #dbg_declare(ptr %effective_rhs, !67, !DIExpression(), !118)
  %s39 = load i64, ptr %s, align 8, !dbg !117
  %xm.ptr40 = inttoptr i64 %s39 to ptr, !dbg !117
  %fget41 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr40), !dbg !117
  %call42 = call i64 @is_compound_assign(i64 %fget41), !dbg !117
  %ne43 = icmp ne i64 %call42, 0, !dbg !117
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !117
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !117
  br i1 %cond45, label %then46, label %else47, !dbg !117

then23:                                           ; preds = %then13
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !119
  %s27 = load i64, ptr %s, align 8, !dbg !119
  %xm.ptr28 = inttoptr i64 %s27 to ptr, !dbg !119
  %fget29 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr28), !dbg !119
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !119
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !119
  %call32 = call i64 @codegen_target_ty_size(ptr %a.ptr31), !dbg !119
  %call33 = call i64 @LLVMConstInt(i64 %call32, i64 0, i64 0), !dbg !119
  %a.ptr34 = inttoptr i64 %ctx26 to ptr, !dbg !119
  %call35 = call i64 @apply_compound_op(ptr %a.ptr34, i64 %fget29, i64 %call33, i64 %call), !dbg !119
  store i64 %call35, ptr %sl_rhs, align 8, !dbg !119
  br label %merge25, !dbg !119

else24:                                           ; preds = %then13
  br label %merge25, !dbg !119

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call35, %then23 ], [ 0, %else24 ], !dbg !119
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !119
  %sl_rhs37 = load i64, ptr %sl_rhs, align 8, !dbg !119
  %a.ptr38 = inttoptr i64 %ctx36 to ptr, !dbg !119
  call void @mmio_codegen_reg_write_full(ptr %a.ptr38, i64 %call9, i64 %sl_rhs37), !dbg !119
  ret i64 0, !dbg !116

then46:                                           ; preds = %merge15
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr50 = inttoptr i64 %payload to ptr, !dbg !120
  %fget51 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr50), !dbg !120
  %call52 = call i64 @CodegenCtx.lookup_sym(i64 %ctx49, i64 %fget51), !dbg !120
  %cur = alloca i64, align 8, !dbg !120
  store i64 %call52, ptr %cur, align 8, !dbg !120
    #dbg_declare(ptr %cur, !68, !DIExpression(), !121)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !122
  %s54 = load i64, ptr %s, align 8, !dbg !122
  %xm.ptr55 = inttoptr i64 %s54 to ptr, !dbg !122
  %fget56 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr55), !dbg !122
  %a.ptr57 = inttoptr i64 %ctx53 to ptr, !dbg !122
  %call58 = call i64 @apply_compound_op(ptr %a.ptr57, i64 %fget56, i64 %call52, i64 %call), !dbg !122
  store i64 %call58, ptr %effective_rhs, align 8, !dbg !122
  br label %merge48, !dbg !122

else47:                                           ; preds = %merge15
  br label %merge48, !dbg !122

merge48:                                          ; preds = %else47, %then46
  %ifval59 = phi i64 [ %call58, %then46 ], [ 0, %else47 ], !dbg !122
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr61 = inttoptr i64 %payload to ptr, !dbg !122
  %fget62 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr61), !dbg !122
  %effective_rhs63 = load i64, ptr %effective_rhs, align 8, !dbg !122
  %call64 = call i64 @CodegenCtx.define_sym(i64 %ctx60, i64 %fget62, i64 %effective_rhs63, i64 0), !dbg !122
  %effective_rhs65 = load i64, ptr %effective_rhs, align 8, !dbg !113
  ret i64 %effective_rhs65, !dbg !113

match.arm66:                                      ; preds = %match.next
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !113
  %call68 = call i64 @CodegenCtx.error(i64 %ctx67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !113
  ret i64 0, !dbg !108

tag.gep76:                                        ; preds = %merge
  %subj.ptr79 = inttoptr i64 %fget73 to ptr, !dbg !109
  %tag.ptr80 = getelementptr inbounds nuw %Expr, ptr %subj.ptr79, i32 0, i32 0, !dbg !109
  %tag.i881 = load i8, ptr %tag.ptr80, align 1, !dbg !109
  %tag.ext82 = zext i8 %tag.i881 to i64, !dbg !109
  br label %tag.done78, !dbg !109

tag.null77:                                       ; preds = %merge
  %tag.mask83 = and i64 %fget73, 255, !dbg !109
  br label %tag.done78, !dbg !109

tag.done78:                                       ; preds = %tag.null77, %tag.gep76
  %tag84 = phi i64 [ %tag.ext82, %tag.gep76 ], [ %tag.mask83, %tag.null77 ], !dbg !109
  %ctor.ptr87 = call ptr @Expr.Ident(), !dbg !109
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !109
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !109
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !109
  %match.cmp91 = icmp eq i64 %tag84, %ctag90, !dbg !109
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !109

match.end85:                                      ; preds = %match.arm557, %match.end514, %match.end279, %merge118
  %match.val564 = load i64, ptr %match.res74, align 8, !dbg !123
  ret i64 %call, !dbg !124

match.arm86:                                      ; preds = %tag.done78
  %subj.ptr293 = inttoptr i64 %fget73 to ptr, !dbg !109
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !109
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !109
  %xm.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !125
  %fget97 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr96), !dbg !125
  %a.ptr98 = inttoptr i64 %fget97 to ptr, !dbg !125
  %call99 = call i64 @mmio_lookup_register(ptr %a.ptr98), !dbg !125
  %reg_idx = alloca i64, align 8, !dbg !125
  store i64 %call99, ptr %reg_idx, align 8, !dbg !125
    #dbg_declare(ptr %reg_idx, !70, !DIExpression(), !126)
  %ne100 = icmp ne i64 %call99, -1, !dbg !125
  %ne.i64101 = zext i1 %ne100 to i64, !dbg !125
  %cond102 = trunc i64 %ne.i64101 to i1, !dbg !125
  br i1 %cond102, label %then103, label %else104, !dbg !125

match.next92:                                     ; preds = %tag.done78
  %ctor.ptr168 = call ptr @Expr.Field(), !dbg !127
  %ctag.ptr169 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr168, i32 0, i32 0, !dbg !127
  %ctag.i8170 = load i8, ptr %ctag.ptr169, align 1, !dbg !127
  %ctag171 = zext i8 %ctag.i8170 to i64, !dbg !127
  %match.cmp172 = icmp eq i64 %tag84, %ctag171, !dbg !127
  br i1 %match.cmp172, label %match.arm167, label %match.next173, !dbg !127

then103:                                          ; preds = %match.arm86
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !125
  %effective_rhs107 = load i64, ptr %effective_rhs70, align 8, !dbg !125
  %a.ptr108 = inttoptr i64 %ctx106 to ptr, !dbg !125
  call void @mmio_codegen_reg_write_full(ptr %a.ptr108, i64 %call99, i64 %effective_rhs107), !dbg !125
  ret i64 0, !dbg !128

else104:                                          ; preds = %match.arm86
  br label %merge105, !dbg !128

merge105:                                         ; preds = %else104
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr110 = inttoptr i64 %payload95 to ptr, !dbg !129
  %fget111 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr110), !dbg !129
  %call112 = call i64 @CodegenCtx.lookup_sym(i64 %ctx109, i64 %fget111), !dbg !129
  %ptr = alloca i64, align 8, !dbg !129
  store i64 %call112, ptr %ptr, align 8, !dbg !129
    #dbg_declare(ptr %ptr, !71, !DIExpression(), !130)
  %ne113 = icmp ne i64 %call112, 0, !dbg !129
  %ne.i64114 = zext i1 %ne113 to i64, !dbg !129
  %cond115 = trunc i64 %ne.i64114 to i1, !dbg !129
  br i1 %cond115, label %then116, label %else117, !dbg !129

then116:                                          ; preds = %merge105
  %call119 = call i64 @vela_is_addressable(i64 %call112), !dbg !129
  %eq = icmp eq i64 %call119, 0, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %cond120 = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %cond120, label %then121, label %else122, !dbg !129

else117:                                          ; preds = %merge105
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !127
  %call165 = call i64 @CodegenCtx.error(i64 %ctx164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !127
  br label %merge118, !dbg !127

merge118:                                         ; preds = %else117, %merge157
  %ifval166 = phi i64 [ %ifval163, %merge157 ], [ %call165, %else117 ], !dbg !127
  store i64 %ifval166, ptr %match.res74, align 8, !dbg !127
  br label %match.end85, !dbg !127

then121:                                          ; preds = %then116
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !129
  %call125 = call i64 @CodegenCtx.error(i64 %ctx124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !129
  ret i64 0, !dbg !131

else122:                                          ; preds = %then116
  br label %merge123, !dbg !131

merge123:                                         ; preds = %else122
  %s126 = load i64, ptr %s, align 8, !dbg !131
  %xm.ptr127 = inttoptr i64 %s126 to ptr, !dbg !131
  %fget128 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr127), !dbg !131
  %call129 = call i64 @is_compound_assign(i64 %fget128), !dbg !131
  %ne130 = icmp ne i64 %call129, 0, !dbg !131
  %ne.i64131 = zext i1 %ne130 to i64, !dbg !131
  %cond132 = trunc i64 %ne.i64131 to i1, !dbg !131
  br i1 %cond132, label %then133, label %else134, !dbg !131

then133:                                          ; preds = %merge123
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !132
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !132
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !132
  %a.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !132
  %call141 = call i64 @codegen_target_ty_size(ptr %a.ptr140), !dbg !132
  %call142 = call i64 @LLVMBuildLoad2(i64 %fget138, i64 %call141, i64 %call112, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !132
  %cur143 = alloca i64, align 8, !dbg !132
  store i64 %call142, ptr %cur143, align 8, !dbg !132
    #dbg_declare(ptr %cur143, !72, !DIExpression(), !133)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !127
  %s145 = load i64, ptr %s, align 8, !dbg !127
  %xm.ptr146 = inttoptr i64 %s145 to ptr, !dbg !127
  %fget147 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr146), !dbg !127
  %a.ptr148 = inttoptr i64 %ctx144 to ptr, !dbg !127
  %call149 = call i64 @apply_compound_op(ptr %a.ptr148, i64 %fget147, i64 %call142, i64 %call), !dbg !127
  store i64 %call149, ptr %effective_rhs70, align 8, !dbg !127
  br label %merge135, !dbg !127

else134:                                          ; preds = %merge123
  br label %merge135, !dbg !127

merge135:                                         ; preds = %else134, %then133
  %ifval150 = phi i64 [ %call149, %then133 ], [ 0, %else134 ], !dbg !127
  %effective_rhs151 = load i64, ptr %effective_rhs70, align 8, !dbg !127
  %ne152 = icmp ne i64 %effective_rhs151, 0, !dbg !127
  %ne.i64153 = zext i1 %ne152 to i64, !dbg !127
  %cond154 = trunc i64 %ne.i64153 to i1, !dbg !127
  br i1 %cond154, label %then155, label %else156, !dbg !127

then155:                                          ; preds = %merge135
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !127
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !127
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !127
  %effective_rhs161 = load i64, ptr %effective_rhs70, align 8, !dbg !127
  %call162 = call i64 @LLVMBuildStore(i64 %fget160, i64 %effective_rhs161, i64 %call112), !dbg !127
  br label %merge157, !dbg !127

else156:                                          ; preds = %merge135
  br label %merge157, !dbg !127

merge157:                                         ; preds = %else156, %then155
  %ifval163 = phi i64 [ %call162, %then155 ], [ 0, %else156 ], !dbg !127
  br label %merge118, !dbg !127

match.arm167:                                     ; preds = %match.next92
  %subj.ptr2174 = inttoptr i64 %fget73 to ptr, !dbg !127
  %pay.ptr175 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2174, i32 0, i32 1, !dbg !127
  %payload176 = load i64, ptr %pay.ptr175, align 8, !dbg !127
  %call177 = call i64 @FieldExpr.__field_get_field(i64 %payload176), !dbg !134
  %fe_field = alloca i64, align 8, !dbg !134
  store i64 %call177, ptr %fe_field, align 8, !dbg !134
    #dbg_declare(ptr %fe_field, !73, !DIExpression(), !135)
  %call178 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !134
  %match.res179 = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res179, align 8, !dbg !134
  %is.null180 = icmp eq i64 %call178, 0, !dbg !134
  br i1 %is.null180, label %tag.null182, label %tag.gep181, !dbg !134

match.next173:                                    ; preds = %match.next92
  %ctor.ptr481 = call ptr @Expr.BitSlice(), !dbg !136
  %ctag.ptr482 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr481, i32 0, i32 0, !dbg !136
  %ctag.i8483 = load i8, ptr %ctag.ptr482, align 1, !dbg !136
  %ctag484 = zext i8 %ctag.i8483 to i64, !dbg !136
  %match.cmp485 = icmp eq i64 %tag84, %ctag484, !dbg !136
  br i1 %match.cmp485, label %match.arm480, label %match.next486, !dbg !136

tag.gep181:                                       ; preds = %match.arm167
  %subj.ptr184 = inttoptr i64 %call178 to ptr, !dbg !134
  %tag.ptr185 = getelementptr inbounds nuw %Expr, ptr %subj.ptr184, i32 0, i32 0, !dbg !134
  %tag.i8186 = load i8, ptr %tag.ptr185, align 1, !dbg !134
  %tag.ext187 = zext i8 %tag.i8186 to i64, !dbg !134
  br label %tag.done183, !dbg !134

tag.null182:                                      ; preds = %match.arm167
  %tag.mask188 = and i64 %call178, 255, !dbg !134
  br label %tag.done183, !dbg !134

tag.done183:                                      ; preds = %tag.null182, %tag.gep181
  %tag189 = phi i64 [ %tag.ext187, %tag.gep181 ], [ %tag.mask188, %tag.null182 ], !dbg !134
  %ctor.ptr192 = call ptr @Expr.Ident(), !dbg !134
  %ctag.ptr193 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr192, i32 0, i32 0, !dbg !134
  %ctag.i8194 = load i8, ptr %ctag.ptr193, align 1, !dbg !134
  %ctag195 = zext i8 %ctag.i8194 to i64, !dbg !134
  %match.cmp196 = icmp eq i64 %tag189, %ctag195, !dbg !134
  br i1 %match.cmp196, label %match.arm191, label %match.next197, !dbg !134

match.end190:                                     ; preds = %match.arm265, %match.end238, %merge210
  %match.val266 = load i64, ptr %match.res179, align 8, !dbg !137
  %call267 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !137
  %match.res268 = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res268, align 8, !dbg !137
  %is.null269 = icmp eq i64 %call267, 0, !dbg !137
  br i1 %is.null269, label %tag.null271, label %tag.gep270, !dbg !137

match.arm191:                                     ; preds = %tag.done183
  %subj.ptr2198 = inttoptr i64 %call178 to ptr, !dbg !134
  %pay.ptr199 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2198, i32 0, i32 1, !dbg !134
  %payload200 = load i64, ptr %pay.ptr199, align 8, !dbg !134
  %call201 = call i64 @IdentExpr.__field_get_name(i64 %payload200), !dbg !138
  %id_name = alloca i64, align 8, !dbg !138
  store i64 %call201, ptr %id_name, align 8, !dbg !138
    #dbg_declare(ptr %id_name, !74, !DIExpression(), !139)
  %a.ptr202 = inttoptr i64 %call201 to ptr, !dbg !140
  %call203 = call i64 @mmio_lookup_register(ptr %a.ptr202), !dbg !140
  %reg_idx204 = alloca i64, align 8, !dbg !140
  store i64 %call203, ptr %reg_idx204, align 8, !dbg !140
    #dbg_declare(ptr %reg_idx204, !75, !DIExpression(), !141)
  %ne205 = icmp ne i64 %call203, -1, !dbg !140
  %ne.i64206 = zext i1 %ne205 to i64, !dbg !140
  %cond207 = trunc i64 %ne.i64206 to i1, !dbg !140
  br i1 %cond207, label %then208, label %else209, !dbg !140

match.next197:                                    ; preds = %tag.done183
  %ctor.ptr216 = call ptr @Expr.Field(), !dbg !142
  %ctag.ptr217 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr216, i32 0, i32 0, !dbg !142
  %ctag.i8218 = load i8, ptr %ctag.ptr217, align 1, !dbg !142
  %ctag219 = zext i8 %ctag.i8218 to i64, !dbg !142
  %match.cmp220 = icmp eq i64 %tag189, %ctag219, !dbg !142
  br i1 %match.cmp220, label %match.arm215, label %match.next221, !dbg !142

then208:                                          ; preds = %match.arm191
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !140
  %effective_rhs212 = load i64, ptr %effective_rhs70, align 8, !dbg !140
  %a.ptr213 = inttoptr i64 %ctx211 to ptr, !dbg !140
  %a.ptr214 = inttoptr i64 %call177 to ptr, !dbg !140
  call void @mmio_codegen_reg_write(ptr %a.ptr213, i64 %call203, ptr %a.ptr214, i64 %effective_rhs212), !dbg !140
  ret i64 0, !dbg !142

else209:                                          ; preds = %match.arm191
  br label %merge210, !dbg !142

merge210:                                         ; preds = %else209
  store i64 0, ptr %match.res179, align 8, !dbg !142
  br label %match.end190, !dbg !142

match.arm215:                                     ; preds = %match.next197
  %subj.ptr2222 = inttoptr i64 %call178 to ptr, !dbg !142
  %pay.ptr223 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2222, i32 0, i32 1, !dbg !142
  %payload224 = load i64, ptr %pay.ptr223, align 8, !dbg !142
  %call225 = call i64 @FieldExpr.__field_get_field(i64 %payload224), !dbg !143
  %entry_name = alloca i64, align 8, !dbg !143
  store i64 %call225, ptr %entry_name, align 8, !dbg !143
    #dbg_declare(ptr %entry_name, !76, !DIExpression(), !144)
  %call226 = call i64 @FieldExpr.__field_get_x(i64 %payload224), !dbg !143
  %match.res227 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res227, align 8, !dbg !143
  %is.null228 = icmp eq i64 %call226, 0, !dbg !143
  br i1 %is.null228, label %tag.null230, label %tag.gep229, !dbg !143

match.next221:                                    ; preds = %match.next197
  br label %match.arm265, !dbg !137

tag.gep229:                                       ; preds = %match.arm215
  %subj.ptr232 = inttoptr i64 %call226 to ptr, !dbg !143
  %tag.ptr233 = getelementptr inbounds nuw %Expr, ptr %subj.ptr232, i32 0, i32 0, !dbg !143
  %tag.i8234 = load i8, ptr %tag.ptr233, align 1, !dbg !143
  %tag.ext235 = zext i8 %tag.i8234 to i64, !dbg !143
  br label %tag.done231, !dbg !143

tag.null230:                                      ; preds = %match.arm215
  %tag.mask236 = and i64 %call226, 255, !dbg !143
  br label %tag.done231, !dbg !143

tag.done231:                                      ; preds = %tag.null230, %tag.gep229
  %tag237 = phi i64 [ %tag.ext235, %tag.gep229 ], [ %tag.mask236, %tag.null230 ], !dbg !143
  %ctor.ptr240 = call ptr @Expr.Ident(), !dbg !143
  %ctag.ptr241 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr240, i32 0, i32 0, !dbg !143
  %ctag.i8242 = load i8, ptr %ctag.ptr241, align 1, !dbg !143
  %ctag243 = zext i8 %ctag.i8242 to i64, !dbg !143
  %match.cmp244 = icmp eq i64 %tag237, %ctag243, !dbg !143
  br i1 %match.cmp244, label %match.arm239, label %match.next245, !dbg !143

match.end238:                                     ; preds = %match.arm263, %merge257
  %match.val264 = load i64, ptr %match.res227, align 8, !dbg !137
  store i64 %match.val264, ptr %match.res179, align 8, !dbg !137
  br label %match.end190, !dbg !137

match.arm239:                                     ; preds = %tag.done231
  %subj.ptr2246 = inttoptr i64 %call226 to ptr, !dbg !143
  %pay.ptr247 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2246, i32 0, i32 1, !dbg !143
  %payload248 = load i64, ptr %pay.ptr247, align 8, !dbg !143
  %call249 = call i64 @IdentExpr.__field_get_name(i64 %payload248), !dbg !145
  %pname = alloca i64, align 8, !dbg !145
  store i64 %call249, ptr %pname, align 8, !dbg !145
    #dbg_declare(ptr %pname, !77, !DIExpression(), !146)
  %a.ptr250 = inttoptr i64 %call249 to ptr, !dbg !147
  %call251 = call i64 @mmio_lookup_periph(ptr %a.ptr250), !dbg !147
  %pidx = alloca i64, align 8, !dbg !147
  store i64 %call251, ptr %pidx, align 8, !dbg !147
    #dbg_declare(ptr %pidx, !78, !DIExpression(), !148)
  %ne252 = icmp ne i64 %call251, -1, !dbg !147
  %ne.i64253 = zext i1 %ne252 to i64, !dbg !147
  %cond254 = trunc i64 %ne.i64253 to i1, !dbg !147
  br i1 %cond254, label %then255, label %else256, !dbg !147

match.next245:                                    ; preds = %tag.done231
  br label %match.arm263, !dbg !137

then255:                                          ; preds = %match.arm239
  %ctx258 = load i64, ptr %ctx, align 8, !dbg !147
  %effective_rhs259 = load i64, ptr %effective_rhs70, align 8, !dbg !147
  %a.ptr260 = inttoptr i64 %ctx258 to ptr, !dbg !147
  %a.ptr261 = inttoptr i64 %call225 to ptr, !dbg !147
  %a.ptr262 = inttoptr i64 %call177 to ptr, !dbg !147
  call void @mmio_codegen_periph_write(ptr %a.ptr260, i64 %call251, ptr %a.ptr261, ptr %a.ptr262, i64 %effective_rhs259), !dbg !147
  ret i64 0, !dbg !137

else256:                                          ; preds = %match.arm239
  br label %merge257, !dbg !137

merge257:                                         ; preds = %else256
  store i64 0, ptr %match.res227, align 8, !dbg !137
  br label %match.end238, !dbg !137

match.arm263:                                     ; preds = %match.next245
  br label %match.end238, !dbg !137

match.arm265:                                     ; preds = %match.next221
  br label %match.end190, !dbg !137

tag.gep270:                                       ; preds = %match.end190
  %subj.ptr273 = inttoptr i64 %call267 to ptr, !dbg !137
  %tag.ptr274 = getelementptr inbounds nuw %Expr, ptr %subj.ptr273, i32 0, i32 0, !dbg !137
  %tag.i8275 = load i8, ptr %tag.ptr274, align 1, !dbg !137
  %tag.ext276 = zext i8 %tag.i8275 to i64, !dbg !137
  br label %tag.done272, !dbg !137

tag.null271:                                      ; preds = %match.end190
  %tag.mask277 = and i64 %call267, 255, !dbg !137
  br label %tag.done272, !dbg !137

tag.done272:                                      ; preds = %tag.null271, %tag.gep270
  %tag278 = phi i64 [ %tag.ext276, %tag.gep270 ], [ %tag.mask277, %tag.null271 ], !dbg !137
  %ctor.ptr281 = call ptr @Expr.Ident(), !dbg !137
  %ctag.ptr282 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr281, i32 0, i32 0, !dbg !137
  %ctag.i8283 = load i8, ptr %ctag.ptr282, align 1, !dbg !137
  %ctag284 = zext i8 %ctag.i8283 to i64, !dbg !137
  %match.cmp285 = icmp eq i64 %tag278, %ctag284, !dbg !137
  br i1 %match.cmp285, label %match.arm280, label %match.next286, !dbg !137

match.end279:                                     ; preds = %match.arm473, %merge299
  %match.val479 = load i64, ptr %match.res268, align 8, !dbg !136
  store i64 %match.val479, ptr %match.res74, align 8, !dbg !136
  br label %match.end85, !dbg !136

match.arm280:                                     ; preds = %tag.done272
  %subj.ptr2287 = inttoptr i64 %call267 to ptr, !dbg !137
  %pay.ptr288 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2287, i32 0, i32 1, !dbg !137
  %payload289 = load i64, ptr %pay.ptr288, align 8, !dbg !137
  %call290 = call i64 @IdentExpr.__field_get_name(i64 %payload289), !dbg !149
  %id_name291 = alloca i64, align 8, !dbg !149
  store i64 %call290, ptr %id_name291, align 8, !dbg !149
    #dbg_declare(ptr %id_name291, !79, !DIExpression(), !150)
  %ctx292 = load i64, ptr %ctx, align 8, !dbg !151
  %call293 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx292, i64 %call290), !dbg !151
  %sym_type = alloca i64, align 8, !dbg !151
  store i64 %call293, ptr %sym_type, align 8, !dbg !151
    #dbg_declare(ptr %sym_type, !80, !DIExpression(), !152)
  %ctx294 = load i64, ptr %ctx, align 8, !dbg !153
  %call295 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx294, i64 %call293), !dbg !153
  %fcount = alloca i64, align 8, !dbg !153
  store i64 %call295, ptr %fcount, align 8, !dbg !153
    #dbg_declare(ptr %fcount, !81, !DIExpression(), !154)
  %gt = icmp sgt i64 %call295, 0, !dbg !153
  %gt.i64 = zext i1 %gt to i64, !dbg !153
  %cond296 = trunc i64 %gt.i64 to i1, !dbg !153
  br i1 %cond296, label %then297, label %else298, !dbg !153

match.next286:                                    ; preds = %tag.done272
  br label %match.arm473, !dbg !155

then297:                                          ; preds = %match.arm280
  %ctx300 = load i64, ptr %ctx, align 8, !dbg !156
  %call301 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx300, i64 %call293, i64 %call177), !dbg !156
  %fidx = alloca i64, align 8, !dbg !156
  store i64 %call301, ptr %fidx, align 8, !dbg !156
    #dbg_declare(ptr %fidx, !82, !DIExpression(), !157)
  %ne302 = icmp ne i64 %call301, -1, !dbg !156
  %ne.i64303 = zext i1 %ne302 to i64, !dbg !156
  %cond304 = trunc i64 %ne.i64303 to i1, !dbg !156
  br i1 %cond304, label %then305, label %else306, !dbg !156

else298:                                          ; preds = %match.arm280
  %streq = call i64 @str_eq(i64 %call293, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !158
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !158
  %strne = zext i1 %strne.cmp to i64, !dbg !158
  %cond396 = trunc i64 %strne to i1, !dbg !158
  br i1 %cond396, label %then397, label %else398, !dbg !158

merge299:                                         ; preds = %merge399, %merge307
  %ifval472 = phi i64 [ %ifval395, %merge307 ], [ %ifval471, %merge399 ], !dbg !155
  store i64 %ifval472, ptr %match.res268, align 8, !dbg !155
  br label %match.end279, !dbg !155

then305:                                          ; preds = %then297
  %ctx308 = load i64, ptr %ctx, align 8, !dbg !159
  %call309 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !159
  %call310 = call i64 @codegen_expr(i64 %ctx308, i64 %call309), !dbg !159
  %obj_val = alloca i64, align 8, !dbg !159
  store i64 %call310, ptr %obj_val, align 8, !dbg !159
    #dbg_declare(ptr %obj_val, !83, !DIExpression(), !160)
  %call311 = call i64 @abi_is_typed(), !dbg !161
  %ne312 = icmp ne i64 %call311, 0, !dbg !161
  %ne.i64313 = zext i1 %ne312 to i64, !dbg !161
  %use_typed = alloca i64, align 8, !dbg !161
  store i64 %ne.i64313, ptr %use_typed, align 8, !dbg !161
    #dbg_declare(ptr %use_typed, !84, !DIExpression(), !162)
  %ptr_val = alloca i64, align 8, !dbg !163
  store i64 0, ptr %ptr_val, align 8, !dbg !163
    #dbg_declare(ptr %ptr_val, !85, !DIExpression(), !164)
  %struct_ty = alloca i64, align 8, !dbg !165
  store i64 0, ptr %struct_ty, align 8, !dbg !165
    #dbg_declare(ptr %struct_ty, !86, !DIExpression(), !166)
  %cond314 = trunc i64 %ne.i64313 to i1, !dbg !165
  br i1 %cond314, label %then315, label %else316, !dbg !165

else306:                                          ; preds = %then297
  br label %merge307, !dbg !158

merge307:                                         ; preds = %else306, %merge388
  %ifval395 = phi i64 [ %ifval394, %merge388 ], [ 0, %else306 ], !dbg !158
  br label %merge299, !dbg !158

then315:                                          ; preds = %then305
  %ctx318 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr319 = inttoptr i64 %ctx318 to ptr, !dbg !167
  %fget320 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr319), !dbg !167
  %ctx321 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr322 = inttoptr i64 %ctx321 to ptr, !dbg !167
  %fget323 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr322), !dbg !167
  %call324 = call i64 @LLVMBuildIntToPtr(i64 %fget320, i64 %call310, i64 %fget323, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !167
  store i64 %call324, ptr %ptr_val, align 8, !dbg !167
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !168
  %call326 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx325, i64 %call293), !dbg !168
  store i64 %call326, ptr %struct_ty, align 8, !dbg !168
  %struct_ty327 = load i64, ptr %struct_ty, align 8, !dbg !168
  %eq328 = icmp eq i64 %struct_ty327, 0, !dbg !168
  %eq.i64329 = zext i1 %eq328 to i64, !dbg !168
  %cond330 = trunc i64 %eq.i64329 to i1, !dbg !168
  br i1 %cond330, label %then331, label %else332, !dbg !168

else316:                                          ; preds = %then305
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr340 = inttoptr i64 %ctx339 to ptr, !dbg !169
  %fget341 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr340), !dbg !169
  %call342 = call i64 @vela_make_struct_type_i64(i64 %fget341, i64 %call295), !dbg !169
  store i64 %call342, ptr %struct_ty, align 8, !dbg !169
  %ctx343 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr344 = inttoptr i64 %ctx343 to ptr, !dbg !170
  %fget345 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr344), !dbg !170
  %ctx346 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr347 = inttoptr i64 %ctx346 to ptr, !dbg !170
  %fget348 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr347), !dbg !170
  %call349 = call i64 @LLVMBuildIntToPtr(i64 %fget345, i64 %call310, i64 %fget348, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !170
  store i64 %call349, ptr %ptr_val, align 8, !dbg !170
  br label %merge317, !dbg !170

merge317:                                         ; preds = %else316, %merge333
  %ifval350 = phi i64 [ %ifval338, %merge333 ], [ %call349, %else316 ], !dbg !170
  %ctx351 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr352 = inttoptr i64 %ctx351 to ptr, !dbg !171
  %fget353 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr352), !dbg !171
  %struct_ty354 = load i64, ptr %struct_ty, align 8, !dbg !171
  %ptr_val355 = load i64, ptr %ptr_val, align 8, !dbg !171
  %call356 = call i64 @vela_build_struct_gep(i64 %fget353, i64 %struct_ty354, i64 %ptr_val355, i64 %call301, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !171
  %gep = alloca i64, align 8, !dbg !171
  store i64 %call356, ptr %gep, align 8, !dbg !171
    #dbg_declare(ptr %gep, !87, !DIExpression(), !172)
  %store_val = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %store_val, align 8, !dbg !173
    #dbg_declare(ptr %store_val, !88, !DIExpression(), !174)
  %s357 = load i64, ptr %s, align 8, !dbg !173
  %xm.ptr358 = inttoptr i64 %s357 to ptr, !dbg !173
  %fget359 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr358), !dbg !173
  %call360 = call i64 @is_compound_assign(i64 %fget359), !dbg !173
  %ne361 = icmp ne i64 %call360, 0, !dbg !173
  %ne.i64362 = zext i1 %ne361 to i64, !dbg !173
  %cond363 = trunc i64 %ne.i64362 to i1, !dbg !173
  br i1 %cond363, label %then364, label %else365, !dbg !173

then331:                                          ; preds = %then315
  %ctx334 = load i64, ptr %ctx, align 8, !dbg !175
  %xm.ptr335 = inttoptr i64 %ctx334 to ptr, !dbg !175
  %fget336 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr335), !dbg !175
  %call337 = call i64 @vela_make_struct_type_i64(i64 %fget336, i64 %call295), !dbg !175
  store i64 %call337, ptr %struct_ty, align 8, !dbg !175
  br label %merge333, !dbg !175

else332:                                          ; preds = %then315
  br label %merge333, !dbg !175

merge333:                                         ; preds = %else332, %then331
  %ifval338 = phi i64 [ %call337, %then331 ], [ 0, %else332 ], !dbg !175
  br label %merge317, !dbg !175

then364:                                          ; preds = %merge317
  %ctx367 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr368 = inttoptr i64 %ctx367 to ptr, !dbg !176
  %fget369 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr368), !dbg !176
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !176
  %a.ptr371 = inttoptr i64 %ctx370 to ptr, !dbg !176
  %call372 = call i64 @codegen_target_ty_size(ptr %a.ptr371), !dbg !176
  %call373 = call i64 @LLVMBuildLoad2(i64 %fget369, i64 %call372, i64 %call356, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !176
  %cur374 = alloca i64, align 8, !dbg !176
  store i64 %call373, ptr %cur374, align 8, !dbg !176
    #dbg_declare(ptr %cur374, !89, !DIExpression(), !177)
  %ctx375 = load i64, ptr %ctx, align 8, !dbg !158
  %s376 = load i64, ptr %s, align 8, !dbg !158
  %xm.ptr377 = inttoptr i64 %s376 to ptr, !dbg !158
  %fget378 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr377), !dbg !158
  %a.ptr379 = inttoptr i64 %ctx375 to ptr, !dbg !158
  %call380 = call i64 @apply_compound_op(ptr %a.ptr379, i64 %fget378, i64 %call373, i64 %call), !dbg !158
  store i64 %call380, ptr %store_val, align 8, !dbg !158
  br label %merge366, !dbg !158

else365:                                          ; preds = %merge317
  br label %merge366, !dbg !158

merge366:                                         ; preds = %else365, %then364
  %ifval381 = phi i64 [ %call380, %then364 ], [ 0, %else365 ], !dbg !158
  %store_val382 = load i64, ptr %store_val, align 8, !dbg !158
  %ne383 = icmp ne i64 %store_val382, 0, !dbg !158
  %ne.i64384 = zext i1 %ne383 to i64, !dbg !158
  %cond385 = trunc i64 %ne.i64384 to i1, !dbg !158
  br i1 %cond385, label %then386, label %else387, !dbg !158

then386:                                          ; preds = %merge366
  %ctx389 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr390 = inttoptr i64 %ctx389 to ptr, !dbg !158
  %fget391 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr390), !dbg !158
  %store_val392 = load i64, ptr %store_val, align 8, !dbg !158
  %call393 = call i64 @LLVMBuildStore(i64 %fget391, i64 %store_val392, i64 %call356), !dbg !158
  br label %merge388, !dbg !158

else387:                                          ; preds = %merge366
  br label %merge388, !dbg !158

merge388:                                         ; preds = %else387, %then386
  %ifval394 = phi i64 [ %call393, %then386 ], [ 0, %else387 ], !dbg !158
  br label %merge307, !dbg !158

then397:                                          ; preds = %else298
  %a.ptr400 = inttoptr i64 %call293 to ptr, !dbg !178
  %a.ptr401 = inttoptr i64 %call177 to ptr, !dbg !178
  %call402 = call ptr @vela_str_concat3(ptr %a.ptr400, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr401), !dbg !178
  %r.nat = ptrtoint ptr %call402 to i64, !dbg !178
  %setter = alloca i64, align 8, !dbg !178
  store i64 %r.nat, ptr %setter, align 8, !dbg !178
    #dbg_declare(ptr %setter, !90, !DIExpression(), !179)
  %ctx403 = load i64, ptr %ctx, align 8, !dbg !180
  %call404 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !180
  %call405 = call i64 @codegen_expr(i64 %ctx403, i64 %call404), !dbg !180
  %obj_val406 = alloca i64, align 8, !dbg !180
  store i64 %call405, ptr %obj_val406, align 8, !dbg !180
    #dbg_declare(ptr %obj_val406, !91, !DIExpression(), !181)
  %rhs_safe = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %rhs_safe, align 8, !dbg !182
    #dbg_declare(ptr %rhs_safe, !92, !DIExpression(), !183)
  %rhs_safe407 = load i64, ptr %rhs_safe, align 8, !dbg !182
  %eq408 = icmp eq i64 %rhs_safe407, 0, !dbg !182
  %eq.i64409 = zext i1 %eq408 to i64, !dbg !182
  %cond410 = trunc i64 %eq.i64409 to i1, !dbg !182
  br i1 %cond410, label %then411, label %else412, !dbg !182

else398:                                          ; preds = %else298
  br label %merge399, !dbg !155

merge399:                                         ; preds = %else398, %merge435
  %ifval471 = phi i64 [ %ifval470, %merge435 ], [ 0, %else398 ], !dbg !155
  br label %merge299, !dbg !155

then411:                                          ; preds = %then397
  %ctx414 = load i64, ptr %ctx, align 8, !dbg !184
  %a.ptr415 = inttoptr i64 %ctx414 to ptr, !dbg !184
  %call416 = call i64 @codegen_target_ty_size(ptr %a.ptr415), !dbg !184
  %call417 = call i64 @LLVMConstInt(i64 %call416, i64 0, i64 0), !dbg !184
  store i64 %call417, ptr %rhs_safe, align 8, !dbg !184
  br label %merge413, !dbg !184

else412:                                          ; preds = %then397
  br label %merge413, !dbg !184

merge413:                                         ; preds = %else412, %then411
  %ifval418 = phi i64 [ %call417, %then411 ], [ 0, %else412 ], !dbg !184
  %set_args = alloca i64, align 8, !dbg !185
  %call419 = call i64 @List.new(), !dbg !185
  store i64 %call419, ptr %set_args, align 8, !dbg !185
    #dbg_declare(ptr %set_args, !93, !DIExpression(), !186)
  %set_args420 = load i64, ptr %set_args, align 8, !dbg !185
  %call421 = call i64 @List.push(i64 %set_args420, i64 %call405), !dbg !185
  %set_args422 = load i64, ptr %set_args, align 8, !dbg !185
  %rhs_safe423 = load i64, ptr %rhs_safe, align 8, !dbg !185
  %call424 = call i64 @List.push(i64 %set_args422, i64 %rhs_safe423), !dbg !185
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !187
  %a.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !187
  %a.ptr427 = inttoptr i64 %r.nat to ptr, !dbg !187
  %call428 = call i64 @stmt_get_or_declare_fn(ptr %a.ptr426, ptr %a.ptr427, i64 2), !dbg !187
  %fn_ref = alloca i64, align 8, !dbg !187
  store i64 %call428, ptr %fn_ref, align 8, !dbg !187
    #dbg_declare(ptr %fn_ref, !94, !DIExpression(), !188)
  %call429 = call i64 @abi_is_typed(), !dbg !187
  %ne430 = icmp ne i64 %call429, 0, !dbg !187
  %ne.i64431 = zext i1 %ne430 to i64, !dbg !187
  %cond432 = trunc i64 %ne.i64431 to i1, !dbg !187
  br i1 %cond432, label %then433, label %else434, !dbg !187

then433:                                          ; preds = %merge413
  %st = alloca i64, align 8, !dbg !189
  %call436 = call i64 @List.new(), !dbg !189
  store i64 %call436, ptr %st, align 8, !dbg !189
    #dbg_declare(ptr %st, !95, !DIExpression(), !190)
  %st437 = load i64, ptr %st, align 8, !dbg !189
  %ctx438 = load i64, ptr %ctx, align 8, !dbg !189
  %xm.ptr439 = inttoptr i64 %ctx438 to ptr, !dbg !189
  %fget440 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr439), !dbg !189
  %call441 = call i64 @List.push(i64 %st437, i64 %fget440), !dbg !189
  %st442 = load i64, ptr %st, align 8, !dbg !189
  %ctx443 = load i64, ptr %ctx, align 8, !dbg !189
  %a.ptr444 = inttoptr i64 %ctx443 to ptr, !dbg !189
  %call445 = call i64 @codegen_target_ty_size(ptr %a.ptr444), !dbg !189
  %call446 = call i64 @List.push(i64 %st442, i64 %call445), !dbg !189
  %ctx447 = load i64, ptr %ctx, align 8, !dbg !191
  %a.ptr448 = inttoptr i64 %ctx447 to ptr, !dbg !191
  %call449 = call i64 @codegen_target_ty_size(ptr %a.ptr448), !dbg !191
  %st450 = load i64, ptr %st, align 8, !dbg !191
  %call451 = call i64 @vela_make_fn_type_typed(i64 %call449, i64 %st450, i64 0), !dbg !191
  %fn_ty = alloca i64, align 8, !dbg !191
  store i64 %call451, ptr %fn_ty, align 8, !dbg !191
    #dbg_declare(ptr %fn_ty, !96, !DIExpression(), !192)
  %ctx452 = load i64, ptr %ctx, align 8, !dbg !191
  %xm.ptr453 = inttoptr i64 %ctx452 to ptr, !dbg !191
  %fget454 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr453), !dbg !191
  %set_args455 = load i64, ptr %set_args, align 8, !dbg !191
  %call456 = call i64 @vela_build_call(i64 %fget454, i64 %call451, i64 %call428, i64 %set_args455, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !191
  br label %merge435, !dbg !191

else434:                                          ; preds = %merge413
  %ctx457 = load i64, ptr %ctx, align 8, !dbg !155
  %a.ptr458 = inttoptr i64 %ctx457 to ptr, !dbg !155
  %call459 = call i64 @codegen_target_ty_size(ptr %a.ptr458), !dbg !155
  %ctx460 = load i64, ptr %ctx, align 8, !dbg !155
  %a.ptr461 = inttoptr i64 %ctx460 to ptr, !dbg !155
  %call462 = call i64 @codegen_target_ty_size(ptr %a.ptr461), !dbg !155
  %call463 = call i64 @vela_make_fn_type_i64(i64 %call459, i64 %call462, i64 2, i64 0), !dbg !155
  %fn_ty464 = alloca i64, align 8, !dbg !155
  store i64 %call463, ptr %fn_ty464, align 8, !dbg !155
    #dbg_declare(ptr %fn_ty464, !97, !DIExpression(), !193)
  %ctx465 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr466 = inttoptr i64 %ctx465 to ptr, !dbg !155
  %fget467 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr466), !dbg !155
  %set_args468 = load i64, ptr %set_args, align 8, !dbg !155
  %call469 = call i64 @vela_build_call(i64 %fget467, i64 %call463, i64 %call428, i64 %set_args468, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !155
  br label %merge435, !dbg !155

merge435:                                         ; preds = %else434, %then433
  %ifval470 = phi i64 [ %call456, %then433 ], [ %call469, %else434 ], !dbg !155
  br label %merge399, !dbg !155

match.arm473:                                     ; preds = %match.next286
  %ctx474 = load i64, ptr %ctx, align 8, !dbg !136
  %s475 = load i64, ptr %s, align 8, !dbg !136
  %xm.ptr476 = inttoptr i64 %s475 to ptr, !dbg !136
  %fget477 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr476), !dbg !136
  %call478 = call i64 @codegen_expr(i64 %ctx474, i64 %fget477), !dbg !136
  %_target = alloca i64, align 8, !dbg !136
  store i64 %call478, ptr %_target, align 8, !dbg !136
    #dbg_declare(ptr %_target, !98, !DIExpression(), !194)
  store i64 %call478, ptr %match.res268, align 8, !dbg !136
  br label %match.end279, !dbg !136

match.arm480:                                     ; preds = %match.next173
  %subj.ptr2487 = inttoptr i64 %fget73 to ptr, !dbg !136
  %pay.ptr488 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2487, i32 0, i32 1, !dbg !136
  %payload489 = load i64, ptr %pay.ptr488, align 8, !dbg !136
  %s490 = load i64, ptr %s, align 8, !dbg !136
  %xm.ptr491 = inttoptr i64 %s490 to ptr, !dbg !136
  %fget492 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr491), !dbg !136
  %call493 = call i64 @is_compound_assign(i64 %fget492), !dbg !136
  %ne494 = icmp ne i64 %call493, 0, !dbg !136
  %ne.i64495 = zext i1 %ne494 to i64, !dbg !136
  %cond496 = trunc i64 %ne.i64495 to i1, !dbg !136
  br i1 %cond496, label %then497, label %else498, !dbg !136

match.next486:                                    ; preds = %match.next173
  br label %match.arm557, !dbg !195

then497:                                          ; preds = %match.arm480
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !136
  %call501 = call i64 @CodegenCtx.error(i64 %ctx500, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !136
  ret i64 0, !dbg !196

else498:                                          ; preds = %match.arm480
  br label %merge499, !dbg !196

merge499:                                         ; preds = %else498
  %call502 = call i64 @BitSliceExpr.__field_get_x(i64 %payload489), !dbg !197
  %bs_x = alloca i64, align 8, !dbg !197
  store i64 %call502, ptr %bs_x, align 8, !dbg !197
    #dbg_declare(ptr %bs_x, !99, !DIExpression(), !198)
  %match.res503 = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res503, align 8, !dbg !197
  %is.null504 = icmp eq i64 %call502, 0, !dbg !197
  br i1 %is.null504, label %tag.null506, label %tag.gep505, !dbg !197

tag.gep505:                                       ; preds = %merge499
  %subj.ptr508 = inttoptr i64 %call502 to ptr, !dbg !197
  %tag.ptr509 = getelementptr inbounds nuw %Expr, ptr %subj.ptr508, i32 0, i32 0, !dbg !197
  %tag.i8510 = load i8, ptr %tag.ptr509, align 1, !dbg !197
  %tag.ext511 = zext i8 %tag.i8510 to i64, !dbg !197
  br label %tag.done507, !dbg !197

tag.null506:                                      ; preds = %merge499
  %tag.mask512 = and i64 %call502, 255, !dbg !197
  br label %tag.done507, !dbg !197

tag.done507:                                      ; preds = %tag.null506, %tag.gep505
  %tag513 = phi i64 [ %tag.ext511, %tag.gep505 ], [ %tag.mask512, %tag.null506 ], !dbg !197
  %ctor.ptr516 = call ptr @Expr.Ident(), !dbg !197
  %ctag.ptr517 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr516, i32 0, i32 0, !dbg !197
  %ctag.i8518 = load i8, ptr %ctag.ptr517, align 1, !dbg !197
  %ctag519 = zext i8 %ctag.i8518 to i64, !dbg !197
  %match.cmp520 = icmp eq i64 %tag513, %ctag519, !dbg !197
  br i1 %match.cmp520, label %match.arm515, label %match.next521, !dbg !197

match.end514:                                     ; preds = %match.arm553, %merge534
  %match.val556 = load i64, ptr %match.res503, align 8, !dbg !195
  store i64 %match.val556, ptr %match.res74, align 8, !dbg !195
  br label %match.end85, !dbg !195

match.arm515:                                     ; preds = %tag.done507
  %subj.ptr2522 = inttoptr i64 %call502 to ptr, !dbg !197
  %pay.ptr523 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2522, i32 0, i32 1, !dbg !197
  %payload524 = load i64, ptr %pay.ptr523, align 8, !dbg !197
  %ctx525 = load i64, ptr %ctx, align 8, !dbg !199
  %call526 = call i64 @IdentExpr.__field_get_name(i64 %payload524), !dbg !199
  %call527 = call i64 @CodegenCtx.lookup_sym(i64 %ctx525, i64 %call526), !dbg !199
  %ptr528 = alloca i64, align 8, !dbg !199
  store i64 %call527, ptr %ptr528, align 8, !dbg !199
    #dbg_declare(ptr %ptr528, !100, !DIExpression(), !200)
  %ne529 = icmp ne i64 %call527, 0, !dbg !199
  %ne.i64530 = zext i1 %ne529 to i64, !dbg !199
  %cond531 = trunc i64 %ne.i64530 to i1, !dbg !199
  br i1 %cond531, label %then532, label %else533, !dbg !199

match.next521:                                    ; preds = %tag.done507
  br label %match.arm553, !dbg !195

then532:                                          ; preds = %match.arm515
  %ctx535 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr536 = inttoptr i64 %ctx535 to ptr, !dbg !201
  %fget537 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr536), !dbg !201
  %ctx538 = load i64, ptr %ctx, align 8, !dbg !201
  %a.ptr539 = inttoptr i64 %ctx538 to ptr, !dbg !201
  %call540 = call i64 @codegen_target_ty_size(ptr %a.ptr539), !dbg !201
  %call541 = call i64 @LLVMBuildLoad2(i64 %fget537, i64 %call540, i64 %call527, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !201
  %cur542 = alloca i64, align 8, !dbg !201
  store i64 %call541, ptr %cur542, align 8, !dbg !201
    #dbg_declare(ptr %cur542, !101, !DIExpression(), !202)
  %ctx543 = load i64, ptr %ctx, align 8, !dbg !195
  %effective_rhs544 = load i64, ptr %effective_rhs70, align 8, !dbg !195
  %a.ptr545 = inttoptr i64 %ctx543 to ptr, !dbg !195
  %a.ptr546 = inttoptr i64 %payload489 to ptr, !dbg !195
  %call547 = call i64 @bitslice_insert(ptr %a.ptr545, i64 %call541, i64 %effective_rhs544, ptr %a.ptr546), !dbg !195
  %updated = alloca i64, align 8, !dbg !195
  store i64 %call547, ptr %updated, align 8, !dbg !195
    #dbg_declare(ptr %updated, !102, !DIExpression(), !203)
  %ctx548 = load i64, ptr %ctx, align 8, !dbg !195
  %xm.ptr549 = inttoptr i64 %ctx548 to ptr, !dbg !195
  %fget550 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr549), !dbg !195
  %call551 = call i64 @LLVMBuildStore(i64 %fget550, i64 %call547, i64 %call527), !dbg !195
  br label %merge534, !dbg !195

else533:                                          ; preds = %match.arm515
  br label %merge534, !dbg !195

merge534:                                         ; preds = %else533, %then532
  %ifval552 = phi i64 [ %call551, %then532 ], [ 0, %else533 ], !dbg !195
  store i64 %ifval552, ptr %match.res503, align 8, !dbg !195
  br label %match.end514, !dbg !195

match.arm553:                                     ; preds = %match.next521
  %ctx554 = load i64, ptr %ctx, align 8, !dbg !195
  %call555 = call i64 @CodegenCtx.error(i64 %ctx554, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !195
  store i64 %call555, ptr %match.res503, align 8, !dbg !195
  br label %match.end514, !dbg !195

match.arm557:                                     ; preds = %match.next486
  %ctx558 = load i64, ptr %ctx, align 8, !dbg !123
  %s559 = load i64, ptr %s, align 8, !dbg !123
  %xm.ptr560 = inttoptr i64 %s559 to ptr, !dbg !123
  %fget561 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr560), !dbg !123
  %call562 = call i64 @codegen_expr(i64 %ctx558, i64 %fget561), !dbg !123
  %_target563 = alloca i64, align 8, !dbg !123
  store i64 %call562, ptr %_target563, align 8, !dbg !123
    #dbg_declare(ptr %_target563, !103, !DIExpression(), !204)
  store i64 %call562, ptr %match.res74, align 8, !dbg !123
  br label %match.end85, !dbg !123
}

declare i64 @Stmt.Return()

declare i64 @ReturnStmt.__field_get_pos(i64)

define internal i64 @codegen_return(ptr %0, ptr %1) !dbg !205 {
entry:
  %ctx = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %ctx, align 8, !dbg !124
  %s = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %s, align 8, !dbg !124
  %s1 = load i64, ptr %s, align 8, !dbg !220
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !220
  %fget = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr), !dbg !220
  %ret_val = alloca i64, align 8, !dbg !220
  store i64 %fget, ptr %ret_val, align 8, !dbg !220
    #dbg_declare(ptr %ret_val, !207, !DIExpression(), !221)
  %call = call i64 @abi_is_typed(), !dbg !222
  %ne = icmp ne i64 %call, 0, !dbg !222
  %ne.i64 = zext i1 %ne to i64, !dbg !222
  %use_typed = alloca i64, align 8, !dbg !222
  store i64 %ne.i64, ptr %use_typed, align 8, !dbg !222
    #dbg_declare(ptr %use_typed, !208, !DIExpression(), !223)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !224
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !224
    #dbg_declare(ptr %actual_ret_is_ptr, !209, !DIExpression(), !225)
  %and.l = trunc i64 %ne.i64 to i1, !dbg !224
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !224

and.rhs:                                          ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !224
  %fget4 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr3), !dbg !224
  %ne5 = icmp ne i64 %fget4, 0, !dbg !224
  %ne.i646 = zext i1 %ne5 to i64, !dbg !224
  %and.r = trunc i64 %ne.i646 to i1, !dbg !224
  br label %and.merge, !dbg !224

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i646, %and.rhs ], !dbg !224
  %cond = trunc i64 %and to i1, !dbg !224
  br i1 %cond, label %then, label %else, !dbg !224

then:                                             ; preds = %and.merge
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !226
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !226
  %call10 = call i64 @LLVMGlobalGetValueType(i64 %fget9), !dbg !226
  %fn_llvm_ty = alloca i64, align 8, !dbg !226
  store i64 %call10, ptr %fn_llvm_ty, align 8, !dbg !226
    #dbg_declare(ptr %fn_llvm_ty, !210, !DIExpression(), !227)
  %call11 = call i64 @LLVMGetReturnType(i64 %call10), !dbg !228
  %fn_ret_llvm = alloca i64, align 8, !dbg !228
  store i64 %call11, ptr %fn_ret_llvm, align 8, !dbg !228
    #dbg_declare(ptr %fn_ret_llvm, !211, !DIExpression(), !229)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !230
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !230
  %fget14 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr13), !dbg !230
  %eq = icmp eq i64 %call11, %fget14, !dbg !230
  %eq.i64 = zext i1 %eq to i64, !dbg !230
  store i64 %eq.i64, ptr %actual_ret_is_ptr, align 8, !dbg !230
  br label %merge, !dbg !230

else:                                             ; preds = %and.merge
  br label %merge, !dbg !230

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %eq.i64, %then ], [ 0, %else ], !dbg !230
  %match.res = alloca i64, align 8, !dbg !230
  store i64 0, ptr %match.res, align 8, !dbg !230
  %tag = and i64 %fget, 255, !dbg !230
  %tag.val = call i64 @Option.Some(), !dbg !230
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !230
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !230

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !231
  ret i64 0, !dbg !232

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %fget, 8, !dbg !230
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !233
  %call16 = call i64 @codegen_expr(i64 %ctx15, i64 %payload), !dbg !233
  %val = alloca i64, align 8, !dbg !233
  store i64 %call16, ptr %val, align 8, !dbg !233
    #dbg_declare(ptr %val, !212, !DIExpression(), !234)
  %rv = alloca i64, align 8, !dbg !235
  store i64 %call16, ptr %rv, align 8, !dbg !235
    #dbg_declare(ptr %rv, !213, !DIExpression(), !236)
  %rv17 = load i64, ptr %rv, align 8, !dbg !235
  %eq18 = icmp eq i64 %rv17, 0, !dbg !235
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !235
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !235
  br i1 %cond20, label %then21, label %else22, !dbg !235

match.next:                                       ; preds = %merge
  %tag.val110 = call i64 @Option.None(), !dbg !237
  %match.cmp111 = icmp eq i64 %tag, %tag.val110, !dbg !237
  br i1 %match.cmp111, label %match.arm109, label %match.end, !dbg !237

then21:                                           ; preds = %match.arm
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !238
  %a.ptr = inttoptr i64 %ctx24 to ptr, !dbg !238
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !238
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !238
  store i64 %call26, ptr %rv, align 8, !dbg !238
  br label %merge23, !dbg !238

else22:                                           ; preds = %match.arm
  br label %merge23, !dbg !238

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !238
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !238
  %rv29 = load i64, ptr %rv, align 8, !dbg !238
  %call30 = call i64 @emit_defer_cleanup(i64 %ctx28, i64 %rv29), !dbg !238
  %cond31 = trunc i64 %ne.i64 to i1, !dbg !238
  br i1 %cond31, label %then32, label %else33, !dbg !238

then32:                                           ; preds = %merge23
  %call35 = call ptr @abi_get_fn_ret(), !dbg !239
  %r.nat = ptrtoint ptr %call35 to i64, !dbg !239
  %ret_name = alloca i64, align 8, !dbg !239
  store i64 %r.nat, ptr %ret_name, align 8, !dbg !239
    #dbg_declare(ptr %ret_name, !214, !DIExpression(), !240)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !239
  %cond36 = trunc i64 %streq to i1, !dbg !239
  br i1 %cond36, label %then37, label %else38, !dbg !239

else33:                                           ; preds = %merge23
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !241
  %fget105 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr104), !dbg !241
  %rv106 = load i64, ptr %rv, align 8, !dbg !241
  %call107 = call i64 @LLVMBuildRet(i64 %fget105, i64 %rv106), !dbg !241
  br label %merge34, !dbg !241

merge34:                                          ; preds = %else33, %merge39
  %ifval108 = phi i64 [ %ifval102, %merge39 ], [ %call107, %else33 ], !dbg !241
  ret i64 %call16, !dbg !237

then37:                                           ; preds = %then32
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !239
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !239
  %call43 = call i64 @LLVMBuildRetVoid(i64 %fget42), !dbg !239
  br label %merge39, !dbg !239

else38:                                           ; preds = %then32
  %typed_rv = alloca i64, align 8, !dbg !242
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !242
  %fget46 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr45), !dbg !242
  %rv47 = load i64, ptr %rv, align 8, !dbg !242
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !242
  %fget50 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr49), !dbg !242
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !242
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr52), !dbg !242
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !242
  %fget56 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr55), !dbg !242
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !242
  %fget59 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr58), !dbg !242
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !242
  %fget62 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr61), !dbg !242
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !242
  %fget65 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr64), !dbg !242
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !242
  %fget68 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr67), !dbg !242
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !242
  %a.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !242
  %call71 = call i64 @codegen_target_ptr_bits(ptr %a.ptr70), !dbg !242
  %a.ptr72 = inttoptr i64 %r.nat to ptr, !dbg !242
  %call73 = call i64 @i64_to_typed_ret(i64 %fget46, i64 %rv47, ptr %a.ptr72, i64 %fget50, i64 %fget53, i64 %fget56, i64 %fget59, i64 %fget62, i64 %fget65, i64 %fget68, i64 %call71), !dbg !242
  store i64 %call73, ptr %typed_rv, align 8, !dbg !242
    #dbg_declare(ptr %typed_rv, !215, !DIExpression(), !243)
  %actual_ret_is_ptr74 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !242
  %and.l75 = trunc i64 %actual_ret_is_ptr74 to i1, !dbg !242
  br i1 %and.l75, label %and.rhs76, label %and.merge77, !dbg !242

merge39:                                          ; preds = %merge87, %then37
  %ifval102 = phi i64 [ %call43, %then37 ], [ %call101, %merge87 ], !dbg !241
  br label %merge34, !dbg !241

and.rhs76:                                        ; preds = %else38
  %typed_rv78 = load i64, ptr %typed_rv, align 8, !dbg !242
  %rv79 = load i64, ptr %rv, align 8, !dbg !242
  %eq80 = icmp eq i64 %typed_rv78, %rv79, !dbg !242
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !242
  %and.r82 = trunc i64 %eq.i6481 to i1, !dbg !242
  br label %and.merge77, !dbg !242

and.merge77:                                      ; preds = %and.rhs76, %else38
  %and83 = phi i64 [ 0, %else38 ], [ %eq.i6481, %and.rhs76 ], !dbg !242
  %cond84 = trunc i64 %and83 to i1, !dbg !242
  br i1 %cond84, label %then85, label %else86, !dbg !242

then85:                                           ; preds = %and.merge77
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !241
  %fget90 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr89), !dbg !241
  %rv91 = load i64, ptr %rv, align 8, !dbg !241
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !241
  %fget94 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr93), !dbg !241
  %call95 = call i64 @LLVMBuildIntToPtr(i64 %fget90, i64 %rv91, i64 %fget94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !241
  store i64 %call95, ptr %typed_rv, align 8, !dbg !241
  br label %merge87, !dbg !241

else86:                                           ; preds = %and.merge77
  br label %merge87, !dbg !241

merge87:                                          ; preds = %else86, %then85
  %ifval96 = phi i64 [ %call95, %then85 ], [ 0, %else86 ], !dbg !241
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !241
  %fget99 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr98), !dbg !241
  %typed_rv100 = load i64, ptr %typed_rv, align 8, !dbg !241
  %call101 = call i64 @LLVMBuildRet(i64 %fget99, i64 %typed_rv100), !dbg !241
  br label %merge39, !dbg !241

match.arm109:                                     ; preds = %match.next
  %cond112 = trunc i64 %ne.i64 to i1, !dbg !237
  br i1 %cond112, label %then113, label %else114, !dbg !237

then113:                                          ; preds = %match.arm109
  %call116 = call ptr @abi_get_fn_ret(), !dbg !244
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !244
  %ret_name118 = alloca i64, align 8, !dbg !244
  store i64 %r.nat117, ptr %ret_name118, align 8, !dbg !244
    #dbg_declare(ptr %ret_name118, !216, !DIExpression(), !245)
  %streq119 = call i64 @str_eq(i64 %r.nat117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !244
  %cond120 = trunc i64 %streq119 to i1, !dbg !244
  br i1 %cond120, label %then121, label %else122, !dbg !244

else114:                                          ; preds = %match.arm109
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !246
  %a.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !246
  %call194 = call i64 @codegen_target_ty_size(ptr %a.ptr193), !dbg !246
  %call195 = call i64 @LLVMConstInt(i64 %call194, i64 0, i64 0), !dbg !246
  %zero196 = alloca i64, align 8, !dbg !246
  store i64 %call195, ptr %zero196, align 8, !dbg !246
    #dbg_declare(ptr %zero196, !219, !DIExpression(), !247)
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !246
  %call198 = call i64 @emit_defer_cleanup(i64 %ctx197, i64 %call195), !dbg !246
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !246
  %xm.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !246
  %fget201 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr200), !dbg !246
  %call202 = call i64 @LLVMBuildRet(i64 %fget201, i64 %call195), !dbg !246
  br label %merge115, !dbg !246

merge115:                                         ; preds = %else114, %merge123
  %ifval203 = phi i64 [ %ifval191, %merge123 ], [ %call202, %else114 ], !dbg !246
  ret i64 0, !dbg !231

then121:                                          ; preds = %then113
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !244
  %call125 = call i64 @emit_defer_cleanup(i64 %ctx124, i64 0), !dbg !244
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !244
  %xm.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !244
  %fget128 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr127), !dbg !244
  %call129 = call i64 @LLVMBuildRetVoid(i64 %fget128), !dbg !244
  br label %merge123, !dbg !244

else122:                                          ; preds = %then113
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !248
  %a.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !248
  %call132 = call i64 @codegen_target_ty_size(ptr %a.ptr131), !dbg !248
  %call133 = call i64 @LLVMConstInt(i64 %call132, i64 0, i64 0), !dbg !248
  %zero = alloca i64, align 8, !dbg !248
  store i64 %call133, ptr %zero, align 8, !dbg !248
    #dbg_declare(ptr %zero, !217, !DIExpression(), !249)
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !248
  %call135 = call i64 @emit_defer_cleanup(i64 %ctx134, i64 %call133), !dbg !248
  %typed_zero = alloca i64, align 8, !dbg !250
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !250
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !250
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !250
  %fget141 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr140), !dbg !250
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !250
  %fget144 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr143), !dbg !250
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !250
  %fget147 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr146), !dbg !250
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !250
  %fget150 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr149), !dbg !250
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !250
  %fget153 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr152), !dbg !250
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !250
  %fget156 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr155), !dbg !250
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !250
  %fget159 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr158), !dbg !250
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !250
  %a.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !250
  %call162 = call i64 @codegen_target_ptr_bits(ptr %a.ptr161), !dbg !250
  %a.ptr163 = inttoptr i64 %r.nat117 to ptr, !dbg !250
  %call164 = call i64 @i64_to_typed_ret(i64 %fget138, i64 %call133, ptr %a.ptr163, i64 %fget141, i64 %fget144, i64 %fget147, i64 %fget150, i64 %fget153, i64 %fget156, i64 %fget159, i64 %call162), !dbg !250
  store i64 %call164, ptr %typed_zero, align 8, !dbg !250
    #dbg_declare(ptr %typed_zero, !218, !DIExpression(), !251)
  %actual_ret_is_ptr165 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !250
  %and.l166 = trunc i64 %actual_ret_is_ptr165 to i1, !dbg !250
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !250

merge123:                                         ; preds = %merge177, %then121
  %ifval191 = phi i64 [ %call129, %then121 ], [ %call190, %merge177 ], !dbg !252
  br label %merge115, !dbg !252

and.rhs167:                                       ; preds = %else122
  %typed_zero169 = load i64, ptr %typed_zero, align 8, !dbg !250
  %eq170 = icmp eq i64 %typed_zero169, %call133, !dbg !250
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !250
  %and.r172 = trunc i64 %eq.i64171 to i1, !dbg !250
  br label %and.merge168, !dbg !250

and.merge168:                                     ; preds = %and.rhs167, %else122
  %and173 = phi i64 [ 0, %else122 ], [ %eq.i64171, %and.rhs167 ], !dbg !250
  %cond174 = trunc i64 %and173 to i1, !dbg !250
  br i1 %cond174, label %then175, label %else176, !dbg !250

then175:                                          ; preds = %and.merge168
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !252
  %fget180 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr179), !dbg !252
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !252
  %fget183 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr182), !dbg !252
  %call184 = call i64 @LLVMBuildIntToPtr(i64 %fget180, i64 %call133, i64 %fget183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !252
  store i64 %call184, ptr %typed_zero, align 8, !dbg !252
  br label %merge177, !dbg !252

else176:                                          ; preds = %and.merge168
  br label %merge177, !dbg !252

merge177:                                         ; preds = %else176, %then175
  %ifval185 = phi i64 [ %call184, %then175 ], [ 0, %else176 ], !dbg !252
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr187 = inttoptr i64 %ctx186 to ptr, !dbg !252
  %fget188 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr187), !dbg !252
  %typed_zero189 = load i64, ptr %typed_zero, align 8, !dbg !252
  %call190 = call i64 @LLVMBuildRet(i64 %fget188, i64 %typed_zero189), !dbg !252
  br label %merge123, !dbg !252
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

declare i64 @Option.None()

define ptr @detect_expr_type(ptr %0, ptr %1) !dbg !253 {
entry:
  %ctx = alloca ptr, align 8, !dbg !271
  store ptr %0, ptr %ctx, align 8, !dbg !271
  %expr = alloca ptr, align 8, !dbg !271
  store ptr %1, ptr %expr, align 8, !dbg !271
  %expr1 = load ptr, ptr %expr, align 8, !dbg !275
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !275
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !275
  %call = call ptr @detect_struct_type(ptr %a.ptr), !dbg !275
  %r.nat = ptrtoint ptr %call to i64, !dbg !275
  %st = alloca i64, align 8, !dbg !275
  store i64 %r.nat, ptr %st, align 8, !dbg !275
    #dbg_declare(ptr %st, !255, !DIExpression(), !276)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !275
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !275
  %strne = zext i1 %strne.cmp to i64, !dbg !275
  %cond = trunc i64 %strne to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !277
  ret ptr %ret.ptr, !dbg !277

else:                                             ; preds = %entry
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %expr2 = load ptr, ptr %expr, align 8, !dbg !277
  %v.i643 = ptrtoint ptr %expr2 to i64, !dbg !277
  %match.res = alloca i64, align 8, !dbg !277
  store i64 0, ptr %match.res, align 8, !dbg !277
  %is.null = icmp eq i64 %v.i643, 0, !dbg !277
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !277

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !277
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !277
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !277
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !277
  br label %tag.done, !dbg !277

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !277
  br label %tag.done, !dbg !277

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !277
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !277
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !277
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !277
  %ctag = zext i8 %ctag.i8 to i64, !dbg !277
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !277
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !277

match.end:                                        ; preds = %match.arm350, %merge262, %merge194, %match.end82, %merge58, %merge33
  %match.val351 = load i64, ptr %match.res, align 8, !dbg !278
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !279

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !277
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !277
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !277
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !280

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.FloatLit(), !dbg !280
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !280
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !280
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !280
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !280
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !280

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i643 to ptr, !dbg !280
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !280
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !280
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !281

match.next10:                                     ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !281
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !281
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !281
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !281
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !281
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !281

match.arm14:                                      ; preds = %match.next10
  %subj.ptr221 = inttoptr i64 %v.i643 to ptr, !dbg !281
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !281
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !281
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !282
  %call25 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !282
  %call26 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx24, i64 %call25), !dbg !282
  %t = alloca i64, align 8, !dbg !282
  store i64 %call26, ptr %t, align 8, !dbg !282
    #dbg_declare(ptr %t, !256, !DIExpression(), !283)
  %streq27 = call i64 @str_eq(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !282
  %strne.cmp28 = icmp eq i64 %streq27, 0, !dbg !282
  %strne29 = zext i1 %strne.cmp28 to i64, !dbg !282
  %cond30 = trunc i64 %strne29 to i1, !dbg !282
  br i1 %cond30, label %then31, label %else32, !dbg !282

match.next20:                                     ; preds = %match.next10
  %ctor.ptr36 = call ptr @Expr.Field(), !dbg !284
  %ctag.ptr37 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !284
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !284
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !284
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !284
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !284

then31:                                           ; preds = %match.arm14
  %ret.ptr34 = inttoptr i64 %call26 to ptr, !dbg !284
  ret ptr %ret.ptr34, !dbg !284

else32:                                           ; preds = %match.arm14
  br label %merge33, !dbg !284

merge33:                                          ; preds = %else32
  store i64 0, ptr %match.res, align 8, !dbg !284
  br label %match.end, !dbg !284

match.arm35:                                      ; preds = %match.next20
  %subj.ptr242 = inttoptr i64 %v.i643 to ptr, !dbg !284
  %pay.ptr43 = getelementptr inbounds nuw %Expr, ptr %subj.ptr242, i32 0, i32 1, !dbg !284
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !284
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !285
  %expr46 = load ptr, ptr %expr, align 8, !dbg !285
  %v.i6447 = ptrtoint ptr %expr46 to i64, !dbg !285
  %a.ptr48 = inttoptr i64 %ctx45 to ptr, !dbg !285
  %a.ptr49 = inttoptr i64 %v.i6447 to ptr, !dbg !285
  %call50 = call ptr @infer_field_expr_type(ptr %a.ptr48, ptr %a.ptr49), !dbg !285
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !285
  %ft = alloca i64, align 8, !dbg !285
  store i64 %r.nat51, ptr %ft, align 8, !dbg !285
    #dbg_declare(ptr %ft, !257, !DIExpression(), !286)
  %streq52 = call i64 @str_eq(i64 %r.nat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !285
  %strne.cmp53 = icmp eq i64 %streq52, 0, !dbg !285
  %strne54 = zext i1 %strne.cmp53 to i64, !dbg !285
  %cond55 = trunc i64 %strne54 to i1, !dbg !285
  br i1 %cond55, label %then56, label %else57, !dbg !285

match.next41:                                     ; preds = %match.next20
  %ctor.ptr61 = call ptr @Expr.Call(), !dbg !287
  %ctag.ptr62 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr61, i32 0, i32 0, !dbg !287
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !287
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !287
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !287
  br i1 %match.cmp65, label %match.arm60, label %match.next66, !dbg !287

then56:                                           ; preds = %match.arm35
  %ret.ptr59 = inttoptr i64 %r.nat51 to ptr, !dbg !287
  ret ptr %ret.ptr59, !dbg !287

else57:                                           ; preds = %match.arm35
  br label %merge58, !dbg !287

merge58:                                          ; preds = %else57
  store i64 0, ptr %match.res, align 8, !dbg !287
  br label %match.end, !dbg !287

match.arm60:                                      ; preds = %match.next41
  %subj.ptr267 = inttoptr i64 %v.i643 to ptr, !dbg !287
  %pay.ptr68 = getelementptr inbounds nuw %Expr, ptr %subj.ptr267, i32 0, i32 1, !dbg !287
  %payload69 = load i64, ptr %pay.ptr68, align 8, !dbg !287
  %call70 = call i64 @CallExpr.__field_get_func(i64 %payload69), !dbg !288
  %callee = alloca i64, align 8, !dbg !288
  store i64 %call70, ptr %callee, align 8, !dbg !288
    #dbg_declare(ptr %callee, !258, !DIExpression(), !289)
  %match.res71 = alloca i64, align 8, !dbg !288
  store i64 0, ptr %match.res71, align 8, !dbg !288
  %is.null72 = icmp eq i64 %call70, 0, !dbg !288
  br i1 %is.null72, label %tag.null74, label %tag.gep73, !dbg !288

match.next66:                                     ; preds = %match.next41
  %ctor.ptr173 = call ptr @Expr.Index(), !dbg !290
  %ctag.ptr174 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr173, i32 0, i32 0, !dbg !290
  %ctag.i8175 = load i8, ptr %ctag.ptr174, align 1, !dbg !290
  %ctag176 = zext i8 %ctag.i8175 to i64, !dbg !290
  %match.cmp177 = icmp eq i64 %tag, %ctag176, !dbg !290
  br i1 %match.cmp177, label %match.arm172, label %match.next178, !dbg !290

tag.gep73:                                        ; preds = %match.arm60
  %subj.ptr76 = inttoptr i64 %call70 to ptr, !dbg !288
  %tag.ptr77 = getelementptr inbounds nuw %Expr, ptr %subj.ptr76, i32 0, i32 0, !dbg !288
  %tag.i878 = load i8, ptr %tag.ptr77, align 1, !dbg !288
  %tag.ext79 = zext i8 %tag.i878 to i64, !dbg !288
  br label %tag.done75, !dbg !288

tag.null74:                                       ; preds = %match.arm60
  %tag.mask80 = and i64 %call70, 255, !dbg !288
  br label %tag.done75, !dbg !288

tag.done75:                                       ; preds = %tag.null74, %tag.gep73
  %tag81 = phi i64 [ %tag.ext79, %tag.gep73 ], [ %tag.mask80, %tag.null74 ], !dbg !288
  %ctor.ptr84 = call ptr @Expr.Ident(), !dbg !288
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !288
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !288
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !288
  %match.cmp88 = icmp eq i64 %tag81, %ctag87, !dbg !288
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !288

match.end82:                                      ; preds = %match.arm170, %merge169, %merge102
  %match.val171 = load i64, ptr %match.res71, align 8, !dbg !290
  store i64 %match.val171, ptr %match.res, align 8, !dbg !290
  br label %match.end, !dbg !290

match.arm83:                                      ; preds = %tag.done75
  %subj.ptr290 = inttoptr i64 %call70 to ptr, !dbg !288
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !288
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !288
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !291
  %call94 = call i64 @IdentExpr.__field_get_name(i64 %payload92), !dbg !291
  %call95 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx93, i64 %call94), !dbg !291
  %ret = alloca i64, align 8, !dbg !291
  store i64 %call95, ptr %ret, align 8, !dbg !291
    #dbg_declare(ptr %ret, !259, !DIExpression(), !292)
  %streq96 = call i64 @str_eq(i64 %call95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !291
  %strne.cmp97 = icmp eq i64 %streq96, 0, !dbg !291
  %strne98 = zext i1 %strne.cmp97 to i64, !dbg !291
  %cond99 = trunc i64 %strne98 to i1, !dbg !291
  br i1 %cond99, label %then100, label %else101, !dbg !291

match.next89:                                     ; preds = %tag.done75
  %ctor.ptr105 = call ptr @Expr.Field(), !dbg !293
  %ctag.ptr106 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr105, i32 0, i32 0, !dbg !293
  %ctag.i8107 = load i8, ptr %ctag.ptr106, align 1, !dbg !293
  %ctag108 = zext i8 %ctag.i8107 to i64, !dbg !293
  %match.cmp109 = icmp eq i64 %tag81, %ctag108, !dbg !293
  br i1 %match.cmp109, label %match.arm104, label %match.next110, !dbg !293

then100:                                          ; preds = %match.arm83
  %ret.ptr103 = inttoptr i64 %call95 to ptr, !dbg !293
  ret ptr %ret.ptr103, !dbg !293

else101:                                          ; preds = %match.arm83
  br label %merge102, !dbg !293

merge102:                                         ; preds = %else101
  store i64 0, ptr %match.res71, align 8, !dbg !293
  br label %match.end82, !dbg !293

match.arm104:                                     ; preds = %match.next89
  %subj.ptr2111 = inttoptr i64 %call70 to ptr, !dbg !293
  %pay.ptr112 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2111, i32 0, i32 1, !dbg !293
  %payload113 = load i64, ptr %pay.ptr112, align 8, !dbg !293
  %call114 = call i64 @FieldExpr.__field_get_field(i64 %payload113), !dbg !294
  %field_name = alloca i64, align 8, !dbg !294
  store i64 %call114, ptr %field_name, align 8, !dbg !294
    #dbg_declare(ptr %field_name, !260, !DIExpression(), !295)
  %call115 = call i64 @FieldExpr.__field_get_x(i64 %payload113), !dbg !296
  %x = alloca i64, align 8, !dbg !296
  store i64 %call115, ptr %x, align 8, !dbg !296
    #dbg_declare(ptr %x, !261, !DIExpression(), !297)
  %match.res116 = alloca i64, align 8, !dbg !296
  store i64 0, ptr %match.res116, align 8, !dbg !296
  %is.null117 = icmp eq i64 %call115, 0, !dbg !296
  br i1 %is.null117, label %tag.null119, label %tag.gep118, !dbg !296

match.next110:                                    ; preds = %match.next89
  br label %match.arm170, !dbg !290

tag.gep118:                                       ; preds = %match.arm104
  %subj.ptr121 = inttoptr i64 %call115 to ptr, !dbg !296
  %tag.ptr122 = getelementptr inbounds nuw %Expr, ptr %subj.ptr121, i32 0, i32 0, !dbg !296
  %tag.i8123 = load i8, ptr %tag.ptr122, align 1, !dbg !296
  %tag.ext124 = zext i8 %tag.i8123 to i64, !dbg !296
  br label %tag.done120, !dbg !296

tag.null119:                                      ; preds = %match.arm104
  %tag.mask125 = and i64 %call115, 255, !dbg !296
  br label %tag.done120, !dbg !296

tag.done120:                                      ; preds = %tag.null119, %tag.gep118
  %tag126 = phi i64 [ %tag.ext124, %tag.gep118 ], [ %tag.mask125, %tag.null119 ], !dbg !296
  %ctor.ptr129 = call ptr @Expr.Ident(), !dbg !296
  %ctag.ptr130 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr129, i32 0, i32 0, !dbg !296
  %ctag.i8131 = load i8, ptr %ctag.ptr130, align 1, !dbg !296
  %ctag132 = zext i8 %ctag.i8131 to i64, !dbg !296
  %match.cmp133 = icmp eq i64 %tag126, %ctag132, !dbg !296
  br i1 %match.cmp133, label %match.arm128, label %match.next134, !dbg !296

match.end127:                                     ; preds = %match.arm163, %merge147
  %match.val = load i64, ptr %match.res116, align 8, !dbg !298
  %a.ptr164 = inttoptr i64 %call114 to ptr, !dbg !298
  %call165 = call i1 @is_string_method(ptr %a.ptr164), !dbg !298
  %p.nat = zext i1 %call165 to i64, !dbg !298
  %cond166 = trunc i64 %p.nat to i1, !dbg !298
  br i1 %cond166, label %then167, label %else168, !dbg !298

match.arm128:                                     ; preds = %tag.done120
  %subj.ptr2135 = inttoptr i64 %call115 to ptr, !dbg !296
  %pay.ptr136 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2135, i32 0, i32 1, !dbg !296
  %payload137 = load i64, ptr %pay.ptr136, align 8, !dbg !296
  %call138 = call i64 @IdentExpr.__field_get_name(i64 %payload137), !dbg !299
  %obj_name = alloca i64, align 8, !dbg !299
  store i64 %call138, ptr %obj_name, align 8, !dbg !299
    #dbg_declare(ptr %obj_name, !262, !DIExpression(), !300)
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !301
  %call140 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx139, i64 %call138), !dbg !301
  %obj_type = alloca i64, align 8, !dbg !301
  store i64 %call140, ptr %obj_type, align 8, !dbg !301
    #dbg_declare(ptr %obj_type, !263, !DIExpression(), !302)
  %streq141 = call i64 @str_eq(i64 %call140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !301
  %strne.cmp142 = icmp eq i64 %streq141, 0, !dbg !301
  %strne143 = zext i1 %strne.cmp142 to i64, !dbg !301
  %cond144 = trunc i64 %strne143 to i1, !dbg !301
  br i1 %cond144, label %then145, label %else146, !dbg !301

match.next134:                                    ; preds = %tag.done120
  br label %match.arm163, !dbg !298

then145:                                          ; preds = %match.arm128
  %a.ptr148 = inttoptr i64 %call140 to ptr, !dbg !303
  %a.ptr149 = inttoptr i64 %call114 to ptr, !dbg !303
  %call150 = call ptr @vela_str_concat3(ptr %a.ptr148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr %a.ptr149), !dbg !303
  %r.nat151 = ptrtoint ptr %call150 to i64, !dbg !303
  %mangled = alloca i64, align 8, !dbg !303
  store i64 %r.nat151, ptr %mangled, align 8, !dbg !303
    #dbg_declare(ptr %mangled, !264, !DIExpression(), !304)
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !305
  %call153 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx152, i64 %r.nat151), !dbg !305
  %ret154 = alloca i64, align 8, !dbg !305
  store i64 %call153, ptr %ret154, align 8, !dbg !305
    #dbg_declare(ptr %ret154, !265, !DIExpression(), !306)
  %streq155 = call i64 @str_eq(i64 %call153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !305
  %strne.cmp156 = icmp eq i64 %streq155, 0, !dbg !305
  %strne157 = zext i1 %strne.cmp156 to i64, !dbg !305
  %cond158 = trunc i64 %strne157 to i1, !dbg !305
  br i1 %cond158, label %then159, label %else160, !dbg !305

else146:                                          ; preds = %match.arm128
  br label %merge147, !dbg !298

merge147:                                         ; preds = %else146, %merge161
  %ifval = phi i64 [ 0, %merge161 ], [ 0, %else146 ], !dbg !298
  store i64 %ifval, ptr %match.res116, align 8, !dbg !298
  br label %match.end127, !dbg !298

then159:                                          ; preds = %then145
  %ret.ptr162 = inttoptr i64 %call153 to ptr, !dbg !298
  ret ptr %ret.ptr162, !dbg !298

else160:                                          ; preds = %then145
  br label %merge161, !dbg !298

merge161:                                         ; preds = %else160
  br label %merge147, !dbg !298

match.arm163:                                     ; preds = %match.next134
  br label %match.end127, !dbg !298

then167:                                          ; preds = %match.end127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !290

else168:                                          ; preds = %match.end127
  br label %merge169, !dbg !290

merge169:                                         ; preds = %else168
  store i64 0, ptr %match.res71, align 8, !dbg !290
  br label %match.end82, !dbg !290

match.arm170:                                     ; preds = %match.next110
  br label %match.end82, !dbg !290

match.arm172:                                     ; preds = %match.next66
  %subj.ptr2179 = inttoptr i64 %v.i643 to ptr, !dbg !290
  %pay.ptr180 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2179, i32 0, i32 1, !dbg !290
  %payload181 = load i64, ptr %pay.ptr180, align 8, !dbg !290
  %call182 = call i64 @IndexExpr.__field_get_x(i64 %payload181), !dbg !307
  %x183 = alloca i64, align 8, !dbg !307
  store i64 %call182, ptr %x183, align 8, !dbg !307
    #dbg_declare(ptr %x183, !266, !DIExpression(), !308)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !309
  %a.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !309
  %a.ptr186 = inttoptr i64 %call182 to ptr, !dbg !309
  %call187 = call ptr @detect_expr_type(ptr %a.ptr185, ptr %a.ptr186), !dbg !309
  %r.nat188 = ptrtoint ptr %call187 to i64, !dbg !309
  %xt = alloca i64, align 8, !dbg !309
  store i64 %r.nat188, ptr %xt, align 8, !dbg !309
    #dbg_declare(ptr %xt, !267, !DIExpression(), !310)
  %a.ptr189 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call190 = call i64 @strlen(ptr %a.ptr189), !dbg !311
  %n = alloca i64, align 8, !dbg !311
  store i64 %call190, ptr %n, align 8, !dbg !311
    #dbg_declare(ptr %n, !268, !DIExpression(), !312)
  %ge = icmp sge i64 %call190, 7, !dbg !311
  %ge.i64 = zext i1 %ge to i64, !dbg !311
  %cond191 = trunc i64 %ge.i64 to i1, !dbg !311
  br i1 %cond191, label %then192, label %else193, !dbg !311

match.next178:                                    ; preds = %match.next66
  %ctor.ptr247 = call ptr @Expr.Binary(), !dbg !313
  %ctag.ptr248 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr247, i32 0, i32 0, !dbg !313
  %ctag.i8249 = load i8, ptr %ctag.ptr248, align 1, !dbg !313
  %ctag250 = zext i8 %ctag.i8249 to i64, !dbg !313
  %match.cmp251 = icmp eq i64 %tag, %ctag250, !dbg !313
  br i1 %match.cmp251, label %match.arm246, label %match.next252, !dbg !313

then192:                                          ; preds = %match.arm172
  %a.ptr195 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call196 = call i64 @byte_at(ptr %a.ptr195, i64 0), !dbg !311
  %eq = icmp eq i64 %call196, 76, !dbg !311
  %eq.i64 = zext i1 %eq to i64, !dbg !311
  %and.l = trunc i64 %eq.i64 to i1, !dbg !311
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !311

else193:                                          ; preds = %match.arm172
  br label %merge194, !dbg !313

merge194:                                         ; preds = %else193, %merge240
  %ifval245 = phi i64 [ 0, %merge240 ], [ 0, %else193 ], !dbg !313
  store i64 %ifval245, ptr %match.res, align 8, !dbg !313
  br label %match.end, !dbg !313

and.rhs:                                          ; preds = %then192
  %a.ptr197 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call198 = call i64 @byte_at(ptr %a.ptr197, i64 1), !dbg !311
  %eq199 = icmp eq i64 %call198, 105, !dbg !311
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !311
  %and.r = trunc i64 %eq.i64200 to i1, !dbg !311
  br label %and.merge, !dbg !311

and.merge:                                        ; preds = %and.rhs, %then192
  %and = phi i64 [ 0, %then192 ], [ %eq.i64200, %and.rhs ], !dbg !311
  %and.l201 = trunc i64 %and to i1, !dbg !311
  br i1 %and.l201, label %and.rhs202, label %and.merge203, !dbg !311

and.rhs202:                                       ; preds = %and.merge
  %a.ptr204 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call205 = call i64 @byte_at(ptr %a.ptr204, i64 2), !dbg !311
  %eq206 = icmp eq i64 %call205, 115, !dbg !311
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !311
  %and.r208 = trunc i64 %eq.i64207 to i1, !dbg !311
  br label %and.merge203, !dbg !311

and.merge203:                                     ; preds = %and.rhs202, %and.merge
  %and209 = phi i64 [ 0, %and.merge ], [ %eq.i64207, %and.rhs202 ], !dbg !311
  %and.l210 = trunc i64 %and209 to i1, !dbg !311
  br i1 %and.l210, label %and.rhs211, label %and.merge212, !dbg !311

and.rhs211:                                       ; preds = %and.merge203
  %a.ptr213 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call214 = call i64 @byte_at(ptr %a.ptr213, i64 3), !dbg !311
  %eq215 = icmp eq i64 %call214, 116, !dbg !311
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !311
  %and.r217 = trunc i64 %eq.i64216 to i1, !dbg !311
  br label %and.merge212, !dbg !311

and.merge212:                                     ; preds = %and.rhs211, %and.merge203
  %and218 = phi i64 [ 0, %and.merge203 ], [ %eq.i64216, %and.rhs211 ], !dbg !311
  %and.l219 = trunc i64 %and218 to i1, !dbg !311
  br i1 %and.l219, label %and.rhs220, label %and.merge221, !dbg !311

and.rhs220:                                       ; preds = %and.merge212
  %a.ptr222 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call223 = call i64 @byte_at(ptr %a.ptr222, i64 4), !dbg !311
  %eq224 = icmp eq i64 %call223, 60, !dbg !311
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !311
  %and.r226 = trunc i64 %eq.i64225 to i1, !dbg !311
  br label %and.merge221, !dbg !311

and.merge221:                                     ; preds = %and.rhs220, %and.merge212
  %and227 = phi i64 [ 0, %and.merge212 ], [ %eq.i64225, %and.rhs220 ], !dbg !311
  %and.l228 = trunc i64 %and227 to i1, !dbg !311
  br i1 %and.l228, label %and.rhs229, label %and.merge230, !dbg !311

and.rhs229:                                       ; preds = %and.merge221
  %sub = sub i64 %call190, 1, !dbg !311
  %a.ptr231 = inttoptr i64 %r.nat188 to ptr, !dbg !311
  %call232 = call i64 @byte_at(ptr %a.ptr231, i64 %sub), !dbg !311
  %eq233 = icmp eq i64 %call232, 62, !dbg !311
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !311
  %and.r235 = trunc i64 %eq.i64234 to i1, !dbg !311
  br label %and.merge230, !dbg !311

and.merge230:                                     ; preds = %and.rhs229, %and.merge221
  %and236 = phi i64 [ 0, %and.merge221 ], [ %eq.i64234, %and.rhs229 ], !dbg !311
  %cond237 = trunc i64 %and236 to i1, !dbg !311
  br i1 %cond237, label %then238, label %else239, !dbg !311

then238:                                          ; preds = %and.merge230
  %sub241 = sub i64 %call190, 1, !dbg !313
  %call242 = call ptr @slice(i64 %r.nat188, i64 5, i64 %sub241), !dbg !313
  %r.nat243 = ptrtoint ptr %call242 to i64, !dbg !313
  %ret.ptr244 = inttoptr i64 %r.nat243 to ptr, !dbg !313
  ret ptr %ret.ptr244, !dbg !313

else239:                                          ; preds = %and.merge230
  br label %merge240, !dbg !313

merge240:                                         ; preds = %else239
  br label %merge194, !dbg !313

match.arm246:                                     ; preds = %match.next178
  %subj.ptr2253 = inttoptr i64 %v.i643 to ptr, !dbg !313
  %pay.ptr254 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2253, i32 0, i32 1, !dbg !313
  %payload255 = load i64, ptr %pay.ptr254, align 8, !dbg !313
  %call256 = call i64 @BinaryExpr.__field_get_op(i64 %payload255), !dbg !313
  %etag = call i64 @TokenKind.Plus(), !dbg !313
  %eq257 = icmp eq i64 %call256, %etag, !dbg !313
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !313
  %cond259 = trunc i64 %eq.i64258 to i1, !dbg !313
  br i1 %cond259, label %then260, label %else261, !dbg !313

match.next252:                                    ; preds = %match.next178
  br label %match.arm350, !dbg !278

then260:                                          ; preds = %match.arm246
  %call263 = call i64 @BinaryExpr.__field_get_left(i64 %payload255), !dbg !314
  %left = alloca i64, align 8, !dbg !314
  store i64 %call263, ptr %left, align 8, !dbg !314
    #dbg_declare(ptr %left, !269, !DIExpression(), !315)
  %match.res264 = alloca i64, align 8, !dbg !314
  store i64 0, ptr %match.res264, align 8, !dbg !314
  %is.null265 = icmp eq i64 %call263, 0, !dbg !314
  br i1 %is.null265, label %tag.null267, label %tag.gep266, !dbg !314

else261:                                          ; preds = %match.arm246
  br label %merge262, !dbg !278

merge262:                                         ; preds = %else261, %match.end318
  %ifval349 = phi i64 [ %match.val348, %match.end318 ], [ 0, %else261 ], !dbg !278
  store i64 %ifval349, ptr %match.res, align 8, !dbg !278
  br label %match.end, !dbg !278

tag.gep266:                                       ; preds = %then260
  %subj.ptr269 = inttoptr i64 %call263 to ptr, !dbg !314
  %tag.ptr270 = getelementptr inbounds nuw %Expr, ptr %subj.ptr269, i32 0, i32 0, !dbg !314
  %tag.i8271 = load i8, ptr %tag.ptr270, align 1, !dbg !314
  %tag.ext272 = zext i8 %tag.i8271 to i64, !dbg !314
  br label %tag.done268, !dbg !314

tag.null267:                                      ; preds = %then260
  %tag.mask273 = and i64 %call263, 255, !dbg !314
  br label %tag.done268, !dbg !314

tag.done268:                                      ; preds = %tag.null267, %tag.gep266
  %tag274 = phi i64 [ %tag.ext272, %tag.gep266 ], [ %tag.mask273, %tag.null267 ], !dbg !314
  %ctor.ptr277 = call ptr @Expr.StringLit(), !dbg !314
  %ctag.ptr278 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr277, i32 0, i32 0, !dbg !314
  %ctag.i8279 = load i8, ptr %ctag.ptr278, align 1, !dbg !314
  %ctag280 = zext i8 %ctag.i8279 to i64, !dbg !314
  %match.cmp281 = icmp eq i64 %tag274, %ctag280, !dbg !314
  br i1 %match.cmp281, label %match.arm276, label %match.next282, !dbg !314

match.end275:                                     ; preds = %match.arm304, %merge303
  %match.val305 = load i64, ptr %match.res264, align 8, !dbg !316
  %call306 = call i64 @BinaryExpr.__field_get_right(i64 %payload255), !dbg !317
  %right = alloca i64, align 8, !dbg !317
  store i64 %call306, ptr %right, align 8, !dbg !317
    #dbg_declare(ptr %right, !270, !DIExpression(), !318)
  %match.res307 = alloca i64, align 8, !dbg !317
  store i64 0, ptr %match.res307, align 8, !dbg !317
  %is.null308 = icmp eq i64 %call306, 0, !dbg !317
  br i1 %is.null308, label %tag.null310, label %tag.gep309, !dbg !317

match.arm276:                                     ; preds = %tag.done268
  %subj.ptr2283 = inttoptr i64 %call263 to ptr, !dbg !314
  %pay.ptr284 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2283, i32 0, i32 1, !dbg !314
  %payload285 = load i64, ptr %pay.ptr284, align 8, !dbg !314
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !319

match.next282:                                    ; preds = %tag.done268
  %ctor.ptr287 = call ptr @Expr.Ident(), !dbg !319
  %ctag.ptr288 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr287, i32 0, i32 0, !dbg !319
  %ctag.i8289 = load i8, ptr %ctag.ptr288, align 1, !dbg !319
  %ctag290 = zext i8 %ctag.i8289 to i64, !dbg !319
  %match.cmp291 = icmp eq i64 %tag274, %ctag290, !dbg !319
  br i1 %match.cmp291, label %match.arm286, label %match.next292, !dbg !319

match.arm286:                                     ; preds = %match.next282
  %subj.ptr2293 = inttoptr i64 %call263 to ptr, !dbg !319
  %pay.ptr294 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2293, i32 0, i32 1, !dbg !319
  %payload295 = load i64, ptr %pay.ptr294, align 8, !dbg !319
  %ctx296 = load i64, ptr %ctx, align 8, !dbg !319
  %call297 = call i64 @IdentExpr.__field_get_name(i64 %payload295), !dbg !319
  %call298 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx296, i64 %call297), !dbg !319
  %streq299 = call i64 @str_eq(i64 %call298, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !319
  %cond300 = trunc i64 %streq299 to i1, !dbg !319
  br i1 %cond300, label %then301, label %else302, !dbg !319

match.next292:                                    ; preds = %match.next282
  br label %match.arm304, !dbg !316

then301:                                          ; preds = %match.arm286
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !316

else302:                                          ; preds = %match.arm286
  br label %merge303, !dbg !316

merge303:                                         ; preds = %else302
  store i64 0, ptr %match.res264, align 8, !dbg !316
  br label %match.end275, !dbg !316

match.arm304:                                     ; preds = %match.next292
  br label %match.end275, !dbg !316

tag.gep309:                                       ; preds = %match.end275
  %subj.ptr312 = inttoptr i64 %call306 to ptr, !dbg !317
  %tag.ptr313 = getelementptr inbounds nuw %Expr, ptr %subj.ptr312, i32 0, i32 0, !dbg !317
  %tag.i8314 = load i8, ptr %tag.ptr313, align 1, !dbg !317
  %tag.ext315 = zext i8 %tag.i8314 to i64, !dbg !317
  br label %tag.done311, !dbg !317

tag.null310:                                      ; preds = %match.end275
  %tag.mask316 = and i64 %call306, 255, !dbg !317
  br label %tag.done311, !dbg !317

tag.done311:                                      ; preds = %tag.null310, %tag.gep309
  %tag317 = phi i64 [ %tag.ext315, %tag.gep309 ], [ %tag.mask316, %tag.null310 ], !dbg !317
  %ctor.ptr320 = call ptr @Expr.StringLit(), !dbg !317
  %ctag.ptr321 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr320, i32 0, i32 0, !dbg !317
  %ctag.i8322 = load i8, ptr %ctag.ptr321, align 1, !dbg !317
  %ctag323 = zext i8 %ctag.i8322 to i64, !dbg !317
  %match.cmp324 = icmp eq i64 %tag317, %ctag323, !dbg !317
  br i1 %match.cmp324, label %match.arm319, label %match.next325, !dbg !317

match.end318:                                     ; preds = %match.arm347, %merge346
  %match.val348 = load i64, ptr %match.res307, align 8, !dbg !278
  br label %merge262, !dbg !278

match.arm319:                                     ; preds = %tag.done311
  %subj.ptr2326 = inttoptr i64 %call306 to ptr, !dbg !317
  %pay.ptr327 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2326, i32 0, i32 1, !dbg !317
  %payload328 = load i64, ptr %pay.ptr327, align 8, !dbg !317
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !320

match.next325:                                    ; preds = %tag.done311
  %ctor.ptr330 = call ptr @Expr.Ident(), !dbg !320
  %ctag.ptr331 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr330, i32 0, i32 0, !dbg !320
  %ctag.i8332 = load i8, ptr %ctag.ptr331, align 1, !dbg !320
  %ctag333 = zext i8 %ctag.i8332 to i64, !dbg !320
  %match.cmp334 = icmp eq i64 %tag317, %ctag333, !dbg !320
  br i1 %match.cmp334, label %match.arm329, label %match.next335, !dbg !320

match.arm329:                                     ; preds = %match.next325
  %subj.ptr2336 = inttoptr i64 %call306 to ptr, !dbg !320
  %pay.ptr337 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2336, i32 0, i32 1, !dbg !320
  %payload338 = load i64, ptr %pay.ptr337, align 8, !dbg !320
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !320
  %call340 = call i64 @IdentExpr.__field_get_name(i64 %payload338), !dbg !320
  %call341 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx339, i64 %call340), !dbg !320
  %streq342 = call i64 @str_eq(i64 %call341, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !320
  %cond343 = trunc i64 %streq342 to i1, !dbg !320
  br i1 %cond343, label %then344, label %else345, !dbg !320

match.next335:                                    ; preds = %match.next325
  br label %match.arm347, !dbg !278

then344:                                          ; preds = %match.arm329
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !278

else345:                                          ; preds = %match.arm329
  br label %merge346, !dbg !278

merge346:                                         ; preds = %else345
  store i64 0, ptr %match.res307, align 8, !dbg !278
  br label %match.end318, !dbg !278

match.arm347:                                     ; preds = %match.next335
  br label %match.end318, !dbg !278

match.arm350:                                     ; preds = %match.next252
  br label %match.end, !dbg !278
}

declare i64 @str_eq(ptr, ptr)

define ptr @extract_type_annotation(ptr %0) !dbg !321 {
entry:
  %te_opt = alloca ptr, align 8, !dbg !322
  store ptr %0, ptr %te_opt, align 8, !dbg !322
  %te_opt1 = load i64, ptr %te_opt, align 8, !dbg !322
  %match.res = alloca i64, align 8, !dbg !322
  store i64 0, ptr %match.res, align 8, !dbg !322
  %tag = and i64 %te_opt1, 255, !dbg !322
  %tag.val = call i64 @Option.Some(), !dbg !322
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !322
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !322

match.end:                                        ; preds = %match.next, %match.end4
  %match.val36 = load i64, ptr %match.res, align 8, !dbg !330
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !331

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te_opt1, 8, !dbg !322
  %match.res2 = alloca i64, align 8, !dbg !322
  store i64 0, ptr %match.res2, align 8, !dbg !322
  %is.null = icmp eq i64 %payload, 0, !dbg !322
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !322

match.next:                                       ; preds = %entry
  %tag.val34 = call i64 @Option.None(), !dbg !332
  %match.cmp35 = icmp eq i64 %tag, %tag.val34, !dbg !332
  br i1 %match.cmp35, label %match.arm33, label %match.end, !dbg !332

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !322
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !322
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !322
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !322
  br label %tag.done, !dbg !322

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %payload, 255, !dbg !322
  br label %tag.done, !dbg !322

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag3 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !322
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !322
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !322
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !322
  %ctag = zext i8 %ctag.i8 to i64, !dbg !322
  %match.cmp6 = icmp eq i64 %tag3, %ctag, !dbg !322
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !322

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !332
  store i64 %match.val, ptr %match.res, align 8, !dbg !332
  br label %match.end, !dbg !332

match.arm5:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !322
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !322
  %payload8 = load i64, ptr %pay.ptr, align 8, !dbg !322
  %xm.ptr = inttoptr i64 %payload8 to ptr, !dbg !333
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !333
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !333
  ret ptr %ret.ptr, !dbg !333

match.next7:                                      ; preds = %tag.done
  %ctor.ptr10 = call ptr @TypeExpr.Ref(), !dbg !333
  %ctag.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr10, i32 0, i32 0, !dbg !333
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !333
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !333
  %match.cmp14 = icmp eq i64 %tag3, %ctag13, !dbg !333
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !333

match.arm9:                                       ; preds = %match.next7
  %subj.ptr216 = inttoptr i64 %payload to ptr, !dbg !333
  %pay.ptr17 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr216, i32 0, i32 1, !dbg !333
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !333
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !334

match.next15:                                     ; preds = %match.next7
  %ctor.ptr20 = call ptr @TypeExpr.Generic(), !dbg !334
  %ctag.ptr21 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !334
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !334
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !334
  %match.cmp24 = icmp eq i64 %tag3, %ctag23, !dbg !334
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !334

match.arm19:                                      ; preds = %match.next15
  %subj.ptr226 = inttoptr i64 %payload to ptr, !dbg !334
  %pay.ptr27 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr226, i32 0, i32 1, !dbg !334
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !334
  %xm.ptr29 = inttoptr i64 %payload28 to ptr, !dbg !335
  %fget30 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr29), !dbg !335
  %ret.ptr31 = inttoptr i64 %fget30 to ptr, !dbg !335
  ret ptr %ret.ptr31, !dbg !335

match.next25:                                     ; preds = %match.next15
  br label %match.arm32, !dbg !335

match.arm32:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !332

match.arm33:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !330
}

declare i64 @VarDeclStmt.__field_get_type_expr(i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @CodegenCtx.emit_var_debug(i64, i64, i64, i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_type_expr(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @CodegenCtx.__field_get_enable_debug(i64)

declare i64 @CodegenCtx.__field_get_di_scope(i64)

define internal i64 @apply_compound_op(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !336 {
entry:
  %ctx = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %ctx, align 8, !dbg !61
  %op = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %op, align 8, !dbg !61
  %lhs = alloca i64, align 8, !dbg !61
  store i64 %2, ptr %lhs, align 8, !dbg !61
  %rhs = alloca i64, align 8, !dbg !61
  store i64 %3, ptr %rhs, align 8, !dbg !61
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !339
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !339
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !339
  %b = alloca i64, align 8, !dbg !339
  store i64 %fget, ptr %b, align 8, !dbg !339
    #dbg_declare(ptr %b, !338, !DIExpression(), !340)
  %op2 = load i64, ptr %op, align 8, !dbg !339
  %match.res = alloca i64, align 8, !dbg !339
  store i64 0, ptr %match.res, align 8, !dbg !339
  %tag = and i64 %op2, 255, !dbg !339
  %tag.val = call i64 @TokenKind.PlusEq(), !dbg !339
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !339
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !339

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !341
  %rhs70 = load i64, ptr %rhs, align 8, !dbg !342
  ret i64 %rhs70, !dbg !342

match.arm:                                        ; preds = %entry
  %lhs3 = load i64, ptr %lhs, align 8, !dbg !343
  %rhs4 = load i64, ptr %rhs, align 8, !dbg !343
  %call = call i64 @LLVMBuildAdd(i64 %fget, i64 %lhs3, i64 %rhs4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !343
  ret i64 %call, !dbg !343

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @TokenKind.MinusEq(), !dbg !343
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !343
  br i1 %match.cmp7, label %match.arm5, label %match.next8, !dbg !343

match.arm5:                                       ; preds = %match.next
  %lhs9 = load i64, ptr %lhs, align 8, !dbg !344
  %rhs10 = load i64, ptr %rhs, align 8, !dbg !344
  %call11 = call i64 @LLVMBuildSub(i64 %fget, i64 %lhs9, i64 %rhs10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !344
  ret i64 %call11, !dbg !344

match.next8:                                      ; preds = %match.next
  %tag.val13 = call i64 @TokenKind.StarEq(), !dbg !344
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !344
  br i1 %match.cmp14, label %match.arm12, label %match.next15, !dbg !344

match.arm12:                                      ; preds = %match.next8
  %lhs16 = load i64, ptr %lhs, align 8, !dbg !345
  %rhs17 = load i64, ptr %rhs, align 8, !dbg !345
  %call18 = call i64 @LLVMBuildMul(i64 %fget, i64 %lhs16, i64 %rhs17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !345
  ret i64 %call18, !dbg !345

match.next15:                                     ; preds = %match.next8
  %tag.val20 = call i64 @TokenKind.SlashEq(), !dbg !345
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !345
  br i1 %match.cmp21, label %match.arm19, label %match.next22, !dbg !345

match.arm19:                                      ; preds = %match.next15
  %lhs23 = load i64, ptr %lhs, align 8, !dbg !346
  %rhs24 = load i64, ptr %rhs, align 8, !dbg !346
  %call25 = call i64 @LLVMBuildSDiv(i64 %fget, i64 %lhs23, i64 %rhs24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !346
  ret i64 %call25, !dbg !346

match.next22:                                     ; preds = %match.next15
  %tag.val27 = call i64 @TokenKind.PercentEq(), !dbg !346
  %match.cmp28 = icmp eq i64 %tag, %tag.val27, !dbg !346
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !346

match.arm26:                                      ; preds = %match.next22
  %lhs30 = load i64, ptr %lhs, align 8, !dbg !347
  %rhs31 = load i64, ptr %rhs, align 8, !dbg !347
  %call32 = call i64 @LLVMBuildSRem(i64 %fget, i64 %lhs30, i64 %rhs31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !347
  ret i64 %call32, !dbg !347

match.next29:                                     ; preds = %match.next22
  %tag.val34 = call i64 @TokenKind.AmpEq(), !dbg !347
  %match.cmp35 = icmp eq i64 %tag, %tag.val34, !dbg !347
  br i1 %match.cmp35, label %match.arm33, label %match.next36, !dbg !347

match.arm33:                                      ; preds = %match.next29
  %lhs37 = load i64, ptr %lhs, align 8, !dbg !348
  %rhs38 = load i64, ptr %rhs, align 8, !dbg !348
  %call39 = call i64 @LLVMBuildAnd(i64 %fget, i64 %lhs37, i64 %rhs38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !348
  ret i64 %call39, !dbg !348

match.next36:                                     ; preds = %match.next29
  %tag.val41 = call i64 @TokenKind.PipeEq(), !dbg !348
  %match.cmp42 = icmp eq i64 %tag, %tag.val41, !dbg !348
  br i1 %match.cmp42, label %match.arm40, label %match.next43, !dbg !348

match.arm40:                                      ; preds = %match.next36
  %lhs44 = load i64, ptr %lhs, align 8, !dbg !349
  %rhs45 = load i64, ptr %rhs, align 8, !dbg !349
  %call46 = call i64 @LLVMBuildOr(i64 %fget, i64 %lhs44, i64 %rhs45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !349
  ret i64 %call46, !dbg !349

match.next43:                                     ; preds = %match.next36
  %tag.val48 = call i64 @TokenKind.CaretEq(), !dbg !349
  %match.cmp49 = icmp eq i64 %tag, %tag.val48, !dbg !349
  br i1 %match.cmp49, label %match.arm47, label %match.next50, !dbg !349

match.arm47:                                      ; preds = %match.next43
  %lhs51 = load i64, ptr %lhs, align 8, !dbg !350
  %rhs52 = load i64, ptr %rhs, align 8, !dbg !350
  %call53 = call i64 @LLVMBuildXor(i64 %fget, i64 %lhs51, i64 %rhs52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !350
  ret i64 %call53, !dbg !350

match.next50:                                     ; preds = %match.next43
  %tag.val55 = call i64 @TokenKind.ShlEq(), !dbg !350
  %match.cmp56 = icmp eq i64 %tag, %tag.val55, !dbg !350
  br i1 %match.cmp56, label %match.arm54, label %match.next57, !dbg !350

match.arm54:                                      ; preds = %match.next50
  %lhs58 = load i64, ptr %lhs, align 8, !dbg !351
  %rhs59 = load i64, ptr %rhs, align 8, !dbg !351
  %call60 = call i64 @LLVMBuildShl(i64 %fget, i64 %lhs58, i64 %rhs59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !351
  ret i64 %call60, !dbg !351

match.next57:                                     ; preds = %match.next50
  %tag.val62 = call i64 @TokenKind.ShrEq(), !dbg !351
  %match.cmp63 = icmp eq i64 %tag, %tag.val62, !dbg !351
  br i1 %match.cmp63, label %match.arm61, label %match.next64, !dbg !351

match.arm61:                                      ; preds = %match.next57
  %lhs65 = load i64, ptr %lhs, align 8, !dbg !352
  %rhs66 = load i64, ptr %rhs, align 8, !dbg !352
  %call67 = call i64 @LLVMBuildAShr(i64 %fget, i64 %lhs65, i64 %rhs66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !352
  ret i64 %call67, !dbg !352

match.next64:                                     ; preds = %match.next57
  br label %match.arm68, !dbg !352

match.arm68:                                      ; preds = %match.next64
  %rhs69 = load i64, ptr %rhs, align 8, !dbg !341
  ret i64 %rhs69, !dbg !341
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

define internal i64 @is_compound_assign(i64 %0) !dbg !105 {
entry:
  %op = alloca i64, align 8, !dbg !342
  store i64 %0, ptr %op, align 8, !dbg !342
  %op1 = load i64, ptr %op, align 8, !dbg !342
  %etag = call i64 @TokenKind.Assign(), !dbg !342
  %eq = icmp eq i64 %op1, %etag, !dbg !342
  %eq.i64 = zext i1 %eq to i64, !dbg !342
  %cond = trunc i64 %eq.i64 to i1, !dbg !342
  br i1 %cond, label %then, label %else, !dbg !342

then:                                             ; preds = %entry
  ret i64 0, !dbg !353

else:                                             ; preds = %entry
  br label %merge, !dbg !353

merge:                                            ; preds = %else
  ret i64 1, !dbg !104
}

declare i64 @TokenKind.Assign()

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @CodegenCtx.lookup_sym(i64, i64)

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

define i64 @stmt_get_or_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !354 {
entry:
  %ctx = alloca ptr, align 8, !dbg !331
  store ptr %0, ptr %ctx, align 8, !dbg !331
  %name = alloca ptr, align 8, !dbg !331
  store ptr %1, ptr %name, align 8, !dbg !331
  %arg_count = alloca i64, align 8, !dbg !331
  store i64 %2, ptr %arg_count, align 8, !dbg !331
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !358
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !358
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !358
  %name2 = load ptr, ptr %name, align 8, !dbg !358
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !358
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !358
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !358
  %existing = alloca i64, align 8, !dbg !358
  store i64 %call, ptr %existing, align 8, !dbg !358
    #dbg_declare(ptr %existing, !356, !DIExpression(), !359)
  %ne = icmp ne i64 %call, 0, !dbg !358
  %ne.i64 = zext i1 %ne to i64, !dbg !358
  %cond = trunc i64 %ne.i64 to i1, !dbg !358
  br i1 %cond, label %then, label %else, !dbg !358

then:                                             ; preds = %entry
  ret i64 %call, !dbg !360

else:                                             ; preds = %entry
  br label %merge, !dbg !360

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !361
  %a.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !361
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr4), !dbg !361
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !361
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !361
  %call8 = call i64 @codegen_target_ty_size(ptr %a.ptr7), !dbg !361
  %arg_count9 = load i64, ptr %arg_count, align 8, !dbg !361
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call5, i64 %call8, i64 %arg_count9, i64 0), !dbg !361
  %fn_ty = alloca i64, align 8, !dbg !361
  store i64 %call10, ptr %fn_ty, align 8, !dbg !361
    #dbg_declare(ptr %fn_ty, !357, !DIExpression(), !362)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !363
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !363
  %name14 = load ptr, ptr %name, align 8, !dbg !363
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !363
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !363
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !363
  ret i64 %call17, !dbg !363
}

declare i64 @Expr.BitSlice()

declare i64 @BitSliceExpr.__field_get_x(i64)

define internal i64 @bitslice_insert(ptr %0, i64 %1, i64 %2, ptr %3) !dbg !364 {
entry:
  %ctx = alloca ptr, align 8, !dbg !363
  store ptr %0, ptr %ctx, align 8, !dbg !363
  %cur = alloca i64, align 8, !dbg !363
  store i64 %1, ptr %cur, align 8, !dbg !363
  %val = alloca i64, align 8, !dbg !363
  store i64 %2, ptr %val, align 8, !dbg !363
  %bs = alloca ptr, align 8, !dbg !363
  store ptr %3, ptr %bs, align 8, !dbg !363
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !382
  %bs2 = load i64, ptr %bs, align 8, !dbg !382
  %xm.ptr = inttoptr i64 %bs2 to ptr, !dbg !382
  %fget = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr), !dbg !382
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !382
  %hi_val = alloca i64, align 8, !dbg !382
  store i64 %call, ptr %hi_val, align 8, !dbg !382
    #dbg_declare(ptr %hi_val, !366, !DIExpression(), !383)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !384
  %bs4 = load i64, ptr %bs, align 8, !dbg !384
  %xm.ptr5 = inttoptr i64 %bs4 to ptr, !dbg !384
  %fget6 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr5), !dbg !384
  %call7 = call i64 @codegen_expr(i64 %ctx3, i64 %fget6), !dbg !384
  %lo_val = alloca i64, align 8, !dbg !384
  store i64 %call7, ptr %lo_val, align 8, !dbg !384
    #dbg_declare(ptr %lo_val, !367, !DIExpression(), !385)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !386
  %a.ptr = inttoptr i64 %ctx8 to ptr, !dbg !386
  %call9 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !386
  %call10 = call i64 @LLVMConstInt(i64 %call9, i64 1, i64 0), !dbg !386
  %one = alloca i64, align 8, !dbg !386
  store i64 %call10, ptr %one, align 8, !dbg !386
    #dbg_declare(ptr %one, !368, !DIExpression(), !387)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !388
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !388
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !388
  %call14 = call i64 @LLVMBuildSub(i64 %fget13, i64 %call, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !388
  %diff = alloca i64, align 8, !dbg !388
  store i64 %call14, ptr %diff, align 8, !dbg !388
    #dbg_declare(ptr %diff, !369, !DIExpression(), !389)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !390
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !390
  %fget17 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr16), !dbg !390
  %call18 = call i64 @LLVMBuildAdd(i64 %fget17, i64 %call14, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !390
  %width = alloca i64, align 8, !dbg !390
  store i64 %call18, ptr %width, align 8, !dbg !390
    #dbg_declare(ptr %width, !370, !DIExpression(), !391)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !392
  %a.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !392
  %call21 = call i64 @codegen_target_ty_size(ptr %a.ptr20), !dbg !392
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !392
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !392
  %call24 = call i64 @codegen_target_ptr_bits(ptr %a.ptr23), !dbg !392
  %call25 = call i64 @LLVMConstInt(i64 %call21, i64 %call24, i64 0), !dbg !392
  %c64 = alloca i64, align 8, !dbg !392
  store i64 %call25, ptr %c64, align 8, !dbg !392
    #dbg_declare(ptr %c64, !371, !DIExpression(), !393)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !394
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !394
  %call28 = call i64 @codegen_target_ty_size(ptr %a.ptr27), !dbg !394
  %call29 = call i64 @LLVMConstInt(i64 %call28, i64 -1, i64 0), !dbg !394
  %all_ones = alloca i64, align 8, !dbg !394
  store i64 %call29, ptr %all_ones, align 8, !dbg !394
    #dbg_declare(ptr %all_ones, !372, !DIExpression(), !395)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !396
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !396
  %fget32 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr31), !dbg !396
  %call33 = call i64 @LLVMBuildICmp(i64 %fget32, i64 35, i64 %call18, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !396
  %is_full = alloca i64, align 8, !dbg !396
  store i64 %call33, ptr %is_full, align 8, !dbg !396
    #dbg_declare(ptr %is_full, !373, !DIExpression(), !397)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !398
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !398
  %fget36 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr35), !dbg !398
  %call37 = call i64 @LLVMBuildShl(i64 %fget36, i64 %call10, i64 %call18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !398
  %shl = alloca i64, align 8, !dbg !398
  store i64 %call37, ptr %shl, align 8, !dbg !398
    #dbg_declare(ptr %shl, !374, !DIExpression(), !399)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !400
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !400
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !400
  %call41 = call i64 @LLVMBuildSub(i64 %fget40, i64 %call37, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !400
  %narrow_mask = alloca i64, align 8, !dbg !400
  store i64 %call41, ptr %narrow_mask, align 8, !dbg !400
    #dbg_declare(ptr %narrow_mask, !375, !DIExpression(), !401)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !402
  %xm.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !402
  %fget44 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr43), !dbg !402
  %call45 = call i64 @LLVMBuildSelect(i64 %fget44, i64 %call33, i64 %call29, i64 %call41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !402
  %mask = alloca i64, align 8, !dbg !402
  store i64 %call45, ptr %mask, align 8, !dbg !402
    #dbg_declare(ptr %mask, !376, !DIExpression(), !403)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !404
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !404
  %fget48 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr47), !dbg !404
  %call49 = call i64 @LLVMBuildShl(i64 %fget48, i64 %call45, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !404
  %shifted_mask = alloca i64, align 8, !dbg !404
  store i64 %call49, ptr %shifted_mask, align 8, !dbg !404
    #dbg_declare(ptr %shifted_mask, !377, !DIExpression(), !405)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !406
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !406
  %fget52 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr51), !dbg !406
  %call53 = call i64 @LLVMBuildNot(i64 %fget52, i64 %call49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %inv_mask = alloca i64, align 8, !dbg !406
  store i64 %call53, ptr %inv_mask, align 8, !dbg !406
    #dbg_declare(ptr %inv_mask, !378, !DIExpression(), !407)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !408
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !408
  %fget56 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr55), !dbg !408
  %cur57 = load i64, ptr %cur, align 8, !dbg !408
  %call58 = call i64 @LLVMBuildAnd(i64 %fget56, i64 %cur57, i64 %call53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !408
  %cleared = alloca i64, align 8, !dbg !408
  store i64 %call58, ptr %cleared, align 8, !dbg !408
    #dbg_declare(ptr %cleared, !379, !DIExpression(), !409)
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !410
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !410
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !410
  %val62 = load i64, ptr %val, align 8, !dbg !410
  %call63 = call i64 @LLVMBuildAnd(i64 %fget61, i64 %val62, i64 %call45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !410
  %masked_val = alloca i64, align 8, !dbg !410
  store i64 %call63, ptr %masked_val, align 8, !dbg !410
    #dbg_declare(ptr %masked_val, !380, !DIExpression(), !411)
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !412
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !412
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !412
  %call67 = call i64 @LLVMBuildShl(i64 %fget66, i64 %call63, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !412
  %shifted_val = alloca i64, align 8, !dbg !412
  store i64 %call67, ptr %shifted_val, align 8, !dbg !412
    #dbg_declare(ptr %shifted_val, !381, !DIExpression(), !413)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !414
  %xm.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !414
  %fget70 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr69), !dbg !414
  %call71 = call i64 @LLVMBuildOr(i64 %fget70, i64 %call58, i64 %call67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !414
  ret i64 %call71, !dbg !414
}

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @emit_defer_cleanup(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

define ptr @detect_struct_type(ptr %0) !dbg !272 {
entry:
  %expr = alloca ptr, align 8, !dbg !232
  store ptr %0, ptr %expr, align 8, !dbg !232
  %expr1 = load ptr, ptr %expr, align 8, !dbg !232
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !232
  %match.res = alloca i64, align 8, !dbg !232
  store i64 0, ptr %match.res, align 8, !dbg !232
  %is.null = icmp eq i64 %v.i64, 0, !dbg !232
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !232

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !232
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !232
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !232
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !232
  br label %tag.done, !dbg !232

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !232
  br label %tag.done, !dbg !232

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !232
  %ctor.ptr = call ptr @Expr.StructLiteral(), !dbg !232
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !232
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !232
  %ctag = zext i8 %ctag.i8 to i64, !dbg !232
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !232
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !232

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !415
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !271

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !232
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !232
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !232
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !416
  %fget = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr), !dbg !416
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !416
  ret ptr %ret.ptr, !dbg !416

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.StringLit(), !dbg !416
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !416
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !416
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !416
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !416
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !416

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !416
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !416
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !416
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !417

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @Expr.BoolLit(), !dbg !417
  %ctag.ptr14 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !417
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !417
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !417
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !417
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !417

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !417
  %pay.ptr20 = getelementptr inbounds nuw %Expr, ptr %subj.ptr219, i32 0, i32 1, !dbg !417
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !417
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !418

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @Expr.Call(), !dbg !418
  %ctag.ptr24 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !418
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !418
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !418
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !418
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !418

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !418
  %pay.ptr30 = getelementptr inbounds nuw %Expr, ptr %subj.ptr229, i32 0, i32 1, !dbg !418
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !418
  %call = call i64 @CallExpr.__field_get_func(i64 %payload31), !dbg !419
  %func = alloca i64, align 8, !dbg !419
  store i64 %call, ptr %func, align 8, !dbg !419
    #dbg_declare(ptr %func, !274, !DIExpression(), !420)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !421
  %call32 = call ptr @detect_type_from_callee(ptr %a.ptr), !dbg !421
  %r.nat = ptrtoint ptr %call32 to i64, !dbg !421
  %ret.ptr33 = inttoptr i64 %r.nat to ptr, !dbg !421
  ret ptr %ret.ptr33, !dbg !421

match.next28:                                     ; preds = %match.next18
  br label %match.arm34, !dbg !421

match.arm34:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !415
}

declare i64 @Expr.StructLiteral()

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @Expr.StringLit()

declare i64 @Expr.BoolLit()

declare i64 @Expr.Call()

declare i64 @CallExpr.__field_get_func(i64)

define ptr @detect_type_from_callee(ptr %0) !dbg !323 {
entry:
  %expr = alloca ptr, align 8, !dbg !422
  store ptr %0, ptr %expr, align 8, !dbg !422
  %expr1 = load ptr, ptr %expr, align 8, !dbg !422
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !422
  %match.res = alloca i64, align 8, !dbg !422
  store i64 0, ptr %match.res, align 8, !dbg !422
  %is.null = icmp eq i64 %v.i64, 0, !dbg !422
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !422

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !422
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !422
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !422
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !422
  br label %tag.done, !dbg !422

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !422
  br label %tag.done, !dbg !422

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !422
  %ctor.ptr = call ptr @Expr.Field(), !dbg !422
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !422
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !422
  %ctag = zext i8 %ctag.i8 to i64, !dbg !422
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !422
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !422

match.end:                                        ; preds = %match.arm34, %match.end15
  %match.val35 = load i64, ptr %match.res, align 8, !dbg !424
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !322

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !422
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !422
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !422
  %call = call i64 @FieldExpr.__field_get_field(i64 %payload), !dbg !425
  %field_name = alloca i64, align 8, !dbg !425
  store i64 %call, ptr %field_name, align 8, !dbg !425
    #dbg_declare(ptr %field_name, !325, !DIExpression(), !426)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !427
  %call2 = call i64 @byte_at(ptr %a.ptr, i64 0), !dbg !427
  %fc = alloca i64, align 8, !dbg !427
  store i64 %call2, ptr %fc, align 8, !dbg !427
    #dbg_declare(ptr %fc, !326, !DIExpression(), !428)
  %eq = icmp eq i64 %call2, 95, !dbg !427
  %eq.i64 = zext i1 %eq to i64, !dbg !427
  %cond = trunc i64 %eq.i64 to i1, !dbg !427
  br i1 %cond, label %then, label %else, !dbg !427

match.next:                                       ; preds = %tag.done
  br label %match.arm34, !dbg !424

then:                                             ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !429

else:                                             ; preds = %match.arm
  br label %merge, !dbg !429

merge:                                            ; preds = %else
  %call3 = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !430
  %x = alloca i64, align 8, !dbg !430
  store i64 %call3, ptr %x, align 8, !dbg !430
    #dbg_declare(ptr %x, !327, !DIExpression(), !431)
  %match.res4 = alloca i64, align 8, !dbg !430
  store i64 0, ptr %match.res4, align 8, !dbg !430
  %is.null5 = icmp eq i64 %call3, 0, !dbg !430
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !430

tag.gep6:                                         ; preds = %merge
  %subj.ptr9 = inttoptr i64 %call3 to ptr, !dbg !430
  %tag.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr9, i32 0, i32 0, !dbg !430
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !430
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !430
  br label %tag.done8, !dbg !430

tag.null7:                                        ; preds = %merge
  %tag.mask13 = and i64 %call3, 255, !dbg !430
  br label %tag.done8, !dbg !430

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !430
  %ctor.ptr17 = call ptr @Expr.Ident(), !dbg !430
  %ctag.ptr18 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !430
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !430
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !430
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !430
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !430

match.end15:                                      ; preds = %match.arm33, %merge32
  %match.val = load i64, ptr %match.res4, align 8, !dbg !424
  store i64 %match.val, ptr %match.res, align 8, !dbg !424
  br label %match.end, !dbg !424

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %call3 to ptr, !dbg !430
  %pay.ptr24 = getelementptr inbounds nuw %Expr, ptr %subj.ptr223, i32 0, i32 1, !dbg !430
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !430
  %call26 = call i64 @IdentExpr.__field_get_name(i64 %payload25), !dbg !432
  %name = alloca i64, align 8, !dbg !432
  store i64 %call26, ptr %name, align 8, !dbg !432
    #dbg_declare(ptr %name, !328, !DIExpression(), !433)
  %a.ptr27 = inttoptr i64 %call26 to ptr, !dbg !434
  %call28 = call i64 @byte_at(ptr %a.ptr27, i64 0), !dbg !434
  %ch = alloca i64, align 8, !dbg !434
  store i64 %call28, ptr %ch, align 8, !dbg !434
    #dbg_declare(ptr %ch, !329, !DIExpression(), !435)
  %ge = icmp sge i64 %call28, 65, !dbg !434
  %ge.i64 = zext i1 %ge to i64, !dbg !434
  %and.l = trunc i64 %ge.i64 to i1, !dbg !434
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !434

match.next22:                                     ; preds = %tag.done8
  br label %match.arm33, !dbg !424

and.rhs:                                          ; preds = %match.arm16
  %le = icmp sle i64 %call28, 90, !dbg !434
  %le.i64 = zext i1 %le to i64, !dbg !434
  %and.r = trunc i64 %le.i64 to i1, !dbg !434
  br label %and.merge, !dbg !434

and.merge:                                        ; preds = %and.rhs, %match.arm16
  %and = phi i64 [ 0, %match.arm16 ], [ %le.i64, %and.rhs ], !dbg !434
  %cond29 = trunc i64 %and to i1, !dbg !434
  br i1 %cond29, label %then30, label %else31, !dbg !434

then30:                                           ; preds = %and.merge
  %ret.ptr = inttoptr i64 %call26 to ptr, !dbg !424
  ret ptr %ret.ptr, !dbg !424

else31:                                           ; preds = %and.merge
  br label %merge32, !dbg !424

merge32:                                          ; preds = %else31
  store i64 0, ptr %match.res4, align 8, !dbg !424
  br label %match.end15, !dbg !424

match.arm33:                                      ; preds = %match.next22
  br label %match.end15, !dbg !424

match.arm34:                                      ; preds = %match.next
  br label %match.end, !dbg !424
}

declare i64 @Expr.FloatLit()

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define i1 @is_string_method(ptr %0) !dbg !423 {
entry:
  %name = alloca ptr, align 8, !dbg !279
  store ptr %0, ptr %name, align 8, !dbg !279
  %name1 = load ptr, ptr %name, align 8, !dbg !279
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !279
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !279
  %cond = trunc i64 %streq to i1, !dbg !279
  br i1 %cond, label %then, label %else, !dbg !279

then:                                             ; preds = %entry
  ret i1 true, !dbg !436

else:                                             ; preds = %entry
  br label %merge, !dbg !436

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !436
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !436
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !436
  %cond5 = trunc i64 %streq4 to i1, !dbg !436
  br i1 %cond5, label %then6, label %else7, !dbg !436

then6:                                            ; preds = %merge
  ret i1 true, !dbg !437

else7:                                            ; preds = %merge
  br label %merge8, !dbg !437

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !437
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !437
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !437
  %cond12 = trunc i64 %streq11 to i1, !dbg !437
  br i1 %cond12, label %then13, label %else14, !dbg !437

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !438

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !438

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !438
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !438
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !438
  %cond19 = trunc i64 %streq18 to i1, !dbg !438
  br i1 %cond19, label %then20, label %else21, !dbg !438

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !439

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !439

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !439
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !439
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !439
  %cond26 = trunc i64 %streq25 to i1, !dbg !439
  br i1 %cond26, label %then27, label %else28, !dbg !439

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !440

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !440

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !440
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !440
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !440
  %cond33 = trunc i64 %streq32 to i1, !dbg !440
  br i1 %cond33, label %then34, label %else35, !dbg !440

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !441

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !441

merge36:                                          ; preds = %else35
  ret i1 false, !dbg !422
}

declare i64 @Expr.Index()

declare i64 @IndexExpr.__field_get_x(i64)

declare ptr @slice(ptr, i64, i64)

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

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_stmt", linkageName: "codegen_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 135, column: 13, scope: !2)
!6 = !DILocation(line: 138, column: 5, scope: !2)
!7 = !DILocation(line: 99, column: 13, scope: !2)
!8 = !DILocation(line: 103, column: 13, scope: !2)
!9 = !DILocation(line: 107, column: 13, scope: !2)
!10 = !DILocation(line: 111, column: 13, scope: !2)
!11 = !DILocation(line: 115, column: 13, scope: !2)
!12 = !DILocation(line: 119, column: 13, scope: !2)
!13 = !DILocation(line: 123, column: 13, scope: !2)
!14 = !DILocation(line: 127, column: 13, scope: !2)
!15 = !DILocation(line: 131, column: 13, scope: !2)
!16 = distinct !DISubprogram(name: "codegen_var_decl", linkageName: "codegen_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !20, !21, !22, !23, !24, !25}
!18 = !DILocalVariable(name: "val", scope: !16, file: !1, line: 148, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocalVariable(name: "init_val", scope: !16, file: !1, line: 151, type: !19)
!21 = !DILocalVariable(name: "type_name", scope: !16, file: !1, line: 156, type: !19)
!22 = !DILocalVariable(name: "type_name", scope: !16, file: !1, line: 173, type: !19)
!23 = !DILocalVariable(name: "alloca", scope: !16, file: !1, line: 185, type: !19)
!24 = !DILocalVariable(name: "is_struct_alloca", scope: !16, file: !1, line: 193, type: !19)
!25 = !DILocalVariable(name: "init_val", scope: !16, file: !1, line: 198, type: !19)
!26 = !DILocation(line: 148, column: 9, scope: !16)
!27 = !DILocation(line: 148, scope: !16)
!28 = !DILocation(line: 169, column: 9, scope: !16)
!29 = !DILocation(line: 173, column: 5, scope: !16)
!30 = !DILocation(line: 173, scope: !16)
!31 = !DILocation(line: 152, column: 40, scope: !16)
!32 = !DILocation(line: 156, column: 9, scope: !16)
!33 = !DILocation(line: 156, scope: !16)
!34 = !DILocation(line: 151, column: 17, scope: !16)
!35 = !DILocation(line: 151, scope: !16)
!36 = !DILocation(line: 158, column: 44, scope: !16)
!37 = !DILocation(line: 162, column: 23, scope: !16)
!38 = !DILocation(line: 176, column: 23, scope: !16)
!39 = !DILocation(line: 181, column: 19, scope: !16)
!40 = !DILocation(line: 185, column: 5, scope: !16)
!41 = !DILocation(line: 185, scope: !16)
!42 = !DILocation(line: 187, column: 16, scope: !16)
!43 = !DILocation(line: 189, column: 16, scope: !16)
!44 = !DILocation(line: 193, column: 5, scope: !16)
!45 = !DILocation(line: 193, scope: !16)
!46 = !DILocation(line: 198, column: 13, scope: !16)
!47 = !DILocation(line: 198, scope: !16)
!48 = !DILocation(line: 229, column: 5, scope: !16)
!49 = distinct !DISubprogram(name: "codegen_const_decl", linkageName: "codegen_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53}
!51 = !DILocalVariable(name: "val", scope: !49, file: !1, line: 235, type: !19)
!52 = !DILocalVariable(name: "type_name", scope: !49, file: !1, line: 238, type: !19)
!53 = !DILocalVariable(name: "dbg_alloca", scope: !49, file: !1, line: 252, type: !19)
!54 = !DILocation(line: 235, column: 5, scope: !49)
!55 = !DILocation(line: 235, scope: !49)
!56 = !DILocation(line: 238, column: 5, scope: !49)
!57 = !DILocation(line: 238, scope: !49)
!58 = !DILocation(line: 240, column: 19, scope: !49)
!59 = !DILocation(line: 252, column: 9, scope: !49)
!60 = !DILocation(line: 252, scope: !49)
!61 = !DILocation(line: 257, column: 5, scope: !49)
!62 = distinct !DISubprogram(name: "codegen_assign", linkageName: "codegen_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!64 = !DILocalVariable(name: "rhs", scope: !62, file: !1, line: 289, type: !19)
!65 = !DILocalVariable(name: "sl_reg_idx", scope: !62, file: !1, line: 296, type: !19)
!66 = !DILocalVariable(name: "sl_rhs", scope: !62, file: !1, line: 298, type: !19)
!67 = !DILocalVariable(name: "effective_rhs", scope: !62, file: !1, line: 305, type: !19)
!68 = !DILocalVariable(name: "cur", scope: !62, file: !1, line: 307, type: !19)
!69 = !DILocalVariable(name: "effective_rhs", scope: !62, file: !1, line: 322, type: !19)
!70 = !DILocalVariable(name: "reg_idx", scope: !62, file: !1, line: 327, type: !19)
!71 = !DILocalVariable(name: "ptr", scope: !62, file: !1, line: 333, type: !19)
!72 = !DILocalVariable(name: "cur", scope: !62, file: !1, line: 342, type: !19)
!73 = !DILocalVariable(name: "fe_field", scope: !62, file: !1, line: 354, type: !19)
!74 = !DILocalVariable(name: "id_name", scope: !62, file: !1, line: 357, type: !19)
!75 = !DILocalVariable(name: "reg_idx", scope: !62, file: !1, line: 360, type: !19)
!76 = !DILocalVariable(name: "entry_name", scope: !62, file: !1, line: 368, type: !19)
!77 = !DILocalVariable(name: "pname", scope: !62, file: !1, line: 371, type: !19)
!78 = !DILocalVariable(name: "pidx", scope: !62, file: !1, line: 372, type: !19)
!79 = !DILocalVariable(name: "id_name", scope: !62, file: !1, line: 387, type: !19)
!80 = !DILocalVariable(name: "sym_type", scope: !62, file: !1, line: 388, type: !19)
!81 = !DILocalVariable(name: "fcount", scope: !62, file: !1, line: 389, type: !19)
!82 = !DILocalVariable(name: "fidx", scope: !62, file: !1, line: 391, type: !19)
!83 = !DILocalVariable(name: "obj_val", scope: !62, file: !1, line: 393, type: !19)
!84 = !DILocalVariable(name: "use_typed", scope: !62, file: !1, line: 394, type: !19)
!85 = !DILocalVariable(name: "ptr_val", scope: !62, file: !1, line: 395, type: !19)
!86 = !DILocalVariable(name: "struct_ty", scope: !62, file: !1, line: 396, type: !19)
!87 = !DILocalVariable(name: "gep", scope: !62, file: !1, line: 408, type: !19)
!88 = !DILocalVariable(name: "store_val", scope: !62, file: !1, line: 409, type: !19)
!89 = !DILocalVariable(name: "cur", scope: !62, file: !1, line: 411, type: !19)
!90 = !DILocalVariable(name: "setter", scope: !62, file: !1, line: 420, type: !19)
!91 = !DILocalVariable(name: "obj_val", scope: !62, file: !1, line: 421, type: !19)
!92 = !DILocalVariable(name: "rhs_safe", scope: !62, file: !1, line: 422, type: !19)
!93 = !DILocalVariable(name: "set_args", scope: !62, file: !1, line: 426, type: !19)
!94 = !DILocalVariable(name: "fn_ref", scope: !62, file: !1, line: 429, type: !19)
!95 = !DILocalVariable(name: "st", scope: !62, file: !1, line: 432, type: !19)
!96 = !DILocalVariable(name: "fn_ty", scope: !62, file: !1, line: 435, type: !19)
!97 = !DILocalVariable(name: "fn_ty", scope: !62, file: !1, line: 438, type: !19)
!98 = !DILocalVariable(name: "_target", scope: !62, file: !1, line: 446, type: !19)
!99 = !DILocalVariable(name: "bs_x", scope: !62, file: !1, line: 457, type: !19)
!100 = !DILocalVariable(name: "ptr", scope: !62, file: !1, line: 460, type: !19)
!101 = !DILocalVariable(name: "cur", scope: !62, file: !1, line: 462, type: !19)
!102 = !DILocalVariable(name: "updated", scope: !62, file: !1, line: 463, type: !19)
!103 = !DILocalVariable(name: "_target", scope: !62, file: !1, line: 474, type: !19)
!104 = !DILocation(line: 284, column: 5, scope: !105)
!105 = distinct !DISubprogram(name: "is_compound_assign", linkageName: "is_compound_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = !DILocation(line: 289, column: 5, scope: !62)
!107 = !DILocation(line: 289, scope: !62)
!108 = !DILocation(line: 316, column: 17, scope: !62)
!109 = !DILocation(line: 322, column: 5, scope: !62)
!110 = !DILocation(line: 322, scope: !62)
!111 = !DILocation(line: 296, column: 17, scope: !62)
!112 = !DILocation(line: 296, scope: !62)
!113 = !DILocation(line: 312, column: 17, scope: !62)
!114 = !DILocation(line: 298, column: 21, scope: !62)
!115 = !DILocation(line: 298, scope: !62)
!116 = !DILocation(line: 303, column: 21, scope: !62)
!117 = !DILocation(line: 305, column: 17, scope: !62)
!118 = !DILocation(line: 305, scope: !62)
!119 = !DILocation(line: 300, column: 32, scope: !62)
!120 = !DILocation(line: 307, column: 21, scope: !62)
!121 = !DILocation(line: 307, scope: !62)
!122 = !DILocation(line: 308, column: 35, scope: !62)
!123 = !DILocation(line: 474, column: 13, scope: !62)
!124 = !DILocation(line: 477, column: 5, scope: !62)
!125 = !DILocation(line: 327, column: 13, scope: !62)
!126 = !DILocation(line: 327, scope: !62)
!127 = !DILocation(line: 343, column: 35, scope: !62)
!128 = !DILocation(line: 330, column: 17, scope: !62)
!129 = !DILocation(line: 333, column: 13, scope: !62)
!130 = !DILocation(line: 333, scope: !62)
!131 = !DILocation(line: 339, column: 21, scope: !62)
!132 = !DILocation(line: 342, column: 21, scope: !62)
!133 = !DILocation(line: 342, scope: !62)
!134 = !DILocation(line: 354, column: 13, scope: !62)
!135 = !DILocation(line: 354, scope: !62)
!136 = !DILocation(line: 446, column: 21, scope: !62)
!137 = !DILocation(line: 375, column: 33, scope: !62)
!138 = !DILocation(line: 357, column: 21, scope: !62)
!139 = !DILocation(line: 357, scope: !62)
!140 = !DILocation(line: 360, column: 21, scope: !62)
!141 = !DILocation(line: 360, scope: !62)
!142 = !DILocation(line: 363, column: 25, scope: !62)
!143 = !DILocation(line: 368, column: 21, scope: !62)
!144 = !DILocation(line: 368, scope: !62)
!145 = !DILocation(line: 371, column: 29, scope: !62)
!146 = !DILocation(line: 371, scope: !62)
!147 = !DILocation(line: 372, column: 29, scope: !62)
!148 = !DILocation(line: 372, scope: !62)
!149 = !DILocation(line: 387, column: 21, scope: !62)
!150 = !DILocation(line: 387, scope: !62)
!151 = !DILocation(line: 388, column: 21, scope: !62)
!152 = !DILocation(line: 388, scope: !62)
!153 = !DILocation(line: 389, column: 21, scope: !62)
!154 = !DILocation(line: 389, scope: !62)
!155 = !DILocation(line: 438, column: 29, scope: !62)
!156 = !DILocation(line: 391, column: 25, scope: !62)
!157 = !DILocation(line: 391, scope: !62)
!158 = !DILocation(line: 412, column: 43, scope: !62)
!159 = !DILocation(line: 393, column: 29, scope: !62)
!160 = !DILocation(line: 393, scope: !62)
!161 = !DILocation(line: 394, column: 29, scope: !62)
!162 = !DILocation(line: 394, scope: !62)
!163 = !DILocation(line: 395, column: 29, scope: !62)
!164 = !DILocation(line: 395, scope: !62)
!165 = !DILocation(line: 396, column: 29, scope: !62)
!166 = !DILocation(line: 396, scope: !62)
!167 = !DILocation(line: 399, column: 41, scope: !62)
!168 = !DILocation(line: 400, column: 43, scope: !62)
!169 = !DILocation(line: 405, column: 43, scope: !62)
!170 = !DILocation(line: 406, column: 41, scope: !62)
!171 = !DILocation(line: 408, column: 29, scope: !62)
!172 = !DILocation(line: 408, scope: !62)
!173 = !DILocation(line: 409, column: 29, scope: !62)
!174 = !DILocation(line: 409, scope: !62)
!175 = !DILocation(line: 402, column: 47, scope: !62)
!176 = !DILocation(line: 411, column: 33, scope: !62)
!177 = !DILocation(line: 411, scope: !62)
!178 = !DILocation(line: 420, column: 25, scope: !62)
!179 = !DILocation(line: 420, scope: !62)
!180 = !DILocation(line: 421, column: 25, scope: !62)
!181 = !DILocation(line: 421, scope: !62)
!182 = !DILocation(line: 422, column: 25, scope: !62)
!183 = !DILocation(line: 422, scope: !62)
!184 = !DILocation(line: 424, column: 38, scope: !62)
!185 = !DILocation(line: 426, column: 25, scope: !62)
!186 = !DILocation(line: 426, scope: !62)
!187 = !DILocation(line: 429, column: 25, scope: !62)
!188 = !DILocation(line: 429, scope: !62)
!189 = !DILocation(line: 432, column: 29, scope: !62)
!190 = !DILocation(line: 432, scope: !62)
!191 = !DILocation(line: 435, column: 29, scope: !62)
!192 = !DILocation(line: 435, scope: !62)
!193 = !DILocation(line: 438, scope: !62)
!194 = !DILocation(line: 446, scope: !62)
!195 = !DILocation(line: 463, column: 25, scope: !62)
!196 = !DILocation(line: 455, column: 17, scope: !62)
!197 = !DILocation(line: 457, column: 13, scope: !62)
!198 = !DILocation(line: 457, scope: !62)
!199 = !DILocation(line: 460, column: 21, scope: !62)
!200 = !DILocation(line: 460, scope: !62)
!201 = !DILocation(line: 462, column: 25, scope: !62)
!202 = !DILocation(line: 462, scope: !62)
!203 = !DILocation(line: 463, scope: !62)
!204 = !DILocation(line: 474, scope: !62)
!205 = distinct !DISubprogram(name: "codegen_return", linkageName: "codegen_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219}
!207 = !DILocalVariable(name: "ret_val", scope: !205, file: !1, line: 485, type: !19)
!208 = !DILocalVariable(name: "use_typed", scope: !205, file: !1, line: 486, type: !19)
!209 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !205, file: !1, line: 489, type: !19)
!210 = !DILocalVariable(name: "fn_llvm_ty", scope: !205, file: !1, line: 491, type: !19)
!211 = !DILocalVariable(name: "fn_ret_llvm", scope: !205, file: !1, line: 492, type: !19)
!212 = !DILocalVariable(name: "val", scope: !205, file: !1, line: 497, type: !19)
!213 = !DILocalVariable(name: "rv", scope: !205, file: !1, line: 498, type: !19)
!214 = !DILocalVariable(name: "ret_name", scope: !205, file: !1, line: 502, type: !19)
!215 = !DILocalVariable(name: "typed_rv", scope: !205, file: !1, line: 507, type: !19)
!216 = !DILocalVariable(name: "ret_name", scope: !205, file: !1, line: 521, type: !19)
!217 = !DILocalVariable(name: "zero", scope: !205, file: !1, line: 526, type: !19)
!218 = !DILocalVariable(name: "typed_zero", scope: !205, file: !1, line: 528, type: !19)
!219 = !DILocalVariable(name: "zero", scope: !205, file: !1, line: 535, type: !19)
!220 = !DILocation(line: 485, column: 5, scope: !205)
!221 = !DILocation(line: 485, scope: !205)
!222 = !DILocation(line: 486, column: 5, scope: !205)
!223 = !DILocation(line: 486, scope: !205)
!224 = !DILocation(line: 489, column: 5, scope: !205)
!225 = !DILocation(line: 489, scope: !205)
!226 = !DILocation(line: 491, column: 9, scope: !205)
!227 = !DILocation(line: 491, scope: !205)
!228 = !DILocation(line: 492, column: 9, scope: !205)
!229 = !DILocation(line: 492, scope: !205)
!230 = !DILocation(line: 493, column: 27, scope: !205)
!231 = !DILocation(line: 539, column: 13, scope: !205)
!232 = !DILocation(line: 542, column: 5, scope: !205)
!233 = !DILocation(line: 497, column: 13, scope: !205)
!234 = !DILocation(line: 497, scope: !205)
!235 = !DILocation(line: 498, column: 13, scope: !205)
!236 = !DILocation(line: 498, scope: !205)
!237 = !DILocation(line: 517, column: 13, scope: !205)
!238 = !DILocation(line: 499, column: 29, scope: !205)
!239 = !DILocation(line: 502, column: 17, scope: !205)
!240 = !DILocation(line: 502, scope: !205)
!241 = !DILocation(line: 510, column: 34, scope: !205)
!242 = !DILocation(line: 507, column: 21, scope: !205)
!243 = !DILocation(line: 507, scope: !205)
!244 = !DILocation(line: 521, column: 17, scope: !205)
!245 = !DILocation(line: 521, scope: !205)
!246 = !DILocation(line: 535, column: 17, scope: !205)
!247 = !DILocation(line: 535, scope: !205)
!248 = !DILocation(line: 526, column: 21, scope: !205)
!249 = !DILocation(line: 526, scope: !205)
!250 = !DILocation(line: 528, column: 21, scope: !205)
!251 = !DILocation(line: 528, scope: !205)
!252 = !DILocation(line: 530, column: 36, scope: !205)
!253 = distinct !DISubprogram(name: "detect_expr_type", linkageName: "detect_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270}
!255 = !DILocalVariable(name: "st", scope: !253, file: !1, line: 563, type: !19)
!256 = !DILocalVariable(name: "t", scope: !253, file: !1, line: 571, type: !19)
!257 = !DILocalVariable(name: "ft", scope: !253, file: !1, line: 577, type: !19)
!258 = !DILocalVariable(name: "callee", scope: !253, file: !1, line: 581, type: !19)
!259 = !DILocalVariable(name: "ret", scope: !253, file: !1, line: 584, type: !19)
!260 = !DILocalVariable(name: "field_name", scope: !253, file: !1, line: 589, type: !19)
!261 = !DILocalVariable(name: "x", scope: !253, file: !1, line: 590, type: !19)
!262 = !DILocalVariable(name: "obj_name", scope: !253, file: !1, line: 593, type: !19)
!263 = !DILocalVariable(name: "obj_type", scope: !253, file: !1, line: 594, type: !19)
!264 = !DILocalVariable(name: "mangled", scope: !253, file: !1, line: 596, type: !19)
!265 = !DILocalVariable(name: "ret", scope: !253, file: !1, line: 597, type: !19)
!266 = !DILocalVariable(name: "x", scope: !253, file: !1, line: 615, type: !19)
!267 = !DILocalVariable(name: "xt", scope: !253, file: !1, line: 616, type: !19)
!268 = !DILocalVariable(name: "n", scope: !253, file: !1, line: 617, type: !19)
!269 = !DILocalVariable(name: "left", scope: !253, file: !1, line: 628, type: !19)
!270 = !DILocalVariable(name: "right", scope: !253, file: !1, line: 638, type: !19)
!271 = !DILocation(line: 557, column: 5, scope: !272)
!272 = distinct !DISubprogram(name: "detect_struct_type", linkageName: "detect_struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !273)
!273 = !{!274}
!274 = !DILocalVariable(name: "func", scope: !272, file: !1, line: 552, type: !19)
!275 = !DILocation(line: 563, column: 5, scope: !253)
!276 = !DILocation(line: 563, scope: !253)
!277 = !DILocation(line: 564, column: 19, scope: !253)
!278 = !DILocation(line: 643, column: 29, scope: !253)
!279 = !DILocation(line: 652, column: 5, scope: !253)
!280 = !DILocation(line: 567, column: 32, scope: !253)
!281 = !DILocation(line: 568, column: 31, scope: !253)
!282 = !DILocation(line: 571, column: 13, scope: !253)
!283 = !DILocation(line: 571, scope: !253)
!284 = !DILocation(line: 572, column: 26, scope: !253)
!285 = !DILocation(line: 577, column: 13, scope: !253)
!286 = !DILocation(line: 577, scope: !253)
!287 = !DILocation(line: 578, column: 27, scope: !253)
!288 = !DILocation(line: 581, column: 13, scope: !253)
!289 = !DILocation(line: 581, scope: !253)
!290 = !DILocation(line: 604, column: 55, scope: !253)
!291 = !DILocation(line: 584, column: 21, scope: !253)
!292 = !DILocation(line: 584, scope: !253)
!293 = !DILocation(line: 585, column: 36, scope: !253)
!294 = !DILocation(line: 589, column: 21, scope: !253)
!295 = !DILocation(line: 589, scope: !253)
!296 = !DILocation(line: 590, column: 21, scope: !253)
!297 = !DILocation(line: 590, scope: !253)
!298 = !DILocation(line: 598, column: 48, scope: !253)
!299 = !DILocation(line: 593, column: 29, scope: !253)
!300 = !DILocation(line: 593, scope: !253)
!301 = !DILocation(line: 594, column: 29, scope: !253)
!302 = !DILocation(line: 594, scope: !253)
!303 = !DILocation(line: 596, column: 33, scope: !253)
!304 = !DILocation(line: 596, scope: !253)
!305 = !DILocation(line: 597, column: 33, scope: !253)
!306 = !DILocation(line: 597, scope: !253)
!307 = !DILocation(line: 615, column: 13, scope: !253)
!308 = !DILocation(line: 615, scope: !253)
!309 = !DILocation(line: 616, column: 13, scope: !253)
!310 = !DILocation(line: 616, scope: !253)
!311 = !DILocation(line: 617, column: 13, scope: !253)
!312 = !DILocation(line: 617, scope: !253)
!313 = !DILocation(line: 621, column: 21, scope: !253)
!314 = !DILocation(line: 628, column: 17, scope: !253)
!315 = !DILocation(line: 628, scope: !253)
!316 = !DILocation(line: 633, column: 29, scope: !253)
!317 = !DILocation(line: 638, column: 17, scope: !253)
!318 = !DILocation(line: 638, scope: !253)
!319 = !DILocation(line: 630, column: 44, scope: !253)
!320 = !DILocation(line: 640, column: 44, scope: !253)
!321 = distinct !DISubprogram(name: "extract_type_annotation", linkageName: "extract_type_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!322 = !DILocation(line: 687, column: 5, scope: !323)
!323 = distinct !DISubprogram(name: "detect_type_from_callee", linkageName: "detect_type_from_callee", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !324)
!324 = !{!325, !326, !327, !328, !329}
!325 = !DILocalVariable(name: "field_name", scope: !323, file: !1, line: 670, type: !19)
!326 = !DILocalVariable(name: "fc", scope: !323, file: !1, line: 672, type: !19)
!327 = !DILocalVariable(name: "x", scope: !323, file: !1, line: 674, type: !19)
!328 = !DILocalVariable(name: "name", scope: !323, file: !1, line: 677, type: !19)
!329 = !DILocalVariable(name: "ch", scope: !323, file: !1, line: 679, type: !19)
!330 = !DILocation(line: 707, column: 26, scope: !321)
!331 = !DILocation(line: 709, column: 5, scope: !321)
!332 = !DILocation(line: 704, column: 24, scope: !321)
!333 = !DILocation(line: 695, column: 40, scope: !321)
!334 = !DILocation(line: 698, column: 21, scope: !321)
!335 = !DILocation(line: 702, column: 21, scope: !321)
!336 = distinct !DISubprogram(name: "apply_compound_op", linkageName: "apply_compound_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !337)
!337 = !{!338}
!338 = !DILocalVariable(name: "b", scope: !336, file: !1, line: 265, type: !19)
!339 = !DILocation(line: 265, column: 5, scope: !336)
!340 = !DILocation(line: 265, scope: !336)
!341 = !DILocation(line: 277, column: 16, scope: !336)
!342 = !DILocation(line: 279, column: 5, scope: !336)
!343 = !DILocation(line: 267, column: 31, scope: !336)
!344 = !DILocation(line: 268, column: 32, scope: !336)
!345 = !DILocation(line: 269, column: 31, scope: !336)
!346 = !DILocation(line: 270, column: 32, scope: !336)
!347 = !DILocation(line: 271, column: 34, scope: !336)
!348 = !DILocation(line: 272, column: 30, scope: !336)
!349 = !DILocation(line: 273, column: 31, scope: !336)
!350 = !DILocation(line: 274, column: 32, scope: !336)
!351 = !DILocation(line: 275, column: 30, scope: !336)
!352 = !DILocation(line: 276, column: 30, scope: !336)
!353 = !DILocation(line: 283, column: 33, scope: !105)
!354 = distinct !DISubprogram(name: "stmt_get_or_declare_fn", linkageName: "stmt_get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !355)
!355 = !{!356, !357}
!356 = !DILocalVariable(name: "existing", scope: !354, file: !1, line: 714, type: !19)
!357 = !DILocalVariable(name: "fn_ty", scope: !354, file: !1, line: 716, type: !19)
!358 = !DILocation(line: 714, column: 5, scope: !354)
!359 = !DILocation(line: 714, scope: !354)
!360 = !DILocation(line: 715, column: 24, scope: !354)
!361 = !DILocation(line: 716, column: 5, scope: !354)
!362 = !DILocation(line: 716, scope: !354)
!363 = !DILocation(line: 717, column: 5, scope: !354)
!364 = distinct !DISubprogram(name: "bitslice_insert", linkageName: "bitslice_insert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !365)
!365 = !{!366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381}
!366 = !DILocalVariable(name: "hi_val", scope: !364, file: !1, line: 725, type: !19)
!367 = !DILocalVariable(name: "lo_val", scope: !364, file: !1, line: 726, type: !19)
!368 = !DILocalVariable(name: "one", scope: !364, file: !1, line: 727, type: !19)
!369 = !DILocalVariable(name: "diff", scope: !364, file: !1, line: 728, type: !19)
!370 = !DILocalVariable(name: "width", scope: !364, file: !1, line: 729, type: !19)
!371 = !DILocalVariable(name: "c64", scope: !364, file: !1, line: 731, type: !19)
!372 = !DILocalVariable(name: "all_ones", scope: !364, file: !1, line: 732, type: !19)
!373 = !DILocalVariable(name: "is_full", scope: !364, file: !1, line: 733, type: !19)
!374 = !DILocalVariable(name: "shl", scope: !364, file: !1, line: 734, type: !19)
!375 = !DILocalVariable(name: "narrow_mask", scope: !364, file: !1, line: 735, type: !19)
!376 = !DILocalVariable(name: "mask", scope: !364, file: !1, line: 736, type: !19)
!377 = !DILocalVariable(name: "shifted_mask", scope: !364, file: !1, line: 737, type: !19)
!378 = !DILocalVariable(name: "inv_mask", scope: !364, file: !1, line: 738, type: !19)
!379 = !DILocalVariable(name: "cleared", scope: !364, file: !1, line: 739, type: !19)
!380 = !DILocalVariable(name: "masked_val", scope: !364, file: !1, line: 740, type: !19)
!381 = !DILocalVariable(name: "shifted_val", scope: !364, file: !1, line: 741, type: !19)
!382 = !DILocation(line: 725, column: 5, scope: !364)
!383 = !DILocation(line: 725, scope: !364)
!384 = !DILocation(line: 726, column: 5, scope: !364)
!385 = !DILocation(line: 726, scope: !364)
!386 = !DILocation(line: 727, column: 5, scope: !364)
!387 = !DILocation(line: 727, scope: !364)
!388 = !DILocation(line: 728, column: 5, scope: !364)
!389 = !DILocation(line: 728, scope: !364)
!390 = !DILocation(line: 729, column: 5, scope: !364)
!391 = !DILocation(line: 729, scope: !364)
!392 = !DILocation(line: 731, column: 5, scope: !364)
!393 = !DILocation(line: 731, scope: !364)
!394 = !DILocation(line: 732, column: 5, scope: !364)
!395 = !DILocation(line: 732, scope: !364)
!396 = !DILocation(line: 733, column: 5, scope: !364)
!397 = !DILocation(line: 733, scope: !364)
!398 = !DILocation(line: 734, column: 5, scope: !364)
!399 = !DILocation(line: 734, scope: !364)
!400 = !DILocation(line: 735, column: 5, scope: !364)
!401 = !DILocation(line: 735, scope: !364)
!402 = !DILocation(line: 736, column: 5, scope: !364)
!403 = !DILocation(line: 736, scope: !364)
!404 = !DILocation(line: 737, column: 5, scope: !364)
!405 = !DILocation(line: 737, scope: !364)
!406 = !DILocation(line: 738, column: 5, scope: !364)
!407 = !DILocation(line: 738, scope: !364)
!408 = !DILocation(line: 739, column: 5, scope: !364)
!409 = !DILocation(line: 739, scope: !364)
!410 = !DILocation(line: 740, column: 5, scope: !364)
!411 = !DILocation(line: 740, scope: !364)
!412 = !DILocation(line: 741, column: 5, scope: !364)
!413 = !DILocation(line: 741, scope: !364)
!414 = !DILocation(line: 742, column: 5, scope: !364)
!415 = !DILocation(line: 555, column: 16, scope: !272)
!416 = !DILocation(line: 547, column: 36, scope: !272)
!417 = !DILocation(line: 548, column: 32, scope: !272)
!418 = !DILocation(line: 549, column: 30, scope: !272)
!419 = !DILocation(line: 552, column: 13, scope: !272)
!420 = !DILocation(line: 552, scope: !272)
!421 = !DILocation(line: 553, column: 13, scope: !272)
!422 = !DILocation(line: 663, column: 5, scope: !423)
!423 = distinct !DISubprogram(name: "is_string_method", linkageName: "is_string_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!424 = !DILocation(line: 680, column: 48, scope: !323)
!425 = !DILocation(line: 670, column: 13, scope: !323)
!426 = !DILocation(line: 670, scope: !323)
!427 = !DILocation(line: 672, column: 13, scope: !323)
!428 = !DILocation(line: 672, scope: !323)
!429 = !DILocation(line: 673, column: 27, scope: !323)
!430 = !DILocation(line: 674, column: 13, scope: !323)
!431 = !DILocation(line: 674, scope: !323)
!432 = !DILocation(line: 677, column: 21, scope: !323)
!433 = !DILocation(line: 677, scope: !323)
!434 = !DILocation(line: 679, column: 21, scope: !323)
!435 = !DILocation(line: 679, scope: !323)
!436 = !DILocation(line: 657, column: 26, scope: !423)
!437 = !DILocation(line: 658, column: 25, scope: !423)
!438 = !DILocation(line: 659, column: 29, scope: !423)
!439 = !DILocation(line: 660, column: 29, scope: !423)
!440 = !DILocation(line: 661, column: 28, scope: !423)
!441 = !DILocation(line: 662, column: 27, scope: !423)

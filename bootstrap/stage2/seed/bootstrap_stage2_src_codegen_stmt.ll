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
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"addaug\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"subaug\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mulaug\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"divaug\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remaug\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"andaug\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"oraug\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xoraug\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shlaug\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shraug\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcur\00" }>
@.vstr.27 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"compound assignment on cross-module struct field '\00" }>
@.vstr.28 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"' is not supported (rebind into a typed local first)\00" }>
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xm.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.33 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"field assignment not supported in stackless pre-stack mode\00" }>
@.vstr.34 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"cannot assign to register-only variable after __vela_enable_stack()\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cur\00" }>
@.vstr.36 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"undefined variable in assignment: (variable not found)\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"cannot resolve struct type for assignment target '\00" }>
@.vstr.39 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"' (annotate the binding or fix codegen type recovery)\00" }>
@.vstr.40 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unknown field '\00" }>
@.vstr.41 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"' on assignment target\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"nested field assignment '<expr>.\00" }>
@.vstr.44 = internal constant <{ i64, [85 x i8] }> <{ i64 84, [85 x i8] c" = ...': cannot resolve struct type of receiver chain (annotate intermediate locals)\00" }>
@.vstr.45 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"nested field assignment: unknown field '\00" }>
@.vstr.46 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"' on inferred receiver type\00" }>
@.vstr.47 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c"compound assignment (+=, -=, etc.) not supported on bit-slice targets\00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.cur\00" }>
@.vstr.49 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"bit-slice assignment requires a variable on the left-hand side\00" }>
@.vstr.50 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ret.ptr0\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.66 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.67 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.70 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.72 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.77 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.78 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.79 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.80 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.81 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"substr\00" }>
@.vstr.82 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.83 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.84 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.85 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.86 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.87 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.88 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.diff\00" }>
@.vstr.89 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.width\00" }>
@.vstr.90 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.full\00" }>
@.vstr.91 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bsi.shl\00" }>
@.vstr.92 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.nmask\00" }>
@.vstr.93 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.mask\00" }>
@.vstr.94 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.smask\00" }>
@.vstr.95 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bsi.inv\00" }>
@.vstr.96 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.clear\00" }>
@.vstr.97 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.vmask\00" }>
@.vstr.98 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.vshl\00" }>
@.vstr.99 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bsi.insert\00" }>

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

declare ptr @extract_list_elem_type_annotation(ptr)

declare void @set_sym_list_elem_type(ptr, ptr, ptr)

declare ptr @infer_index_elem_type(ptr, ptr)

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

declare ptr @Stmt.VarDecl(i64)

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
  %val = alloca i64, align 8, !dbg !28
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !28
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !28
  %call2 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !28
  %call3 = call i64 @LLVMConstInt(i64 %call2, i64 0, i64 0), !dbg !28
  store i64 %call3, ptr %val, align 8, !dbg !28
    #dbg_declare(ptr %val, !18, !DIExpression(), !29)
  %s4 = load i64, ptr %s, align 8, !dbg !28
  %xm.ptr = inttoptr i64 %s4 to ptr, !dbg !28
  %fget = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !28
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %fget, 255, !dbg !28
  %tag.val = call i64 @Option.Some(), !dbg !28
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %type_name91 = alloca ptr, align 8, !dbg !31
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %type_name91, align 8, !dbg !31
    #dbg_declare(ptr %type_name91, !23, !DIExpression(), !32)
  %s92 = load i64, ptr %s, align 8, !dbg !31
  %xm.ptr93 = inttoptr i64 %s92 to ptr, !dbg !31
  %fget94 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr93), !dbg !31
  %match.res95 = alloca i64, align 8, !dbg !31
  store i64 0, ptr %match.res95, align 8, !dbg !31
  %tag96 = and i64 %fget94, 255, !dbg !31
  %tag.val99 = call i64 @Option.Some(), !dbg !31
  %match.cmp100 = icmp eq i64 %tag96, %tag.val99, !dbg !31
  br i1 %match.cmp100, label %match.arm98, label %match.next101, !dbg !31

match.end:                                        ; preds = %match.arm13, %match.next, %merge12
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  %type_name = alloca ptr, align 8, !dbg !34
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !34
    #dbg_declare(ptr %type_name, !21, !DIExpression(), !35)
  %s16 = load i64, ptr %s, align 8, !dbg !34
  %xm.ptr17 = inttoptr i64 %s16 to ptr, !dbg !34
  %fget18 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr17), !dbg !34
  %match.res19 = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res19, align 8, !dbg !34
  %tag20 = and i64 %fget18, 255, !dbg !34
  %tag.val23 = call i64 @Option.Some(), !dbg !34
  %match.cmp24 = icmp eq i64 %tag20, %tag.val23, !dbg !34
  br i1 %match.cmp24, label %match.arm22, label %match.next25, !dbg !34

match.arm:                                        ; preds = %then
  %payload = ashr i64 %fget, 8, !dbg !28
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !36
  %call6 = call i64 @codegen_expr(i64 %ctx5, i64 %payload), !dbg !36
  %init_val = alloca i64, align 8, !dbg !36
  store i64 %call6, ptr %init_val, align 8, !dbg !36
    #dbg_declare(ptr %init_val, !20, !DIExpression(), !37)
  %ne7 = icmp ne i64 %call6, 0, !dbg !36
  %ne.i648 = zext i1 %ne7 to i64, !dbg !36
  %cond9 = trunc i64 %ne.i648 to i1, !dbg !36
  br i1 %cond9, label %then10, label %else11, !dbg !36

match.next:                                       ; preds = %then
  %tag.val14 = call i64 @Option.None(), !dbg !33
  %match.cmp15 = icmp eq i64 %tag, %tag.val14, !dbg !33
  br i1 %match.cmp15, label %match.arm13, label %match.end, !dbg !33

then10:                                           ; preds = %match.arm
  store i64 %call6, ptr %val, align 8, !dbg !33
  br label %merge12, !dbg !33

else11:                                           ; preds = %match.arm
  br label %merge12, !dbg !33

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call6, %then10 ], [ 0, %else11 ], !dbg !33
  store i64 %ifval, ptr %match.res, align 8, !dbg !33
  br label %match.end, !dbg !33

match.arm13:                                      ; preds = %match.next
  br label %match.end, !dbg !33

match.end21:                                      ; preds = %match.arm31, %match.next25, %match.arm22
  %match.val34 = load i64, ptr %match.res19, align 8, !dbg !38
  %type_name35 = load ptr, ptr %type_name, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %type_name35 to i64, !dbg !38
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !38
  %cond36 = trunc i64 %streq to i1, !dbg !38
  br i1 %cond36, label %then37, label %else38, !dbg !38

match.arm22:                                      ; preds = %match.end
  %payload26 = ashr i64 %fget18, 8, !dbg !34
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !38
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !38
  %a.ptr29 = inttoptr i64 %payload26 to ptr, !dbg !38
  %call30 = call ptr @detect_expr_type(ptr %a.ptr28, ptr %a.ptr29), !dbg !38
  %r.nat = ptrtoint ptr %call30 to i64, !dbg !38
  store i64 %r.nat, ptr %type_name, align 8, !dbg !38
  store i64 %r.nat, ptr %match.res19, align 8, !dbg !38
  br label %match.end21, !dbg !38

match.next25:                                     ; preds = %match.end
  %tag.val32 = call i64 @Option.None(), !dbg !38
  %match.cmp33 = icmp eq i64 %tag20, %tag.val32, !dbg !38
  br i1 %match.cmp33, label %match.arm31, label %match.end21, !dbg !38

match.arm31:                                      ; preds = %match.next25
  br label %match.end21, !dbg !38

then37:                                           ; preds = %match.end21
  %s40 = load i64, ptr %s, align 8, !dbg !39
  %xm.ptr41 = inttoptr i64 %s40 to ptr, !dbg !39
  %fget42 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr41), !dbg !39
  %a.ptr43 = inttoptr i64 %fget42 to ptr, !dbg !39
  %call44 = call ptr @extract_type_annotation(ptr %a.ptr43), !dbg !39
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !39
  store i64 %r.nat45, ptr %type_name, align 8, !dbg !39
  br label %merge39, !dbg !39

else38:                                           ; preds = %match.end21
  br label %merge39, !dbg !39

merge39:                                          ; preds = %else38, %then37
  %ifval46 = phi i64 [ %r.nat45, %then37 ], [ 0, %else38 ], !dbg !39
  %type_name47 = load ptr, ptr %type_name, align 8, !dbg !39
  %v.i6448 = ptrtoint ptr %type_name47 to i64, !dbg !39
  %streq49 = call i64 @str_eq(i64 %v.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !39
  %strne.cmp = icmp eq i64 %streq49, 0, !dbg !39
  %strne = zext i1 %strne.cmp to i64, !dbg !39
  %cond50 = trunc i64 %strne to i1, !dbg !39
  br i1 %cond50, label %then51, label %else52, !dbg !39

then51:                                           ; preds = %merge39
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !39
  %s55 = load i64, ptr %s, align 8, !dbg !39
  %xm.ptr56 = inttoptr i64 %s55 to ptr, !dbg !39
  %fget57 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr56), !dbg !39
  %val58 = load i64, ptr %val, align 8, !dbg !39
  %type_name59 = load ptr, ptr %type_name, align 8, !dbg !39
  %v.i6460 = ptrtoint ptr %type_name59 to i64, !dbg !39
  %call61 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx54, i64 %fget57, i64 %val58, i64 0, i64 %v.i6460), !dbg !39
  br label %merge53, !dbg !39

else52:                                           ; preds = %merge39
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !39
  %s63 = load i64, ptr %s, align 8, !dbg !39
  %xm.ptr64 = inttoptr i64 %s63 to ptr, !dbg !39
  %fget65 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr64), !dbg !39
  %val66 = load i64, ptr %val, align 8, !dbg !39
  %call67 = call i64 @CodegenCtx.define_sym(i64 %ctx62, i64 %fget65, i64 %val66, i64 0), !dbg !39
  br label %merge53, !dbg !39

merge53:                                          ; preds = %else52, %then51
  %ifval68 = phi i64 [ %call61, %then51 ], [ %call67, %else52 ], !dbg !39
  %s69 = load i64, ptr %s, align 8, !dbg !40
  %xm.ptr70 = inttoptr i64 %s69 to ptr, !dbg !40
  %fget71 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr70), !dbg !40
  %a.ptr72 = inttoptr i64 %fget71 to ptr, !dbg !40
  %call73 = call ptr @extract_list_elem_type_annotation(ptr %a.ptr72), !dbg !40
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !40
  %stk_elem_t = alloca i64, align 8, !dbg !40
  store i64 %r.nat74, ptr %stk_elem_t, align 8, !dbg !40
    #dbg_declare(ptr %stk_elem_t, !22, !DIExpression(), !41)
  %streq75 = call i64 @str_eq(i64 %r.nat74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !40
  %strne.cmp76 = icmp eq i64 %streq75, 0, !dbg !40
  %strne77 = zext i1 %strne.cmp76 to i64, !dbg !40
  %cond78 = trunc i64 %strne77 to i1, !dbg !40
  br i1 %cond78, label %then79, label %else80, !dbg !40

then79:                                           ; preds = %merge53
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !40
  %s83 = load i64, ptr %s, align 8, !dbg !40
  %xm.ptr84 = inttoptr i64 %s83 to ptr, !dbg !40
  %fget85 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr84), !dbg !40
  %a.ptr86 = inttoptr i64 %ctx82 to ptr, !dbg !40
  %a.ptr87 = inttoptr i64 %fget85 to ptr, !dbg !40
  %a.ptr88 = inttoptr i64 %r.nat74 to ptr, !dbg !40
  call void @set_sym_list_elem_type(ptr %a.ptr86, ptr %a.ptr87, ptr %a.ptr88), !dbg !40
  br label %merge81, !dbg !40

else80:                                           ; preds = %merge53
  br label %merge81, !dbg !40

merge81:                                          ; preds = %else80, %then79
  %ifval89 = phi i64 [ 0, %then79 ], [ 0, %else80 ], !dbg !40
  %val90 = load i64, ptr %val, align 8, !dbg !30
  ret i64 %val90, !dbg !30

match.end97:                                      ; preds = %match.arm108, %match.next101, %match.arm98
  %match.val111 = load i64, ptr %match.res95, align 8, !dbg !42
  %type_name112 = load ptr, ptr %type_name91, align 8, !dbg !42
  %v.i64113 = ptrtoint ptr %type_name112 to i64, !dbg !42
  %streq114 = call i64 @str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !42
  %cond115 = trunc i64 %streq114 to i1, !dbg !42
  br i1 %cond115, label %then116, label %else117, !dbg !42

match.arm98:                                      ; preds = %merge
  %payload102 = ashr i64 %fget94, 8, !dbg !31
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !42
  %a.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !42
  %a.ptr105 = inttoptr i64 %payload102 to ptr, !dbg !42
  %call106 = call ptr @detect_expr_type(ptr %a.ptr104, ptr %a.ptr105), !dbg !42
  %r.nat107 = ptrtoint ptr %call106 to i64, !dbg !42
  store i64 %r.nat107, ptr %type_name91, align 8, !dbg !42
  store i64 %r.nat107, ptr %match.res95, align 8, !dbg !42
  br label %match.end97, !dbg !42

match.next101:                                    ; preds = %merge
  %tag.val109 = call i64 @Option.None(), !dbg !42
  %match.cmp110 = icmp eq i64 %tag96, %tag.val109, !dbg !42
  br i1 %match.cmp110, label %match.arm108, label %match.end97, !dbg !42

match.arm108:                                     ; preds = %match.next101
  br label %match.end97, !dbg !42

then116:                                          ; preds = %match.end97
  %s119 = load i64, ptr %s, align 8, !dbg !43
  %xm.ptr120 = inttoptr i64 %s119 to ptr, !dbg !43
  %fget121 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr120), !dbg !43
  %a.ptr122 = inttoptr i64 %fget121 to ptr, !dbg !43
  %call123 = call ptr @extract_type_annotation(ptr %a.ptr122), !dbg !43
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !43
  store i64 %r.nat124, ptr %type_name91, align 8, !dbg !43
  br label %merge118, !dbg !43

else117:                                          ; preds = %match.end97
  br label %merge118, !dbg !43

merge118:                                         ; preds = %else117, %then116
  %ifval125 = phi i64 [ %r.nat124, %then116 ], [ 0, %else117 ], !dbg !43
  %alloca = alloca i64, align 8, !dbg !44
  store i64 0, ptr %alloca, align 8, !dbg !44
    #dbg_declare(ptr %alloca, !24, !DIExpression(), !45)
  %call126 = call i64 @abi_is_typed(), !dbg !44
  %ne127 = icmp ne i64 %call126, 0, !dbg !44
  %ne.i64128 = zext i1 %ne127 to i64, !dbg !44
  %and.l = trunc i64 %ne.i64128 to i1, !dbg !44
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !44

and.rhs:                                          ; preds = %merge118
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !44
  %type_name130 = load ptr, ptr %type_name91, align 8, !dbg !44
  %v.i64131 = ptrtoint ptr %type_name130 to i64, !dbg !44
  %call132 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx129, i64 %v.i64131), !dbg !44
  %ne133 = icmp ne i64 %call132, 0, !dbg !44
  %ne.i64134 = zext i1 %ne133 to i64, !dbg !44
  %or.l = trunc i64 %ne.i64134 to i1, !dbg !44
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !44

and.merge:                                        ; preds = %or.merge143, %merge118
  %and = phi i64 [ 0, %merge118 ], [ %or147, %or.merge143 ], !dbg !44
  %cond148 = trunc i64 %and to i1, !dbg !44
  br i1 %cond148, label %then149, label %else150, !dbg !44

or.rhs:                                           ; preds = %and.rhs
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !44
  %type_name136 = load ptr, ptr %type_name91, align 8, !dbg !44
  %v.i64137 = ptrtoint ptr %type_name136 to i64, !dbg !44
  %call138 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx135, i64 %v.i64137), !dbg !44
  %ne139 = icmp ne i64 %call138, 0, !dbg !44
  %ne.i64140 = zext i1 %ne139 to i64, !dbg !44
  br label %or.merge, !dbg !44

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %ne.i64140, %or.rhs ], !dbg !44
  %or.l141 = trunc i64 %or to i1, !dbg !44
  br i1 %or.l141, label %or.merge143, label %or.rhs142, !dbg !44

or.rhs142:                                        ; preds = %or.merge
  %type_name144 = load ptr, ptr %type_name91, align 8, !dbg !44
  %v.i64145 = ptrtoint ptr %type_name144 to i64, !dbg !44
  %streq146 = call i64 @str_eq(i64 %v.i64145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !44
  br label %or.merge143, !dbg !44

or.merge143:                                      ; preds = %or.rhs142, %or.merge
  %or147 = phi i64 [ 1, %or.merge ], [ %streq146, %or.rhs142 ], !dbg !44
  %and.r = trunc i64 %or147 to i1, !dbg !44
  br label %and.merge, !dbg !44

then149:                                          ; preds = %and.merge
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !46
  %fget154 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr153), !dbg !46
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !46
  %fget157 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr156), !dbg !46
  %s158 = load i64, ptr %s, align 8, !dbg !46
  %xm.ptr159 = inttoptr i64 %s158 to ptr, !dbg !46
  %fget160 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr159), !dbg !46
  %a.ptr161 = inttoptr i64 %fget160 to ptr, !dbg !46
  %call162 = call i64 @LLVMBuildAlloca(i64 %fget154, i64 %fget157, ptr %a.ptr161), !dbg !46
  store i64 %call162, ptr %alloca, align 8, !dbg !46
  br label %merge151, !dbg !46

else150:                                          ; preds = %and.merge
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !47
  %xm.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !47
  %fget165 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr164), !dbg !47
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !47
  %a.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !47
  %call168 = call i64 @codegen_target_ty_size(ptr %a.ptr167), !dbg !47
  %s169 = load i64, ptr %s, align 8, !dbg !47
  %xm.ptr170 = inttoptr i64 %s169 to ptr, !dbg !47
  %fget171 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr170), !dbg !47
  %a.ptr172 = inttoptr i64 %fget171 to ptr, !dbg !47
  %call173 = call i64 @LLVMBuildAlloca(i64 %fget165, i64 %call168, ptr %a.ptr172), !dbg !47
  store i64 %call173, ptr %alloca, align 8, !dbg !47
  br label %merge151, !dbg !47

merge151:                                         ; preds = %else150, %then149
  %ifval174 = phi i64 [ %call162, %then149 ], [ %call173, %else150 ], !dbg !47
  %call175 = call i64 @abi_is_typed(), !dbg !48
  %ne176 = icmp ne i64 %call175, 0, !dbg !48
  %ne.i64177 = zext i1 %ne176 to i64, !dbg !48
  %and.l178 = trunc i64 %ne.i64177 to i1, !dbg !48
  br i1 %and.l178, label %and.rhs179, label %and.merge180, !dbg !48

and.rhs179:                                       ; preds = %merge151
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !48
  %type_name182 = load ptr, ptr %type_name91, align 8, !dbg !48
  %v.i64183 = ptrtoint ptr %type_name182 to i64, !dbg !48
  %call184 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx181, i64 %v.i64183), !dbg !48
  %ne185 = icmp ne i64 %call184, 0, !dbg !48
  %ne.i64186 = zext i1 %ne185 to i64, !dbg !48
  %or.l187 = trunc i64 %ne.i64186 to i1, !dbg !48
  br i1 %or.l187, label %or.merge189, label %or.rhs188, !dbg !48

and.merge180:                                     ; preds = %or.merge199, %merge151
  %and205 = phi i64 [ 0, %merge151 ], [ %or203, %or.merge199 ], !dbg !48
  %is_struct_alloca = alloca i64, align 8, !dbg !48
  store i64 %and205, ptr %is_struct_alloca, align 8, !dbg !48
    #dbg_declare(ptr %is_struct_alloca, !25, !DIExpression(), !49)
  %s206 = load i64, ptr %s, align 8, !dbg !48
  %xm.ptr207 = inttoptr i64 %s206 to ptr, !dbg !48
  %fget208 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr207), !dbg !48
  %match.res209 = alloca i64, align 8, !dbg !48
  store i64 0, ptr %match.res209, align 8, !dbg !48
  %tag210 = and i64 %fget208, 255, !dbg !48
  %tag.val213 = call i64 @Option.Some(), !dbg !48
  %match.cmp214 = icmp eq i64 %tag210, %tag.val213, !dbg !48
  br i1 %match.cmp214, label %match.arm212, label %match.next215, !dbg !48

or.rhs188:                                        ; preds = %and.rhs179
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !48
  %type_name191 = load ptr, ptr %type_name91, align 8, !dbg !48
  %v.i64192 = ptrtoint ptr %type_name191 to i64, !dbg !48
  %call193 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx190, i64 %v.i64192), !dbg !48
  %ne194 = icmp ne i64 %call193, 0, !dbg !48
  %ne.i64195 = zext i1 %ne194 to i64, !dbg !48
  br label %or.merge189, !dbg !48

or.merge189:                                      ; preds = %or.rhs188, %and.rhs179
  %or196 = phi i64 [ 1, %and.rhs179 ], [ %ne.i64195, %or.rhs188 ], !dbg !48
  %or.l197 = trunc i64 %or196 to i1, !dbg !48
  br i1 %or.l197, label %or.merge199, label %or.rhs198, !dbg !48

or.rhs198:                                        ; preds = %or.merge189
  %type_name200 = load ptr, ptr %type_name91, align 8, !dbg !48
  %v.i64201 = ptrtoint ptr %type_name200 to i64, !dbg !48
  %streq202 = call i64 @str_eq(i64 %v.i64201, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !48
  br label %or.merge199, !dbg !48

or.merge199:                                      ; preds = %or.rhs198, %or.merge189
  %or203 = phi i64 [ 1, %or.merge189 ], [ %streq202, %or.rhs198 ], !dbg !48
  %and.r204 = trunc i64 %or203 to i1, !dbg !48
  br label %and.merge180, !dbg !48

match.end211:                                     ; preds = %merge261, %match.next215, %merge225
  %match.val281 = load i64, ptr %match.res209, align 8, !dbg !50
  %type_name282 = load ptr, ptr %type_name91, align 8, !dbg !50
  %v.i64283 = ptrtoint ptr %type_name282 to i64, !dbg !50
  %streq284 = call i64 @str_eq(i64 %v.i64283, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !50
  %strne.cmp285 = icmp eq i64 %streq284, 0, !dbg !50
  %strne286 = zext i1 %strne.cmp285 to i64, !dbg !50
  %cond287 = trunc i64 %strne286 to i1, !dbg !50
  br i1 %cond287, label %then288, label %else289, !dbg !50

match.arm212:                                     ; preds = %and.merge180
  %payload216 = ashr i64 %fget208, 8, !dbg !48
  %ctx217 = load i64, ptr %ctx, align 8, !dbg !50
  %call218 = call i64 @codegen_expr(i64 %ctx217, i64 %payload216), !dbg !50
  %init_val219 = alloca i64, align 8, !dbg !50
  store i64 %call218, ptr %init_val219, align 8, !dbg !50
    #dbg_declare(ptr %init_val219, !26, !DIExpression(), !51)
  %ne220 = icmp ne i64 %call218, 0, !dbg !50
  %ne.i64221 = zext i1 %ne220 to i64, !dbg !50
  %cond222 = trunc i64 %ne.i64221 to i1, !dbg !50
  br i1 %cond222, label %then223, label %else224, !dbg !50

match.next215:                                    ; preds = %and.merge180
  %tag.val256 = call i64 @Option.None(), !dbg !50
  %match.cmp257 = icmp eq i64 %tag210, %tag.val256, !dbg !50
  br i1 %match.cmp257, label %match.arm255, label %match.end211, !dbg !50

then223:                                          ; preds = %match.arm212
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !50
  %fget228 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr227), !dbg !50
  %alloca229 = load i64, ptr %alloca, align 8, !dbg !50
  %call230 = call i64 @LLVMBuildStore(i64 %fget228, i64 %call218, i64 %alloca229), !dbg !50
  br label %merge225, !dbg !50

else224:                                          ; preds = %match.arm212
  %cond231 = trunc i64 %and205 to i1, !dbg !50
  br i1 %cond231, label %then232, label %else233, !dbg !50

merge225:                                         ; preds = %merge234, %then223
  %ifval254 = phi i64 [ %call230, %then223 ], [ %ifval253, %merge234 ], !dbg !50
  store i64 %ifval254, ptr %match.res209, align 8, !dbg !50
  br label %match.end211, !dbg !50

then232:                                          ; preds = %else224
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !50
  %fget237 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr236), !dbg !50
  %ctx238 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr239 = inttoptr i64 %ctx238 to ptr, !dbg !50
  %fget240 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr239), !dbg !50
  %call241 = call i64 @LLVMConstNull(i64 %fget240), !dbg !50
  %alloca242 = load i64, ptr %alloca, align 8, !dbg !50
  %call243 = call i64 @LLVMBuildStore(i64 %fget237, i64 %call241, i64 %alloca242), !dbg !50
  br label %merge234, !dbg !50

else233:                                          ; preds = %else224
  %ctx244 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr245 = inttoptr i64 %ctx244 to ptr, !dbg !50
  %fget246 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr245), !dbg !50
  %ctx247 = load i64, ptr %ctx, align 8, !dbg !50
  %a.ptr248 = inttoptr i64 %ctx247 to ptr, !dbg !50
  %call249 = call i64 @codegen_target_ty_size(ptr %a.ptr248), !dbg !50
  %call250 = call i64 @LLVMConstInt(i64 %call249, i64 0, i64 0), !dbg !50
  %alloca251 = load i64, ptr %alloca, align 8, !dbg !50
  %call252 = call i64 @LLVMBuildStore(i64 %fget246, i64 %call250, i64 %alloca251), !dbg !50
  br label %merge234, !dbg !50

merge234:                                         ; preds = %else233, %then232
  %ifval253 = phi i64 [ %call243, %then232 ], [ %call252, %else233 ], !dbg !50
  br label %merge225, !dbg !50

match.arm255:                                     ; preds = %match.next215
  %cond258 = trunc i64 %and205 to i1, !dbg !50
  br i1 %cond258, label %then259, label %else260, !dbg !50

then259:                                          ; preds = %match.arm255
  %ctx262 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr263 = inttoptr i64 %ctx262 to ptr, !dbg !50
  %fget264 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr263), !dbg !50
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr266 = inttoptr i64 %ctx265 to ptr, !dbg !50
  %fget267 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr266), !dbg !50
  %call268 = call i64 @LLVMConstNull(i64 %fget267), !dbg !50
  %alloca269 = load i64, ptr %alloca, align 8, !dbg !50
  %call270 = call i64 @LLVMBuildStore(i64 %fget264, i64 %call268, i64 %alloca269), !dbg !50
  br label %merge261, !dbg !50

else260:                                          ; preds = %match.arm255
  %ctx271 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr272 = inttoptr i64 %ctx271 to ptr, !dbg !50
  %fget273 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr272), !dbg !50
  %ctx274 = load i64, ptr %ctx, align 8, !dbg !50
  %a.ptr275 = inttoptr i64 %ctx274 to ptr, !dbg !50
  %call276 = call i64 @codegen_target_ty_size(ptr %a.ptr275), !dbg !50
  %call277 = call i64 @LLVMConstInt(i64 %call276, i64 0, i64 0), !dbg !50
  %alloca278 = load i64, ptr %alloca, align 8, !dbg !50
  %call279 = call i64 @LLVMBuildStore(i64 %fget273, i64 %call277, i64 %alloca278), !dbg !50
  br label %merge261, !dbg !50

merge261:                                         ; preds = %else260, %then259
  %ifval280 = phi i64 [ %call270, %then259 ], [ %call279, %else260 ], !dbg !50
  store i64 %ifval280, ptr %match.res209, align 8, !dbg !50
  br label %match.end211, !dbg !50

then288:                                          ; preds = %match.end211
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !50
  %s292 = load i64, ptr %s, align 8, !dbg !50
  %xm.ptr293 = inttoptr i64 %s292 to ptr, !dbg !50
  %fget294 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr293), !dbg !50
  %alloca295 = load i64, ptr %alloca, align 8, !dbg !50
  %type_name296 = load ptr, ptr %type_name91, align 8, !dbg !50
  %v.i64297 = ptrtoint ptr %type_name296 to i64, !dbg !50
  %call298 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx291, i64 %fget294, i64 %alloca295, i64 1, i64 %v.i64297), !dbg !50
  br label %merge290, !dbg !50

else289:                                          ; preds = %match.end211
  %ctx299 = load i64, ptr %ctx, align 8, !dbg !50
  %s300 = load i64, ptr %s, align 8, !dbg !50
  %xm.ptr301 = inttoptr i64 %s300 to ptr, !dbg !50
  %fget302 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr301), !dbg !50
  %alloca303 = load i64, ptr %alloca, align 8, !dbg !50
  %call304 = call i64 @CodegenCtx.define_sym(i64 %ctx299, i64 %fget302, i64 %alloca303, i64 1), !dbg !50
  br label %merge290, !dbg !50

merge290:                                         ; preds = %else289, %then288
  %ifval305 = phi i64 [ %call298, %then288 ], [ %call304, %else289 ], !dbg !50
  %s306 = load i64, ptr %s, align 8, !dbg !52
  %xm.ptr307 = inttoptr i64 %s306 to ptr, !dbg !52
  %fget308 = call i64 @VarDeclStmt.__field_get_type_expr(ptr %xm.ptr307), !dbg !52
  %a.ptr309 = inttoptr i64 %fget308 to ptr, !dbg !52
  %call310 = call ptr @extract_list_elem_type_annotation(ptr %a.ptr309), !dbg !52
  %r.nat311 = ptrtoint ptr %call310 to i64, !dbg !52
  %var_elem_t = alloca i64, align 8, !dbg !52
  store i64 %r.nat311, ptr %var_elem_t, align 8, !dbg !52
    #dbg_declare(ptr %var_elem_t, !27, !DIExpression(), !53)
  %streq312 = call i64 @str_eq(i64 %r.nat311, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !52
  %strne.cmp313 = icmp eq i64 %streq312, 0, !dbg !52
  %strne314 = zext i1 %strne.cmp313 to i64, !dbg !52
  %cond315 = trunc i64 %strne314 to i1, !dbg !52
  br i1 %cond315, label %then316, label %else317, !dbg !52

then316:                                          ; preds = %merge290
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !52
  %s320 = load i64, ptr %s, align 8, !dbg !52
  %xm.ptr321 = inttoptr i64 %s320 to ptr, !dbg !52
  %fget322 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr321), !dbg !52
  %a.ptr323 = inttoptr i64 %ctx319 to ptr, !dbg !52
  %a.ptr324 = inttoptr i64 %fget322 to ptr, !dbg !52
  %a.ptr325 = inttoptr i64 %r.nat311 to ptr, !dbg !52
  call void @set_sym_list_elem_type(ptr %a.ptr323, ptr %a.ptr324, ptr %a.ptr325), !dbg !52
  br label %merge318, !dbg !52

else317:                                          ; preds = %merge290
  br label %merge318, !dbg !52

merge318:                                         ; preds = %else317, %then316
  %ifval326 = phi i64 [ 0, %then316 ], [ 0, %else317 ], !dbg !52
  %ctx327 = load i64, ptr %ctx, align 8, !dbg !52
  %s328 = load i64, ptr %s, align 8, !dbg !52
  %xm.ptr329 = inttoptr i64 %s328 to ptr, !dbg !52
  %fget330 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr329), !dbg !52
  %alloca331 = load i64, ptr %alloca, align 8, !dbg !52
  %s332 = load i64, ptr %s, align 8, !dbg !52
  %xm.ptr333 = inttoptr i64 %s332 to ptr, !dbg !52
  %fget334 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr333), !dbg !52
  %call335 = call i64 @pos_line(i64 %fget334), !dbg !52
  %call336 = call i64 @CodegenCtx.emit_var_debug(i64 %ctx327, i64 %fget330, i64 %alloca331, i64 %call335), !dbg !52
  %alloca337 = load i64, ptr %alloca, align 8, !dbg !54
  ret i64 %alloca337, !dbg !54
}

declare ptr @Stmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

define internal i64 @codegen_const_decl(ptr %0, ptr %1) !dbg !55 {
entry:
  %ctx = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %ctx, align 8, !dbg !54
  %s = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %s, align 8, !dbg !54
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !61
  %s2 = load i64, ptr %s, align 8, !dbg !61
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !61
  %fget = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !61
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !61
  %val = alloca i64, align 8, !dbg !61
  store i64 %call, ptr %val, align 8, !dbg !61
    #dbg_declare(ptr %val, !57, !DIExpression(), !62)
  %type_name = alloca ptr, align 8, !dbg !63
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !63
  %s4 = load i64, ptr %s, align 8, !dbg !63
  %xm.ptr5 = inttoptr i64 %s4 to ptr, !dbg !63
  %fget6 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr5), !dbg !63
  %a.ptr = inttoptr i64 %ctx3 to ptr, !dbg !63
  %a.ptr7 = inttoptr i64 %fget6 to ptr, !dbg !63
  %call8 = call ptr @detect_expr_type(ptr %a.ptr, ptr %a.ptr7), !dbg !63
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !63
  store i64 %r.nat, ptr %type_name, align 8, !dbg !63
    #dbg_declare(ptr %type_name, !58, !DIExpression(), !64)
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %type_name9 to i64, !dbg !63
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !63
  %cond = trunc i64 %streq to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %s10 = load i64, ptr %s, align 8, !dbg !65
  %xm.ptr11 = inttoptr i64 %s10 to ptr, !dbg !65
  %fget12 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr11), !dbg !65
  %a.ptr13 = inttoptr i64 %fget12 to ptr, !dbg !65
  %call14 = call ptr @extract_type_annotation(ptr %a.ptr13), !dbg !65
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !65
  store i64 %r.nat15, ptr %type_name, align 8, !dbg !65
  br label %merge, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat15, %then ], [ 0, %else ], !dbg !65
  %type_name16 = load ptr, ptr %type_name, align 8, !dbg !65
  %v.i6417 = ptrtoint ptr %type_name16 to i64, !dbg !65
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !65
  %strne.cmp = icmp eq i64 %streq18, 0, !dbg !65
  %strne = zext i1 %strne.cmp to i64, !dbg !65
  %cond19 = trunc i64 %strne to i1, !dbg !65
  br i1 %cond19, label %then20, label %else21, !dbg !65

then20:                                           ; preds = %merge
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !65
  %s24 = load i64, ptr %s, align 8, !dbg !65
  %xm.ptr25 = inttoptr i64 %s24 to ptr, !dbg !65
  %fget26 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr25), !dbg !65
  %type_name27 = load ptr, ptr %type_name, align 8, !dbg !65
  %v.i6428 = ptrtoint ptr %type_name27 to i64, !dbg !65
  %call29 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx23, i64 %fget26, i64 %call, i64 0, i64 %v.i6428), !dbg !65
  br label %merge22, !dbg !65

else21:                                           ; preds = %merge
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !65
  %s31 = load i64, ptr %s, align 8, !dbg !65
  %xm.ptr32 = inttoptr i64 %s31 to ptr, !dbg !65
  %fget33 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr32), !dbg !65
  %call34 = call i64 @CodegenCtx.define_sym(i64 %ctx30, i64 %fget33, i64 %call, i64 0), !dbg !65
  br label %merge22, !dbg !65

merge22:                                          ; preds = %else21, %then20
  %ifval35 = phi i64 [ %call29, %then20 ], [ %call34, %else21 ], !dbg !65
  %s36 = load i64, ptr %s, align 8, !dbg !66
  %xm.ptr37 = inttoptr i64 %s36 to ptr, !dbg !66
  %fget38 = call i64 @ConstDeclStmt.__field_get_type_expr(ptr %xm.ptr37), !dbg !66
  %a.ptr39 = inttoptr i64 %fget38 to ptr, !dbg !66
  %call40 = call ptr @extract_list_elem_type_annotation(ptr %a.ptr39), !dbg !66
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !66
  %cst_elem_t = alloca i64, align 8, !dbg !66
  store i64 %r.nat41, ptr %cst_elem_t, align 8, !dbg !66
    #dbg_declare(ptr %cst_elem_t, !59, !DIExpression(), !67)
  %streq42 = call i64 @str_eq(i64 %r.nat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !66
  %strne.cmp43 = icmp eq i64 %streq42, 0, !dbg !66
  %strne44 = zext i1 %strne.cmp43 to i64, !dbg !66
  %cond45 = trunc i64 %strne44 to i1, !dbg !66
  br i1 %cond45, label %then46, label %else47, !dbg !66

then46:                                           ; preds = %merge22
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !66
  %s50 = load i64, ptr %s, align 8, !dbg !66
  %xm.ptr51 = inttoptr i64 %s50 to ptr, !dbg !66
  %fget52 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr51), !dbg !66
  %a.ptr53 = inttoptr i64 %ctx49 to ptr, !dbg !66
  %a.ptr54 = inttoptr i64 %fget52 to ptr, !dbg !66
  %a.ptr55 = inttoptr i64 %r.nat41 to ptr, !dbg !66
  call void @set_sym_list_elem_type(ptr %a.ptr53, ptr %a.ptr54, ptr %a.ptr55), !dbg !66
  br label %merge48, !dbg !66

else47:                                           ; preds = %merge22
  br label %merge48, !dbg !66

merge48:                                          ; preds = %else47, %then46
  %ifval56 = phi i64 [ 0, %then46 ], [ 0, %else47 ], !dbg !66
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !66
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !66
  %fget59 = call i64 @CodegenCtx.__field_get_enable_debug(ptr %xm.ptr58), !dbg !66
  %and.l = trunc i64 %fget59 to i1, !dbg !66
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !66

and.rhs:                                          ; preds = %merge48
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !66
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !66
  %fget62 = call i64 @CodegenCtx.__field_get_di_scope(ptr %xm.ptr61), !dbg !66
  %ne = icmp ne i64 %fget62, 0, !dbg !66
  %ne.i64 = zext i1 %ne to i64, !dbg !66
  %and.r = trunc i64 %ne.i64 to i1, !dbg !66
  br label %and.merge, !dbg !66

and.merge:                                        ; preds = %and.rhs, %merge48
  %and = phi i64 [ 0, %merge48 ], [ %ne.i64, %and.rhs ], !dbg !66
  %and.l63 = trunc i64 %and to i1, !dbg !66
  br i1 %and.l63, label %and.rhs64, label %and.merge65, !dbg !66

and.rhs64:                                        ; preds = %and.merge
  %ne66 = icmp ne i64 %call, 0, !dbg !66
  %ne.i6467 = zext i1 %ne66 to i64, !dbg !66
  %and.r68 = trunc i64 %ne.i6467 to i1, !dbg !66
  br label %and.merge65, !dbg !66

and.merge65:                                      ; preds = %and.rhs64, %and.merge
  %and69 = phi i64 [ 0, %and.merge ], [ %ne.i6467, %and.rhs64 ], !dbg !66
  %and.l70 = trunc i64 %and69 to i1, !dbg !66
  br i1 %and.l70, label %and.rhs71, label %and.merge72, !dbg !66

and.rhs71:                                        ; preds = %and.merge65
  %call73 = call i64 @stackless_pre_stack_get(), !dbg !66
  %eq = icmp eq i64 %call73, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %and.r74 = trunc i64 %eq.i64 to i1, !dbg !66
  br label %and.merge72, !dbg !66

and.merge72:                                      ; preds = %and.rhs71, %and.merge65
  %and75 = phi i64 [ 0, %and.merge65 ], [ %eq.i64, %and.rhs71 ], !dbg !66
  %cond76 = trunc i64 %and75 to i1, !dbg !66
  br i1 %cond76, label %then77, label %else78, !dbg !66

then77:                                           ; preds = %and.merge72
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !68
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !68
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !68
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !68
  %a.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !68
  %call85 = call i64 @codegen_target_ty_size(ptr %a.ptr84), !dbg !68
  %s86 = load i64, ptr %s, align 8, !dbg !68
  %xm.ptr87 = inttoptr i64 %s86 to ptr, !dbg !68
  %fget88 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr87), !dbg !68
  %a.ptr89 = inttoptr i64 %fget88 to ptr, !dbg !68
  %call90 = call i64 @LLVMBuildAlloca(i64 %fget82, i64 %call85, ptr %a.ptr89), !dbg !68
  %dbg_alloca = alloca i64, align 8, !dbg !68
  store i64 %call90, ptr %dbg_alloca, align 8, !dbg !68
    #dbg_declare(ptr %dbg_alloca, !60, !DIExpression(), !69)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !68
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !68
  %fget93 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr92), !dbg !68
  %call94 = call i64 @LLVMBuildStore(i64 %fget93, i64 %call, i64 %call90), !dbg !68
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !68
  %s96 = load i64, ptr %s, align 8, !dbg !68
  %xm.ptr97 = inttoptr i64 %s96 to ptr, !dbg !68
  %fget98 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr97), !dbg !68
  %s99 = load i64, ptr %s, align 8, !dbg !68
  %xm.ptr100 = inttoptr i64 %s99 to ptr, !dbg !68
  %fget101 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr100), !dbg !68
  %call102 = call i64 @pos_line(i64 %fget101), !dbg !68
  %call103 = call i64 @CodegenCtx.emit_var_debug(i64 %ctx95, i64 %fget98, i64 %call90, i64 %call102), !dbg !68
  br label %merge79, !dbg !68

else78:                                           ; preds = %and.merge72
  br label %merge79, !dbg !68

merge79:                                          ; preds = %else78, %then77
  %ifval104 = phi i64 [ %call103, %then77 ], [ 0, %else78 ], !dbg !68
  ret i64 %call, !dbg !70
}

declare ptr @Stmt.Assign(i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

define internal i64 @codegen_assign(ptr %0, ptr %1) !dbg !71 {
entry:
  %ctx = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %ctx, align 8, !dbg !101
  %s = alloca ptr, align 8, !dbg !101
  store ptr %1, ptr %s, align 8, !dbg !101
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !120
  %s2 = load i64, ptr %s, align 8, !dbg !120
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !120
  %fget = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr), !dbg !120
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !120
  %rhs = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %rhs, align 8, !dbg !120
    #dbg_declare(ptr %rhs, !73, !DIExpression(), !121)
  %call3 = call i64 @stackless_pre_stack_get(), !dbg !120
  %ne = icmp ne i64 %call3, 0, !dbg !120
  %ne.i64 = zext i1 %ne to i64, !dbg !120
  %cond = trunc i64 %ne.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %s4 = load i64, ptr %s, align 8, !dbg !120
  %xm.ptr5 = inttoptr i64 %s4 to ptr, !dbg !120
  %fget6 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr5), !dbg !120
  %match.res = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res, align 8, !dbg !120
  %is.null = icmp eq i64 %fget6, 0, !dbg !120
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else, %match.end
  %ifval69 = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !122
  %effective_rhs70 = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %effective_rhs70, align 8, !dbg !123
    #dbg_declare(ptr %effective_rhs70, !78, !DIExpression(), !124)
  %s71 = load i64, ptr %s, align 8, !dbg !123
  %xm.ptr72 = inttoptr i64 %s71 to ptr, !dbg !123
  %fget73 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr72), !dbg !123
  %match.res74 = alloca i64, align 8, !dbg !123
  store i64 0, ptr %match.res74, align 8, !dbg !123
  %is.null75 = icmp eq i64 %fget73, 0, !dbg !123
  br i1 %is.null75, label %tag.null77, label %tag.gep76, !dbg !123

tag.gep:                                          ; preds = %then
  %subj.ptr = inttoptr i64 %fget6 to ptr, !dbg !120
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !120
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !120
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !120
  br label %tag.done, !dbg !120

tag.null:                                         ; preds = %then
  %tag.mask = and i64 %fget6, 255, !dbg !120
  br label %tag.done, !dbg !120

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !120
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !120
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !120
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !120
  %ctag = zext i8 %ctag.i8 to i64, !dbg !120
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !120
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !120

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !122
  br label %merge, !dbg !122

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget6 to ptr, !dbg !120
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !120
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !120
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !125
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !125
  %a.ptr = inttoptr i64 %fget8 to ptr, !dbg !125
  %call9 = call i64 @mmio_lookup_register(ptr %a.ptr), !dbg !125
  %sl_reg_idx = alloca i64, align 8, !dbg !125
  store i64 %call9, ptr %sl_reg_idx, align 8, !dbg !125
    #dbg_declare(ptr %sl_reg_idx, !74, !DIExpression(), !126)
  %ne10 = icmp ne i64 %call9, -1, !dbg !125
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !125
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !125
  br i1 %cond12, label %then13, label %else14, !dbg !125

match.next:                                       ; preds = %tag.done
  br label %match.arm66, !dbg !127

then13:                                           ; preds = %match.arm
  %sl_rhs = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %sl_rhs, align 8, !dbg !128
    #dbg_declare(ptr %sl_rhs, !75, !DIExpression(), !129)
  %s16 = load i64, ptr %s, align 8, !dbg !128
  %xm.ptr17 = inttoptr i64 %s16 to ptr, !dbg !128
  %fget18 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr17), !dbg !128
  %call19 = call i64 @is_compound_assign(i64 %fget18), !dbg !128
  %ne20 = icmp ne i64 %call19, 0, !dbg !128
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !128
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !128
  br i1 %cond22, label %then23, label %else24, !dbg !128

else14:                                           ; preds = %match.arm
  br label %merge15, !dbg !130

merge15:                                          ; preds = %else14
  %effective_rhs = alloca i64, align 8, !dbg !131
  store i64 %call, ptr %effective_rhs, align 8, !dbg !131
    #dbg_declare(ptr %effective_rhs, !76, !DIExpression(), !132)
  %s39 = load i64, ptr %s, align 8, !dbg !131
  %xm.ptr40 = inttoptr i64 %s39 to ptr, !dbg !131
  %fget41 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr40), !dbg !131
  %call42 = call i64 @is_compound_assign(i64 %fget41), !dbg !131
  %ne43 = icmp ne i64 %call42, 0, !dbg !131
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !131
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !131
  br i1 %cond45, label %then46, label %else47, !dbg !131

then23:                                           ; preds = %then13
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !133
  %s27 = load i64, ptr %s, align 8, !dbg !133
  %xm.ptr28 = inttoptr i64 %s27 to ptr, !dbg !133
  %fget29 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr28), !dbg !133
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !133
  %a.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !133
  %call32 = call i64 @codegen_target_ty_size(ptr %a.ptr31), !dbg !133
  %call33 = call i64 @LLVMConstInt(i64 %call32, i64 0, i64 0), !dbg !133
  %a.ptr34 = inttoptr i64 %ctx26 to ptr, !dbg !133
  %call35 = call i64 @apply_compound_op(ptr %a.ptr34, i64 %fget29, i64 %call33, i64 %call), !dbg !133
  store i64 %call35, ptr %sl_rhs, align 8, !dbg !133
  br label %merge25, !dbg !133

else24:                                           ; preds = %then13
  br label %merge25, !dbg !133

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call35, %then23 ], [ 0, %else24 ], !dbg !133
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !133
  %sl_rhs37 = load i64, ptr %sl_rhs, align 8, !dbg !133
  %a.ptr38 = inttoptr i64 %ctx36 to ptr, !dbg !133
  call void @mmio_codegen_reg_write_full(ptr %a.ptr38, i64 %call9, i64 %sl_rhs37), !dbg !133
  ret i64 0, !dbg !130

then46:                                           ; preds = %merge15
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr50 = inttoptr i64 %payload to ptr, !dbg !134
  %fget51 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr50), !dbg !134
  %call52 = call i64 @CodegenCtx.lookup_sym(i64 %ctx49, i64 %fget51), !dbg !134
  %cur = alloca i64, align 8, !dbg !134
  store i64 %call52, ptr %cur, align 8, !dbg !134
    #dbg_declare(ptr %cur, !77, !DIExpression(), !135)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !136
  %s54 = load i64, ptr %s, align 8, !dbg !136
  %xm.ptr55 = inttoptr i64 %s54 to ptr, !dbg !136
  %fget56 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr55), !dbg !136
  %a.ptr57 = inttoptr i64 %ctx53 to ptr, !dbg !136
  %call58 = call i64 @apply_compound_op(ptr %a.ptr57, i64 %fget56, i64 %call52, i64 %call), !dbg !136
  store i64 %call58, ptr %effective_rhs, align 8, !dbg !136
  br label %merge48, !dbg !136

else47:                                           ; preds = %merge15
  br label %merge48, !dbg !136

merge48:                                          ; preds = %else47, %then46
  %ifval59 = phi i64 [ %call58, %then46 ], [ 0, %else47 ], !dbg !136
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr61 = inttoptr i64 %payload to ptr, !dbg !136
  %fget62 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr61), !dbg !136
  %effective_rhs63 = load i64, ptr %effective_rhs, align 8, !dbg !136
  %call64 = call i64 @CodegenCtx.define_sym(i64 %ctx60, i64 %fget62, i64 %effective_rhs63, i64 0), !dbg !136
  %effective_rhs65 = load i64, ptr %effective_rhs, align 8, !dbg !127
  ret i64 %effective_rhs65, !dbg !127

match.arm66:                                      ; preds = %match.next
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !127
  %call68 = call i64 @CodegenCtx.error(i64 %ctx67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !127
  ret i64 0, !dbg !122

tag.gep76:                                        ; preds = %merge
  %subj.ptr79 = inttoptr i64 %fget73 to ptr, !dbg !123
  %tag.ptr80 = getelementptr inbounds nuw %Expr, ptr %subj.ptr79, i32 0, i32 0, !dbg !123
  %tag.i881 = load i8, ptr %tag.ptr80, align 1, !dbg !123
  %tag.ext82 = zext i8 %tag.i881 to i64, !dbg !123
  br label %tag.done78, !dbg !123

tag.null77:                                       ; preds = %merge
  %tag.mask83 = and i64 %fget73, 255, !dbg !123
  br label %tag.done78, !dbg !123

tag.done78:                                       ; preds = %tag.null77, %tag.gep76
  %tag84 = phi i64 [ %tag.ext82, %tag.gep76 ], [ %tag.mask83, %tag.null77 ], !dbg !123
  %ctor.ptr87 = call ptr @Expr.Ident(), !dbg !123
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !123
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !123
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !123
  %match.cmp91 = icmp eq i64 %tag84, %ctag90, !dbg !123
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !123

match.end85:                                      ; preds = %match.arm444, %match.end401, %match.end279, %merge118
  %match.val450 = load i64, ptr %match.res74, align 8, !dbg !137
  ret i64 %call, !dbg !138

match.arm86:                                      ; preds = %tag.done78
  %subj.ptr293 = inttoptr i64 %fget73 to ptr, !dbg !123
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !123
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !123
  %xm.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !139
  %fget97 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr96), !dbg !139
  %a.ptr98 = inttoptr i64 %fget97 to ptr, !dbg !139
  %call99 = call i64 @mmio_lookup_register(ptr %a.ptr98), !dbg !139
  %reg_idx = alloca i64, align 8, !dbg !139
  store i64 %call99, ptr %reg_idx, align 8, !dbg !139
    #dbg_declare(ptr %reg_idx, !79, !DIExpression(), !140)
  %ne100 = icmp ne i64 %call99, -1, !dbg !139
  %ne.i64101 = zext i1 %ne100 to i64, !dbg !139
  %cond102 = trunc i64 %ne.i64101 to i1, !dbg !139
  br i1 %cond102, label %then103, label %else104, !dbg !139

match.next92:                                     ; preds = %tag.done78
  %ctor.ptr168 = call ptr @Expr.Field(), !dbg !141
  %ctag.ptr169 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr168, i32 0, i32 0, !dbg !141
  %ctag.i8170 = load i8, ptr %ctag.ptr169, align 1, !dbg !141
  %ctag171 = zext i8 %ctag.i8170 to i64, !dbg !141
  %match.cmp172 = icmp eq i64 %tag84, %ctag171, !dbg !141
  br i1 %match.cmp172, label %match.arm167, label %match.next173, !dbg !141

then103:                                          ; preds = %match.arm86
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !139
  %effective_rhs107 = load i64, ptr %effective_rhs70, align 8, !dbg !139
  %a.ptr108 = inttoptr i64 %ctx106 to ptr, !dbg !139
  call void @mmio_codegen_reg_write_full(ptr %a.ptr108, i64 %call99, i64 %effective_rhs107), !dbg !139
  ret i64 0, !dbg !142

else104:                                          ; preds = %match.arm86
  br label %merge105, !dbg !142

merge105:                                         ; preds = %else104
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !143
  %xm.ptr110 = inttoptr i64 %payload95 to ptr, !dbg !143
  %fget111 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr110), !dbg !143
  %call112 = call i64 @CodegenCtx.lookup_sym(i64 %ctx109, i64 %fget111), !dbg !143
  %ptr = alloca i64, align 8, !dbg !143
  store i64 %call112, ptr %ptr, align 8, !dbg !143
    #dbg_declare(ptr %ptr, !80, !DIExpression(), !144)
  %ne113 = icmp ne i64 %call112, 0, !dbg !143
  %ne.i64114 = zext i1 %ne113 to i64, !dbg !143
  %cond115 = trunc i64 %ne.i64114 to i1, !dbg !143
  br i1 %cond115, label %then116, label %else117, !dbg !143

then116:                                          ; preds = %merge105
  %call119 = call i64 @vela_is_addressable(i64 %call112), !dbg !143
  %eq = icmp eq i64 %call119, 0, !dbg !143
  %eq.i64 = zext i1 %eq to i64, !dbg !143
  %cond120 = trunc i64 %eq.i64 to i1, !dbg !143
  br i1 %cond120, label %then121, label %else122, !dbg !143

else117:                                          ; preds = %merge105
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !141
  %call165 = call i64 @CodegenCtx.error(i64 %ctx164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !141
  br label %merge118, !dbg !141

merge118:                                         ; preds = %else117, %merge157
  %ifval166 = phi i64 [ %ifval163, %merge157 ], [ %call165, %else117 ], !dbg !141
  store i64 %ifval166, ptr %match.res74, align 8, !dbg !141
  br label %match.end85, !dbg !141

then121:                                          ; preds = %then116
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !143
  %call125 = call i64 @CodegenCtx.error(i64 %ctx124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !143
  ret i64 0, !dbg !145

else122:                                          ; preds = %then116
  br label %merge123, !dbg !145

merge123:                                         ; preds = %else122
  %s126 = load i64, ptr %s, align 8, !dbg !145
  %xm.ptr127 = inttoptr i64 %s126 to ptr, !dbg !145
  %fget128 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr127), !dbg !145
  %call129 = call i64 @is_compound_assign(i64 %fget128), !dbg !145
  %ne130 = icmp ne i64 %call129, 0, !dbg !145
  %ne.i64131 = zext i1 %ne130 to i64, !dbg !145
  %cond132 = trunc i64 %ne.i64131 to i1, !dbg !145
  br i1 %cond132, label %then133, label %else134, !dbg !145

then133:                                          ; preds = %merge123
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !146
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !146
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !146
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !146
  %a.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !146
  %call141 = call i64 @codegen_target_ty_size(ptr %a.ptr140), !dbg !146
  %call142 = call i64 @LLVMBuildLoad2(i64 %fget138, i64 %call141, i64 %call112, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %cur143 = alloca i64, align 8, !dbg !146
  store i64 %call142, ptr %cur143, align 8, !dbg !146
    #dbg_declare(ptr %cur143, !81, !DIExpression(), !147)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !141
  %s145 = load i64, ptr %s, align 8, !dbg !141
  %xm.ptr146 = inttoptr i64 %s145 to ptr, !dbg !141
  %fget147 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr146), !dbg !141
  %a.ptr148 = inttoptr i64 %ctx144 to ptr, !dbg !141
  %call149 = call i64 @apply_compound_op(ptr %a.ptr148, i64 %fget147, i64 %call142, i64 %call), !dbg !141
  store i64 %call149, ptr %effective_rhs70, align 8, !dbg !141
  br label %merge135, !dbg !141

else134:                                          ; preds = %merge123
  br label %merge135, !dbg !141

merge135:                                         ; preds = %else134, %then133
  %ifval150 = phi i64 [ %call149, %then133 ], [ 0, %else134 ], !dbg !141
  %effective_rhs151 = load i64, ptr %effective_rhs70, align 8, !dbg !141
  %ne152 = icmp ne i64 %effective_rhs151, 0, !dbg !141
  %ne.i64153 = zext i1 %ne152 to i64, !dbg !141
  %cond154 = trunc i64 %ne.i64153 to i1, !dbg !141
  br i1 %cond154, label %then155, label %else156, !dbg !141

then155:                                          ; preds = %merge135
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !141
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !141
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !141
  %effective_rhs161 = load i64, ptr %effective_rhs70, align 8, !dbg !141
  %call162 = call i64 @LLVMBuildStore(i64 %fget160, i64 %effective_rhs161, i64 %call112), !dbg !141
  br label %merge157, !dbg !141

else156:                                          ; preds = %merge135
  br label %merge157, !dbg !141

merge157:                                         ; preds = %else156, %then155
  %ifval163 = phi i64 [ %call162, %then155 ], [ 0, %else156 ], !dbg !141
  br label %merge118, !dbg !141

match.arm167:                                     ; preds = %match.next92
  %subj.ptr2174 = inttoptr i64 %fget73 to ptr, !dbg !141
  %pay.ptr175 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2174, i32 0, i32 1, !dbg !141
  %payload176 = load i64, ptr %pay.ptr175, align 8, !dbg !141
  %call177 = call i64 @FieldExpr.__field_get_field(i64 %payload176), !dbg !148
  %fe_field = alloca i64, align 8, !dbg !148
  store i64 %call177, ptr %fe_field, align 8, !dbg !148
    #dbg_declare(ptr %fe_field, !82, !DIExpression(), !149)
  %call178 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !148
  %match.res179 = alloca i64, align 8, !dbg !148
  store i64 0, ptr %match.res179, align 8, !dbg !148
  %is.null180 = icmp eq i64 %call178, 0, !dbg !148
  br i1 %is.null180, label %tag.null182, label %tag.gep181, !dbg !148

match.next173:                                    ; preds = %match.next92
  %ctor.ptr368 = call ptr @Expr.BitSlice(), !dbg !150
  %ctag.ptr369 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr368, i32 0, i32 0, !dbg !150
  %ctag.i8370 = load i8, ptr %ctag.ptr369, align 1, !dbg !150
  %ctag371 = zext i8 %ctag.i8370 to i64, !dbg !150
  %match.cmp372 = icmp eq i64 %tag84, %ctag371, !dbg !150
  br i1 %match.cmp372, label %match.arm367, label %match.next373, !dbg !150

tag.gep181:                                       ; preds = %match.arm167
  %subj.ptr184 = inttoptr i64 %call178 to ptr, !dbg !148
  %tag.ptr185 = getelementptr inbounds nuw %Expr, ptr %subj.ptr184, i32 0, i32 0, !dbg !148
  %tag.i8186 = load i8, ptr %tag.ptr185, align 1, !dbg !148
  %tag.ext187 = zext i8 %tag.i8186 to i64, !dbg !148
  br label %tag.done183, !dbg !148

tag.null182:                                      ; preds = %match.arm167
  %tag.mask188 = and i64 %call178, 255, !dbg !148
  br label %tag.done183, !dbg !148

tag.done183:                                      ; preds = %tag.null182, %tag.gep181
  %tag189 = phi i64 [ %tag.ext187, %tag.gep181 ], [ %tag.mask188, %tag.null182 ], !dbg !148
  %ctor.ptr192 = call ptr @Expr.Ident(), !dbg !148
  %ctag.ptr193 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr192, i32 0, i32 0, !dbg !148
  %ctag.i8194 = load i8, ptr %ctag.ptr193, align 1, !dbg !148
  %ctag195 = zext i8 %ctag.i8194 to i64, !dbg !148
  %match.cmp196 = icmp eq i64 %tag189, %ctag195, !dbg !148
  br i1 %match.cmp196, label %match.arm191, label %match.next197, !dbg !148

match.end190:                                     ; preds = %match.arm265, %match.end238, %merge210
  %match.val266 = load i64, ptr %match.res179, align 8, !dbg !151
  %call267 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !151
  %match.res268 = alloca i64, align 8, !dbg !151
  store i64 0, ptr %match.res268, align 8, !dbg !151
  %is.null269 = icmp eq i64 %call267, 0, !dbg !151
  br i1 %is.null269, label %tag.null271, label %tag.gep270, !dbg !151

match.arm191:                                     ; preds = %tag.done183
  %subj.ptr2198 = inttoptr i64 %call178 to ptr, !dbg !148
  %pay.ptr199 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2198, i32 0, i32 1, !dbg !148
  %payload200 = load i64, ptr %pay.ptr199, align 8, !dbg !148
  %call201 = call i64 @IdentExpr.__field_get_name(i64 %payload200), !dbg !152
  %id_name = alloca i64, align 8, !dbg !152
  store i64 %call201, ptr %id_name, align 8, !dbg !152
    #dbg_declare(ptr %id_name, !83, !DIExpression(), !153)
  %a.ptr202 = inttoptr i64 %call201 to ptr, !dbg !154
  %call203 = call i64 @mmio_lookup_register(ptr %a.ptr202), !dbg !154
  %reg_idx204 = alloca i64, align 8, !dbg !154
  store i64 %call203, ptr %reg_idx204, align 8, !dbg !154
    #dbg_declare(ptr %reg_idx204, !84, !DIExpression(), !155)
  %ne205 = icmp ne i64 %call203, -1, !dbg !154
  %ne.i64206 = zext i1 %ne205 to i64, !dbg !154
  %cond207 = trunc i64 %ne.i64206 to i1, !dbg !154
  br i1 %cond207, label %then208, label %else209, !dbg !154

match.next197:                                    ; preds = %tag.done183
  %ctor.ptr216 = call ptr @Expr.Field(), !dbg !156
  %ctag.ptr217 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr216, i32 0, i32 0, !dbg !156
  %ctag.i8218 = load i8, ptr %ctag.ptr217, align 1, !dbg !156
  %ctag219 = zext i8 %ctag.i8218 to i64, !dbg !156
  %match.cmp220 = icmp eq i64 %tag189, %ctag219, !dbg !156
  br i1 %match.cmp220, label %match.arm215, label %match.next221, !dbg !156

then208:                                          ; preds = %match.arm191
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !154
  %effective_rhs212 = load i64, ptr %effective_rhs70, align 8, !dbg !154
  %a.ptr213 = inttoptr i64 %ctx211 to ptr, !dbg !154
  %a.ptr214 = inttoptr i64 %call177 to ptr, !dbg !154
  call void @mmio_codegen_reg_write(ptr %a.ptr213, i64 %call203, ptr %a.ptr214, i64 %effective_rhs212), !dbg !154
  ret i64 0, !dbg !156

else209:                                          ; preds = %match.arm191
  br label %merge210, !dbg !156

merge210:                                         ; preds = %else209
  store i64 0, ptr %match.res179, align 8, !dbg !156
  br label %match.end190, !dbg !156

match.arm215:                                     ; preds = %match.next197
  %subj.ptr2222 = inttoptr i64 %call178 to ptr, !dbg !156
  %pay.ptr223 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2222, i32 0, i32 1, !dbg !156
  %payload224 = load i64, ptr %pay.ptr223, align 8, !dbg !156
  %call225 = call i64 @FieldExpr.__field_get_field(i64 %payload224), !dbg !157
  %entry_name = alloca i64, align 8, !dbg !157
  store i64 %call225, ptr %entry_name, align 8, !dbg !157
    #dbg_declare(ptr %entry_name, !85, !DIExpression(), !158)
  %call226 = call i64 @FieldExpr.__field_get_x(i64 %payload224), !dbg !157
  %match.res227 = alloca i64, align 8, !dbg !157
  store i64 0, ptr %match.res227, align 8, !dbg !157
  %is.null228 = icmp eq i64 %call226, 0, !dbg !157
  br i1 %is.null228, label %tag.null230, label %tag.gep229, !dbg !157

match.next221:                                    ; preds = %match.next197
  br label %match.arm265, !dbg !151

tag.gep229:                                       ; preds = %match.arm215
  %subj.ptr232 = inttoptr i64 %call226 to ptr, !dbg !157
  %tag.ptr233 = getelementptr inbounds nuw %Expr, ptr %subj.ptr232, i32 0, i32 0, !dbg !157
  %tag.i8234 = load i8, ptr %tag.ptr233, align 1, !dbg !157
  %tag.ext235 = zext i8 %tag.i8234 to i64, !dbg !157
  br label %tag.done231, !dbg !157

tag.null230:                                      ; preds = %match.arm215
  %tag.mask236 = and i64 %call226, 255, !dbg !157
  br label %tag.done231, !dbg !157

tag.done231:                                      ; preds = %tag.null230, %tag.gep229
  %tag237 = phi i64 [ %tag.ext235, %tag.gep229 ], [ %tag.mask236, %tag.null230 ], !dbg !157
  %ctor.ptr240 = call ptr @Expr.Ident(), !dbg !157
  %ctag.ptr241 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr240, i32 0, i32 0, !dbg !157
  %ctag.i8242 = load i8, ptr %ctag.ptr241, align 1, !dbg !157
  %ctag243 = zext i8 %ctag.i8242 to i64, !dbg !157
  %match.cmp244 = icmp eq i64 %tag237, %ctag243, !dbg !157
  br i1 %match.cmp244, label %match.arm239, label %match.next245, !dbg !157

match.end238:                                     ; preds = %match.arm263, %merge257
  %match.val264 = load i64, ptr %match.res227, align 8, !dbg !151
  store i64 %match.val264, ptr %match.res179, align 8, !dbg !151
  br label %match.end190, !dbg !151

match.arm239:                                     ; preds = %tag.done231
  %subj.ptr2246 = inttoptr i64 %call226 to ptr, !dbg !157
  %pay.ptr247 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2246, i32 0, i32 1, !dbg !157
  %payload248 = load i64, ptr %pay.ptr247, align 8, !dbg !157
  %call249 = call i64 @IdentExpr.__field_get_name(i64 %payload248), !dbg !159
  %pname = alloca i64, align 8, !dbg !159
  store i64 %call249, ptr %pname, align 8, !dbg !159
    #dbg_declare(ptr %pname, !86, !DIExpression(), !160)
  %a.ptr250 = inttoptr i64 %call249 to ptr, !dbg !161
  %call251 = call i64 @mmio_lookup_periph(ptr %a.ptr250), !dbg !161
  %pidx = alloca i64, align 8, !dbg !161
  store i64 %call251, ptr %pidx, align 8, !dbg !161
    #dbg_declare(ptr %pidx, !87, !DIExpression(), !162)
  %ne252 = icmp ne i64 %call251, -1, !dbg !161
  %ne.i64253 = zext i1 %ne252 to i64, !dbg !161
  %cond254 = trunc i64 %ne.i64253 to i1, !dbg !161
  br i1 %cond254, label %then255, label %else256, !dbg !161

match.next245:                                    ; preds = %tag.done231
  br label %match.arm263, !dbg !151

then255:                                          ; preds = %match.arm239
  %ctx258 = load i64, ptr %ctx, align 8, !dbg !161
  %effective_rhs259 = load i64, ptr %effective_rhs70, align 8, !dbg !161
  %a.ptr260 = inttoptr i64 %ctx258 to ptr, !dbg !161
  %a.ptr261 = inttoptr i64 %call225 to ptr, !dbg !161
  %a.ptr262 = inttoptr i64 %call177 to ptr, !dbg !161
  call void @mmio_codegen_periph_write(ptr %a.ptr260, i64 %call251, ptr %a.ptr261, ptr %a.ptr262, i64 %effective_rhs259), !dbg !161
  ret i64 0, !dbg !151

else256:                                          ; preds = %match.arm239
  br label %merge257, !dbg !151

merge257:                                         ; preds = %else256
  store i64 0, ptr %match.res227, align 8, !dbg !151
  br label %match.end238, !dbg !151

match.arm263:                                     ; preds = %match.next245
  br label %match.end238, !dbg !151

match.arm265:                                     ; preds = %match.next221
  br label %match.end190, !dbg !151

tag.gep270:                                       ; preds = %match.end190
  %subj.ptr273 = inttoptr i64 %call267 to ptr, !dbg !151
  %tag.ptr274 = getelementptr inbounds nuw %Expr, ptr %subj.ptr273, i32 0, i32 0, !dbg !151
  %tag.i8275 = load i8, ptr %tag.ptr274, align 1, !dbg !151
  %tag.ext276 = zext i8 %tag.i8275 to i64, !dbg !151
  br label %tag.done272, !dbg !151

tag.null271:                                      ; preds = %match.end190
  %tag.mask277 = and i64 %call267, 255, !dbg !151
  br label %tag.done272, !dbg !151

tag.done272:                                      ; preds = %tag.null271, %tag.gep270
  %tag278 = phi i64 [ %tag.ext276, %tag.gep270 ], [ %tag.mask277, %tag.null271 ], !dbg !151
  %ctor.ptr281 = call ptr @Expr.Ident(), !dbg !151
  %ctag.ptr282 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr281, i32 0, i32 0, !dbg !151
  %ctag.i8283 = load i8, ptr %ctag.ptr282, align 1, !dbg !151
  %ctag284 = zext i8 %ctag.i8283 to i64, !dbg !151
  %match.cmp285 = icmp eq i64 %tag278, %ctag284, !dbg !151
  br i1 %match.cmp285, label %match.arm280, label %match.next286, !dbg !151

match.end279:                                     ; preds = %merge359, %merge318
  %match.val366 = load i64, ptr %match.res268, align 8, !dbg !150
  store i64 %match.val366, ptr %match.res74, align 8, !dbg !150
  br label %match.end85, !dbg !150

match.arm280:                                     ; preds = %tag.done272
  %subj.ptr2287 = inttoptr i64 %call267 to ptr, !dbg !151
  %pay.ptr288 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2287, i32 0, i32 1, !dbg !151
  %payload289 = load i64, ptr %pay.ptr288, align 8, !dbg !151
  %call290 = call i64 @IdentExpr.__field_get_name(i64 %payload289), !dbg !163
  %id_name291 = alloca i64, align 8, !dbg !163
  store i64 %call290, ptr %id_name291, align 8, !dbg !163
    #dbg_declare(ptr %id_name291, !88, !DIExpression(), !164)
  %ctx292 = load i64, ptr %ctx, align 8, !dbg !165
  %call293 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx292, i64 %call290), !dbg !165
  %sym_type = alloca i64, align 8, !dbg !165
  store i64 %call293, ptr %sym_type, align 8, !dbg !165
    #dbg_declare(ptr %sym_type, !89, !DIExpression(), !166)
  %streq = call i64 @str_eq(i64 %call293, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !165
  %cond294 = trunc i64 %streq to i1, !dbg !165
  br i1 %cond294, label %then295, label %else296, !dbg !165

match.next286:                                    ; preds = %tag.done272
  br label %match.arm325, !dbg !167

then295:                                          ; preds = %match.arm280
  %ctx298 = load i64, ptr %ctx, align 8, !dbg !165
  %a.ptr299 = inttoptr i64 %call290 to ptr, !dbg !165
  %call300 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr299, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !165
  %r.nat = ptrtoint ptr %call300 to i64, !dbg !165
  %call301 = call i64 @CodegenCtx.error(i64 %ctx298, i64 %r.nat), !dbg !165
  ret i64 0, !dbg !168

else296:                                          ; preds = %match.arm280
  br label %merge297, !dbg !168

merge297:                                         ; preds = %else296
  %ctx302 = load i64, ptr %ctx, align 8, !dbg !169
  %call303 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !169
  %call304 = call i64 @codegen_expr(i64 %ctx302, i64 %call303), !dbg !169
  %obj_val = alloca i64, align 8, !dbg !169
  store i64 %call304, ptr %obj_val, align 8, !dbg !169
    #dbg_declare(ptr %obj_val, !90, !DIExpression(), !170)
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !167
  %s306 = load i64, ptr %s, align 8, !dbg !167
  %xm.ptr307 = inttoptr i64 %s306 to ptr, !dbg !167
  %fget308 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr307), !dbg !167
  %a.ptr309 = inttoptr i64 %ctx305 to ptr, !dbg !167
  %a.ptr310 = inttoptr i64 %call293 to ptr, !dbg !167
  %a.ptr311 = inttoptr i64 %call177 to ptr, !dbg !167
  %call312 = call i64 @codegen_field_store_at(ptr %a.ptr309, i64 %call304, ptr %a.ptr310, ptr %a.ptr311, i64 %fget308, i64 %call), !dbg !167
  %ok = alloca i64, align 8, !dbg !167
  store i64 %call312, ptr %ok, align 8, !dbg !167
    #dbg_declare(ptr %ok, !91, !DIExpression(), !171)
  %eq313 = icmp eq i64 %call312, 0, !dbg !167
  %eq.i64314 = zext i1 %eq313 to i64, !dbg !167
  %cond315 = trunc i64 %eq.i64314 to i1, !dbg !167
  br i1 %cond315, label %then316, label %else317, !dbg !167

then316:                                          ; preds = %merge297
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !167
  %a.ptr320 = inttoptr i64 %call177 to ptr, !dbg !167
  %call321 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr %a.ptr320, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !167
  %r.nat322 = ptrtoint ptr %call321 to i64, !dbg !167
  %call323 = call i64 @CodegenCtx.error(i64 %ctx319, i64 %r.nat322), !dbg !167
  br label %merge318, !dbg !167

else317:                                          ; preds = %merge297
  br label %merge318, !dbg !167

merge318:                                         ; preds = %else317, %then316
  %ifval324 = phi i64 [ %call323, %then316 ], [ 0, %else317 ], !dbg !167
  store i64 %ifval324, ptr %match.res268, align 8, !dbg !167
  br label %match.end279, !dbg !167

match.arm325:                                     ; preds = %match.next286
  %call326 = call i64 @FieldExpr.__field_get_x(i64 %payload176), !dbg !172
  %inner_x = alloca i64, align 8, !dbg !172
  store i64 %call326, ptr %inner_x, align 8, !dbg !172
    #dbg_declare(ptr %inner_x, !92, !DIExpression(), !173)
  %ctx327 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr328 = inttoptr i64 %ctx327 to ptr, !dbg !174
  %a.ptr329 = inttoptr i64 %call326 to ptr, !dbg !174
  %call330 = call ptr @infer_field_expr_type(ptr %a.ptr328, ptr %a.ptr329), !dbg !174
  %r.nat331 = ptrtoint ptr %call330 to i64, !dbg !174
  %inner_type = alloca i64, align 8, !dbg !174
  store i64 %r.nat331, ptr %inner_type, align 8, !dbg !174
    #dbg_declare(ptr %inner_type, !93, !DIExpression(), !175)
  %streq332 = call i64 @str_eq(i64 %r.nat331, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !174
  %cond333 = trunc i64 %streq332 to i1, !dbg !174
  br i1 %cond333, label %then334, label %else335, !dbg !174

then334:                                          ; preds = %match.arm325
  %ctx337 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr338 = inttoptr i64 %call177 to ptr, !dbg !174
  %call339 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr %a.ptr338, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [85 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !174
  %r.nat340 = ptrtoint ptr %call339 to i64, !dbg !174
  %call341 = call i64 @CodegenCtx.error(i64 %ctx337, i64 %r.nat340), !dbg !174
  ret i64 0, !dbg !176

else335:                                          ; preds = %match.arm325
  br label %merge336, !dbg !176

merge336:                                         ; preds = %else335
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !177
  %call343 = call i64 @codegen_expr(i64 %ctx342, i64 %call326), !dbg !177
  %obj_val344 = alloca i64, align 8, !dbg !177
  store i64 %call343, ptr %obj_val344, align 8, !dbg !177
    #dbg_declare(ptr %obj_val344, !94, !DIExpression(), !178)
  %ctx345 = load i64, ptr %ctx, align 8, !dbg !150
  %s346 = load i64, ptr %s, align 8, !dbg !150
  %xm.ptr347 = inttoptr i64 %s346 to ptr, !dbg !150
  %fget348 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr347), !dbg !150
  %a.ptr349 = inttoptr i64 %ctx345 to ptr, !dbg !150
  %a.ptr350 = inttoptr i64 %r.nat331 to ptr, !dbg !150
  %a.ptr351 = inttoptr i64 %call177 to ptr, !dbg !150
  %call352 = call i64 @codegen_field_store_at(ptr %a.ptr349, i64 %call343, ptr %a.ptr350, ptr %a.ptr351, i64 %fget348, i64 %call), !dbg !150
  %ok353 = alloca i64, align 8, !dbg !150
  store i64 %call352, ptr %ok353, align 8, !dbg !150
    #dbg_declare(ptr %ok353, !95, !DIExpression(), !179)
  %eq354 = icmp eq i64 %call352, 0, !dbg !150
  %eq.i64355 = zext i1 %eq354 to i64, !dbg !150
  %cond356 = trunc i64 %eq.i64355 to i1, !dbg !150
  br i1 %cond356, label %then357, label %else358, !dbg !150

then357:                                          ; preds = %merge336
  %ctx360 = load i64, ptr %ctx, align 8, !dbg !150
  %a.ptr361 = inttoptr i64 %call177 to ptr, !dbg !150
  %call362 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr %a.ptr361, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !150
  %r.nat363 = ptrtoint ptr %call362 to i64, !dbg !150
  %call364 = call i64 @CodegenCtx.error(i64 %ctx360, i64 %r.nat363), !dbg !150
  br label %merge359, !dbg !150

else358:                                          ; preds = %merge336
  br label %merge359, !dbg !150

merge359:                                         ; preds = %else358, %then357
  %ifval365 = phi i64 [ %call364, %then357 ], [ 0, %else358 ], !dbg !150
  store i64 %ifval365, ptr %match.res268, align 8, !dbg !150
  br label %match.end279, !dbg !150

match.arm367:                                     ; preds = %match.next173
  %subj.ptr2374 = inttoptr i64 %fget73 to ptr, !dbg !150
  %pay.ptr375 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2374, i32 0, i32 1, !dbg !150
  %payload376 = load i64, ptr %pay.ptr375, align 8, !dbg !150
  %s377 = load i64, ptr %s, align 8, !dbg !150
  %xm.ptr378 = inttoptr i64 %s377 to ptr, !dbg !150
  %fget379 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr378), !dbg !150
  %call380 = call i64 @is_compound_assign(i64 %fget379), !dbg !150
  %ne381 = icmp ne i64 %call380, 0, !dbg !150
  %ne.i64382 = zext i1 %ne381 to i64, !dbg !150
  %cond383 = trunc i64 %ne.i64382 to i1, !dbg !150
  br i1 %cond383, label %then384, label %else385, !dbg !150

match.next373:                                    ; preds = %match.next173
  br label %match.arm444, !dbg !180

then384:                                          ; preds = %match.arm367
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !150
  %call388 = call i64 @CodegenCtx.error(i64 %ctx387, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !150
  ret i64 0, !dbg !181

else385:                                          ; preds = %match.arm367
  br label %merge386, !dbg !181

merge386:                                         ; preds = %else385
  %call389 = call i64 @BitSliceExpr.__field_get_x(i64 %payload376), !dbg !182
  %bs_x = alloca i64, align 8, !dbg !182
  store i64 %call389, ptr %bs_x, align 8, !dbg !182
    #dbg_declare(ptr %bs_x, !96, !DIExpression(), !183)
  %match.res390 = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res390, align 8, !dbg !182
  %is.null391 = icmp eq i64 %call389, 0, !dbg !182
  br i1 %is.null391, label %tag.null393, label %tag.gep392, !dbg !182

tag.gep392:                                       ; preds = %merge386
  %subj.ptr395 = inttoptr i64 %call389 to ptr, !dbg !182
  %tag.ptr396 = getelementptr inbounds nuw %Expr, ptr %subj.ptr395, i32 0, i32 0, !dbg !182
  %tag.i8397 = load i8, ptr %tag.ptr396, align 1, !dbg !182
  %tag.ext398 = zext i8 %tag.i8397 to i64, !dbg !182
  br label %tag.done394, !dbg !182

tag.null393:                                      ; preds = %merge386
  %tag.mask399 = and i64 %call389, 255, !dbg !182
  br label %tag.done394, !dbg !182

tag.done394:                                      ; preds = %tag.null393, %tag.gep392
  %tag400 = phi i64 [ %tag.ext398, %tag.gep392 ], [ %tag.mask399, %tag.null393 ], !dbg !182
  %ctor.ptr403 = call ptr @Expr.Ident(), !dbg !182
  %ctag.ptr404 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr403, i32 0, i32 0, !dbg !182
  %ctag.i8405 = load i8, ptr %ctag.ptr404, align 1, !dbg !182
  %ctag406 = zext i8 %ctag.i8405 to i64, !dbg !182
  %match.cmp407 = icmp eq i64 %tag400, %ctag406, !dbg !182
  br i1 %match.cmp407, label %match.arm402, label %match.next408, !dbg !182

match.end401:                                     ; preds = %match.arm440, %merge421
  %match.val443 = load i64, ptr %match.res390, align 8, !dbg !180
  store i64 %match.val443, ptr %match.res74, align 8, !dbg !180
  br label %match.end85, !dbg !180

match.arm402:                                     ; preds = %tag.done394
  %subj.ptr2409 = inttoptr i64 %call389 to ptr, !dbg !182
  %pay.ptr410 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2409, i32 0, i32 1, !dbg !182
  %payload411 = load i64, ptr %pay.ptr410, align 8, !dbg !182
  %ctx412 = load i64, ptr %ctx, align 8, !dbg !184
  %call413 = call i64 @IdentExpr.__field_get_name(i64 %payload411), !dbg !184
  %call414 = call i64 @CodegenCtx.lookup_sym(i64 %ctx412, i64 %call413), !dbg !184
  %ptr415 = alloca i64, align 8, !dbg !184
  store i64 %call414, ptr %ptr415, align 8, !dbg !184
    #dbg_declare(ptr %ptr415, !97, !DIExpression(), !185)
  %ne416 = icmp ne i64 %call414, 0, !dbg !184
  %ne.i64417 = zext i1 %ne416 to i64, !dbg !184
  %cond418 = trunc i64 %ne.i64417 to i1, !dbg !184
  br i1 %cond418, label %then419, label %else420, !dbg !184

match.next408:                                    ; preds = %tag.done394
  br label %match.arm440, !dbg !180

then419:                                          ; preds = %match.arm402
  %ctx422 = load i64, ptr %ctx, align 8, !dbg !186
  %xm.ptr423 = inttoptr i64 %ctx422 to ptr, !dbg !186
  %fget424 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr423), !dbg !186
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !186
  %a.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !186
  %call427 = call i64 @codegen_target_ty_size(ptr %a.ptr426), !dbg !186
  %call428 = call i64 @LLVMBuildLoad2(i64 %fget424, i64 %call427, i64 %call414, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !186
  %cur429 = alloca i64, align 8, !dbg !186
  store i64 %call428, ptr %cur429, align 8, !dbg !186
    #dbg_declare(ptr %cur429, !98, !DIExpression(), !187)
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !180
  %effective_rhs431 = load i64, ptr %effective_rhs70, align 8, !dbg !180
  %a.ptr432 = inttoptr i64 %ctx430 to ptr, !dbg !180
  %a.ptr433 = inttoptr i64 %payload376 to ptr, !dbg !180
  %call434 = call i64 @bitslice_insert(ptr %a.ptr432, i64 %call428, i64 %effective_rhs431, ptr %a.ptr433), !dbg !180
  %updated = alloca i64, align 8, !dbg !180
  store i64 %call434, ptr %updated, align 8, !dbg !180
    #dbg_declare(ptr %updated, !99, !DIExpression(), !188)
  %ctx435 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr436 = inttoptr i64 %ctx435 to ptr, !dbg !180
  %fget437 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr436), !dbg !180
  %call438 = call i64 @LLVMBuildStore(i64 %fget437, i64 %call434, i64 %call414), !dbg !180
  br label %merge421, !dbg !180

else420:                                          ; preds = %match.arm402
  br label %merge421, !dbg !180

merge421:                                         ; preds = %else420, %then419
  %ifval439 = phi i64 [ %call438, %then419 ], [ 0, %else420 ], !dbg !180
  store i64 %ifval439, ptr %match.res390, align 8, !dbg !180
  br label %match.end401, !dbg !180

match.arm440:                                     ; preds = %match.next408
  %ctx441 = load i64, ptr %ctx, align 8, !dbg !180
  %call442 = call i64 @CodegenCtx.error(i64 %ctx441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !180
  store i64 %call442, ptr %match.res390, align 8, !dbg !180
  br label %match.end401, !dbg !180

match.arm444:                                     ; preds = %match.next373
  %ctx445 = load i64, ptr %ctx, align 8, !dbg !137
  %s446 = load i64, ptr %s, align 8, !dbg !137
  %xm.ptr447 = inttoptr i64 %s446 to ptr, !dbg !137
  %fget448 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr447), !dbg !137
  %call449 = call i64 @codegen_expr(i64 %ctx445, i64 %fget448), !dbg !137
  %_target = alloca i64, align 8, !dbg !137
  store i64 %call449, ptr %_target, align 8, !dbg !137
    #dbg_declare(ptr %_target, !100, !DIExpression(), !189)
  store i64 %call449, ptr %match.res74, align 8, !dbg !137
  br label %match.end85, !dbg !137
}

declare ptr @Stmt.Return(i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

define internal i64 @codegen_return(ptr %0, ptr %1) !dbg !190 {
entry:
  %ctx = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %ctx, align 8, !dbg !138
  %s = alloca ptr, align 8, !dbg !138
  store ptr %1, ptr %s, align 8, !dbg !138
  %s1 = load i64, ptr %s, align 8, !dbg !205
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !205
  %fget = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr), !dbg !205
  %ret_val = alloca i64, align 8, !dbg !205
  store i64 %fget, ptr %ret_val, align 8, !dbg !205
    #dbg_declare(ptr %ret_val, !192, !DIExpression(), !206)
  %call = call i64 @abi_is_typed(), !dbg !207
  %ne = icmp ne i64 %call, 0, !dbg !207
  %ne.i64 = zext i1 %ne to i64, !dbg !207
  %use_typed = alloca i64, align 8, !dbg !207
  store i64 %ne.i64, ptr %use_typed, align 8, !dbg !207
    #dbg_declare(ptr %use_typed, !193, !DIExpression(), !208)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !209
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !209
    #dbg_declare(ptr %actual_ret_is_ptr, !194, !DIExpression(), !210)
  %and.l = trunc i64 %ne.i64 to i1, !dbg !209
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !209

and.rhs:                                          ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !209
  %fget4 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr3), !dbg !209
  %ne5 = icmp ne i64 %fget4, 0, !dbg !209
  %ne.i646 = zext i1 %ne5 to i64, !dbg !209
  %and.r = trunc i64 %ne.i646 to i1, !dbg !209
  br label %and.merge, !dbg !209

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i646, %and.rhs ], !dbg !209
  %cond = trunc i64 %and to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %and.merge
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !211
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !211
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !211
  %call10 = call i64 @LLVMGlobalGetValueType(i64 %fget9), !dbg !211
  %fn_llvm_ty = alloca i64, align 8, !dbg !211
  store i64 %call10, ptr %fn_llvm_ty, align 8, !dbg !211
    #dbg_declare(ptr %fn_llvm_ty, !195, !DIExpression(), !212)
  %call11 = call i64 @LLVMGetReturnType(i64 %call10), !dbg !213
  %fn_ret_llvm = alloca i64, align 8, !dbg !213
  store i64 %call11, ptr %fn_ret_llvm, align 8, !dbg !213
    #dbg_declare(ptr %fn_ret_llvm, !196, !DIExpression(), !214)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !215
  %xm.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !215
  %fget14 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr13), !dbg !215
  %eq = icmp eq i64 %call11, %fget14, !dbg !215
  %eq.i64 = zext i1 %eq to i64, !dbg !215
  store i64 %eq.i64, ptr %actual_ret_is_ptr, align 8, !dbg !215
  br label %merge, !dbg !215

else:                                             ; preds = %and.merge
  br label %merge, !dbg !215

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %eq.i64, %then ], [ 0, %else ], !dbg !215
  %match.res = alloca i64, align 8, !dbg !215
  store i64 0, ptr %match.res, align 8, !dbg !215
  %tag = and i64 %fget, 255, !dbg !215
  %tag.val = call i64 @Option.Some(), !dbg !215
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !215
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !215

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !216
  ret i64 0, !dbg !217

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %fget, 8, !dbg !215
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !218
  %call16 = call i64 @codegen_expr(i64 %ctx15, i64 %payload), !dbg !218
  %val = alloca i64, align 8, !dbg !218
  store i64 %call16, ptr %val, align 8, !dbg !218
    #dbg_declare(ptr %val, !197, !DIExpression(), !219)
  %rv = alloca i64, align 8, !dbg !220
  store i64 %call16, ptr %rv, align 8, !dbg !220
    #dbg_declare(ptr %rv, !198, !DIExpression(), !221)
  %rv17 = load i64, ptr %rv, align 8, !dbg !220
  %eq18 = icmp eq i64 %rv17, 0, !dbg !220
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !220
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !220
  br i1 %cond20, label %then21, label %else22, !dbg !220

match.next:                                       ; preds = %merge
  %tag.val110 = call i64 @Option.None(), !dbg !222
  %match.cmp111 = icmp eq i64 %tag, %tag.val110, !dbg !222
  br i1 %match.cmp111, label %match.arm109, label %match.end, !dbg !222

then21:                                           ; preds = %match.arm
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !223
  %a.ptr = inttoptr i64 %ctx24 to ptr, !dbg !223
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !223
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !223
  store i64 %call26, ptr %rv, align 8, !dbg !223
  br label %merge23, !dbg !223

else22:                                           ; preds = %match.arm
  br label %merge23, !dbg !223

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !223
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !223
  %rv29 = load i64, ptr %rv, align 8, !dbg !223
  %call30 = call i64 @emit_defer_cleanup(i64 %ctx28, i64 %rv29), !dbg !223
  %cond31 = trunc i64 %ne.i64 to i1, !dbg !223
  br i1 %cond31, label %then32, label %else33, !dbg !223

then32:                                           ; preds = %merge23
  %call35 = call ptr @abi_get_fn_ret(), !dbg !224
  %r.nat = ptrtoint ptr %call35 to i64, !dbg !224
  %ret_name = alloca i64, align 8, !dbg !224
  store i64 %r.nat, ptr %ret_name, align 8, !dbg !224
    #dbg_declare(ptr %ret_name, !199, !DIExpression(), !225)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !224
  %cond36 = trunc i64 %streq to i1, !dbg !224
  br i1 %cond36, label %then37, label %else38, !dbg !224

else33:                                           ; preds = %merge23
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !226
  %fget105 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr104), !dbg !226
  %rv106 = load i64, ptr %rv, align 8, !dbg !226
  %call107 = call i64 @LLVMBuildRet(i64 %fget105, i64 %rv106), !dbg !226
  br label %merge34, !dbg !226

merge34:                                          ; preds = %else33, %merge39
  %ifval108 = phi i64 [ %ifval102, %merge39 ], [ %call107, %else33 ], !dbg !226
  ret i64 %call16, !dbg !222

then37:                                           ; preds = %then32
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !224
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !224
  %call43 = call i64 @LLVMBuildRetVoid(i64 %fget42), !dbg !224
  br label %merge39, !dbg !224

else38:                                           ; preds = %then32
  %typed_rv = alloca i64, align 8, !dbg !227
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !227
  %fget46 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr45), !dbg !227
  %rv47 = load i64, ptr %rv, align 8, !dbg !227
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !227
  %fget50 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr49), !dbg !227
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !227
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr52), !dbg !227
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !227
  %fget56 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr55), !dbg !227
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !227
  %fget59 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr58), !dbg !227
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !227
  %fget62 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr61), !dbg !227
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !227
  %fget65 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr64), !dbg !227
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !227
  %fget68 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr67), !dbg !227
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !227
  %a.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !227
  %call71 = call i64 @codegen_target_ptr_bits(ptr %a.ptr70), !dbg !227
  %a.ptr72 = inttoptr i64 %r.nat to ptr, !dbg !227
  %call73 = call i64 @i64_to_typed_ret(i64 %fget46, i64 %rv47, ptr %a.ptr72, i64 %fget50, i64 %fget53, i64 %fget56, i64 %fget59, i64 %fget62, i64 %fget65, i64 %fget68, i64 %call71), !dbg !227
  store i64 %call73, ptr %typed_rv, align 8, !dbg !227
    #dbg_declare(ptr %typed_rv, !200, !DIExpression(), !228)
  %actual_ret_is_ptr74 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !227
  %and.l75 = trunc i64 %actual_ret_is_ptr74 to i1, !dbg !227
  br i1 %and.l75, label %and.rhs76, label %and.merge77, !dbg !227

merge39:                                          ; preds = %merge87, %then37
  %ifval102 = phi i64 [ %call43, %then37 ], [ %call101, %merge87 ], !dbg !226
  br label %merge34, !dbg !226

and.rhs76:                                        ; preds = %else38
  %typed_rv78 = load i64, ptr %typed_rv, align 8, !dbg !227
  %rv79 = load i64, ptr %rv, align 8, !dbg !227
  %eq80 = icmp eq i64 %typed_rv78, %rv79, !dbg !227
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !227
  %and.r82 = trunc i64 %eq.i6481 to i1, !dbg !227
  br label %and.merge77, !dbg !227

and.merge77:                                      ; preds = %and.rhs76, %else38
  %and83 = phi i64 [ 0, %else38 ], [ %eq.i6481, %and.rhs76 ], !dbg !227
  %cond84 = trunc i64 %and83 to i1, !dbg !227
  br i1 %cond84, label %then85, label %else86, !dbg !227

then85:                                           ; preds = %and.merge77
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !226
  %fget90 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr89), !dbg !226
  %rv91 = load i64, ptr %rv, align 8, !dbg !226
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !226
  %fget94 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr93), !dbg !226
  %call95 = call i64 @LLVMBuildIntToPtr(i64 %fget90, i64 %rv91, i64 %fget94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !226
  store i64 %call95, ptr %typed_rv, align 8, !dbg !226
  br label %merge87, !dbg !226

else86:                                           ; preds = %and.merge77
  br label %merge87, !dbg !226

merge87:                                          ; preds = %else86, %then85
  %ifval96 = phi i64 [ %call95, %then85 ], [ 0, %else86 ], !dbg !226
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !226
  %fget99 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr98), !dbg !226
  %typed_rv100 = load i64, ptr %typed_rv, align 8, !dbg !226
  %call101 = call i64 @LLVMBuildRet(i64 %fget99, i64 %typed_rv100), !dbg !226
  br label %merge39, !dbg !226

match.arm109:                                     ; preds = %match.next
  %cond112 = trunc i64 %ne.i64 to i1, !dbg !222
  br i1 %cond112, label %then113, label %else114, !dbg !222

then113:                                          ; preds = %match.arm109
  %call116 = call ptr @abi_get_fn_ret(), !dbg !229
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !229
  %ret_name118 = alloca i64, align 8, !dbg !229
  store i64 %r.nat117, ptr %ret_name118, align 8, !dbg !229
    #dbg_declare(ptr %ret_name118, !201, !DIExpression(), !230)
  %streq119 = call i64 @str_eq(i64 %r.nat117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !229
  %cond120 = trunc i64 %streq119 to i1, !dbg !229
  br i1 %cond120, label %then121, label %else122, !dbg !229

else114:                                          ; preds = %match.arm109
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !231
  %a.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !231
  %call194 = call i64 @codegen_target_ty_size(ptr %a.ptr193), !dbg !231
  %call195 = call i64 @LLVMConstInt(i64 %call194, i64 0, i64 0), !dbg !231
  %zero196 = alloca i64, align 8, !dbg !231
  store i64 %call195, ptr %zero196, align 8, !dbg !231
    #dbg_declare(ptr %zero196, !204, !DIExpression(), !232)
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !231
  %call198 = call i64 @emit_defer_cleanup(i64 %ctx197, i64 %call195), !dbg !231
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !231
  %fget201 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr200), !dbg !231
  %call202 = call i64 @LLVMBuildRet(i64 %fget201, i64 %call195), !dbg !231
  br label %merge115, !dbg !231

merge115:                                         ; preds = %else114, %merge123
  %ifval203 = phi i64 [ %ifval191, %merge123 ], [ %call202, %else114 ], !dbg !231
  ret i64 0, !dbg !216

then121:                                          ; preds = %then113
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !229
  %call125 = call i64 @emit_defer_cleanup(i64 %ctx124, i64 0), !dbg !229
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !229
  %xm.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !229
  %fget128 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr127), !dbg !229
  %call129 = call i64 @LLVMBuildRetVoid(i64 %fget128), !dbg !229
  br label %merge123, !dbg !229

else122:                                          ; preds = %then113
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !233
  %a.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !233
  %call132 = call i64 @codegen_target_ty_size(ptr %a.ptr131), !dbg !233
  %call133 = call i64 @LLVMConstInt(i64 %call132, i64 0, i64 0), !dbg !233
  %zero = alloca i64, align 8, !dbg !233
  store i64 %call133, ptr %zero, align 8, !dbg !233
    #dbg_declare(ptr %zero, !202, !DIExpression(), !234)
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !233
  %call135 = call i64 @emit_defer_cleanup(i64 %ctx134, i64 %call133), !dbg !233
  %typed_zero = alloca i64, align 8, !dbg !235
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !235
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !235
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !235
  %fget141 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr140), !dbg !235
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !235
  %fget144 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr143), !dbg !235
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !235
  %fget147 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr146), !dbg !235
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !235
  %fget150 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr149), !dbg !235
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !235
  %fget153 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr152), !dbg !235
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !235
  %fget156 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr155), !dbg !235
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !235
  %fget159 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr158), !dbg !235
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !235
  %a.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !235
  %call162 = call i64 @codegen_target_ptr_bits(ptr %a.ptr161), !dbg !235
  %a.ptr163 = inttoptr i64 %r.nat117 to ptr, !dbg !235
  %call164 = call i64 @i64_to_typed_ret(i64 %fget138, i64 %call133, ptr %a.ptr163, i64 %fget141, i64 %fget144, i64 %fget147, i64 %fget150, i64 %fget153, i64 %fget156, i64 %fget159, i64 %call162), !dbg !235
  store i64 %call164, ptr %typed_zero, align 8, !dbg !235
    #dbg_declare(ptr %typed_zero, !203, !DIExpression(), !236)
  %actual_ret_is_ptr165 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !235
  %and.l166 = trunc i64 %actual_ret_is_ptr165 to i1, !dbg !235
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !235

merge123:                                         ; preds = %merge177, %then121
  %ifval191 = phi i64 [ %call129, %then121 ], [ %call190, %merge177 ], !dbg !237
  br label %merge115, !dbg !237

and.rhs167:                                       ; preds = %else122
  %typed_zero169 = load i64, ptr %typed_zero, align 8, !dbg !235
  %eq170 = icmp eq i64 %typed_zero169, %call133, !dbg !235
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !235
  %and.r172 = trunc i64 %eq.i64171 to i1, !dbg !235
  br label %and.merge168, !dbg !235

and.merge168:                                     ; preds = %and.rhs167, %else122
  %and173 = phi i64 [ 0, %else122 ], [ %eq.i64171, %and.rhs167 ], !dbg !235
  %cond174 = trunc i64 %and173 to i1, !dbg !235
  br i1 %cond174, label %then175, label %else176, !dbg !235

then175:                                          ; preds = %and.merge168
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !237
  %fget180 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr179), !dbg !237
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !237
  %fget183 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr182), !dbg !237
  %call184 = call i64 @LLVMBuildIntToPtr(i64 %fget180, i64 %call133, i64 %fget183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !237
  store i64 %call184, ptr %typed_zero, align 8, !dbg !237
  br label %merge177, !dbg !237

else176:                                          ; preds = %and.merge168
  br label %merge177, !dbg !237

merge177:                                         ; preds = %else176, %then175
  %ifval185 = phi i64 [ %call184, %then175 ], [ 0, %else176 ], !dbg !237
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr187 = inttoptr i64 %ctx186 to ptr, !dbg !237
  %fget188 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr187), !dbg !237
  %typed_zero189 = load i64, ptr %typed_zero, align 8, !dbg !237
  %call190 = call i64 @LLVMBuildRet(i64 %fget188, i64 %typed_zero189), !dbg !237
  br label %merge123, !dbg !237
}

declare ptr @Stmt.Expr(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @ExprStmt.__field_get_expr(i64)

declare ptr @Stmt.For(i64)

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @codegen_for(i64, i64)

declare ptr @Stmt.Break(i64)

declare i64 @BreakStmt.__field_get_pos(i64)

declare i64 @codegen_break(i64)

declare ptr @Stmt.Continue(i64)

declare i64 @ContinueStmt.__field_get_pos(i64)

declare i64 @codegen_continue(i64)

declare ptr @Stmt.Defer(i64)

declare i64 @DeferStmt.__field_get_pos(i64)

declare i64 @codegen_defer_call(i64, i64, i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare ptr @Stmt.Errdefer(i64)

declare i64 @ErrdeferStmt.__field_get_pos(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define ptr @detect_expr_type(ptr %0, ptr %1) !dbg !238 {
entry:
  %ctx = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %ctx, align 8, !dbg !257
  %expr = alloca ptr, align 8, !dbg !257
  store ptr %1, ptr %expr, align 8, !dbg !257
  %expr1 = load ptr, ptr %expr, align 8, !dbg !261
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !261
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !261
  %call = call ptr @detect_struct_type(ptr %a.ptr), !dbg !261
  %r.nat = ptrtoint ptr %call to i64, !dbg !261
  %st = alloca i64, align 8, !dbg !261
  store i64 %r.nat, ptr %st, align 8, !dbg !261
    #dbg_declare(ptr %st, !240, !DIExpression(), !262)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !261
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !261
  %strne = zext i1 %strne.cmp to i64, !dbg !261
  %cond = trunc i64 %strne to i1, !dbg !261
  br i1 %cond, label %then, label %else, !dbg !261

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !263
  ret ptr %ret.ptr, !dbg !263

else:                                             ; preds = %entry
  br label %merge, !dbg !263

merge:                                            ; preds = %else
  %expr2 = load ptr, ptr %expr, align 8, !dbg !263
  %v.i643 = ptrtoint ptr %expr2 to i64, !dbg !263
  %match.res = alloca i64, align 8, !dbg !263
  store i64 0, ptr %match.res, align 8, !dbg !263
  %is.null = icmp eq i64 %v.i643, 0, !dbg !263
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !263

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !263
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !263
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !263
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !263
  br label %tag.done, !dbg !263

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !263
  br label %tag.done, !dbg !263

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !263
  %ctor.ptr = call ptr @Expr.StringLit(), !dbg !263
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !263
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !263
  %ctag = zext i8 %ctag.i8 to i64, !dbg !263
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !263
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !263

match.end:                                        ; preds = %match.arm363, %merge275, %merge207, %match.end82, %merge58, %merge33
  %match.val364 = load i64, ptr %match.res, align 8, !dbg !264
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !265

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !263
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !263
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !263
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !266

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.FloatLit(), !dbg !266
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !266
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !266
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !266
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !266
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !266

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i643 to ptr, !dbg !266
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !266
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !266
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !267

match.next10:                                     ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.Ident(), !dbg !267
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !267
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !267
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !267
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !267
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !267

match.arm14:                                      ; preds = %match.next10
  %subj.ptr221 = inttoptr i64 %v.i643 to ptr, !dbg !267
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !267
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !267
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !268
  %call25 = call i64 @IdentExpr.__field_get_name(i64 %payload23), !dbg !268
  %call26 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx24, i64 %call25), !dbg !268
  %t = alloca i64, align 8, !dbg !268
  store i64 %call26, ptr %t, align 8, !dbg !268
    #dbg_declare(ptr %t, !241, !DIExpression(), !269)
  %streq27 = call i64 @str_eq(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !268
  %strne.cmp28 = icmp eq i64 %streq27, 0, !dbg !268
  %strne29 = zext i1 %strne.cmp28 to i64, !dbg !268
  %cond30 = trunc i64 %strne29 to i1, !dbg !268
  br i1 %cond30, label %then31, label %else32, !dbg !268

match.next20:                                     ; preds = %match.next10
  %ctor.ptr36 = call ptr @Expr.Field(), !dbg !270
  %ctag.ptr37 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !270
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !270
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !270
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !270
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !270

then31:                                           ; preds = %match.arm14
  %ret.ptr34 = inttoptr i64 %call26 to ptr, !dbg !270
  ret ptr %ret.ptr34, !dbg !270

else32:                                           ; preds = %match.arm14
  br label %merge33, !dbg !270

merge33:                                          ; preds = %else32
  store i64 0, ptr %match.res, align 8, !dbg !270
  br label %match.end, !dbg !270

match.arm35:                                      ; preds = %match.next20
  %subj.ptr242 = inttoptr i64 %v.i643 to ptr, !dbg !270
  %pay.ptr43 = getelementptr inbounds nuw %Expr, ptr %subj.ptr242, i32 0, i32 1, !dbg !270
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !270
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !271
  %expr46 = load ptr, ptr %expr, align 8, !dbg !271
  %v.i6447 = ptrtoint ptr %expr46 to i64, !dbg !271
  %a.ptr48 = inttoptr i64 %ctx45 to ptr, !dbg !271
  %a.ptr49 = inttoptr i64 %v.i6447 to ptr, !dbg !271
  %call50 = call ptr @infer_field_expr_type(ptr %a.ptr48, ptr %a.ptr49), !dbg !271
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !271
  %ft = alloca i64, align 8, !dbg !271
  store i64 %r.nat51, ptr %ft, align 8, !dbg !271
    #dbg_declare(ptr %ft, !242, !DIExpression(), !272)
  %streq52 = call i64 @str_eq(i64 %r.nat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !271
  %strne.cmp53 = icmp eq i64 %streq52, 0, !dbg !271
  %strne54 = zext i1 %strne.cmp53 to i64, !dbg !271
  %cond55 = trunc i64 %strne54 to i1, !dbg !271
  br i1 %cond55, label %then56, label %else57, !dbg !271

match.next41:                                     ; preds = %match.next20
  %ctor.ptr61 = call ptr @Expr.Call(), !dbg !273
  %ctag.ptr62 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr61, i32 0, i32 0, !dbg !273
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !273
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !273
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !273
  br i1 %match.cmp65, label %match.arm60, label %match.next66, !dbg !273

then56:                                           ; preds = %match.arm35
  %ret.ptr59 = inttoptr i64 %r.nat51 to ptr, !dbg !273
  ret ptr %ret.ptr59, !dbg !273

else57:                                           ; preds = %match.arm35
  br label %merge58, !dbg !273

merge58:                                          ; preds = %else57
  store i64 0, ptr %match.res, align 8, !dbg !273
  br label %match.end, !dbg !273

match.arm60:                                      ; preds = %match.next41
  %subj.ptr267 = inttoptr i64 %v.i643 to ptr, !dbg !273
  %pay.ptr68 = getelementptr inbounds nuw %Expr, ptr %subj.ptr267, i32 0, i32 1, !dbg !273
  %payload69 = load i64, ptr %pay.ptr68, align 8, !dbg !273
  %call70 = call i64 @CallExpr.__field_get_func(i64 %payload69), !dbg !274
  %callee = alloca i64, align 8, !dbg !274
  store i64 %call70, ptr %callee, align 8, !dbg !274
    #dbg_declare(ptr %callee, !243, !DIExpression(), !275)
  %match.res71 = alloca i64, align 8, !dbg !274
  store i64 0, ptr %match.res71, align 8, !dbg !274
  %is.null72 = icmp eq i64 %call70, 0, !dbg !274
  br i1 %is.null72, label %tag.null74, label %tag.gep73, !dbg !274

match.next66:                                     ; preds = %match.next41
  %ctor.ptr173 = call ptr @Expr.Index(), !dbg !276
  %ctag.ptr174 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr173, i32 0, i32 0, !dbg !276
  %ctag.i8175 = load i8, ptr %ctag.ptr174, align 1, !dbg !276
  %ctag176 = zext i8 %ctag.i8175 to i64, !dbg !276
  %match.cmp177 = icmp eq i64 %tag, %ctag176, !dbg !276
  br i1 %match.cmp177, label %match.arm172, label %match.next178, !dbg !276

tag.gep73:                                        ; preds = %match.arm60
  %subj.ptr76 = inttoptr i64 %call70 to ptr, !dbg !274
  %tag.ptr77 = getelementptr inbounds nuw %Expr, ptr %subj.ptr76, i32 0, i32 0, !dbg !274
  %tag.i878 = load i8, ptr %tag.ptr77, align 1, !dbg !274
  %tag.ext79 = zext i8 %tag.i878 to i64, !dbg !274
  br label %tag.done75, !dbg !274

tag.null74:                                       ; preds = %match.arm60
  %tag.mask80 = and i64 %call70, 255, !dbg !274
  br label %tag.done75, !dbg !274

tag.done75:                                       ; preds = %tag.null74, %tag.gep73
  %tag81 = phi i64 [ %tag.ext79, %tag.gep73 ], [ %tag.mask80, %tag.null74 ], !dbg !274
  %ctor.ptr84 = call ptr @Expr.Ident(), !dbg !274
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !274
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !274
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !274
  %match.cmp88 = icmp eq i64 %tag81, %ctag87, !dbg !274
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !274

match.end82:                                      ; preds = %match.arm170, %merge169, %merge102
  %match.val171 = load i64, ptr %match.res71, align 8, !dbg !276
  store i64 %match.val171, ptr %match.res, align 8, !dbg !276
  br label %match.end, !dbg !276

match.arm83:                                      ; preds = %tag.done75
  %subj.ptr290 = inttoptr i64 %call70 to ptr, !dbg !274
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !274
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !274
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !277
  %call94 = call i64 @IdentExpr.__field_get_name(i64 %payload92), !dbg !277
  %call95 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx93, i64 %call94), !dbg !277
  %ret = alloca i64, align 8, !dbg !277
  store i64 %call95, ptr %ret, align 8, !dbg !277
    #dbg_declare(ptr %ret, !244, !DIExpression(), !278)
  %streq96 = call i64 @str_eq(i64 %call95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !277
  %strne.cmp97 = icmp eq i64 %streq96, 0, !dbg !277
  %strne98 = zext i1 %strne.cmp97 to i64, !dbg !277
  %cond99 = trunc i64 %strne98 to i1, !dbg !277
  br i1 %cond99, label %then100, label %else101, !dbg !277

match.next89:                                     ; preds = %tag.done75
  %ctor.ptr105 = call ptr @Expr.Field(), !dbg !279
  %ctag.ptr106 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr105, i32 0, i32 0, !dbg !279
  %ctag.i8107 = load i8, ptr %ctag.ptr106, align 1, !dbg !279
  %ctag108 = zext i8 %ctag.i8107 to i64, !dbg !279
  %match.cmp109 = icmp eq i64 %tag81, %ctag108, !dbg !279
  br i1 %match.cmp109, label %match.arm104, label %match.next110, !dbg !279

then100:                                          ; preds = %match.arm83
  %ret.ptr103 = inttoptr i64 %call95 to ptr, !dbg !279
  ret ptr %ret.ptr103, !dbg !279

else101:                                          ; preds = %match.arm83
  br label %merge102, !dbg !279

merge102:                                         ; preds = %else101
  store i64 0, ptr %match.res71, align 8, !dbg !279
  br label %match.end82, !dbg !279

match.arm104:                                     ; preds = %match.next89
  %subj.ptr2111 = inttoptr i64 %call70 to ptr, !dbg !279
  %pay.ptr112 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2111, i32 0, i32 1, !dbg !279
  %payload113 = load i64, ptr %pay.ptr112, align 8, !dbg !279
  %call114 = call i64 @FieldExpr.__field_get_field(i64 %payload113), !dbg !280
  %field_name = alloca i64, align 8, !dbg !280
  store i64 %call114, ptr %field_name, align 8, !dbg !280
    #dbg_declare(ptr %field_name, !245, !DIExpression(), !281)
  %call115 = call i64 @FieldExpr.__field_get_x(i64 %payload113), !dbg !282
  %x = alloca i64, align 8, !dbg !282
  store i64 %call115, ptr %x, align 8, !dbg !282
    #dbg_declare(ptr %x, !246, !DIExpression(), !283)
  %match.res116 = alloca i64, align 8, !dbg !282
  store i64 0, ptr %match.res116, align 8, !dbg !282
  %is.null117 = icmp eq i64 %call115, 0, !dbg !282
  br i1 %is.null117, label %tag.null119, label %tag.gep118, !dbg !282

match.next110:                                    ; preds = %match.next89
  br label %match.arm170, !dbg !276

tag.gep118:                                       ; preds = %match.arm104
  %subj.ptr121 = inttoptr i64 %call115 to ptr, !dbg !282
  %tag.ptr122 = getelementptr inbounds nuw %Expr, ptr %subj.ptr121, i32 0, i32 0, !dbg !282
  %tag.i8123 = load i8, ptr %tag.ptr122, align 1, !dbg !282
  %tag.ext124 = zext i8 %tag.i8123 to i64, !dbg !282
  br label %tag.done120, !dbg !282

tag.null119:                                      ; preds = %match.arm104
  %tag.mask125 = and i64 %call115, 255, !dbg !282
  br label %tag.done120, !dbg !282

tag.done120:                                      ; preds = %tag.null119, %tag.gep118
  %tag126 = phi i64 [ %tag.ext124, %tag.gep118 ], [ %tag.mask125, %tag.null119 ], !dbg !282
  %ctor.ptr129 = call ptr @Expr.Ident(), !dbg !282
  %ctag.ptr130 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr129, i32 0, i32 0, !dbg !282
  %ctag.i8131 = load i8, ptr %ctag.ptr130, align 1, !dbg !282
  %ctag132 = zext i8 %ctag.i8131 to i64, !dbg !282
  %match.cmp133 = icmp eq i64 %tag126, %ctag132, !dbg !282
  br i1 %match.cmp133, label %match.arm128, label %match.next134, !dbg !282

match.end127:                                     ; preds = %match.arm163, %merge147
  %match.val = load i64, ptr %match.res116, align 8, !dbg !284
  %a.ptr164 = inttoptr i64 %call114 to ptr, !dbg !284
  %call165 = call i1 @is_string_method(ptr %a.ptr164), !dbg !284
  %p.nat = zext i1 %call165 to i64, !dbg !284
  %cond166 = trunc i64 %p.nat to i1, !dbg !284
  br i1 %cond166, label %then167, label %else168, !dbg !284

match.arm128:                                     ; preds = %tag.done120
  %subj.ptr2135 = inttoptr i64 %call115 to ptr, !dbg !282
  %pay.ptr136 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2135, i32 0, i32 1, !dbg !282
  %payload137 = load i64, ptr %pay.ptr136, align 8, !dbg !282
  %call138 = call i64 @IdentExpr.__field_get_name(i64 %payload137), !dbg !285
  %obj_name = alloca i64, align 8, !dbg !285
  store i64 %call138, ptr %obj_name, align 8, !dbg !285
    #dbg_declare(ptr %obj_name, !247, !DIExpression(), !286)
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !287
  %call140 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx139, i64 %call138), !dbg !287
  %obj_type = alloca i64, align 8, !dbg !287
  store i64 %call140, ptr %obj_type, align 8, !dbg !287
    #dbg_declare(ptr %obj_type, !248, !DIExpression(), !288)
  %streq141 = call i64 @str_eq(i64 %call140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !287
  %strne.cmp142 = icmp eq i64 %streq141, 0, !dbg !287
  %strne143 = zext i1 %strne.cmp142 to i64, !dbg !287
  %cond144 = trunc i64 %strne143 to i1, !dbg !287
  br i1 %cond144, label %then145, label %else146, !dbg !287

match.next134:                                    ; preds = %tag.done120
  br label %match.arm163, !dbg !284

then145:                                          ; preds = %match.arm128
  %a.ptr148 = inttoptr i64 %call140 to ptr, !dbg !289
  %a.ptr149 = inttoptr i64 %call114 to ptr, !dbg !289
  %call150 = call ptr @vela_str_concat3(ptr %a.ptr148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), ptr %a.ptr149), !dbg !289
  %r.nat151 = ptrtoint ptr %call150 to i64, !dbg !289
  %mangled = alloca i64, align 8, !dbg !289
  store i64 %r.nat151, ptr %mangled, align 8, !dbg !289
    #dbg_declare(ptr %mangled, !249, !DIExpression(), !290)
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !291
  %call153 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx152, i64 %r.nat151), !dbg !291
  %ret154 = alloca i64, align 8, !dbg !291
  store i64 %call153, ptr %ret154, align 8, !dbg !291
    #dbg_declare(ptr %ret154, !250, !DIExpression(), !292)
  %streq155 = call i64 @str_eq(i64 %call153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !291
  %strne.cmp156 = icmp eq i64 %streq155, 0, !dbg !291
  %strne157 = zext i1 %strne.cmp156 to i64, !dbg !291
  %cond158 = trunc i64 %strne157 to i1, !dbg !291
  br i1 %cond158, label %then159, label %else160, !dbg !291

else146:                                          ; preds = %match.arm128
  br label %merge147, !dbg !284

merge147:                                         ; preds = %else146, %merge161
  %ifval = phi i64 [ 0, %merge161 ], [ 0, %else146 ], !dbg !284
  store i64 %ifval, ptr %match.res116, align 8, !dbg !284
  br label %match.end127, !dbg !284

then159:                                          ; preds = %then145
  %ret.ptr162 = inttoptr i64 %call153 to ptr, !dbg !284
  ret ptr %ret.ptr162, !dbg !284

else160:                                          ; preds = %then145
  br label %merge161, !dbg !284

merge161:                                         ; preds = %else160
  br label %merge147, !dbg !284

match.arm163:                                     ; preds = %match.next134
  br label %match.end127, !dbg !284

then167:                                          ; preds = %match.end127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !276

else168:                                          ; preds = %match.end127
  br label %merge169, !dbg !276

merge169:                                         ; preds = %else168
  store i64 0, ptr %match.res71, align 8, !dbg !276
  br label %match.end82, !dbg !276

match.arm170:                                     ; preds = %match.next110
  br label %match.end82, !dbg !276

match.arm172:                                     ; preds = %match.next66
  %subj.ptr2179 = inttoptr i64 %v.i643 to ptr, !dbg !276
  %pay.ptr180 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2179, i32 0, i32 1, !dbg !276
  %payload181 = load i64, ptr %pay.ptr180, align 8, !dbg !276
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !293
  %a.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !293
  %a.ptr184 = inttoptr i64 %payload181 to ptr, !dbg !293
  %call185 = call ptr @infer_index_elem_type(ptr %a.ptr183, ptr %a.ptr184), !dbg !293
  %r.nat186 = ptrtoint ptr %call185 to i64, !dbg !293
  %elem = alloca i64, align 8, !dbg !293
  store i64 %r.nat186, ptr %elem, align 8, !dbg !293
    #dbg_declare(ptr %elem, !251, !DIExpression(), !294)
  %streq187 = call i64 @str_eq(i64 %r.nat186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !293
  %strne.cmp188 = icmp eq i64 %streq187, 0, !dbg !293
  %strne189 = zext i1 %strne.cmp188 to i64, !dbg !293
  %cond190 = trunc i64 %strne189 to i1, !dbg !293
  br i1 %cond190, label %then191, label %else192, !dbg !293

match.next178:                                    ; preds = %match.next66
  %ctor.ptr260 = call ptr @Expr.Binary(), !dbg !295
  %ctag.ptr261 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr260, i32 0, i32 0, !dbg !295
  %ctag.i8262 = load i8, ptr %ctag.ptr261, align 1, !dbg !295
  %ctag263 = zext i8 %ctag.i8262 to i64, !dbg !295
  %match.cmp264 = icmp eq i64 %tag, %ctag263, !dbg !295
  br i1 %match.cmp264, label %match.arm259, label %match.next265, !dbg !295

then191:                                          ; preds = %match.arm172
  %ret.ptr194 = inttoptr i64 %r.nat186 to ptr, !dbg !296
  ret ptr %ret.ptr194, !dbg !296

else192:                                          ; preds = %match.arm172
  br label %merge193, !dbg !296

merge193:                                         ; preds = %else192
  %call195 = call i64 @IndexExpr.__field_get_x(i64 %payload181), !dbg !297
  %x196 = alloca i64, align 8, !dbg !297
  store i64 %call195, ptr %x196, align 8, !dbg !297
    #dbg_declare(ptr %x196, !252, !DIExpression(), !298)
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !299
  %a.ptr198 = inttoptr i64 %ctx197 to ptr, !dbg !299
  %a.ptr199 = inttoptr i64 %call195 to ptr, !dbg !299
  %call200 = call ptr @detect_expr_type(ptr %a.ptr198, ptr %a.ptr199), !dbg !299
  %r.nat201 = ptrtoint ptr %call200 to i64, !dbg !299
  %xt = alloca i64, align 8, !dbg !299
  store i64 %r.nat201, ptr %xt, align 8, !dbg !299
    #dbg_declare(ptr %xt, !253, !DIExpression(), !300)
  %a.ptr202 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call203 = call i64 @strlen(ptr %a.ptr202), !dbg !301
  %n = alloca i64, align 8, !dbg !301
  store i64 %call203, ptr %n, align 8, !dbg !301
    #dbg_declare(ptr %n, !254, !DIExpression(), !302)
  %ge = icmp sge i64 %call203, 7, !dbg !301
  %ge.i64 = zext i1 %ge to i64, !dbg !301
  %cond204 = trunc i64 %ge.i64 to i1, !dbg !301
  br i1 %cond204, label %then205, label %else206, !dbg !301

then205:                                          ; preds = %merge193
  %a.ptr208 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call209 = call i64 @byte_at(ptr %a.ptr208, i64 0), !dbg !301
  %eq = icmp eq i64 %call209, 76, !dbg !301
  %eq.i64 = zext i1 %eq to i64, !dbg !301
  %and.l = trunc i64 %eq.i64 to i1, !dbg !301
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !301

else206:                                          ; preds = %merge193
  br label %merge207, !dbg !295

merge207:                                         ; preds = %else206, %merge253
  %ifval258 = phi i64 [ 0, %merge253 ], [ 0, %else206 ], !dbg !295
  store i64 %ifval258, ptr %match.res, align 8, !dbg !295
  br label %match.end, !dbg !295

and.rhs:                                          ; preds = %then205
  %a.ptr210 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call211 = call i64 @byte_at(ptr %a.ptr210, i64 1), !dbg !301
  %eq212 = icmp eq i64 %call211, 105, !dbg !301
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !301
  %and.r = trunc i64 %eq.i64213 to i1, !dbg !301
  br label %and.merge, !dbg !301

and.merge:                                        ; preds = %and.rhs, %then205
  %and = phi i64 [ 0, %then205 ], [ %eq.i64213, %and.rhs ], !dbg !301
  %and.l214 = trunc i64 %and to i1, !dbg !301
  br i1 %and.l214, label %and.rhs215, label %and.merge216, !dbg !301

and.rhs215:                                       ; preds = %and.merge
  %a.ptr217 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call218 = call i64 @byte_at(ptr %a.ptr217, i64 2), !dbg !301
  %eq219 = icmp eq i64 %call218, 115, !dbg !301
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !301
  %and.r221 = trunc i64 %eq.i64220 to i1, !dbg !301
  br label %and.merge216, !dbg !301

and.merge216:                                     ; preds = %and.rhs215, %and.merge
  %and222 = phi i64 [ 0, %and.merge ], [ %eq.i64220, %and.rhs215 ], !dbg !301
  %and.l223 = trunc i64 %and222 to i1, !dbg !301
  br i1 %and.l223, label %and.rhs224, label %and.merge225, !dbg !301

and.rhs224:                                       ; preds = %and.merge216
  %a.ptr226 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call227 = call i64 @byte_at(ptr %a.ptr226, i64 3), !dbg !301
  %eq228 = icmp eq i64 %call227, 116, !dbg !301
  %eq.i64229 = zext i1 %eq228 to i64, !dbg !301
  %and.r230 = trunc i64 %eq.i64229 to i1, !dbg !301
  br label %and.merge225, !dbg !301

and.merge225:                                     ; preds = %and.rhs224, %and.merge216
  %and231 = phi i64 [ 0, %and.merge216 ], [ %eq.i64229, %and.rhs224 ], !dbg !301
  %and.l232 = trunc i64 %and231 to i1, !dbg !301
  br i1 %and.l232, label %and.rhs233, label %and.merge234, !dbg !301

and.rhs233:                                       ; preds = %and.merge225
  %a.ptr235 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call236 = call i64 @byte_at(ptr %a.ptr235, i64 4), !dbg !301
  %eq237 = icmp eq i64 %call236, 60, !dbg !301
  %eq.i64238 = zext i1 %eq237 to i64, !dbg !301
  %and.r239 = trunc i64 %eq.i64238 to i1, !dbg !301
  br label %and.merge234, !dbg !301

and.merge234:                                     ; preds = %and.rhs233, %and.merge225
  %and240 = phi i64 [ 0, %and.merge225 ], [ %eq.i64238, %and.rhs233 ], !dbg !301
  %and.l241 = trunc i64 %and240 to i1, !dbg !301
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !301

and.rhs242:                                       ; preds = %and.merge234
  %sub = sub i64 %call203, 1, !dbg !301
  %a.ptr244 = inttoptr i64 %r.nat201 to ptr, !dbg !301
  %call245 = call i64 @byte_at(ptr %a.ptr244, i64 %sub), !dbg !301
  %eq246 = icmp eq i64 %call245, 62, !dbg !301
  %eq.i64247 = zext i1 %eq246 to i64, !dbg !301
  %and.r248 = trunc i64 %eq.i64247 to i1, !dbg !301
  br label %and.merge243, !dbg !301

and.merge243:                                     ; preds = %and.rhs242, %and.merge234
  %and249 = phi i64 [ 0, %and.merge234 ], [ %eq.i64247, %and.rhs242 ], !dbg !301
  %cond250 = trunc i64 %and249 to i1, !dbg !301
  br i1 %cond250, label %then251, label %else252, !dbg !301

then251:                                          ; preds = %and.merge243
  %sub254 = sub i64 %call203, 1, !dbg !295
  %call255 = call ptr @slice(i64 %r.nat201, i64 5, i64 %sub254), !dbg !295
  %r.nat256 = ptrtoint ptr %call255 to i64, !dbg !295
  %ret.ptr257 = inttoptr i64 %r.nat256 to ptr, !dbg !295
  ret ptr %ret.ptr257, !dbg !295

else252:                                          ; preds = %and.merge243
  br label %merge253, !dbg !295

merge253:                                         ; preds = %else252
  br label %merge207, !dbg !295

match.arm259:                                     ; preds = %match.next178
  %subj.ptr2266 = inttoptr i64 %v.i643 to ptr, !dbg !295
  %pay.ptr267 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2266, i32 0, i32 1, !dbg !295
  %payload268 = load i64, ptr %pay.ptr267, align 8, !dbg !295
  %call269 = call i64 @BinaryExpr.__field_get_op(i64 %payload268), !dbg !295
  %etag = call i64 @TokenKind.Plus(), !dbg !295
  %eq270 = icmp eq i64 %call269, %etag, !dbg !295
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !295
  %cond272 = trunc i64 %eq.i64271 to i1, !dbg !295
  br i1 %cond272, label %then273, label %else274, !dbg !295

match.next265:                                    ; preds = %match.next178
  br label %match.arm363, !dbg !264

then273:                                          ; preds = %match.arm259
  %call276 = call i64 @BinaryExpr.__field_get_left(i64 %payload268), !dbg !303
  %left = alloca i64, align 8, !dbg !303
  store i64 %call276, ptr %left, align 8, !dbg !303
    #dbg_declare(ptr %left, !255, !DIExpression(), !304)
  %match.res277 = alloca i64, align 8, !dbg !303
  store i64 0, ptr %match.res277, align 8, !dbg !303
  %is.null278 = icmp eq i64 %call276, 0, !dbg !303
  br i1 %is.null278, label %tag.null280, label %tag.gep279, !dbg !303

else274:                                          ; preds = %match.arm259
  br label %merge275, !dbg !264

merge275:                                         ; preds = %else274, %match.end331
  %ifval362 = phi i64 [ %match.val361, %match.end331 ], [ 0, %else274 ], !dbg !264
  store i64 %ifval362, ptr %match.res, align 8, !dbg !264
  br label %match.end, !dbg !264

tag.gep279:                                       ; preds = %then273
  %subj.ptr282 = inttoptr i64 %call276 to ptr, !dbg !303
  %tag.ptr283 = getelementptr inbounds nuw %Expr, ptr %subj.ptr282, i32 0, i32 0, !dbg !303
  %tag.i8284 = load i8, ptr %tag.ptr283, align 1, !dbg !303
  %tag.ext285 = zext i8 %tag.i8284 to i64, !dbg !303
  br label %tag.done281, !dbg !303

tag.null280:                                      ; preds = %then273
  %tag.mask286 = and i64 %call276, 255, !dbg !303
  br label %tag.done281, !dbg !303

tag.done281:                                      ; preds = %tag.null280, %tag.gep279
  %tag287 = phi i64 [ %tag.ext285, %tag.gep279 ], [ %tag.mask286, %tag.null280 ], !dbg !303
  %ctor.ptr290 = call ptr @Expr.StringLit(), !dbg !303
  %ctag.ptr291 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr290, i32 0, i32 0, !dbg !303
  %ctag.i8292 = load i8, ptr %ctag.ptr291, align 1, !dbg !303
  %ctag293 = zext i8 %ctag.i8292 to i64, !dbg !303
  %match.cmp294 = icmp eq i64 %tag287, %ctag293, !dbg !303
  br i1 %match.cmp294, label %match.arm289, label %match.next295, !dbg !303

match.end288:                                     ; preds = %match.arm317, %merge316
  %match.val318 = load i64, ptr %match.res277, align 8, !dbg !305
  %call319 = call i64 @BinaryExpr.__field_get_right(i64 %payload268), !dbg !306
  %right = alloca i64, align 8, !dbg !306
  store i64 %call319, ptr %right, align 8, !dbg !306
    #dbg_declare(ptr %right, !256, !DIExpression(), !307)
  %match.res320 = alloca i64, align 8, !dbg !306
  store i64 0, ptr %match.res320, align 8, !dbg !306
  %is.null321 = icmp eq i64 %call319, 0, !dbg !306
  br i1 %is.null321, label %tag.null323, label %tag.gep322, !dbg !306

match.arm289:                                     ; preds = %tag.done281
  %subj.ptr2296 = inttoptr i64 %call276 to ptr, !dbg !303
  %pay.ptr297 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2296, i32 0, i32 1, !dbg !303
  %payload298 = load i64, ptr %pay.ptr297, align 8, !dbg !303
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !308

match.next295:                                    ; preds = %tag.done281
  %ctor.ptr300 = call ptr @Expr.Ident(), !dbg !308
  %ctag.ptr301 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr300, i32 0, i32 0, !dbg !308
  %ctag.i8302 = load i8, ptr %ctag.ptr301, align 1, !dbg !308
  %ctag303 = zext i8 %ctag.i8302 to i64, !dbg !308
  %match.cmp304 = icmp eq i64 %tag287, %ctag303, !dbg !308
  br i1 %match.cmp304, label %match.arm299, label %match.next305, !dbg !308

match.arm299:                                     ; preds = %match.next295
  %subj.ptr2306 = inttoptr i64 %call276 to ptr, !dbg !308
  %pay.ptr307 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2306, i32 0, i32 1, !dbg !308
  %payload308 = load i64, ptr %pay.ptr307, align 8, !dbg !308
  %ctx309 = load i64, ptr %ctx, align 8, !dbg !308
  %call310 = call i64 @IdentExpr.__field_get_name(i64 %payload308), !dbg !308
  %call311 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx309, i64 %call310), !dbg !308
  %streq312 = call i64 @str_eq(i64 %call311, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !308
  %cond313 = trunc i64 %streq312 to i1, !dbg !308
  br i1 %cond313, label %then314, label %else315, !dbg !308

match.next305:                                    ; preds = %match.next295
  br label %match.arm317, !dbg !305

then314:                                          ; preds = %match.arm299
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !305

else315:                                          ; preds = %match.arm299
  br label %merge316, !dbg !305

merge316:                                         ; preds = %else315
  store i64 0, ptr %match.res277, align 8, !dbg !305
  br label %match.end288, !dbg !305

match.arm317:                                     ; preds = %match.next305
  br label %match.end288, !dbg !305

tag.gep322:                                       ; preds = %match.end288
  %subj.ptr325 = inttoptr i64 %call319 to ptr, !dbg !306
  %tag.ptr326 = getelementptr inbounds nuw %Expr, ptr %subj.ptr325, i32 0, i32 0, !dbg !306
  %tag.i8327 = load i8, ptr %tag.ptr326, align 1, !dbg !306
  %tag.ext328 = zext i8 %tag.i8327 to i64, !dbg !306
  br label %tag.done324, !dbg !306

tag.null323:                                      ; preds = %match.end288
  %tag.mask329 = and i64 %call319, 255, !dbg !306
  br label %tag.done324, !dbg !306

tag.done324:                                      ; preds = %tag.null323, %tag.gep322
  %tag330 = phi i64 [ %tag.ext328, %tag.gep322 ], [ %tag.mask329, %tag.null323 ], !dbg !306
  %ctor.ptr333 = call ptr @Expr.StringLit(), !dbg !306
  %ctag.ptr334 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr333, i32 0, i32 0, !dbg !306
  %ctag.i8335 = load i8, ptr %ctag.ptr334, align 1, !dbg !306
  %ctag336 = zext i8 %ctag.i8335 to i64, !dbg !306
  %match.cmp337 = icmp eq i64 %tag330, %ctag336, !dbg !306
  br i1 %match.cmp337, label %match.arm332, label %match.next338, !dbg !306

match.end331:                                     ; preds = %match.arm360, %merge359
  %match.val361 = load i64, ptr %match.res320, align 8, !dbg !264
  br label %merge275, !dbg !264

match.arm332:                                     ; preds = %tag.done324
  %subj.ptr2339 = inttoptr i64 %call319 to ptr, !dbg !306
  %pay.ptr340 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2339, i32 0, i32 1, !dbg !306
  %payload341 = load i64, ptr %pay.ptr340, align 8, !dbg !306
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !309

match.next338:                                    ; preds = %tag.done324
  %ctor.ptr343 = call ptr @Expr.Ident(), !dbg !309
  %ctag.ptr344 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr343, i32 0, i32 0, !dbg !309
  %ctag.i8345 = load i8, ptr %ctag.ptr344, align 1, !dbg !309
  %ctag346 = zext i8 %ctag.i8345 to i64, !dbg !309
  %match.cmp347 = icmp eq i64 %tag330, %ctag346, !dbg !309
  br i1 %match.cmp347, label %match.arm342, label %match.next348, !dbg !309

match.arm342:                                     ; preds = %match.next338
  %subj.ptr2349 = inttoptr i64 %call319 to ptr, !dbg !309
  %pay.ptr350 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2349, i32 0, i32 1, !dbg !309
  %payload351 = load i64, ptr %pay.ptr350, align 8, !dbg !309
  %ctx352 = load i64, ptr %ctx, align 8, !dbg !309
  %call353 = call i64 @IdentExpr.__field_get_name(i64 %payload351), !dbg !309
  %call354 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx352, i64 %call353), !dbg !309
  %streq355 = call i64 @str_eq(i64 %call354, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !309
  %cond356 = trunc i64 %streq355 to i1, !dbg !309
  br i1 %cond356, label %then357, label %else358, !dbg !309

match.next348:                                    ; preds = %match.next338
  br label %match.arm360, !dbg !264

then357:                                          ; preds = %match.arm342
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !264

else358:                                          ; preds = %match.arm342
  br label %merge359, !dbg !264

merge359:                                         ; preds = %else358
  store i64 0, ptr %match.res320, align 8, !dbg !264
  br label %match.end331, !dbg !264

match.arm360:                                     ; preds = %match.next348
  br label %match.end331, !dbg !264

match.arm363:                                     ; preds = %match.next265
  br label %match.end, !dbg !264
}

declare i64 @str_eq(ptr, ptr)

define ptr @extract_type_annotation(ptr %0) !dbg !310 {
entry:
  %te_opt = alloca ptr, align 8, !dbg !311
  store ptr %0, ptr %te_opt, align 8, !dbg !311
  %te_opt1 = load i64, ptr %te_opt, align 8, !dbg !311
  %match.res = alloca i64, align 8, !dbg !311
  store i64 0, ptr %match.res, align 8, !dbg !311
  %tag = and i64 %te_opt1, 255, !dbg !311
  %tag.val = call i64 @Option.Some(), !dbg !311
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !311
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !311

match.end:                                        ; preds = %match.next, %match.end4
  %match.val36 = load i64, ptr %match.res, align 8, !dbg !319
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !320

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te_opt1, 8, !dbg !311
  %match.res2 = alloca i64, align 8, !dbg !311
  store i64 0, ptr %match.res2, align 8, !dbg !311
  %is.null = icmp eq i64 %payload, 0, !dbg !311
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !311

match.next:                                       ; preds = %entry
  %tag.val34 = call i64 @Option.None(), !dbg !321
  %match.cmp35 = icmp eq i64 %tag, %tag.val34, !dbg !321
  br i1 %match.cmp35, label %match.arm33, label %match.end, !dbg !321

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !311
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !311
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !311
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !311
  br label %tag.done, !dbg !311

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %payload, 255, !dbg !311
  br label %tag.done, !dbg !311

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag3 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !311
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !311
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !311
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !311
  %ctag = zext i8 %ctag.i8 to i64, !dbg !311
  %match.cmp6 = icmp eq i64 %tag3, %ctag, !dbg !311
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !311

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !321
  store i64 %match.val, ptr %match.res, align 8, !dbg !321
  br label %match.end, !dbg !321

match.arm5:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !311
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !311
  %payload8 = load i64, ptr %pay.ptr, align 8, !dbg !311
  %xm.ptr = inttoptr i64 %payload8 to ptr, !dbg !322
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !322
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !322
  ret ptr %ret.ptr, !dbg !322

match.next7:                                      ; preds = %tag.done
  %ctor.ptr10 = call ptr @TypeExpr.Ref(), !dbg !322
  %ctag.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr10, i32 0, i32 0, !dbg !322
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !322
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !322
  %match.cmp14 = icmp eq i64 %tag3, %ctag13, !dbg !322
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !322

match.arm9:                                       ; preds = %match.next7
  %subj.ptr216 = inttoptr i64 %payload to ptr, !dbg !322
  %pay.ptr17 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr216, i32 0, i32 1, !dbg !322
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !322
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !323

match.next15:                                     ; preds = %match.next7
  %ctor.ptr20 = call ptr @TypeExpr.Generic(), !dbg !323
  %ctag.ptr21 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !323
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !323
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !323
  %match.cmp24 = icmp eq i64 %tag3, %ctag23, !dbg !323
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !323

match.arm19:                                      ; preds = %match.next15
  %subj.ptr226 = inttoptr i64 %payload to ptr, !dbg !323
  %pay.ptr27 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr226, i32 0, i32 1, !dbg !323
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !323
  %xm.ptr29 = inttoptr i64 %payload28 to ptr, !dbg !324
  %fget30 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr29), !dbg !324
  %ret.ptr31 = inttoptr i64 %fget30 to ptr, !dbg !324
  ret ptr %ret.ptr31, !dbg !324

match.next25:                                     ; preds = %match.next15
  br label %match.arm32, !dbg !324

match.arm32:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !321

match.arm33:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !319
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

define internal i64 @apply_compound_op(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !325 {
entry:
  %ctx = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %ctx, align 8, !dbg !70
  %op = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %op, align 8, !dbg !70
  %lhs = alloca i64, align 8, !dbg !70
  store i64 %2, ptr %lhs, align 8, !dbg !70
  %rhs = alloca i64, align 8, !dbg !70
  store i64 %3, ptr %rhs, align 8, !dbg !70
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !328
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !328
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !328
  %b = alloca i64, align 8, !dbg !328
  store i64 %fget, ptr %b, align 8, !dbg !328
    #dbg_declare(ptr %b, !327, !DIExpression(), !329)
  %op2 = load i64, ptr %op, align 8, !dbg !328
  %match.res = alloca i64, align 8, !dbg !328
  store i64 0, ptr %match.res, align 8, !dbg !328
  %tag = and i64 %op2, 255, !dbg !328
  %tag.val = call i64 @TokenKind.PlusEq(), !dbg !328
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !328
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !328

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !330
  %rhs70 = load i64, ptr %rhs, align 8, !dbg !331
  ret i64 %rhs70, !dbg !331

match.arm:                                        ; preds = %entry
  %lhs3 = load i64, ptr %lhs, align 8, !dbg !332
  %rhs4 = load i64, ptr %rhs, align 8, !dbg !332
  %call = call i64 @LLVMBuildAdd(i64 %fget, i64 %lhs3, i64 %rhs4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !332
  ret i64 %call, !dbg !332

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @TokenKind.MinusEq(), !dbg !332
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !332
  br i1 %match.cmp7, label %match.arm5, label %match.next8, !dbg !332

match.arm5:                                       ; preds = %match.next
  %lhs9 = load i64, ptr %lhs, align 8, !dbg !333
  %rhs10 = load i64, ptr %rhs, align 8, !dbg !333
  %call11 = call i64 @LLVMBuildSub(i64 %fget, i64 %lhs9, i64 %rhs10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !333
  ret i64 %call11, !dbg !333

match.next8:                                      ; preds = %match.next
  %tag.val13 = call i64 @TokenKind.StarEq(), !dbg !333
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !333
  br i1 %match.cmp14, label %match.arm12, label %match.next15, !dbg !333

match.arm12:                                      ; preds = %match.next8
  %lhs16 = load i64, ptr %lhs, align 8, !dbg !334
  %rhs17 = load i64, ptr %rhs, align 8, !dbg !334
  %call18 = call i64 @LLVMBuildMul(i64 %fget, i64 %lhs16, i64 %rhs17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !334
  ret i64 %call18, !dbg !334

match.next15:                                     ; preds = %match.next8
  %tag.val20 = call i64 @TokenKind.SlashEq(), !dbg !334
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !334
  br i1 %match.cmp21, label %match.arm19, label %match.next22, !dbg !334

match.arm19:                                      ; preds = %match.next15
  %lhs23 = load i64, ptr %lhs, align 8, !dbg !335
  %rhs24 = load i64, ptr %rhs, align 8, !dbg !335
  %call25 = call i64 @LLVMBuildSDiv(i64 %fget, i64 %lhs23, i64 %rhs24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !335
  ret i64 %call25, !dbg !335

match.next22:                                     ; preds = %match.next15
  %tag.val27 = call i64 @TokenKind.PercentEq(), !dbg !335
  %match.cmp28 = icmp eq i64 %tag, %tag.val27, !dbg !335
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !335

match.arm26:                                      ; preds = %match.next22
  %lhs30 = load i64, ptr %lhs, align 8, !dbg !336
  %rhs31 = load i64, ptr %rhs, align 8, !dbg !336
  %call32 = call i64 @LLVMBuildSRem(i64 %fget, i64 %lhs30, i64 %rhs31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !336
  ret i64 %call32, !dbg !336

match.next29:                                     ; preds = %match.next22
  %tag.val34 = call i64 @TokenKind.AmpEq(), !dbg !336
  %match.cmp35 = icmp eq i64 %tag, %tag.val34, !dbg !336
  br i1 %match.cmp35, label %match.arm33, label %match.next36, !dbg !336

match.arm33:                                      ; preds = %match.next29
  %lhs37 = load i64, ptr %lhs, align 8, !dbg !337
  %rhs38 = load i64, ptr %rhs, align 8, !dbg !337
  %call39 = call i64 @LLVMBuildAnd(i64 %fget, i64 %lhs37, i64 %rhs38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !337
  ret i64 %call39, !dbg !337

match.next36:                                     ; preds = %match.next29
  %tag.val41 = call i64 @TokenKind.PipeEq(), !dbg !337
  %match.cmp42 = icmp eq i64 %tag, %tag.val41, !dbg !337
  br i1 %match.cmp42, label %match.arm40, label %match.next43, !dbg !337

match.arm40:                                      ; preds = %match.next36
  %lhs44 = load i64, ptr %lhs, align 8, !dbg !338
  %rhs45 = load i64, ptr %rhs, align 8, !dbg !338
  %call46 = call i64 @LLVMBuildOr(i64 %fget, i64 %lhs44, i64 %rhs45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !338
  ret i64 %call46, !dbg !338

match.next43:                                     ; preds = %match.next36
  %tag.val48 = call i64 @TokenKind.CaretEq(), !dbg !338
  %match.cmp49 = icmp eq i64 %tag, %tag.val48, !dbg !338
  br i1 %match.cmp49, label %match.arm47, label %match.next50, !dbg !338

match.arm47:                                      ; preds = %match.next43
  %lhs51 = load i64, ptr %lhs, align 8, !dbg !339
  %rhs52 = load i64, ptr %rhs, align 8, !dbg !339
  %call53 = call i64 @LLVMBuildXor(i64 %fget, i64 %lhs51, i64 %rhs52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !339
  ret i64 %call53, !dbg !339

match.next50:                                     ; preds = %match.next43
  %tag.val55 = call i64 @TokenKind.ShlEq(), !dbg !339
  %match.cmp56 = icmp eq i64 %tag, %tag.val55, !dbg !339
  br i1 %match.cmp56, label %match.arm54, label %match.next57, !dbg !339

match.arm54:                                      ; preds = %match.next50
  %lhs58 = load i64, ptr %lhs, align 8, !dbg !340
  %rhs59 = load i64, ptr %rhs, align 8, !dbg !340
  %call60 = call i64 @LLVMBuildShl(i64 %fget, i64 %lhs58, i64 %rhs59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !340
  ret i64 %call60, !dbg !340

match.next57:                                     ; preds = %match.next50
  %tag.val62 = call i64 @TokenKind.ShrEq(), !dbg !340
  %match.cmp63 = icmp eq i64 %tag, %tag.val62, !dbg !340
  br i1 %match.cmp63, label %match.arm61, label %match.next64, !dbg !340

match.arm61:                                      ; preds = %match.next57
  %lhs65 = load i64, ptr %lhs, align 8, !dbg !341
  %rhs66 = load i64, ptr %rhs, align 8, !dbg !341
  %call67 = call i64 @LLVMBuildAShr(i64 %fget, i64 %lhs65, i64 %rhs66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !341
  ret i64 %call67, !dbg !341

match.next64:                                     ; preds = %match.next57
  br label %match.arm68, !dbg !341

match.arm68:                                      ; preds = %match.next64
  %rhs69 = load i64, ptr %rhs, align 8, !dbg !330
  ret i64 %rhs69, !dbg !330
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

define internal i64 @is_compound_assign(i64 %0) !dbg !342 {
entry:
  %op = alloca i64, align 8, !dbg !331
  store i64 %0, ptr %op, align 8, !dbg !331
  %op1 = load i64, ptr %op, align 8, !dbg !331
  %etag = call i64 @TokenKind.Assign(), !dbg !331
  %eq = icmp eq i64 %op1, %etag, !dbg !331
  %eq.i64 = zext i1 %eq to i64, !dbg !331
  %cond = trunc i64 %eq.i64 to i1, !dbg !331
  br i1 %cond, label %then, label %else, !dbg !331

then:                                             ; preds = %entry
  ret i64 0, !dbg !343

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  ret i64 1, !dbg !344
}

declare i64 @TokenKind.Assign()

define internal i64 @codegen_field_store_at(ptr %0, i64 %1, ptr %2, ptr %3, i64 %4, i64 %5) !dbg !102 {
entry:
  %ctx = alloca ptr, align 8, !dbg !344
  store ptr %0, ptr %ctx, align 8, !dbg !344
  %recv_val = alloca i64, align 8, !dbg !344
  store i64 %1, ptr %recv_val, align 8, !dbg !344
  %struct_type = alloca ptr, align 8, !dbg !344
  store ptr %2, ptr %struct_type, align 8, !dbg !344
  %field = alloca ptr, align 8, !dbg !344
  store ptr %3, ptr %field, align 8, !dbg !344
  %op = alloca i64, align 8, !dbg !344
  store i64 %4, ptr %op, align 8, !dbg !344
  %rhs = alloca i64, align 8, !dbg !344
  store i64 %5, ptr %rhs, align 8, !dbg !344
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !345
  %struct_type2 = load ptr, ptr %struct_type, align 8, !dbg !345
  %v.i64 = ptrtoint ptr %struct_type2 to i64, !dbg !345
  %call = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx1, i64 %v.i64), !dbg !345
  %fcount = alloca i64, align 8, !dbg !345
  store i64 %call, ptr %fcount, align 8, !dbg !345
    #dbg_declare(ptr %fcount, !104, !DIExpression(), !346)
  %gt = icmp sgt i64 %call, 0, !dbg !345
  %gt.i64 = zext i1 %gt to i64, !dbg !345
  %cond = trunc i64 %gt.i64 to i1, !dbg !345
  br i1 %cond, label %then, label %else, !dbg !345

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !347
  %struct_type4 = load ptr, ptr %struct_type, align 8, !dbg !347
  %v.i645 = ptrtoint ptr %struct_type4 to i64, !dbg !347
  %field6 = load ptr, ptr %field, align 8, !dbg !347
  %v.i647 = ptrtoint ptr %field6 to i64, !dbg !347
  %call8 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx3, i64 %v.i645, i64 %v.i647), !dbg !347
  %fidx = alloca i64, align 8, !dbg !347
  store i64 %call8, ptr %fidx, align 8, !dbg !347
    #dbg_declare(ptr %fidx, !105, !DIExpression(), !348)
  %eq = icmp eq i64 %call8, -1, !dbg !347
  %eq.i64 = zext i1 %eq to i64, !dbg !347
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !347
  br i1 %cond9, label %then10, label %else11, !dbg !347

else:                                             ; preds = %entry
  br label %merge, !dbg !349

merge:                                            ; preds = %else
  %op92 = load i64, ptr %op, align 8, !dbg !349
  %call93 = call i64 @is_compound_assign(i64 %op92), !dbg !349
  %ne94 = icmp ne i64 %call93, 0, !dbg !349
  %ne.i6495 = zext i1 %ne94 to i64, !dbg !349
  %cond96 = trunc i64 %ne.i6495 to i1, !dbg !349
  br i1 %cond96, label %then97, label %else98, !dbg !349

then10:                                           ; preds = %then
  ret i64 0, !dbg !350

else11:                                           ; preds = %then
  br label %merge12, !dbg !350

merge12:                                          ; preds = %else11
  %call13 = call i64 @abi_is_typed(), !dbg !351
  %ne = icmp ne i64 %call13, 0, !dbg !351
  %ne.i64 = zext i1 %ne to i64, !dbg !351
  %use_typed = alloca i64, align 8, !dbg !351
  store i64 %ne.i64, ptr %use_typed, align 8, !dbg !351
    #dbg_declare(ptr %use_typed, !106, !DIExpression(), !352)
  %ptr_val = alloca i64, align 8, !dbg !353
  store i64 0, ptr %ptr_val, align 8, !dbg !353
    #dbg_declare(ptr %ptr_val, !107, !DIExpression(), !354)
  %struct_ty = alloca i64, align 8, !dbg !355
  store i64 0, ptr %struct_ty, align 8, !dbg !355
    #dbg_declare(ptr %struct_ty, !108, !DIExpression(), !356)
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !355
  br i1 %cond14, label %then15, label %else16, !dbg !355

then15:                                           ; preds = %merge12
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !357
  %xm.ptr = inttoptr i64 %ctx18 to ptr, !dbg !357
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !357
  %recv_val19 = load i64, ptr %recv_val, align 8, !dbg !357
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !357
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !357
  %fget22 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr21), !dbg !357
  %call23 = call i64 @LLVMBuildIntToPtr(i64 %fget, i64 %recv_val19, i64 %fget22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !357
  store i64 %call23, ptr %ptr_val, align 8, !dbg !357
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !358
  %struct_type25 = load ptr, ptr %struct_type, align 8, !dbg !358
  %v.i6426 = ptrtoint ptr %struct_type25 to i64, !dbg !358
  %call27 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx24, i64 %v.i6426), !dbg !358
  store i64 %call27, ptr %struct_ty, align 8, !dbg !358
  %struct_ty28 = load i64, ptr %struct_ty, align 8, !dbg !358
  %eq29 = icmp eq i64 %struct_ty28, 0, !dbg !358
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !358
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !358
  br i1 %cond31, label %then32, label %else33, !dbg !358

else16:                                           ; preds = %merge12
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !359
  %fget41 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr40), !dbg !359
  %call42 = call i64 @vela_make_struct_type_i64(i64 %fget41, i64 %call), !dbg !359
  store i64 %call42, ptr %struct_ty, align 8, !dbg !359
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !360
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !360
  %fget45 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr44), !dbg !360
  %recv_val46 = load i64, ptr %recv_val, align 8, !dbg !360
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !360
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !360
  %fget49 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr48), !dbg !360
  %call50 = call i64 @LLVMBuildIntToPtr(i64 %fget45, i64 %recv_val46, i64 %fget49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !360
  store i64 %call50, ptr %ptr_val, align 8, !dbg !360
  br label %merge17, !dbg !360

merge17:                                          ; preds = %else16, %merge34
  %ifval51 = phi i64 [ %ifval, %merge34 ], [ %call50, %else16 ], !dbg !360
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !361
  %fget54 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr53), !dbg !361
  %struct_ty55 = load i64, ptr %struct_ty, align 8, !dbg !361
  %ptr_val56 = load i64, ptr %ptr_val, align 8, !dbg !361
  %call57 = call i64 @vela_build_struct_gep(i64 %fget54, i64 %struct_ty55, i64 %ptr_val56, i64 %call8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %gep = alloca i64, align 8, !dbg !361
  store i64 %call57, ptr %gep, align 8, !dbg !361
    #dbg_declare(ptr %gep, !109, !DIExpression(), !362)
  %store_val = alloca i64, align 8, !dbg !363
  %rhs58 = load i64, ptr %rhs, align 8, !dbg !363
  store i64 %rhs58, ptr %store_val, align 8, !dbg !363
    #dbg_declare(ptr %store_val, !110, !DIExpression(), !364)
  %op59 = load i64, ptr %op, align 8, !dbg !363
  %call60 = call i64 @is_compound_assign(i64 %op59), !dbg !363
  %ne61 = icmp ne i64 %call60, 0, !dbg !363
  %ne.i6462 = zext i1 %ne61 to i64, !dbg !363
  %cond63 = trunc i64 %ne.i6462 to i1, !dbg !363
  br i1 %cond63, label %then64, label %else65, !dbg !363

then32:                                           ; preds = %then15
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !365
  %fget37 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr36), !dbg !365
  %call38 = call i64 @vela_make_struct_type_i64(i64 %fget37, i64 %call), !dbg !365
  store i64 %call38, ptr %struct_ty, align 8, !dbg !365
  br label %merge34, !dbg !365

else33:                                           ; preds = %then15
  br label %merge34, !dbg !365

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ %call38, %then32 ], [ 0, %else33 ], !dbg !365
  br label %merge17, !dbg !365

then64:                                           ; preds = %merge17
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !366
  %xm.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !366
  %fget69 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr68), !dbg !366
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !366
  %a.ptr = inttoptr i64 %ctx70 to ptr, !dbg !366
  %call71 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !366
  %call72 = call i64 @LLVMBuildLoad2(i64 %fget69, i64 %call71, i64 %call57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !366
  %cur = alloca i64, align 8, !dbg !366
  store i64 %call72, ptr %cur, align 8, !dbg !366
    #dbg_declare(ptr %cur, !111, !DIExpression(), !367)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !368
  %op74 = load i64, ptr %op, align 8, !dbg !368
  %rhs75 = load i64, ptr %rhs, align 8, !dbg !368
  %a.ptr76 = inttoptr i64 %ctx73 to ptr, !dbg !368
  %call77 = call i64 @apply_compound_op(ptr %a.ptr76, i64 %op74, i64 %call72, i64 %rhs75), !dbg !368
  store i64 %call77, ptr %store_val, align 8, !dbg !368
  br label %merge66, !dbg !368

else65:                                           ; preds = %merge17
  br label %merge66, !dbg !368

merge66:                                          ; preds = %else65, %then64
  %ifval78 = phi i64 [ %call77, %then64 ], [ 0, %else65 ], !dbg !368
  %store_val79 = load i64, ptr %store_val, align 8, !dbg !368
  %ne80 = icmp ne i64 %store_val79, 0, !dbg !368
  %ne.i6481 = zext i1 %ne80 to i64, !dbg !368
  %cond82 = trunc i64 %ne.i6481 to i1, !dbg !368
  br i1 %cond82, label %then83, label %else84, !dbg !368

then83:                                           ; preds = %merge66
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !368
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !368
  %fget88 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr87), !dbg !368
  %store_val89 = load i64, ptr %store_val, align 8, !dbg !368
  %call90 = call i64 @LLVMBuildStore(i64 %fget88, i64 %store_val89, i64 %call57), !dbg !368
  br label %merge85, !dbg !368

else84:                                           ; preds = %merge66
  br label %merge85, !dbg !368

merge85:                                          ; preds = %else84, %then83
  %ifval91 = phi i64 [ %call90, %then83 ], [ 0, %else84 ], !dbg !368
  ret i64 1, !dbg !349

then97:                                           ; preds = %merge
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !349
  %field101 = load ptr, ptr %field, align 8, !dbg !349
  %v.i64102 = ptrtoint ptr %field101 to i64, !dbg !349
  %a.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !349
  %call104 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), ptr %a.ptr103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !349
  %r.nat = ptrtoint ptr %call104 to i64, !dbg !349
  %call105 = call i64 @CodegenCtx.error(i64 %ctx100, i64 %r.nat), !dbg !349
  ret i64 1, !dbg !369

else98:                                           ; preds = %merge
  br label %merge99, !dbg !369

merge99:                                          ; preds = %else98
  %struct_type106 = load ptr, ptr %struct_type, align 8, !dbg !370
  %v.i64107 = ptrtoint ptr %struct_type106 to i64, !dbg !370
  %field108 = load ptr, ptr %field, align 8, !dbg !370
  %v.i64109 = ptrtoint ptr %field108 to i64, !dbg !370
  %a.ptr110 = inttoptr i64 %v.i64107 to ptr, !dbg !370
  %a.ptr111 = inttoptr i64 %v.i64109 to ptr, !dbg !370
  %call112 = call ptr @vela_str_concat3(ptr %a.ptr110, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr111), !dbg !370
  %r.nat113 = ptrtoint ptr %call112 to i64, !dbg !370
  %setter = alloca i64, align 8, !dbg !370
  store i64 %r.nat113, ptr %setter, align 8, !dbg !370
    #dbg_declare(ptr %setter, !112, !DIExpression(), !371)
  %rhs_safe = alloca i64, align 8, !dbg !372
  %rhs114 = load i64, ptr %rhs, align 8, !dbg !372
  store i64 %rhs114, ptr %rhs_safe, align 8, !dbg !372
    #dbg_declare(ptr %rhs_safe, !113, !DIExpression(), !373)
  %rhs_safe115 = load i64, ptr %rhs_safe, align 8, !dbg !372
  %eq116 = icmp eq i64 %rhs_safe115, 0, !dbg !372
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !372
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !372
  br i1 %cond118, label %then119, label %else120, !dbg !372

then119:                                          ; preds = %merge99
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !374
  %a.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !374
  %call124 = call i64 @codegen_target_ty_size(ptr %a.ptr123), !dbg !374
  %call125 = call i64 @LLVMConstInt(i64 %call124, i64 0, i64 0), !dbg !374
  store i64 %call125, ptr %rhs_safe, align 8, !dbg !374
  br label %merge121, !dbg !374

else120:                                          ; preds = %merge99
  br label %merge121, !dbg !374

merge121:                                         ; preds = %else120, %then119
  %ifval126 = phi i64 [ %call125, %then119 ], [ 0, %else120 ], !dbg !374
  %set_args = alloca i64, align 8, !dbg !375
  %call127 = call i64 @List.new(), !dbg !375
  store i64 %call127, ptr %set_args, align 8, !dbg !375
    #dbg_declare(ptr %set_args, !114, !DIExpression(), !376)
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !377
  %a.ptr129 = inttoptr i64 %ctx128 to ptr, !dbg !377
  %a.ptr130 = inttoptr i64 %r.nat113 to ptr, !dbg !377
  %call131 = call i64 @stmt_get_or_declare_fn(ptr %a.ptr129, ptr %a.ptr130, i64 2), !dbg !377
  %fn_ref = alloca i64, align 8, !dbg !377
  store i64 %call131, ptr %fn_ref, align 8, !dbg !377
    #dbg_declare(ptr %fn_ref, !115, !DIExpression(), !378)
  %call132 = call i64 @abi_is_typed(), !dbg !377
  %ne133 = icmp ne i64 %call132, 0, !dbg !377
  %ne.i64134 = zext i1 %ne133 to i64, !dbg !377
  %cond135 = trunc i64 %ne.i64134 to i1, !dbg !377
  br i1 %cond135, label %then136, label %else137, !dbg !377

then136:                                          ; preds = %merge121
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !379
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !379
  %fget141 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr140), !dbg !379
  %recv_val142 = load i64, ptr %recv_val, align 8, !dbg !379
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !379
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !379
  %fget145 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr144), !dbg !379
  %call146 = call i64 @LLVMBuildIntToPtr(i64 %fget141, i64 %recv_val142, i64 %fget145, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !379
  %recv_ptr = alloca i64, align 8, !dbg !379
  store i64 %call146, ptr %recv_ptr, align 8, !dbg !379
    #dbg_declare(ptr %recv_ptr, !116, !DIExpression(), !380)
  %set_args147 = load i64, ptr %set_args, align 8, !dbg !379
  %call148 = call i64 @List.push(i64 %set_args147, i64 %call146), !dbg !379
  %set_args149 = load i64, ptr %set_args, align 8, !dbg !379
  %rhs_safe150 = load i64, ptr %rhs_safe, align 8, !dbg !379
  %call151 = call i64 @List.push(i64 %set_args149, i64 %rhs_safe150), !dbg !379
  %st = alloca i64, align 8, !dbg !381
  %call152 = call i64 @List.new(), !dbg !381
  store i64 %call152, ptr %st, align 8, !dbg !381
    #dbg_declare(ptr %st, !117, !DIExpression(), !382)
  %st153 = load i64, ptr %st, align 8, !dbg !381
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !381
  %xm.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !381
  %fget156 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr155), !dbg !381
  %call157 = call i64 @List.push(i64 %st153, i64 %fget156), !dbg !381
  %st158 = load i64, ptr %st, align 8, !dbg !381
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !381
  %a.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !381
  %call161 = call i64 @codegen_target_ty_size(ptr %a.ptr160), !dbg !381
  %call162 = call i64 @List.push(i64 %st158, i64 %call161), !dbg !381
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !383
  %a.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !383
  %call165 = call i64 @codegen_target_ty_size(ptr %a.ptr164), !dbg !383
  %st166 = load i64, ptr %st, align 8, !dbg !383
  %call167 = call i64 @vela_make_fn_type_typed(i64 %call165, i64 %st166, i64 0), !dbg !383
  %fn_ty = alloca i64, align 8, !dbg !383
  store i64 %call167, ptr %fn_ty, align 8, !dbg !383
    #dbg_declare(ptr %fn_ty, !118, !DIExpression(), !384)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !383
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !383
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !383
  %set_args171 = load i64, ptr %set_args, align 8, !dbg !383
  %call172 = call i64 @vela_build_call(i64 %fget170, i64 %call167, i64 %call131, i64 %set_args171, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !383
  br label %merge138, !dbg !383

else137:                                          ; preds = %merge121
  %set_args173 = load i64, ptr %set_args, align 8, !dbg !383
  %recv_val174 = load i64, ptr %recv_val, align 8, !dbg !383
  %call175 = call i64 @List.push(i64 %set_args173, i64 %recv_val174), !dbg !383
  %set_args176 = load i64, ptr %set_args, align 8, !dbg !383
  %rhs_safe177 = load i64, ptr %rhs_safe, align 8, !dbg !383
  %call178 = call i64 @List.push(i64 %set_args176, i64 %rhs_safe177), !dbg !383
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !385
  %a.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !385
  %call181 = call i64 @codegen_target_ty_size(ptr %a.ptr180), !dbg !385
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !385
  %a.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !385
  %call184 = call i64 @codegen_target_ty_size(ptr %a.ptr183), !dbg !385
  %call185 = call i64 @vela_make_fn_type_i64(i64 %call181, i64 %call184, i64 2, i64 0), !dbg !385
  %fn_ty186 = alloca i64, align 8, !dbg !385
  store i64 %call185, ptr %fn_ty186, align 8, !dbg !385
    #dbg_declare(ptr %fn_ty186, !119, !DIExpression(), !386)
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !385
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !385
  %fget189 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr188), !dbg !385
  %set_args190 = load i64, ptr %set_args, align 8, !dbg !385
  %call191 = call i64 @vela_build_call(i64 %fget189, i64 %call185, i64 %call131, i64 %set_args190, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !385
  br label %merge138, !dbg !385

merge138:                                         ; preds = %else137, %then136
  %ifval192 = phi i64 [ %call172, %then136 ], [ %call191, %else137 ], !dbg !385
  ret i64 1, !dbg !101
}

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @List.new()

define i64 @stmt_get_or_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !387 {
entry:
  %ctx = alloca ptr, align 8, !dbg !320
  store ptr %0, ptr %ctx, align 8, !dbg !320
  %name = alloca ptr, align 8, !dbg !320
  store ptr %1, ptr %name, align 8, !dbg !320
  %arg_count = alloca i64, align 8, !dbg !320
  store i64 %2, ptr %arg_count, align 8, !dbg !320
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !391
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !391
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !391
  %name2 = load ptr, ptr %name, align 8, !dbg !391
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !391
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !391
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !391
  %existing = alloca i64, align 8, !dbg !391
  store i64 %call, ptr %existing, align 8, !dbg !391
    #dbg_declare(ptr %existing, !389, !DIExpression(), !392)
  %ne = icmp ne i64 %call, 0, !dbg !391
  %ne.i64 = zext i1 %ne to i64, !dbg !391
  %cond = trunc i64 %ne.i64 to i1, !dbg !391
  br i1 %cond, label %then, label %else, !dbg !391

then:                                             ; preds = %entry
  ret i64 %call, !dbg !393

else:                                             ; preds = %entry
  br label %merge, !dbg !393

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !394
  %a.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !394
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr4), !dbg !394
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !394
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !394
  %call8 = call i64 @codegen_target_ty_size(ptr %a.ptr7), !dbg !394
  %arg_count9 = load i64, ptr %arg_count, align 8, !dbg !394
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call5, i64 %call8, i64 %arg_count9, i64 0), !dbg !394
  %fn_ty = alloca i64, align 8, !dbg !394
  store i64 %call10, ptr %fn_ty, align 8, !dbg !394
    #dbg_declare(ptr %fn_ty, !390, !DIExpression(), !395)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !396
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !396
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !396
  %name14 = load ptr, ptr %name, align 8, !dbg !396
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !396
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !396
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !396
  ret i64 %call17, !dbg !396
}

declare i64 @List.push(i64, i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare ptr @Expr.Ident(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare ptr @Expr.Field(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare ptr @Expr.BitSlice(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

define internal i64 @bitslice_insert(ptr %0, i64 %1, i64 %2, ptr %3) !dbg !397 {
entry:
  %ctx = alloca ptr, align 8, !dbg !396
  store ptr %0, ptr %ctx, align 8, !dbg !396
  %cur = alloca i64, align 8, !dbg !396
  store i64 %1, ptr %cur, align 8, !dbg !396
  %val = alloca i64, align 8, !dbg !396
  store i64 %2, ptr %val, align 8, !dbg !396
  %bs = alloca ptr, align 8, !dbg !396
  store ptr %3, ptr %bs, align 8, !dbg !396
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !415
  %bs2 = load i64, ptr %bs, align 8, !dbg !415
  %xm.ptr = inttoptr i64 %bs2 to ptr, !dbg !415
  %fget = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr), !dbg !415
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !415
  %hi_val = alloca i64, align 8, !dbg !415
  store i64 %call, ptr %hi_val, align 8, !dbg !415
    #dbg_declare(ptr %hi_val, !399, !DIExpression(), !416)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !417
  %bs4 = load i64, ptr %bs, align 8, !dbg !417
  %xm.ptr5 = inttoptr i64 %bs4 to ptr, !dbg !417
  %fget6 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr5), !dbg !417
  %call7 = call i64 @codegen_expr(i64 %ctx3, i64 %fget6), !dbg !417
  %lo_val = alloca i64, align 8, !dbg !417
  store i64 %call7, ptr %lo_val, align 8, !dbg !417
    #dbg_declare(ptr %lo_val, !400, !DIExpression(), !418)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !419
  %a.ptr = inttoptr i64 %ctx8 to ptr, !dbg !419
  %call9 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !419
  %call10 = call i64 @LLVMConstInt(i64 %call9, i64 1, i64 0), !dbg !419
  %one = alloca i64, align 8, !dbg !419
  store i64 %call10, ptr %one, align 8, !dbg !419
    #dbg_declare(ptr %one, !401, !DIExpression(), !420)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !421
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !421
  %fget13 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr12), !dbg !421
  %call14 = call i64 @LLVMBuildSub(i64 %fget13, i64 %call, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !421
  %diff = alloca i64, align 8, !dbg !421
  store i64 %call14, ptr %diff, align 8, !dbg !421
    #dbg_declare(ptr %diff, !402, !DIExpression(), !422)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !423
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !423
  %fget17 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr16), !dbg !423
  %call18 = call i64 @LLVMBuildAdd(i64 %fget17, i64 %call14, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !423
  %width = alloca i64, align 8, !dbg !423
  store i64 %call18, ptr %width, align 8, !dbg !423
    #dbg_declare(ptr %width, !403, !DIExpression(), !424)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !425
  %a.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !425
  %call21 = call i64 @codegen_target_ty_size(ptr %a.ptr20), !dbg !425
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !425
  %a.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !425
  %call24 = call i64 @codegen_target_ptr_bits(ptr %a.ptr23), !dbg !425
  %call25 = call i64 @LLVMConstInt(i64 %call21, i64 %call24, i64 0), !dbg !425
  %c64 = alloca i64, align 8, !dbg !425
  store i64 %call25, ptr %c64, align 8, !dbg !425
    #dbg_declare(ptr %c64, !404, !DIExpression(), !426)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !427
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !427
  %call28 = call i64 @codegen_target_ty_size(ptr %a.ptr27), !dbg !427
  %call29 = call i64 @LLVMConstInt(i64 %call28, i64 -1, i64 0), !dbg !427
  %all_ones = alloca i64, align 8, !dbg !427
  store i64 %call29, ptr %all_ones, align 8, !dbg !427
    #dbg_declare(ptr %all_ones, !405, !DIExpression(), !428)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !429
  %fget32 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr31), !dbg !429
  %call33 = call i64 @LLVMBuildICmp(i64 %fget32, i64 35, i64 %call18, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !429
  %is_full = alloca i64, align 8, !dbg !429
  store i64 %call33, ptr %is_full, align 8, !dbg !429
    #dbg_declare(ptr %is_full, !406, !DIExpression(), !430)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !431
  %fget36 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr35), !dbg !431
  %call37 = call i64 @LLVMBuildShl(i64 %fget36, i64 %call10, i64 %call18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !431
  %shl = alloca i64, align 8, !dbg !431
  store i64 %call37, ptr %shl, align 8, !dbg !431
    #dbg_declare(ptr %shl, !407, !DIExpression(), !432)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !433
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !433
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !433
  %call41 = call i64 @LLVMBuildSub(i64 %fget40, i64 %call37, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !433
  %narrow_mask = alloca i64, align 8, !dbg !433
  store i64 %call41, ptr %narrow_mask, align 8, !dbg !433
    #dbg_declare(ptr %narrow_mask, !408, !DIExpression(), !434)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !435
  %xm.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !435
  %fget44 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr43), !dbg !435
  %call45 = call i64 @LLVMBuildSelect(i64 %fget44, i64 %call33, i64 %call29, i64 %call41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %mask = alloca i64, align 8, !dbg !435
  store i64 %call45, ptr %mask, align 8, !dbg !435
    #dbg_declare(ptr %mask, !409, !DIExpression(), !436)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !437
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !437
  %fget48 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr47), !dbg !437
  %call49 = call i64 @LLVMBuildShl(i64 %fget48, i64 %call45, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !437
  %shifted_mask = alloca i64, align 8, !dbg !437
  store i64 %call49, ptr %shifted_mask, align 8, !dbg !437
    #dbg_declare(ptr %shifted_mask, !410, !DIExpression(), !438)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !439
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !439
  %fget52 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr51), !dbg !439
  %call53 = call i64 @LLVMBuildNot(i64 %fget52, i64 %call49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !439
  %inv_mask = alloca i64, align 8, !dbg !439
  store i64 %call53, ptr %inv_mask, align 8, !dbg !439
    #dbg_declare(ptr %inv_mask, !411, !DIExpression(), !440)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !441
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !441
  %fget56 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr55), !dbg !441
  %cur57 = load i64, ptr %cur, align 8, !dbg !441
  %call58 = call i64 @LLVMBuildAnd(i64 %fget56, i64 %cur57, i64 %call53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !441
  %cleared = alloca i64, align 8, !dbg !441
  store i64 %call58, ptr %cleared, align 8, !dbg !441
    #dbg_declare(ptr %cleared, !412, !DIExpression(), !442)
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !443
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !443
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !443
  %val62 = load i64, ptr %val, align 8, !dbg !443
  %call63 = call i64 @LLVMBuildAnd(i64 %fget61, i64 %val62, i64 %call45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !443
  %masked_val = alloca i64, align 8, !dbg !443
  store i64 %call63, ptr %masked_val, align 8, !dbg !443
    #dbg_declare(ptr %masked_val, !413, !DIExpression(), !444)
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !445
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !445
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !445
  %call67 = call i64 @LLVMBuildShl(i64 %fget66, i64 %call63, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !445
  %shifted_val = alloca i64, align 8, !dbg !445
  store i64 %call67, ptr %shifted_val, align 8, !dbg !445
    #dbg_declare(ptr %shifted_val, !414, !DIExpression(), !446)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !447
  %xm.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !447
  %fget70 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr69), !dbg !447
  %call71 = call i64 @LLVMBuildOr(i64 %fget70, i64 %call58, i64 %call67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !447
  ret i64 %call71, !dbg !447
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

define ptr @detect_struct_type(ptr %0) !dbg !258 {
entry:
  %expr = alloca ptr, align 8, !dbg !217
  store ptr %0, ptr %expr, align 8, !dbg !217
  %expr1 = load ptr, ptr %expr, align 8, !dbg !217
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !217
  %match.res = alloca i64, align 8, !dbg !217
  store i64 0, ptr %match.res, align 8, !dbg !217
  %is.null = icmp eq i64 %v.i64, 0, !dbg !217
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !217

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !217
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !217
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !217
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !217
  br label %tag.done, !dbg !217

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !217
  br label %tag.done, !dbg !217

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !217
  %ctor.ptr = call ptr @Expr.StructLiteral(), !dbg !217
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !217
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !217
  %ctag = zext i8 %ctag.i8 to i64, !dbg !217
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !217
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !217

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !448
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !257

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !217
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !217
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !217
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !449
  %fget = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr), !dbg !449
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !449
  ret ptr %ret.ptr, !dbg !449

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.StringLit(), !dbg !449
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !449
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !449
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !449
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !449
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !449

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !449
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !449
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !449
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !450

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @Expr.BoolLit(), !dbg !450
  %ctag.ptr14 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !450
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !450
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !450
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !450
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !450

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !450
  %pay.ptr20 = getelementptr inbounds nuw %Expr, ptr %subj.ptr219, i32 0, i32 1, !dbg !450
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !450
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !451

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @Expr.Call(), !dbg !451
  %ctag.ptr24 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !451
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !451
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !451
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !451
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !451

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !451
  %pay.ptr30 = getelementptr inbounds nuw %Expr, ptr %subj.ptr229, i32 0, i32 1, !dbg !451
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !451
  %call = call i64 @CallExpr.__field_get_func(i64 %payload31), !dbg !452
  %func = alloca i64, align 8, !dbg !452
  store i64 %call, ptr %func, align 8, !dbg !452
    #dbg_declare(ptr %func, !260, !DIExpression(), !453)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !454
  %call32 = call ptr @detect_type_from_callee(ptr %a.ptr), !dbg !454
  %r.nat = ptrtoint ptr %call32 to i64, !dbg !454
  %ret.ptr33 = inttoptr i64 %r.nat to ptr, !dbg !454
  ret ptr %ret.ptr33, !dbg !454

match.next28:                                     ; preds = %match.next18
  br label %match.arm34, !dbg !454

match.arm34:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !448
}

declare ptr @Expr.StructLiteral(i64)

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare ptr @Expr.StringLit(i64)

declare ptr @Expr.BoolLit(i64)

declare ptr @Expr.Call(i64)

declare i64 @CallExpr.__field_get_func(i64)

define ptr @detect_type_from_callee(ptr %0) !dbg !312 {
entry:
  %expr = alloca ptr, align 8, !dbg !455
  store ptr %0, ptr %expr, align 8, !dbg !455
  %expr1 = load ptr, ptr %expr, align 8, !dbg !455
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !455
  %match.res = alloca i64, align 8, !dbg !455
  store i64 0, ptr %match.res, align 8, !dbg !455
  %is.null = icmp eq i64 %v.i64, 0, !dbg !455
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !455

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !455
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !455
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !455
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !455
  br label %tag.done, !dbg !455

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !455
  br label %tag.done, !dbg !455

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !455
  %ctor.ptr = call ptr @Expr.Field(), !dbg !455
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !455
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !455
  %ctag = zext i8 %ctag.i8 to i64, !dbg !455
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !455
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !455

match.end:                                        ; preds = %match.arm34, %match.end15
  %match.val35 = load i64, ptr %match.res, align 8, !dbg !457
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !311

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !455
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !455
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !455
  %call = call i64 @FieldExpr.__field_get_field(i64 %payload), !dbg !458
  %field_name = alloca i64, align 8, !dbg !458
  store i64 %call, ptr %field_name, align 8, !dbg !458
    #dbg_declare(ptr %field_name, !314, !DIExpression(), !459)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !460
  %call2 = call i64 @byte_at(ptr %a.ptr, i64 0), !dbg !460
  %fc = alloca i64, align 8, !dbg !460
  store i64 %call2, ptr %fc, align 8, !dbg !460
    #dbg_declare(ptr %fc, !315, !DIExpression(), !461)
  %eq = icmp eq i64 %call2, 95, !dbg !460
  %eq.i64 = zext i1 %eq to i64, !dbg !460
  %cond = trunc i64 %eq.i64 to i1, !dbg !460
  br i1 %cond, label %then, label %else, !dbg !460

match.next:                                       ; preds = %tag.done
  br label %match.arm34, !dbg !457

then:                                             ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !462

else:                                             ; preds = %match.arm
  br label %merge, !dbg !462

merge:                                            ; preds = %else
  %call3 = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !463
  %x = alloca i64, align 8, !dbg !463
  store i64 %call3, ptr %x, align 8, !dbg !463
    #dbg_declare(ptr %x, !316, !DIExpression(), !464)
  %match.res4 = alloca i64, align 8, !dbg !463
  store i64 0, ptr %match.res4, align 8, !dbg !463
  %is.null5 = icmp eq i64 %call3, 0, !dbg !463
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !463

tag.gep6:                                         ; preds = %merge
  %subj.ptr9 = inttoptr i64 %call3 to ptr, !dbg !463
  %tag.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr9, i32 0, i32 0, !dbg !463
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !463
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !463
  br label %tag.done8, !dbg !463

tag.null7:                                        ; preds = %merge
  %tag.mask13 = and i64 %call3, 255, !dbg !463
  br label %tag.done8, !dbg !463

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !463
  %ctor.ptr17 = call ptr @Expr.Ident(), !dbg !463
  %ctag.ptr18 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !463
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !463
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !463
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !463
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !463

match.end15:                                      ; preds = %match.arm33, %merge32
  %match.val = load i64, ptr %match.res4, align 8, !dbg !457
  store i64 %match.val, ptr %match.res, align 8, !dbg !457
  br label %match.end, !dbg !457

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %call3 to ptr, !dbg !463
  %pay.ptr24 = getelementptr inbounds nuw %Expr, ptr %subj.ptr223, i32 0, i32 1, !dbg !463
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !463
  %call26 = call i64 @IdentExpr.__field_get_name(i64 %payload25), !dbg !465
  %name = alloca i64, align 8, !dbg !465
  store i64 %call26, ptr %name, align 8, !dbg !465
    #dbg_declare(ptr %name, !317, !DIExpression(), !466)
  %a.ptr27 = inttoptr i64 %call26 to ptr, !dbg !467
  %call28 = call i64 @byte_at(ptr %a.ptr27, i64 0), !dbg !467
  %ch = alloca i64, align 8, !dbg !467
  store i64 %call28, ptr %ch, align 8, !dbg !467
    #dbg_declare(ptr %ch, !318, !DIExpression(), !468)
  %ge = icmp sge i64 %call28, 65, !dbg !467
  %ge.i64 = zext i1 %ge to i64, !dbg !467
  %and.l = trunc i64 %ge.i64 to i1, !dbg !467
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !467

match.next22:                                     ; preds = %tag.done8
  br label %match.arm33, !dbg !457

and.rhs:                                          ; preds = %match.arm16
  %le = icmp sle i64 %call28, 90, !dbg !467
  %le.i64 = zext i1 %le to i64, !dbg !467
  %and.r = trunc i64 %le.i64 to i1, !dbg !467
  br label %and.merge, !dbg !467

and.merge:                                        ; preds = %and.rhs, %match.arm16
  %and = phi i64 [ 0, %match.arm16 ], [ %le.i64, %and.rhs ], !dbg !467
  %cond29 = trunc i64 %and to i1, !dbg !467
  br i1 %cond29, label %then30, label %else31, !dbg !467

then30:                                           ; preds = %and.merge
  %ret.ptr = inttoptr i64 %call26 to ptr, !dbg !457
  ret ptr %ret.ptr, !dbg !457

else31:                                           ; preds = %and.merge
  br label %merge32, !dbg !457

merge32:                                          ; preds = %else31
  store i64 0, ptr %match.res4, align 8, !dbg !457
  br label %match.end15, !dbg !457

match.arm33:                                      ; preds = %match.next22
  br label %match.end15, !dbg !457

match.arm34:                                      ; preds = %match.next
  br label %match.end, !dbg !457
}

declare ptr @Expr.FloatLit(i64)

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define i1 @is_string_method(ptr %0) !dbg !456 {
entry:
  %name = alloca ptr, align 8, !dbg !265
  store ptr %0, ptr %name, align 8, !dbg !265
  %name1 = load ptr, ptr %name, align 8, !dbg !265
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !265
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !265
  %cond = trunc i64 %streq to i1, !dbg !265
  br i1 %cond, label %then, label %else, !dbg !265

then:                                             ; preds = %entry
  ret i1 true, !dbg !469

else:                                             ; preds = %entry
  br label %merge, !dbg !469

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !469
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !469
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !469
  %cond5 = trunc i64 %streq4 to i1, !dbg !469
  br i1 %cond5, label %then6, label %else7, !dbg !469

then6:                                            ; preds = %merge
  ret i1 true, !dbg !470

else7:                                            ; preds = %merge
  br label %merge8, !dbg !470

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !470
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !470
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !470
  %cond12 = trunc i64 %streq11 to i1, !dbg !470
  br i1 %cond12, label %then13, label %else14, !dbg !470

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !471

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !471

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !471
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !471
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !471
  %cond19 = trunc i64 %streq18 to i1, !dbg !471
  br i1 %cond19, label %then20, label %else21, !dbg !471

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !472

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !472

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !472
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !472
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !472
  %cond26 = trunc i64 %streq25 to i1, !dbg !472
  br i1 %cond26, label %then27, label %else28, !dbg !472

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !473

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !473

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !473
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !473
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !473
  %cond33 = trunc i64 %streq32 to i1, !dbg !473
  br i1 %cond33, label %then34, label %else35, !dbg !473

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !474

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !474

merge36:                                          ; preds = %else35
  ret i1 false, !dbg !455
}

declare ptr @Expr.Index(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare ptr @slice(ptr, i64, i64)

declare ptr @Expr.Binary(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Plus()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare ptr @TypeExpr.Ref(i64)

declare ptr @TypeExpr.Generic(i64)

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
!5 = !DILocation(line: 143, column: 13, scope: !2)
!6 = !DILocation(line: 146, column: 5, scope: !2)
!7 = !DILocation(line: 107, column: 13, scope: !2)
!8 = !DILocation(line: 111, column: 13, scope: !2)
!9 = !DILocation(line: 115, column: 13, scope: !2)
!10 = !DILocation(line: 119, column: 13, scope: !2)
!11 = !DILocation(line: 123, column: 13, scope: !2)
!12 = !DILocation(line: 127, column: 13, scope: !2)
!13 = !DILocation(line: 131, column: 13, scope: !2)
!14 = !DILocation(line: 135, column: 13, scope: !2)
!15 = !DILocation(line: 139, column: 13, scope: !2)
!16 = distinct !DISubprogram(name: "codegen_var_decl", linkageName: "codegen_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !20, !21, !22, !23, !24, !25, !26, !27}
!18 = !DILocalVariable(name: "val", scope: !16, file: !1, line: 156, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocalVariable(name: "init_val", scope: !16, file: !1, line: 159, type: !19)
!21 = !DILocalVariable(name: "type_name", scope: !16, file: !1, line: 164, type: !19)
!22 = !DILocalVariable(name: "stk_elem_t", scope: !16, file: !1, line: 177, type: !19)
!23 = !DILocalVariable(name: "type_name", scope: !16, file: !1, line: 185, type: !19)
!24 = !DILocalVariable(name: "alloca", scope: !16, file: !1, line: 197, type: !19)
!25 = !DILocalVariable(name: "is_struct_alloca", scope: !16, file: !1, line: 205, type: !19)
!26 = !DILocalVariable(name: "init_val", scope: !16, file: !1, line: 210, type: !19)
!27 = !DILocalVariable(name: "var_elem_t", scope: !16, file: !1, line: 239, type: !19)
!28 = !DILocation(line: 156, column: 9, scope: !16)
!29 = !DILocation(line: 156, scope: !16)
!30 = !DILocation(line: 181, column: 9, scope: !16)
!31 = !DILocation(line: 185, column: 5, scope: !16)
!32 = !DILocation(line: 185, scope: !16)
!33 = !DILocation(line: 160, column: 40, scope: !16)
!34 = !DILocation(line: 164, column: 9, scope: !16)
!35 = !DILocation(line: 164, scope: !16)
!36 = !DILocation(line: 159, column: 17, scope: !16)
!37 = !DILocation(line: 159, scope: !16)
!38 = !DILocation(line: 166, column: 44, scope: !16)
!39 = !DILocation(line: 170, column: 23, scope: !16)
!40 = !DILocation(line: 177, column: 9, scope: !16)
!41 = !DILocation(line: 177, scope: !16)
!42 = !DILocation(line: 188, column: 23, scope: !16)
!43 = !DILocation(line: 193, column: 19, scope: !16)
!44 = !DILocation(line: 197, column: 5, scope: !16)
!45 = !DILocation(line: 197, scope: !16)
!46 = !DILocation(line: 199, column: 16, scope: !16)
!47 = !DILocation(line: 201, column: 16, scope: !16)
!48 = !DILocation(line: 205, column: 5, scope: !16)
!49 = !DILocation(line: 205, scope: !16)
!50 = !DILocation(line: 210, column: 13, scope: !16)
!51 = !DILocation(line: 210, scope: !16)
!52 = !DILocation(line: 239, column: 5, scope: !16)
!53 = !DILocation(line: 239, scope: !16)
!54 = !DILocation(line: 247, column: 5, scope: !16)
!55 = distinct !DISubprogram(name: "codegen_const_decl", linkageName: "codegen_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60}
!57 = !DILocalVariable(name: "val", scope: !55, file: !1, line: 253, type: !19)
!58 = !DILocalVariable(name: "type_name", scope: !55, file: !1, line: 256, type: !19)
!59 = !DILocalVariable(name: "cst_elem_t", scope: !55, file: !1, line: 267, type: !19)
!60 = !DILocalVariable(name: "dbg_alloca", scope: !55, file: !1, line: 276, type: !19)
!61 = !DILocation(line: 253, column: 5, scope: !55)
!62 = !DILocation(line: 253, scope: !55)
!63 = !DILocation(line: 256, column: 5, scope: !55)
!64 = !DILocation(line: 256, scope: !55)
!65 = !DILocation(line: 258, column: 19, scope: !55)
!66 = !DILocation(line: 267, column: 5, scope: !55)
!67 = !DILocation(line: 267, scope: !55)
!68 = !DILocation(line: 276, column: 9, scope: !55)
!69 = !DILocation(line: 276, scope: !55)
!70 = !DILocation(line: 281, column: 5, scope: !55)
!71 = distinct !DISubprogram(name: "codegen_assign", linkageName: "codegen_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100}
!73 = !DILocalVariable(name: "rhs", scope: !71, file: !1, line: 387, type: !19)
!74 = !DILocalVariable(name: "sl_reg_idx", scope: !71, file: !1, line: 394, type: !19)
!75 = !DILocalVariable(name: "sl_rhs", scope: !71, file: !1, line: 396, type: !19)
!76 = !DILocalVariable(name: "effective_rhs", scope: !71, file: !1, line: 403, type: !19)
!77 = !DILocalVariable(name: "cur", scope: !71, file: !1, line: 405, type: !19)
!78 = !DILocalVariable(name: "effective_rhs", scope: !71, file: !1, line: 420, type: !19)
!79 = !DILocalVariable(name: "reg_idx", scope: !71, file: !1, line: 425, type: !19)
!80 = !DILocalVariable(name: "ptr", scope: !71, file: !1, line: 431, type: !19)
!81 = !DILocalVariable(name: "cur", scope: !71, file: !1, line: 440, type: !19)
!82 = !DILocalVariable(name: "fe_field", scope: !71, file: !1, line: 452, type: !19)
!83 = !DILocalVariable(name: "id_name", scope: !71, file: !1, line: 455, type: !19)
!84 = !DILocalVariable(name: "reg_idx", scope: !71, file: !1, line: 458, type: !19)
!85 = !DILocalVariable(name: "entry_name", scope: !71, file: !1, line: 466, type: !19)
!86 = !DILocalVariable(name: "pname", scope: !71, file: !1, line: 469, type: !19)
!87 = !DILocalVariable(name: "pidx", scope: !71, file: !1, line: 470, type: !19)
!88 = !DILocalVariable(name: "id_name", scope: !71, file: !1, line: 487, type: !19)
!89 = !DILocalVariable(name: "sym_type", scope: !71, file: !1, line: 488, type: !19)
!90 = !DILocalVariable(name: "obj_val", scope: !71, file: !1, line: 496, type: !19)
!91 = !DILocalVariable(name: "ok", scope: !71, file: !1, line: 497, type: !19)
!92 = !DILocalVariable(name: "inner_x", scope: !71, file: !1, line: 507, type: !19)
!93 = !DILocalVariable(name: "inner_type", scope: !71, file: !1, line: 508, type: !19)
!94 = !DILocalVariable(name: "obj_val", scope: !71, file: !1, line: 513, type: !19)
!95 = !DILocalVariable(name: "ok", scope: !71, file: !1, line: 514, type: !19)
!96 = !DILocalVariable(name: "bs_x", scope: !71, file: !1, line: 528, type: !19)
!97 = !DILocalVariable(name: "ptr", scope: !71, file: !1, line: 531, type: !19)
!98 = !DILocalVariable(name: "cur", scope: !71, file: !1, line: 533, type: !19)
!99 = !DILocalVariable(name: "updated", scope: !71, file: !1, line: 534, type: !19)
!100 = !DILocalVariable(name: "_target", scope: !71, file: !1, line: 545, type: !19)
!101 = !DILocation(line: 382, column: 5, scope: !102)
!102 = distinct !DISubprogram(name: "codegen_field_store_at", linkageName: "codegen_field_store_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119}
!104 = !DILocalVariable(name: "fcount", scope: !102, file: !1, line: 320, type: !19)
!105 = !DILocalVariable(name: "fidx", scope: !102, file: !1, line: 322, type: !19)
!106 = !DILocalVariable(name: "use_typed", scope: !102, file: !1, line: 326, type: !19)
!107 = !DILocalVariable(name: "ptr_val", scope: !102, file: !1, line: 327, type: !19)
!108 = !DILocalVariable(name: "struct_ty", scope: !102, file: !1, line: 328, type: !19)
!109 = !DILocalVariable(name: "gep", scope: !102, file: !1, line: 339, type: !19)
!110 = !DILocalVariable(name: "store_val", scope: !102, file: !1, line: 340, type: !19)
!111 = !DILocalVariable(name: "cur", scope: !102, file: !1, line: 342, type: !19)
!112 = !DILocalVariable(name: "setter", scope: !102, file: !1, line: 358, type: !19)
!113 = !DILocalVariable(name: "rhs_safe", scope: !102, file: !1, line: 359, type: !19)
!114 = !DILocalVariable(name: "set_args", scope: !102, file: !1, line: 363, type: !19)
!115 = !DILocalVariable(name: "fn_ref", scope: !102, file: !1, line: 364, type: !19)
!116 = !DILocalVariable(name: "recv_ptr", scope: !102, file: !1, line: 368, type: !19)
!117 = !DILocalVariable(name: "st", scope: !102, file: !1, line: 371, type: !19)
!118 = !DILocalVariable(name: "fn_ty", scope: !102, file: !1, line: 374, type: !19)
!119 = !DILocalVariable(name: "fn_ty", scope: !102, file: !1, line: 379, type: !19)
!120 = !DILocation(line: 387, column: 5, scope: !71)
!121 = !DILocation(line: 387, scope: !71)
!122 = !DILocation(line: 414, column: 17, scope: !71)
!123 = !DILocation(line: 420, column: 5, scope: !71)
!124 = !DILocation(line: 420, scope: !71)
!125 = !DILocation(line: 394, column: 17, scope: !71)
!126 = !DILocation(line: 394, scope: !71)
!127 = !DILocation(line: 410, column: 17, scope: !71)
!128 = !DILocation(line: 396, column: 21, scope: !71)
!129 = !DILocation(line: 396, scope: !71)
!130 = !DILocation(line: 401, column: 21, scope: !71)
!131 = !DILocation(line: 403, column: 17, scope: !71)
!132 = !DILocation(line: 403, scope: !71)
!133 = !DILocation(line: 398, column: 32, scope: !71)
!134 = !DILocation(line: 405, column: 21, scope: !71)
!135 = !DILocation(line: 405, scope: !71)
!136 = !DILocation(line: 406, column: 35, scope: !71)
!137 = !DILocation(line: 545, column: 13, scope: !71)
!138 = !DILocation(line: 548, column: 5, scope: !71)
!139 = !DILocation(line: 425, column: 13, scope: !71)
!140 = !DILocation(line: 425, scope: !71)
!141 = !DILocation(line: 441, column: 35, scope: !71)
!142 = !DILocation(line: 428, column: 17, scope: !71)
!143 = !DILocation(line: 431, column: 13, scope: !71)
!144 = !DILocation(line: 431, scope: !71)
!145 = !DILocation(line: 437, column: 21, scope: !71)
!146 = !DILocation(line: 440, column: 21, scope: !71)
!147 = !DILocation(line: 440, scope: !71)
!148 = !DILocation(line: 452, column: 13, scope: !71)
!149 = !DILocation(line: 452, scope: !71)
!150 = !DILocation(line: 514, column: 21, scope: !71)
!151 = !DILocation(line: 473, column: 33, scope: !71)
!152 = !DILocation(line: 455, column: 21, scope: !71)
!153 = !DILocation(line: 455, scope: !71)
!154 = !DILocation(line: 458, column: 21, scope: !71)
!155 = !DILocation(line: 458, scope: !71)
!156 = !DILocation(line: 461, column: 25, scope: !71)
!157 = !DILocation(line: 466, column: 21, scope: !71)
!158 = !DILocation(line: 466, scope: !71)
!159 = !DILocation(line: 469, column: 29, scope: !71)
!160 = !DILocation(line: 469, scope: !71)
!161 = !DILocation(line: 470, column: 29, scope: !71)
!162 = !DILocation(line: 470, scope: !71)
!163 = !DILocation(line: 487, column: 21, scope: !71)
!164 = !DILocation(line: 487, scope: !71)
!165 = !DILocation(line: 488, column: 21, scope: !71)
!166 = !DILocation(line: 488, scope: !71)
!167 = !DILocation(line: 497, column: 21, scope: !71)
!168 = !DILocation(line: 494, column: 25, scope: !71)
!169 = !DILocation(line: 496, column: 21, scope: !71)
!170 = !DILocation(line: 496, scope: !71)
!171 = !DILocation(line: 497, scope: !71)
!172 = !DILocation(line: 507, column: 21, scope: !71)
!173 = !DILocation(line: 507, scope: !71)
!174 = !DILocation(line: 508, column: 21, scope: !71)
!175 = !DILocation(line: 508, scope: !71)
!176 = !DILocation(line: 511, column: 25, scope: !71)
!177 = !DILocation(line: 513, column: 21, scope: !71)
!178 = !DILocation(line: 513, scope: !71)
!179 = !DILocation(line: 514, scope: !71)
!180 = !DILocation(line: 534, column: 25, scope: !71)
!181 = !DILocation(line: 526, column: 17, scope: !71)
!182 = !DILocation(line: 528, column: 13, scope: !71)
!183 = !DILocation(line: 528, scope: !71)
!184 = !DILocation(line: 531, column: 21, scope: !71)
!185 = !DILocation(line: 531, scope: !71)
!186 = !DILocation(line: 533, column: 25, scope: !71)
!187 = !DILocation(line: 533, scope: !71)
!188 = !DILocation(line: 534, scope: !71)
!189 = !DILocation(line: 545, scope: !71)
!190 = distinct !DISubprogram(name: "codegen_return", linkageName: "codegen_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204}
!192 = !DILocalVariable(name: "ret_val", scope: !190, file: !1, line: 556, type: !19)
!193 = !DILocalVariable(name: "use_typed", scope: !190, file: !1, line: 557, type: !19)
!194 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !190, file: !1, line: 560, type: !19)
!195 = !DILocalVariable(name: "fn_llvm_ty", scope: !190, file: !1, line: 562, type: !19)
!196 = !DILocalVariable(name: "fn_ret_llvm", scope: !190, file: !1, line: 563, type: !19)
!197 = !DILocalVariable(name: "val", scope: !190, file: !1, line: 568, type: !19)
!198 = !DILocalVariable(name: "rv", scope: !190, file: !1, line: 569, type: !19)
!199 = !DILocalVariable(name: "ret_name", scope: !190, file: !1, line: 573, type: !19)
!200 = !DILocalVariable(name: "typed_rv", scope: !190, file: !1, line: 578, type: !19)
!201 = !DILocalVariable(name: "ret_name", scope: !190, file: !1, line: 592, type: !19)
!202 = !DILocalVariable(name: "zero", scope: !190, file: !1, line: 597, type: !19)
!203 = !DILocalVariable(name: "typed_zero", scope: !190, file: !1, line: 599, type: !19)
!204 = !DILocalVariable(name: "zero", scope: !190, file: !1, line: 606, type: !19)
!205 = !DILocation(line: 556, column: 5, scope: !190)
!206 = !DILocation(line: 556, scope: !190)
!207 = !DILocation(line: 557, column: 5, scope: !190)
!208 = !DILocation(line: 557, scope: !190)
!209 = !DILocation(line: 560, column: 5, scope: !190)
!210 = !DILocation(line: 560, scope: !190)
!211 = !DILocation(line: 562, column: 9, scope: !190)
!212 = !DILocation(line: 562, scope: !190)
!213 = !DILocation(line: 563, column: 9, scope: !190)
!214 = !DILocation(line: 563, scope: !190)
!215 = !DILocation(line: 564, column: 27, scope: !190)
!216 = !DILocation(line: 610, column: 13, scope: !190)
!217 = !DILocation(line: 613, column: 5, scope: !190)
!218 = !DILocation(line: 568, column: 13, scope: !190)
!219 = !DILocation(line: 568, scope: !190)
!220 = !DILocation(line: 569, column: 13, scope: !190)
!221 = !DILocation(line: 569, scope: !190)
!222 = !DILocation(line: 588, column: 13, scope: !190)
!223 = !DILocation(line: 570, column: 29, scope: !190)
!224 = !DILocation(line: 573, column: 17, scope: !190)
!225 = !DILocation(line: 573, scope: !190)
!226 = !DILocation(line: 581, column: 34, scope: !190)
!227 = !DILocation(line: 578, column: 21, scope: !190)
!228 = !DILocation(line: 578, scope: !190)
!229 = !DILocation(line: 592, column: 17, scope: !190)
!230 = !DILocation(line: 592, scope: !190)
!231 = !DILocation(line: 606, column: 17, scope: !190)
!232 = !DILocation(line: 606, scope: !190)
!233 = !DILocation(line: 597, column: 21, scope: !190)
!234 = !DILocation(line: 597, scope: !190)
!235 = !DILocation(line: 599, column: 21, scope: !190)
!236 = !DILocation(line: 599, scope: !190)
!237 = !DILocation(line: 601, column: 36, scope: !190)
!238 = distinct !DISubprogram(name: "detect_expr_type", linkageName: "detect_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !239)
!239 = !{!240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256}
!240 = !DILocalVariable(name: "st", scope: !238, file: !1, line: 634, type: !19)
!241 = !DILocalVariable(name: "t", scope: !238, file: !1, line: 642, type: !19)
!242 = !DILocalVariable(name: "ft", scope: !238, file: !1, line: 648, type: !19)
!243 = !DILocalVariable(name: "callee", scope: !238, file: !1, line: 652, type: !19)
!244 = !DILocalVariable(name: "ret", scope: !238, file: !1, line: 655, type: !19)
!245 = !DILocalVariable(name: "field_name", scope: !238, file: !1, line: 660, type: !19)
!246 = !DILocalVariable(name: "x", scope: !238, file: !1, line: 661, type: !19)
!247 = !DILocalVariable(name: "obj_name", scope: !238, file: !1, line: 664, type: !19)
!248 = !DILocalVariable(name: "obj_type", scope: !238, file: !1, line: 665, type: !19)
!249 = !DILocalVariable(name: "mangled", scope: !238, file: !1, line: 667, type: !19)
!250 = !DILocalVariable(name: "ret", scope: !238, file: !1, line: 668, type: !19)
!251 = !DILocalVariable(name: "elem", scope: !238, file: !1, line: 694, type: !19)
!252 = !DILocalVariable(name: "x", scope: !238, file: !1, line: 699, type: !19)
!253 = !DILocalVariable(name: "xt", scope: !238, file: !1, line: 700, type: !19)
!254 = !DILocalVariable(name: "n", scope: !238, file: !1, line: 701, type: !19)
!255 = !DILocalVariable(name: "left", scope: !238, file: !1, line: 712, type: !19)
!256 = !DILocalVariable(name: "right", scope: !238, file: !1, line: 722, type: !19)
!257 = !DILocation(line: 628, column: 5, scope: !258)
!258 = distinct !DISubprogram(name: "detect_struct_type", linkageName: "detect_struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !259)
!259 = !{!260}
!260 = !DILocalVariable(name: "func", scope: !258, file: !1, line: 623, type: !19)
!261 = !DILocation(line: 634, column: 5, scope: !238)
!262 = !DILocation(line: 634, scope: !238)
!263 = !DILocation(line: 635, column: 19, scope: !238)
!264 = !DILocation(line: 727, column: 29, scope: !238)
!265 = !DILocation(line: 736, column: 5, scope: !238)
!266 = !DILocation(line: 638, column: 32, scope: !238)
!267 = !DILocation(line: 639, column: 31, scope: !238)
!268 = !DILocation(line: 642, column: 13, scope: !238)
!269 = !DILocation(line: 642, scope: !238)
!270 = !DILocation(line: 643, column: 26, scope: !238)
!271 = !DILocation(line: 648, column: 13, scope: !238)
!272 = !DILocation(line: 648, scope: !238)
!273 = !DILocation(line: 649, column: 27, scope: !238)
!274 = !DILocation(line: 652, column: 13, scope: !238)
!275 = !DILocation(line: 652, scope: !238)
!276 = !DILocation(line: 675, column: 55, scope: !238)
!277 = !DILocation(line: 655, column: 21, scope: !238)
!278 = !DILocation(line: 655, scope: !238)
!279 = !DILocation(line: 656, column: 36, scope: !238)
!280 = !DILocation(line: 660, column: 21, scope: !238)
!281 = !DILocation(line: 660, scope: !238)
!282 = !DILocation(line: 661, column: 21, scope: !238)
!283 = !DILocation(line: 661, scope: !238)
!284 = !DILocation(line: 669, column: 48, scope: !238)
!285 = !DILocation(line: 664, column: 29, scope: !238)
!286 = !DILocation(line: 664, scope: !238)
!287 = !DILocation(line: 665, column: 29, scope: !238)
!288 = !DILocation(line: 665, scope: !238)
!289 = !DILocation(line: 667, column: 33, scope: !238)
!290 = !DILocation(line: 667, scope: !238)
!291 = !DILocation(line: 668, column: 33, scope: !238)
!292 = !DILocation(line: 668, scope: !238)
!293 = !DILocation(line: 694, column: 13, scope: !238)
!294 = !DILocation(line: 694, scope: !238)
!295 = !DILocation(line: 705, column: 21, scope: !238)
!296 = !DILocation(line: 695, column: 29, scope: !238)
!297 = !DILocation(line: 699, column: 13, scope: !238)
!298 = !DILocation(line: 699, scope: !238)
!299 = !DILocation(line: 700, column: 13, scope: !238)
!300 = !DILocation(line: 700, scope: !238)
!301 = !DILocation(line: 701, column: 13, scope: !238)
!302 = !DILocation(line: 701, scope: !238)
!303 = !DILocation(line: 712, column: 17, scope: !238)
!304 = !DILocation(line: 712, scope: !238)
!305 = !DILocation(line: 717, column: 29, scope: !238)
!306 = !DILocation(line: 722, column: 17, scope: !238)
!307 = !DILocation(line: 722, scope: !238)
!308 = !DILocation(line: 714, column: 44, scope: !238)
!309 = !DILocation(line: 724, column: 44, scope: !238)
!310 = distinct !DISubprogram(name: "extract_type_annotation", linkageName: "extract_type_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!311 = !DILocation(line: 771, column: 5, scope: !312)
!312 = distinct !DISubprogram(name: "detect_type_from_callee", linkageName: "detect_type_from_callee", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !313)
!313 = !{!314, !315, !316, !317, !318}
!314 = !DILocalVariable(name: "field_name", scope: !312, file: !1, line: 754, type: !19)
!315 = !DILocalVariable(name: "fc", scope: !312, file: !1, line: 756, type: !19)
!316 = !DILocalVariable(name: "x", scope: !312, file: !1, line: 758, type: !19)
!317 = !DILocalVariable(name: "name", scope: !312, file: !1, line: 761, type: !19)
!318 = !DILocalVariable(name: "ch", scope: !312, file: !1, line: 763, type: !19)
!319 = !DILocation(line: 791, column: 26, scope: !310)
!320 = !DILocation(line: 793, column: 5, scope: !310)
!321 = !DILocation(line: 788, column: 24, scope: !310)
!322 = !DILocation(line: 779, column: 40, scope: !310)
!323 = !DILocation(line: 782, column: 21, scope: !310)
!324 = !DILocation(line: 786, column: 21, scope: !310)
!325 = distinct !DISubprogram(name: "apply_compound_op", linkageName: "apply_compound_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327}
!327 = !DILocalVariable(name: "b", scope: !325, file: !1, line: 289, type: !19)
!328 = !DILocation(line: 289, column: 5, scope: !325)
!329 = !DILocation(line: 289, scope: !325)
!330 = !DILocation(line: 301, column: 16, scope: !325)
!331 = !DILocation(line: 303, column: 5, scope: !325)
!332 = !DILocation(line: 291, column: 31, scope: !325)
!333 = !DILocation(line: 292, column: 32, scope: !325)
!334 = !DILocation(line: 293, column: 31, scope: !325)
!335 = !DILocation(line: 294, column: 32, scope: !325)
!336 = !DILocation(line: 295, column: 34, scope: !325)
!337 = !DILocation(line: 296, column: 30, scope: !325)
!338 = !DILocation(line: 297, column: 31, scope: !325)
!339 = !DILocation(line: 298, column: 32, scope: !325)
!340 = !DILocation(line: 299, column: 30, scope: !325)
!341 = !DILocation(line: 300, column: 30, scope: !325)
!342 = distinct !DISubprogram(name: "is_compound_assign", linkageName: "is_compound_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!343 = !DILocation(line: 307, column: 33, scope: !342)
!344 = !DILocation(line: 308, column: 5, scope: !342)
!345 = !DILocation(line: 320, column: 5, scope: !102)
!346 = !DILocation(line: 320, scope: !102)
!347 = !DILocation(line: 322, column: 9, scope: !102)
!348 = !DILocation(line: 322, scope: !102)
!349 = !DILocation(line: 348, column: 9, scope: !102)
!350 = !DILocation(line: 324, column: 13, scope: !102)
!351 = !DILocation(line: 326, column: 9, scope: !102)
!352 = !DILocation(line: 326, scope: !102)
!353 = !DILocation(line: 327, column: 9, scope: !102)
!354 = !DILocation(line: 327, scope: !102)
!355 = !DILocation(line: 328, column: 9, scope: !102)
!356 = !DILocation(line: 328, scope: !102)
!357 = !DILocation(line: 330, column: 21, scope: !102)
!358 = !DILocation(line: 331, column: 23, scope: !102)
!359 = !DILocation(line: 336, column: 23, scope: !102)
!360 = !DILocation(line: 337, column: 21, scope: !102)
!361 = !DILocation(line: 339, column: 9, scope: !102)
!362 = !DILocation(line: 339, scope: !102)
!363 = !DILocation(line: 340, column: 9, scope: !102)
!364 = !DILocation(line: 340, scope: !102)
!365 = !DILocation(line: 333, column: 27, scope: !102)
!366 = !DILocation(line: 342, column: 13, scope: !102)
!367 = !DILocation(line: 342, scope: !102)
!368 = !DILocation(line: 343, column: 23, scope: !102)
!369 = !DILocation(line: 356, column: 9, scope: !102)
!370 = !DILocation(line: 358, column: 5, scope: !102)
!371 = !DILocation(line: 358, scope: !102)
!372 = !DILocation(line: 359, column: 5, scope: !102)
!373 = !DILocation(line: 359, scope: !102)
!374 = !DILocation(line: 361, column: 18, scope: !102)
!375 = !DILocation(line: 363, column: 5, scope: !102)
!376 = !DILocation(line: 363, scope: !102)
!377 = !DILocation(line: 364, column: 5, scope: !102)
!378 = !DILocation(line: 364, scope: !102)
!379 = !DILocation(line: 368, column: 9, scope: !102)
!380 = !DILocation(line: 368, scope: !102)
!381 = !DILocation(line: 371, column: 9, scope: !102)
!382 = !DILocation(line: 371, scope: !102)
!383 = !DILocation(line: 374, column: 9, scope: !102)
!384 = !DILocation(line: 374, scope: !102)
!385 = !DILocation(line: 379, column: 9, scope: !102)
!386 = !DILocation(line: 379, scope: !102)
!387 = distinct !DISubprogram(name: "stmt_get_or_declare_fn", linkageName: "stmt_get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !388)
!388 = !{!389, !390}
!389 = !DILocalVariable(name: "existing", scope: !387, file: !1, line: 801, type: !19)
!390 = !DILocalVariable(name: "fn_ty", scope: !387, file: !1, line: 803, type: !19)
!391 = !DILocation(line: 801, column: 5, scope: !387)
!392 = !DILocation(line: 801, scope: !387)
!393 = !DILocation(line: 802, column: 24, scope: !387)
!394 = !DILocation(line: 803, column: 5, scope: !387)
!395 = !DILocation(line: 803, scope: !387)
!396 = !DILocation(line: 804, column: 5, scope: !387)
!397 = distinct !DISubprogram(name: "bitslice_insert", linkageName: "bitslice_insert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !398)
!398 = !{!399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414}
!399 = !DILocalVariable(name: "hi_val", scope: !397, file: !1, line: 812, type: !19)
!400 = !DILocalVariable(name: "lo_val", scope: !397, file: !1, line: 813, type: !19)
!401 = !DILocalVariable(name: "one", scope: !397, file: !1, line: 814, type: !19)
!402 = !DILocalVariable(name: "diff", scope: !397, file: !1, line: 815, type: !19)
!403 = !DILocalVariable(name: "width", scope: !397, file: !1, line: 816, type: !19)
!404 = !DILocalVariable(name: "c64", scope: !397, file: !1, line: 818, type: !19)
!405 = !DILocalVariable(name: "all_ones", scope: !397, file: !1, line: 819, type: !19)
!406 = !DILocalVariable(name: "is_full", scope: !397, file: !1, line: 820, type: !19)
!407 = !DILocalVariable(name: "shl", scope: !397, file: !1, line: 821, type: !19)
!408 = !DILocalVariable(name: "narrow_mask", scope: !397, file: !1, line: 822, type: !19)
!409 = !DILocalVariable(name: "mask", scope: !397, file: !1, line: 823, type: !19)
!410 = !DILocalVariable(name: "shifted_mask", scope: !397, file: !1, line: 824, type: !19)
!411 = !DILocalVariable(name: "inv_mask", scope: !397, file: !1, line: 825, type: !19)
!412 = !DILocalVariable(name: "cleared", scope: !397, file: !1, line: 826, type: !19)
!413 = !DILocalVariable(name: "masked_val", scope: !397, file: !1, line: 827, type: !19)
!414 = !DILocalVariable(name: "shifted_val", scope: !397, file: !1, line: 828, type: !19)
!415 = !DILocation(line: 812, column: 5, scope: !397)
!416 = !DILocation(line: 812, scope: !397)
!417 = !DILocation(line: 813, column: 5, scope: !397)
!418 = !DILocation(line: 813, scope: !397)
!419 = !DILocation(line: 814, column: 5, scope: !397)
!420 = !DILocation(line: 814, scope: !397)
!421 = !DILocation(line: 815, column: 5, scope: !397)
!422 = !DILocation(line: 815, scope: !397)
!423 = !DILocation(line: 816, column: 5, scope: !397)
!424 = !DILocation(line: 816, scope: !397)
!425 = !DILocation(line: 818, column: 5, scope: !397)
!426 = !DILocation(line: 818, scope: !397)
!427 = !DILocation(line: 819, column: 5, scope: !397)
!428 = !DILocation(line: 819, scope: !397)
!429 = !DILocation(line: 820, column: 5, scope: !397)
!430 = !DILocation(line: 820, scope: !397)
!431 = !DILocation(line: 821, column: 5, scope: !397)
!432 = !DILocation(line: 821, scope: !397)
!433 = !DILocation(line: 822, column: 5, scope: !397)
!434 = !DILocation(line: 822, scope: !397)
!435 = !DILocation(line: 823, column: 5, scope: !397)
!436 = !DILocation(line: 823, scope: !397)
!437 = !DILocation(line: 824, column: 5, scope: !397)
!438 = !DILocation(line: 824, scope: !397)
!439 = !DILocation(line: 825, column: 5, scope: !397)
!440 = !DILocation(line: 825, scope: !397)
!441 = !DILocation(line: 826, column: 5, scope: !397)
!442 = !DILocation(line: 826, scope: !397)
!443 = !DILocation(line: 827, column: 5, scope: !397)
!444 = !DILocation(line: 827, scope: !397)
!445 = !DILocation(line: 828, column: 5, scope: !397)
!446 = !DILocation(line: 828, scope: !397)
!447 = !DILocation(line: 829, column: 5, scope: !397)
!448 = !DILocation(line: 626, column: 16, scope: !258)
!449 = !DILocation(line: 618, column: 36, scope: !258)
!450 = !DILocation(line: 619, column: 32, scope: !258)
!451 = !DILocation(line: 620, column: 30, scope: !258)
!452 = !DILocation(line: 623, column: 13, scope: !258)
!453 = !DILocation(line: 623, scope: !258)
!454 = !DILocation(line: 624, column: 13, scope: !258)
!455 = !DILocation(line: 747, column: 5, scope: !456)
!456 = distinct !DISubprogram(name: "is_string_method", linkageName: "is_string_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!457 = !DILocation(line: 764, column: 48, scope: !312)
!458 = !DILocation(line: 754, column: 13, scope: !312)
!459 = !DILocation(line: 754, scope: !312)
!460 = !DILocation(line: 756, column: 13, scope: !312)
!461 = !DILocation(line: 756, scope: !312)
!462 = !DILocation(line: 757, column: 27, scope: !312)
!463 = !DILocation(line: 758, column: 13, scope: !312)
!464 = !DILocation(line: 758, scope: !312)
!465 = !DILocation(line: 761, column: 21, scope: !312)
!466 = !DILocation(line: 761, scope: !312)
!467 = !DILocation(line: 763, column: 21, scope: !312)
!468 = !DILocation(line: 763, scope: !312)
!469 = !DILocation(line: 741, column: 26, scope: !456)
!470 = !DILocation(line: 742, column: 25, scope: !456)
!471 = !DILocation(line: 743, column: 29, scope: !456)
!472 = !DILocation(line: 744, column: 29, scope: !456)
!473 = !DILocation(line: 745, column: 28, scope: !456)
!474 = !DILocation(line: 746, column: 27, scope: !456)

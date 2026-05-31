; ModuleID = 'bootstrap/stage2/src/codegen/stmt.vl'
source_filename = "bootstrap/stage2/src/codegen/stmt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"v.ptr\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"aug.l\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"aug.r\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"addaug\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"subaug\00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"mulaug\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"divaug\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remaug\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"andaug\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"oraug\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xoraug\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shlaug\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shraug\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcur\00" }>
@.vstr.36 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"compound assignment on cross-module struct field '\00" }>
@.vstr.37 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"' is not supported (rebind into a typed local first)\00" }>
@.vstr.38 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xm.ptr\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fset\00" }>
@.vstr.42 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"field assignment not supported in stackless pre-stack mode\00" }>
@.vstr.43 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"cannot assign to register-only variable after __vela_enable_stack()\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cur\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.46 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"undefined variable in assignment: (variable not found)\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"cannot resolve struct type for assignment target '\00" }>
@.vstr.49 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"' (annotate the binding or fix codegen type recovery)\00" }>
@.vstr.50 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unknown field '\00" }>
@.vstr.51 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"' on assignment target\00" }>
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"nested field assignment '<expr>.\00" }>
@.vstr.54 = internal constant <{ i64, [85 x i8] }> <{ i64 84, [85 x i8] c" = ...': cannot resolve struct type of receiver chain (annotate intermediate locals)\00" }>
@.vstr.55 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"nested field assignment: unknown field '\00" }>
@.vstr.56 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"' on inferred receiver type\00" }>
@.vstr.57 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c"compound assignment (+=, -=, etc.) not supported on bit-slice targets\00" }>
@.vstr.58 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.cur\00" }>
@.vstr.59 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"bit-slice assignment requires a variable on the left-hand side\00" }>
@.vstr.60 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"store.p\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.63 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.int\00" }>
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ret.ptr0\00" }>
@.vstr.66 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.73 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.74 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.78 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.80 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ptr\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.83 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.85 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.88 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.90 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.91 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.92 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"substr\00" }>
@.vstr.95 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.96 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.97 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.98 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.99 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.100 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.101 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"new\00" }>
@.vstr.102 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.103 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.diff\00" }>
@.vstr.104 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.width\00" }>
@.vstr.105 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.full\00" }>
@.vstr.106 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bsi.shl\00" }>
@.vstr.107 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.nmask\00" }>
@.vstr.108 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.mask\00" }>
@.vstr.109 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.smask\00" }>
@.vstr.110 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bsi.inv\00" }>
@.vstr.111 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.clear\00" }>
@.vstr.112 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bsi.vmask\00" }>
@.vstr.113 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bsi.vshl\00" }>
@.vstr.114 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bsi.insert\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @stackless_pre_stack_get()

declare i64 @stackless_pre_stack_set(i64)

declare i64 @mmio_lookup_register(i64)

declare i64 @set_debug_loc(i64, i64, i64)

declare i64 @emit_var_debug(i64, i64, i64, i64)

declare i64 @mmio_lookup_periph(i64)

declare i64 @mmio_codegen_reg_write(i64, i64, i64, i64)

declare i64 @mmio_codegen_reg_write_full(i64, i64, i64)

declare i64 @mmio_codegen_periph_write(i64, i64, i64, i64, i64)

declare i64 @vela_is_addressable(i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildSub(i64, i64, i64, i64)

declare i64 @LLVMBuildMul(i64, i64, i64, i64)

declare i64 @LLVMBuildSDiv(i64, i64, i64, i64)

declare i64 @LLVMBuildSRem(i64, i64, i64, i64)

declare i64 @LLVMBuildAnd(i64, i64, i64, i64)

declare i64 @LLVMBuildOr(i64, i64, i64, i64)

declare i64 @LLVMBuildXor(i64, i64, i64, i64)

declare i64 @LLVMBuildNot(i64, i64, i64)

declare i64 @LLVMBuildShl(i64, i64, i64, i64)

declare i64 @LLVMBuildAShr(i64, i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildSelect(i64, i64, i64, i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @endian_swap_on_load(i64, i64, i64, i64)

declare i64 @endian_swap_on_store(i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @abi_is_typed()

declare i64 @abi_get_fn_ret()

declare i64 @i64_to_typed_ret(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @pos_line(i64)

declare i64 @pos_col(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @extract_list_elem_type_annotation(i64)

declare i64 @set_sym_list_elem_type(i64, i64, i64)

declare i64 @extract_map_val_type_annotation(i64)

declare i64 @set_sym_map_val_type(i64, i64, i64)

declare i64 @codegen_typed_map_new(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @infer_index_elem_type(i64, i64)

declare i64 @codegen_typed_array_lit(i64, i64, i64)

declare i64 @is_ptr_type(i64)

declare i64 @tbaa_tag_store_i64(i64)

declare i64 @tbaa_tag_store_ptr(i64)

declare i64 @define_sym(i64, i64, i64, i64)

declare i64 @define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @lookup_sym(i64, i64)

declare i64 @lookup_sym_type(i64, i64)

define i64 @codegen_stmt(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %stmt = alloca i64, align 8
  store i64 %1, ptr %stmt, align 8
  %stmt1 = load i64, ptr %stmt, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %stmt1, 255
  %match.cmp = icmp eq i64 %tag, 3
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next115
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 0, !dbg !10

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %stmt1, 8
  %ctx2 = load i64, ptr %ctx, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %payload to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %field, align 8
  %call = call i64 @pos_line(i64 %pos)
  %s.ptr3 = inttoptr i64 %payload to ptr
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0
  %pos5 = load i64, ptr %field4, align 8
  %call6 = call i64 @pos_col(i64 %pos5)
  %call7 = call i64 @set_debug_loc(i64 %ctx2, i64 %call, i64 %call6)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !11, !tbaa !5
  %call9 = call i64 @codegen_var_decl(i64 %ctx8, i64 %payload), !dbg !11
  ret i64 %call9, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp11 = icmp eq i64 %tag, 4, !dbg !11
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !11

match.arm10:                                      ; preds = %match.next
  %payload13 = ashr i64 %stmt1, 8, !dbg !11
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !11, !tbaa !5
  %s.ptr15 = inttoptr i64 %payload13 to ptr, !dbg !11
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !11
  %pos17 = load i64, ptr %field16, align 8, !dbg !11
  %call18 = call i64 @pos_line(i64 %pos17), !dbg !11
  %s.ptr19 = inttoptr i64 %payload13 to ptr, !dbg !11
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !11
  %pos21 = load i64, ptr %field20, align 8, !dbg !11
  %call22 = call i64 @pos_col(i64 %pos21), !dbg !11
  %call23 = call i64 @set_debug_loc(i64 %ctx14, i64 %call18, i64 %call22), !dbg !11
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !5
  %call25 = call i64 @codegen_const_decl(i64 %ctx24, i64 %payload13), !dbg !12
  ret i64 %call25, !dbg !12

match.next12:                                     ; preds = %match.next
  %match.cmp27 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !12

match.arm26:                                      ; preds = %match.next12
  %payload29 = ashr i64 %stmt1, 8, !dbg !12
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !5
  %s.ptr31 = inttoptr i64 %payload29 to ptr, !dbg !12
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !12
  %op_pos = load i64, ptr %field32, align 8, !dbg !12
  %call33 = call i64 @pos_line(i64 %op_pos), !dbg !12
  %s.ptr34 = inttoptr i64 %payload29 to ptr, !dbg !12
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !12
  %op_pos36 = load i64, ptr %field35, align 8, !dbg !12
  %call37 = call i64 @pos_col(i64 %op_pos36), !dbg !12
  %call38 = call i64 @set_debug_loc(i64 %ctx30, i64 %call33, i64 %call37), !dbg !12
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !5
  %call40 = call i64 @codegen_assign(i64 %ctx39, i64 %payload29), !dbg !13
  ret i64 %call40, !dbg !13

match.next28:                                     ; preds = %match.next12
  %match.cmp42 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !13

match.arm41:                                      ; preds = %match.next28
  %payload44 = ashr i64 %stmt1, 8, !dbg !13
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !5
  %s.ptr46 = inttoptr i64 %payload44 to ptr, !dbg !13
  %field47 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !13
  %pos48 = load i64, ptr %field47, align 8, !dbg !13
  %call49 = call i64 @pos_line(i64 %pos48), !dbg !13
  %s.ptr50 = inttoptr i64 %payload44 to ptr, !dbg !13
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !13
  %pos52 = load i64, ptr %field51, align 8, !dbg !13
  %call53 = call i64 @pos_col(i64 %pos52), !dbg !13
  %call54 = call i64 @set_debug_loc(i64 %ctx45, i64 %call49, i64 %call53), !dbg !13
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !14, !tbaa !5
  %call56 = call i64 @codegen_return(i64 %ctx55, i64 %payload44), !dbg !14
  ret i64 %call56, !dbg !14

match.next43:                                     ; preds = %match.next28
  %match.cmp58 = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !14

match.arm57:                                      ; preds = %match.next43
  %payload60 = ashr i64 %stmt1, 8, !dbg !14
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !5
  %s.ptr62 = inttoptr i64 %payload60 to ptr, !dbg !15
  %field63 = getelementptr inbounds nuw { i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !15
  %expr = load i64, ptr %field63, align 8, !dbg !15
  %call64 = call i64 @codegen_expr(i64 %ctx61, i64 %expr), !dbg !15
  ret i64 %call64, !dbg !15

match.next59:                                     ; preds = %match.next43
  %match.cmp66 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !15

match.arm65:                                      ; preds = %match.next59
  %payload68 = ashr i64 %stmt1, 8, !dbg !15
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !5
  %s.ptr70 = inttoptr i64 %payload68 to ptr, !dbg !15
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !15
  %pos72 = load i64, ptr %field71, align 8, !dbg !15
  %call73 = call i64 @pos_line(i64 %pos72), !dbg !15
  %s.ptr74 = inttoptr i64 %payload68 to ptr, !dbg !15
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !15
  %pos76 = load i64, ptr %field75, align 8, !dbg !15
  %call77 = call i64 @pos_col(i64 %pos76), !dbg !15
  %call78 = call i64 @set_debug_loc(i64 %ctx69, i64 %call73, i64 %call77), !dbg !15
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !5
  %call80 = call i64 @codegen_for(i64 %ctx79, i64 %payload68), !dbg !16
  ret i64 %call80, !dbg !16

match.next67:                                     ; preds = %match.next59
  %match.cmp82 = icmp eq i64 %tag, 6, !dbg !16
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !16

match.arm81:                                      ; preds = %match.next67
  %payload84 = ashr i64 %stmt1, 8, !dbg !16
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !16, !tbaa !5
  %s.ptr86 = inttoptr i64 %payload84 to ptr, !dbg !16
  %field87 = getelementptr inbounds nuw { i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !16
  %pos88 = load i64, ptr %field87, align 8, !dbg !16
  %call89 = call i64 @pos_line(i64 %pos88), !dbg !16
  %s.ptr90 = inttoptr i64 %payload84 to ptr, !dbg !16
  %field91 = getelementptr inbounds nuw { i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !16
  %pos92 = load i64, ptr %field91, align 8, !dbg !16
  %call93 = call i64 @pos_col(i64 %pos92), !dbg !16
  %call94 = call i64 @set_debug_loc(i64 %ctx85, i64 %call89, i64 %call93), !dbg !16
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !17, !tbaa !5
  %call96 = call i64 @codegen_break(i64 %ctx95), !dbg !17
  ret i64 %call96, !dbg !17

match.next83:                                     ; preds = %match.next67
  %match.cmp98 = icmp eq i64 %tag, 7, !dbg !17
  br i1 %match.cmp98, label %match.arm97, label %match.next99, !dbg !17

match.arm97:                                      ; preds = %match.next83
  %payload100 = ashr i64 %stmt1, 8, !dbg !17
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !17, !tbaa !5
  %s.ptr102 = inttoptr i64 %payload100 to ptr, !dbg !17
  %field103 = getelementptr inbounds nuw { i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !17
  %pos104 = load i64, ptr %field103, align 8, !dbg !17
  %call105 = call i64 @pos_line(i64 %pos104), !dbg !17
  %s.ptr106 = inttoptr i64 %payload100 to ptr, !dbg !17
  %field107 = getelementptr inbounds nuw { i64 }, ptr %s.ptr106, i32 0, i32 0, !dbg !17
  %pos108 = load i64, ptr %field107, align 8, !dbg !17
  %call109 = call i64 @pos_col(i64 %pos108), !dbg !17
  %call110 = call i64 @set_debug_loc(i64 %ctx101, i64 %call105, i64 %call109), !dbg !17
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !5
  %call112 = call i64 @codegen_continue(i64 %ctx111), !dbg !18
  ret i64 %call112, !dbg !18

match.next99:                                     ; preds = %match.next83
  %match.cmp114 = icmp eq i64 %tag, 8, !dbg !18
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !18

match.arm113:                                     ; preds = %match.next99
  %payload116 = ashr i64 %stmt1, 8, !dbg !18
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !5
  %s.ptr118 = inttoptr i64 %payload116 to ptr, !dbg !18
  %field119 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr118, i32 0, i32 0, !dbg !18
  %pos120 = load i64, ptr %field119, align 8, !dbg !18
  %call121 = call i64 @pos_line(i64 %pos120), !dbg !18
  %s.ptr122 = inttoptr i64 %payload116 to ptr, !dbg !18
  %field123 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr122, i32 0, i32 0, !dbg !18
  %pos124 = load i64, ptr %field123, align 8, !dbg !18
  %call125 = call i64 @pos_col(i64 %pos124), !dbg !18
  %call126 = call i64 @set_debug_loc(i64 %ctx117, i64 %call121, i64 %call125), !dbg !18
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !19, !tbaa !5
  %s.ptr128 = inttoptr i64 %payload116 to ptr, !dbg !19
  %field129 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr128, i32 0, i32 1, !dbg !19
  %call130 = load i64, ptr %field129, align 8, !dbg !19
  %call131 = call i64 @codegen_defer_call(i64 %ctx127, i64 %call130, i64 0), !dbg !19
  ret i64 %call131, !dbg !19

match.next115:                                    ; preds = %match.next99
  %match.cmp133 = icmp eq i64 %tag, 9, !dbg !19
  br i1 %match.cmp133, label %match.arm132, label %match.end, !dbg !19

match.arm132:                                     ; preds = %match.next115
  %payload134 = ashr i64 %stmt1, 8, !dbg !19
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !19, !tbaa !5
  %s.ptr136 = inttoptr i64 %payload134 to ptr, !dbg !19
  %field137 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr136, i32 0, i32 0, !dbg !19
  %pos138 = load i64, ptr %field137, align 8, !dbg !19
  %call139 = call i64 @pos_line(i64 %pos138), !dbg !19
  %s.ptr140 = inttoptr i64 %payload134 to ptr, !dbg !19
  %field141 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !19
  %pos142 = load i64, ptr %field141, align 8, !dbg !19
  %call143 = call i64 @pos_col(i64 %pos142), !dbg !19
  %call144 = call i64 @set_debug_loc(i64 %ctx135, i64 %call139, i64 %call143), !dbg !19
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !9, !tbaa !5
  %s.ptr146 = inttoptr i64 %payload134 to ptr, !dbg !9
  %field147 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr146, i32 0, i32 1, !dbg !9
  %call148 = load i64, ptr %field147, align 8, !dbg !9
  %call149 = call i64 @codegen_defer_call(i64 %ctx145, i64 %call148, i64 1), !dbg !9
  ret i64 %call149, !dbg !9
}

define internal i64 @codegen_var_decl(i64 %0, i64 %1) !dbg !20 {
entry:
  %ctx = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %ctx, align 8, !dbg !10
  %s = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %s, align 8, !dbg !10
  %call = call i64 @stackless_pre_stack_get(), !dbg !10
  %ne = icmp ne i64 %call, 0, !dbg !10
  %ne.i64 = zext i1 %ne to i64, !dbg !10
  %cond = trunc i64 %ne.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %val = alloca i64, align 8, !dbg !41
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !41, !tbaa !5
  %call2 = call i64 @codegen_target_ty_size(i64 %ctx1), !dbg !41
  %call3 = call i64 @LLVMConstInt(i64 %call2, i64 0, i64 0), !dbg !41
  store i64 %call3, ptr %val, align 8, !dbg !41, !tbaa !5
    #dbg_declare(ptr %val, !22, !DIExpression(), !42)
  %s4 = load i64, ptr %s, align 8, !dbg !43, !tbaa !5
  %s.ptr = inttoptr i64 %s4 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !43
  %type_expr = load i64, ptr %field, align 8, !dbg !43
  %call5 = call i64 @extract_list_elem_type_annotation(i64 %type_expr), !dbg !43
  %stk_pre_elem_t = alloca i64, align 8, !dbg !43
  store i64 %call5, ptr %stk_pre_elem_t, align 8, !dbg !43
    #dbg_declare(ptr %stk_pre_elem_t, !24, !DIExpression(), !44)
  %s6 = load i64, ptr %s, align 8, !dbg !43, !tbaa !5
  %s.ptr7 = inttoptr i64 %s6 to ptr, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !43
  %value = load i64, ptr %field8, align 8, !dbg !43
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %tag = and i64 %value, 255, !dbg !43
  %tag.val = call i64 @Option.Some(), !dbg !43
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %type_name138 = alloca i64, align 8, !dbg !46
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %type_name138, align 8, !dbg !46, !tbaa !5
    #dbg_declare(ptr %type_name138, !30, !DIExpression(), !47)
  %s139 = load i64, ptr %s, align 8, !dbg !46, !tbaa !5
  %s.ptr140 = inttoptr i64 %s139 to ptr, !dbg !46
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 3, !dbg !46
  %value142 = load i64, ptr %field141, align 8, !dbg !46
  %match.res143 = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res143, align 8, !dbg !46
  %tag144 = and i64 %value142, 255, !dbg !46
  %tag.val147 = call i64 @Option.Some(), !dbg !46
  %match.cmp148 = icmp eq i64 %tag144, %tag.val147, !dbg !46
  br i1 %match.cmp148, label %match.arm146, label %match.next149, !dbg !46

match.end:                                        ; preds = %match.arm42, %match.next, %merge12
  %match.val45 = load i64, ptr %match.res, align 8, !dbg !48
  %type_name = alloca i64, align 8, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !49, !tbaa !5
    #dbg_declare(ptr %type_name, !27, !DIExpression(), !50)
  %s46 = load i64, ptr %s, align 8, !dbg !49, !tbaa !5
  %s.ptr47 = inttoptr i64 %s46 to ptr, !dbg !49
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !49
  %value49 = load i64, ptr %field48, align 8, !dbg !49
  %match.res50 = alloca i64, align 8, !dbg !49
  store i64 0, ptr %match.res50, align 8, !dbg !49
  %tag51 = and i64 %value49, 255, !dbg !49
  %tag.val54 = call i64 @Option.Some(), !dbg !49
  %match.cmp55 = icmp eq i64 %tag51, %tag.val54, !dbg !49
  br i1 %match.cmp55, label %match.arm53, label %match.next56, !dbg !49

match.arm:                                        ; preds = %then
  %payload = ashr i64 %value, 8, !dbg !43
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !43
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !43
  %strne = zext i1 %strne.cmp to i64, !dbg !43
  %cond9 = trunc i64 %strne to i1, !dbg !43
  br i1 %cond9, label %then10, label %else11, !dbg !43

match.next:                                       ; preds = %then
  %tag.val43 = call i64 @Option.None(), !dbg !48
  %match.cmp44 = icmp eq i64 %tag, %tag.val43, !dbg !48
  br i1 %match.cmp44, label %match.arm42, label %match.end, !dbg !48

then10:                                           ; preds = %match.arm
  %match.res13 = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res13, align 8, !dbg !43
  %tag14 = and i64 %payload, 255, !dbg !43
  %match.cmp17 = icmp eq i64 %tag14, 15, !dbg !43
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !43

else11:                                           ; preds = %match.arm
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !51, !tbaa !5
  %call32 = call i64 @codegen_expr(i64 %ctx31, i64 %payload), !dbg !51
  %init_val33 = alloca i64, align 8, !dbg !51
  store i64 %call32, ptr %init_val33, align 8, !dbg !51
    #dbg_declare(ptr %init_val33, !26, !DIExpression(), !52)
  %ne34 = icmp ne i64 %call32, 0, !dbg !51
  %ne.i6435 = zext i1 %ne34 to i64, !dbg !51
  %cond36 = trunc i64 %ne.i6435 to i1, !dbg !51
  br i1 %cond36, label %then37, label %else38, !dbg !51

merge12:                                          ; preds = %merge39, %match.end15
  %ifval41 = phi i64 [ %match.val, %match.end15 ], [ %ifval40, %merge39 ], !dbg !48
  store i64 %ifval41, ptr %match.res, align 8, !dbg !48
  br label %match.end, !dbg !48

match.end15:                                      ; preds = %merge30, %match.arm16
  %match.val = load i64, ptr %match.res13, align 8, !dbg !53
  br label %merge12, !dbg !53

match.arm16:                                      ; preds = %then10
  %payload19 = ashr i64 %payload, 8, !dbg !43
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !5
  %call21 = call i64 @codegen_typed_array_lit(i64 %ctx20, i64 %payload19, i64 %call5), !dbg !54
  store i64 %call21, ptr %val, align 8, !dbg !54, !tbaa !5
  store i64 %call21, ptr %match.res13, align 8, !dbg !54
  br label %match.end15, !dbg !54

match.next18:                                     ; preds = %then10
  br label %match.arm22, !dbg !54

match.arm22:                                      ; preds = %match.next18
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !55, !tbaa !5
  %call24 = call i64 @codegen_expr(i64 %ctx23, i64 %payload), !dbg !55
  %init_val = alloca i64, align 8, !dbg !55
  store i64 %call24, ptr %init_val, align 8, !dbg !55
    #dbg_declare(ptr %init_val, !25, !DIExpression(), !56)
  %ne25 = icmp ne i64 %call24, 0, !dbg !55
  %ne.i6426 = zext i1 %ne25 to i64, !dbg !55
  %cond27 = trunc i64 %ne.i6426 to i1, !dbg !55
  br i1 %cond27, label %then28, label %else29, !dbg !55

then28:                                           ; preds = %match.arm22
  store i64 %call24, ptr %val, align 8, !dbg !53, !tbaa !5
  br label %merge30, !dbg !53

else29:                                           ; preds = %match.arm22
  br label %merge30, !dbg !53

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call24, %then28 ], [ 0, %else29 ], !dbg !53
  store i64 %ifval, ptr %match.res13, align 8, !dbg !53
  br label %match.end15, !dbg !53

then37:                                           ; preds = %else11
  store i64 %call32, ptr %val, align 8, !dbg !48, !tbaa !5
  br label %merge39, !dbg !48

else38:                                           ; preds = %else11
  br label %merge39, !dbg !48

merge39:                                          ; preds = %else38, %then37
  %ifval40 = phi i64 [ %call32, %then37 ], [ 0, %else38 ], !dbg !48
  br label %merge12, !dbg !48

match.arm42:                                      ; preds = %match.next
  br label %match.end, !dbg !48

match.end52:                                      ; preds = %match.arm60, %match.next56, %match.arm53
  %match.val63 = load i64, ptr %match.res50, align 8, !dbg !57
  %type_name64 = load i64, ptr %type_name, align 8, !dbg !57, !tbaa !5
  %streq65 = call i64 @str_eq(i64 %type_name64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !57
  %cond66 = trunc i64 %streq65 to i1, !dbg !57
  br i1 %cond66, label %then67, label %else68, !dbg !57

match.arm53:                                      ; preds = %match.end
  %payload57 = ashr i64 %value49, 8, !dbg !49
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !57, !tbaa !5
  %call59 = call i64 @detect_expr_type(i64 %ctx58, i64 %payload57), !dbg !57
  store i64 %call59, ptr %type_name, align 8, !dbg !57, !tbaa !5
  store i64 %call59, ptr %match.res50, align 8, !dbg !57
  br label %match.end52, !dbg !57

match.next56:                                     ; preds = %match.end
  %tag.val61 = call i64 @Option.None(), !dbg !57
  %match.cmp62 = icmp eq i64 %tag51, %tag.val61, !dbg !57
  br i1 %match.cmp62, label %match.arm60, label %match.end52, !dbg !57

match.arm60:                                      ; preds = %match.next56
  br label %match.end52, !dbg !57

then67:                                           ; preds = %match.end52
  %s70 = load i64, ptr %s, align 8, !dbg !58, !tbaa !5
  %s.ptr71 = inttoptr i64 %s70 to ptr, !dbg !58
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !58
  %type_expr73 = load i64, ptr %field72, align 8, !dbg !58
  %call74 = call i64 @extract_type_annotation(i64 %type_expr73), !dbg !58
  store i64 %call74, ptr %type_name, align 8, !dbg !58, !tbaa !5
  br label %merge69, !dbg !58

else68:                                           ; preds = %match.end52
  br label %merge69, !dbg !58

merge69:                                          ; preds = %else68, %then67
  %ifval75 = phi i64 [ %call74, %then67 ], [ 0, %else68 ], !dbg !58
  %type_name76 = load i64, ptr %type_name, align 8, !dbg !58, !tbaa !5
  %streq77 = call i64 @str_eq(i64 %type_name76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !58
  %strne.cmp78 = icmp eq i64 %streq77, 0, !dbg !58
  %strne79 = zext i1 %strne.cmp78 to i64, !dbg !58
  %cond80 = trunc i64 %strne79 to i1, !dbg !58
  br i1 %cond80, label %then81, label %else82, !dbg !58

then81:                                           ; preds = %merge69
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !5
  %s85 = load i64, ptr %s, align 8, !dbg !58, !tbaa !5
  %s.ptr86 = inttoptr i64 %s85 to ptr, !dbg !58
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 1, !dbg !58
  %name = load i64, ptr %field87, align 8, !dbg !58
  %val88 = load i64, ptr %val, align 8, !dbg !58, !tbaa !5
  %type_name89 = load i64, ptr %type_name, align 8, !dbg !58, !tbaa !5
  %call90 = call i64 @define_sym_typed(i64 %ctx84, i64 %name, i64 %val88, i64 0, i64 %type_name89), !dbg !58
  br label %merge83, !dbg !58

else82:                                           ; preds = %merge69
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !5
  %s92 = load i64, ptr %s, align 8, !dbg !58, !tbaa !5
  %s.ptr93 = inttoptr i64 %s92 to ptr, !dbg !58
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 1, !dbg !58
  %name95 = load i64, ptr %field94, align 8, !dbg !58
  %val96 = load i64, ptr %val, align 8, !dbg !58, !tbaa !5
  %call97 = call i64 @define_sym(i64 %ctx91, i64 %name95, i64 %val96, i64 0), !dbg !58
  br label %merge83, !dbg !58

merge83:                                          ; preds = %else82, %then81
  %ifval98 = phi i64 [ %call90, %then81 ], [ %call97, %else82 ], !dbg !58
  %s99 = load i64, ptr %s, align 8, !dbg !59, !tbaa !5
  %s.ptr100 = inttoptr i64 %s99 to ptr, !dbg !59
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !59
  %type_expr102 = load i64, ptr %field101, align 8, !dbg !59
  %call103 = call i64 @extract_list_elem_type_annotation(i64 %type_expr102), !dbg !59
  %stk_elem_t = alloca i64, align 8, !dbg !59
  store i64 %call103, ptr %stk_elem_t, align 8, !dbg !59
    #dbg_declare(ptr %stk_elem_t, !28, !DIExpression(), !60)
  %streq104 = call i64 @str_eq(i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !59
  %strne.cmp105 = icmp eq i64 %streq104, 0, !dbg !59
  %strne106 = zext i1 %strne.cmp105 to i64, !dbg !59
  %cond107 = trunc i64 %strne106 to i1, !dbg !59
  br i1 %cond107, label %then108, label %else109, !dbg !59

then108:                                          ; preds = %merge83
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !59, !tbaa !5
  %s112 = load i64, ptr %s, align 8, !dbg !59, !tbaa !5
  %s.ptr113 = inttoptr i64 %s112 to ptr, !dbg !59
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 1, !dbg !59
  %name115 = load i64, ptr %field114, align 8, !dbg !59
  %call116 = call i64 @set_sym_list_elem_type(i64 %ctx111, i64 %name115, i64 %call103), !dbg !59
  br label %merge110, !dbg !59

else109:                                          ; preds = %merge83
  br label %merge110, !dbg !59

merge110:                                         ; preds = %else109, %then108
  %ifval117 = phi i64 [ %call116, %then108 ], [ 0, %else109 ], !dbg !59
  %s118 = load i64, ptr %s, align 8, !dbg !61, !tbaa !5
  %s.ptr119 = inttoptr i64 %s118 to ptr, !dbg !61
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 2, !dbg !61
  %type_expr121 = load i64, ptr %field120, align 8, !dbg !61
  %call122 = call i64 @extract_map_val_type_annotation(i64 %type_expr121), !dbg !61
  %stk_map_vt = alloca i64, align 8, !dbg !61
  store i64 %call122, ptr %stk_map_vt, align 8, !dbg !61
    #dbg_declare(ptr %stk_map_vt, !29, !DIExpression(), !62)
  %streq123 = call i64 @str_eq(i64 %call122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !61
  %strne.cmp124 = icmp eq i64 %streq123, 0, !dbg !61
  %strne125 = zext i1 %strne.cmp124 to i64, !dbg !61
  %cond126 = trunc i64 %strne125 to i1, !dbg !61
  br i1 %cond126, label %then127, label %else128, !dbg !61

then127:                                          ; preds = %merge110
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !5
  %s131 = load i64, ptr %s, align 8, !dbg !61, !tbaa !5
  %s.ptr132 = inttoptr i64 %s131 to ptr, !dbg !61
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 1, !dbg !61
  %name134 = load i64, ptr %field133, align 8, !dbg !61
  %call135 = call i64 @set_sym_map_val_type(i64 %ctx130, i64 %name134, i64 %call122), !dbg !61
  br label %merge129, !dbg !61

else128:                                          ; preds = %merge110
  br label %merge129, !dbg !61

merge129:                                         ; preds = %else128, %then127
  %ifval136 = phi i64 [ %call135, %then127 ], [ 0, %else128 ], !dbg !61
  %val137 = load i64, ptr %val, align 8, !dbg !45, !tbaa !5
  ret i64 %val137, !dbg !45

match.end145:                                     ; preds = %match.arm153, %match.next149, %match.arm146
  %match.val156 = load i64, ptr %match.res143, align 8, !dbg !63
  %type_name157 = load i64, ptr %type_name138, align 8, !dbg !63, !tbaa !5
  %streq158 = call i64 @str_eq(i64 %type_name157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !63
  %cond159 = trunc i64 %streq158 to i1, !dbg !63
  br i1 %cond159, label %then160, label %else161, !dbg !63

match.arm146:                                     ; preds = %merge
  %payload150 = ashr i64 %value142, 8, !dbg !46
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !63, !tbaa !5
  %call152 = call i64 @detect_expr_type(i64 %ctx151, i64 %payload150), !dbg !63
  store i64 %call152, ptr %type_name138, align 8, !dbg !63, !tbaa !5
  store i64 %call152, ptr %match.res143, align 8, !dbg !63
  br label %match.end145, !dbg !63

match.next149:                                    ; preds = %merge
  %tag.val154 = call i64 @Option.None(), !dbg !63
  %match.cmp155 = icmp eq i64 %tag144, %tag.val154, !dbg !63
  br i1 %match.cmp155, label %match.arm153, label %match.end145, !dbg !63

match.arm153:                                     ; preds = %match.next149
  br label %match.end145, !dbg !63

then160:                                          ; preds = %match.end145
  %s163 = load i64, ptr %s, align 8, !dbg !64, !tbaa !5
  %s.ptr164 = inttoptr i64 %s163 to ptr, !dbg !64
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 2, !dbg !64
  %type_expr166 = load i64, ptr %field165, align 8, !dbg !64
  %call167 = call i64 @extract_type_annotation(i64 %type_expr166), !dbg !64
  store i64 %call167, ptr %type_name138, align 8, !dbg !64, !tbaa !5
  br label %merge162, !dbg !64

else161:                                          ; preds = %match.end145
  br label %merge162, !dbg !64

merge162:                                         ; preds = %else161, %then160
  %ifval168 = phi i64 [ %call167, %then160 ], [ 0, %else161 ], !dbg !64
  %alloca = alloca i64, align 8, !dbg !65
  store i64 0, ptr %alloca, align 8, !dbg !65, !tbaa !5
    #dbg_declare(ptr %alloca, !31, !DIExpression(), !66)
  %call169 = call i64 @abi_is_typed(), !dbg !65
  %ne170 = icmp ne i64 %call169, 0, !dbg !65
  %ne.i64171 = zext i1 %ne170 to i64, !dbg !65
  %and.l = trunc i64 %ne.i64171 to i1, !dbg !65
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !65

and.rhs:                                          ; preds = %merge162
  %type_name172 = load i64, ptr %type_name138, align 8, !dbg !65, !tbaa !5
  %call173 = call i64 @is_ptr_type(i64 %type_name172), !dbg !65
  %and.r = trunc i64 %call173 to i1, !dbg !65
  br label %and.merge, !dbg !65

and.merge:                                        ; preds = %and.rhs, %merge162
  %and = phi i64 [ 0, %merge162 ], [ %call173, %and.rhs ], !dbg !65
  %cond174 = trunc i64 %and to i1, !dbg !65
  br i1 %cond174, label %then175, label %else176, !dbg !65

then175:                                          ; preds = %and.merge
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !5
  %s.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !67
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 2, !dbg !67
  %builder = load i64, ptr %field180, align 8, !dbg !67
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !5
  %s.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !67
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 13, !dbg !67
  %ty_ptr = load i64, ptr %field183, align 8, !dbg !67
  %s184 = load i64, ptr %s, align 8, !dbg !67, !tbaa !5
  %s.ptr185 = inttoptr i64 %s184 to ptr, !dbg !67
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 1, !dbg !67
  %name187 = load i64, ptr %field186, align 8, !dbg !67
  %call188 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %ty_ptr, i64 %name187), !dbg !67
  store i64 %call188, ptr %alloca, align 8, !dbg !67, !tbaa !5
  br label %merge177, !dbg !67

else176:                                          ; preds = %and.merge
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !68, !tbaa !5
  %s.ptr190 = inttoptr i64 %ctx189 to ptr, !dbg !68
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 2, !dbg !68
  %builder192 = load i64, ptr %field191, align 8, !dbg !68
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !68, !tbaa !5
  %call194 = call i64 @codegen_target_ty_size(i64 %ctx193), !dbg !68
  %s195 = load i64, ptr %s, align 8, !dbg !68, !tbaa !5
  %s.ptr196 = inttoptr i64 %s195 to ptr, !dbg !68
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 1, !dbg !68
  %name198 = load i64, ptr %field197, align 8, !dbg !68
  %call199 = call i64 @LLVMBuildAlloca(i64 %builder192, i64 %call194, i64 %name198), !dbg !68
  store i64 %call199, ptr %alloca, align 8, !dbg !68, !tbaa !5
  br label %merge177, !dbg !68

merge177:                                         ; preds = %else176, %then175
  %ifval200 = phi i64 [ %call188, %then175 ], [ %call199, %else176 ], !dbg !68
  %call201 = call i64 @abi_is_typed(), !dbg !69
  %ne202 = icmp ne i64 %call201, 0, !dbg !69
  %ne.i64203 = zext i1 %ne202 to i64, !dbg !69
  %and.l204 = trunc i64 %ne.i64203 to i1, !dbg !69
  br i1 %and.l204, label %and.rhs205, label %and.merge206, !dbg !69

and.rhs205:                                       ; preds = %merge177
  %type_name207 = load i64, ptr %type_name138, align 8, !dbg !69, !tbaa !5
  %call208 = call i64 @is_ptr_type(i64 %type_name207), !dbg !69
  %and.r209 = trunc i64 %call208 to i1, !dbg !69
  br label %and.merge206, !dbg !69

and.merge206:                                     ; preds = %and.rhs205, %merge177
  %and210 = phi i64 [ 0, %merge177 ], [ %call208, %and.rhs205 ], !dbg !69
  %is_struct_alloca = alloca i64, align 8, !dbg !69
  store i64 %and210, ptr %is_struct_alloca, align 8, !dbg !69
    #dbg_declare(ptr %is_struct_alloca, !32, !DIExpression(), !70)
  %s211 = load i64, ptr %s, align 8, !dbg !71, !tbaa !5
  %s.ptr212 = inttoptr i64 %s211 to ptr, !dbg !71
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr212, i32 0, i32 2, !dbg !71
  %type_expr214 = load i64, ptr %field213, align 8, !dbg !71
  %call215 = call i64 @extract_list_elem_type_annotation(i64 %type_expr214), !dbg !71
  %var_pre_elem_t = alloca i64, align 8, !dbg !71
  store i64 %call215, ptr %var_pre_elem_t, align 8, !dbg !71
    #dbg_declare(ptr %var_pre_elem_t, !33, !DIExpression(), !72)
  %s216 = load i64, ptr %s, align 8, !dbg !73, !tbaa !5
  %s.ptr217 = inttoptr i64 %s216 to ptr, !dbg !73
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 2, !dbg !73
  %type_expr219 = load i64, ptr %field218, align 8, !dbg !73
  %call220 = call i64 @extract_map_val_type_annotation(i64 %type_expr219), !dbg !73
  %var_pre_map_vt = alloca i64, align 8, !dbg !73
  store i64 %call220, ptr %var_pre_map_vt, align 8, !dbg !73
    #dbg_declare(ptr %var_pre_map_vt, !34, !DIExpression(), !74)
  %s221 = load i64, ptr %s, align 8, !dbg !73, !tbaa !5
  %s.ptr222 = inttoptr i64 %s221 to ptr, !dbg !73
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 3, !dbg !73
  %value224 = load i64, ptr %field223, align 8, !dbg !73
  %match.res225 = alloca i64, align 8, !dbg !73
  store i64 0, ptr %match.res225, align 8, !dbg !73
  %tag226 = and i64 %value224, 255, !dbg !73
  %tag.val229 = call i64 @Option.Some(), !dbg !73
  %match.cmp230 = icmp eq i64 %tag226, %tag.val229, !dbg !73
  br i1 %match.cmp230, label %match.arm228, label %match.next231, !dbg !73

match.end227:                                     ; preds = %merge363, %match.next231, %merge279
  %match.val385 = load i64, ptr %match.res225, align 8, !dbg !75
  %type_name386 = load i64, ptr %type_name138, align 8, !dbg !75, !tbaa !5
  %streq387 = call i64 @str_eq(i64 %type_name386, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !75
  %strne.cmp388 = icmp eq i64 %streq387, 0, !dbg !75
  %strne389 = zext i1 %strne.cmp388 to i64, !dbg !75
  %cond390 = trunc i64 %strne389 to i1, !dbg !75
  br i1 %cond390, label %then391, label %else392, !dbg !75

match.arm228:                                     ; preds = %and.merge206
  %payload232 = ashr i64 %value224, 8, !dbg !73
  %init_val233 = alloca i64, align 8, !dbg !76
  store i64 0, ptr %init_val233, align 8, !dbg !76, !tbaa !5
    #dbg_declare(ptr %init_val233, !35, !DIExpression(), !77)
  %streq234 = call i64 @str_eq(i64 %call220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !76
  %strne.cmp235 = icmp eq i64 %streq234, 0, !dbg !76
  %strne236 = zext i1 %strne.cmp235 to i64, !dbg !76
  %and.l237 = trunc i64 %strne236 to i1, !dbg !76
  br i1 %and.l237, label %and.rhs238, label %and.merge239, !dbg !76

match.next231:                                    ; preds = %and.merge206
  %tag.val358 = call i64 @Option.None(), !dbg !75
  %match.cmp359 = icmp eq i64 %tag226, %tag.val358, !dbg !75
  br i1 %match.cmp359, label %match.arm357, label %match.end227, !dbg !75

and.rhs238:                                       ; preds = %match.arm228
  %call240 = call i64 @is_map_new_call(i64 %payload232), !dbg !76
  %and.r241 = trunc i64 %call240 to i1, !dbg !76
  br label %and.merge239, !dbg !76

and.merge239:                                     ; preds = %and.rhs238, %match.arm228
  %and242 = phi i64 [ 0, %match.arm228 ], [ %call240, %and.rhs238 ], !dbg !76
  %cond243 = trunc i64 %and242 to i1, !dbg !76
  br i1 %cond243, label %then244, label %else245, !dbg !76

then244:                                          ; preds = %and.merge239
  %ctx247 = load i64, ptr %ctx, align 8, !dbg !78, !tbaa !5
  %call248 = call i64 @codegen_typed_map_new(i64 %ctx247, i64 %call220), !dbg !78
  store i64 %call248, ptr %init_val233, align 8, !dbg !78, !tbaa !5
  br label %merge246, !dbg !78

else245:                                          ; preds = %and.merge239
  %streq249 = call i64 @str_eq(i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !78
  %strne.cmp250 = icmp eq i64 %streq249, 0, !dbg !78
  %strne251 = zext i1 %strne.cmp250 to i64, !dbg !78
  %cond252 = trunc i64 %strne251 to i1, !dbg !78
  br i1 %cond252, label %then253, label %else254, !dbg !78

merge246:                                         ; preds = %merge255, %then244
  %ifval272 = phi i64 [ %call248, %then244 ], [ %ifval271, %merge255 ], !dbg !79
  %init_val273 = load i64, ptr %init_val233, align 8, !dbg !79, !tbaa !5
  %ne274 = icmp ne i64 %init_val273, 0, !dbg !79
  %ne.i64275 = zext i1 %ne274 to i64, !dbg !79
  %cond276 = trunc i64 %ne.i64275 to i1, !dbg !79
  br i1 %cond276, label %then277, label %else278, !dbg !79

then253:                                          ; preds = %else245
  %match.res256 = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res256, align 8, !dbg !78
  %tag257 = and i64 %payload232, 255, !dbg !78
  %match.cmp260 = icmp eq i64 %tag257, 15, !dbg !78
  br i1 %match.cmp260, label %match.arm259, label %match.next261, !dbg !78

else254:                                          ; preds = %else245
  %ctx269 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !5
  %call270 = call i64 @codegen_expr(i64 %ctx269, i64 %payload232), !dbg !79
  store i64 %call270, ptr %init_val233, align 8, !dbg !79, !tbaa !5
  br label %merge255, !dbg !79

merge255:                                         ; preds = %else254, %match.end258
  %ifval271 = phi i64 [ %match.val268, %match.end258 ], [ %call270, %else254 ], !dbg !79
  br label %merge246, !dbg !79

match.end258:                                     ; preds = %match.arm265, %match.arm259
  %match.val268 = load i64, ptr %match.res256, align 8, !dbg !80
  br label %merge255, !dbg !80

match.arm259:                                     ; preds = %then253
  %payload262 = ashr i64 %payload232, 8, !dbg !78
  %ctx263 = load i64, ptr %ctx, align 8, !dbg !81, !tbaa !5
  %call264 = call i64 @codegen_typed_array_lit(i64 %ctx263, i64 %payload262, i64 %call215), !dbg !81
  store i64 %call264, ptr %init_val233, align 8, !dbg !81, !tbaa !5
  store i64 %call264, ptr %match.res256, align 8, !dbg !81
  br label %match.end258, !dbg !81

match.next261:                                    ; preds = %then253
  br label %match.arm265, !dbg !81

match.arm265:                                     ; preds = %match.next261
  %ctx266 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !5
  %call267 = call i64 @codegen_expr(i64 %ctx266, i64 %payload232), !dbg !80
  store i64 %call267, ptr %init_val233, align 8, !dbg !80, !tbaa !5
  store i64 %call267, ptr %match.res256, align 8, !dbg !80
  br label %match.end258, !dbg !80

then277:                                          ; preds = %merge246
  %cond280 = trunc i64 %and210 to i1, !dbg !79
  br i1 %cond280, label %then281, label %else282, !dbg !79

else278:                                          ; preds = %merge246
  %cond331 = trunc i64 %and210 to i1, !dbg !75
  br i1 %cond331, label %then332, label %else333, !dbg !75

merge279:                                         ; preds = %merge334, %merge283
  %ifval356 = phi i64 [ %ifval330, %merge283 ], [ %ifval355, %merge334 ], !dbg !75
  store i64 %ifval356, ptr %match.res225, align 8, !dbg !75
  br label %match.end227, !dbg !75

then281:                                          ; preds = %then277
  %init_val284 = load i64, ptr %init_val233, align 8, !dbg !79, !tbaa !5
  %call285 = call i64 @LLVMTypeOf(i64 %init_val284), !dbg !79
  %ctx286 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !5
  %s.ptr287 = inttoptr i64 %ctx286 to ptr, !dbg !79
  %field288 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr287, i32 0, i32 13, !dbg !79
  %ty_ptr289 = load i64, ptr %field288, align 8, !dbg !79
  %eq = icmp eq i64 %call285, %ty_ptr289, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond290 = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond290, label %then291, label %else292, !dbg !79

else282:                                          ; preds = %then277
  %ctx321 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr322 = inttoptr i64 %ctx321 to ptr, !dbg !75
  %field323 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr322, i32 0, i32 2, !dbg !75
  %builder324 = load i64, ptr %field323, align 8, !dbg !75
  %init_val325 = load i64, ptr %init_val233, align 8, !dbg !75, !tbaa !5
  %alloca326 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %call327 = call i64 @LLVMBuildStore(i64 %builder324, i64 %init_val325, i64 %alloca326), !dbg !75
  %st328 = alloca i64, align 8, !dbg !75
  store i64 %call327, ptr %st328, align 8, !dbg !75
    #dbg_declare(ptr %st328, !39, !DIExpression(), !82)
  %call329 = call i64 @tbaa_tag_store_i64(i64 %call327), !dbg !75
  br label %merge283, !dbg !75

merge283:                                         ; preds = %else282, %merge293
  %ifval330 = phi i64 [ %ifval320, %merge293 ], [ %call329, %else282 ], !dbg !75
  br label %merge279, !dbg !75

then291:                                          ; preds = %then281
  %ctx294 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !5
  %s.ptr295 = inttoptr i64 %ctx294 to ptr, !dbg !83
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr295, i32 0, i32 2, !dbg !83
  %builder297 = load i64, ptr %field296, align 8, !dbg !83
  %init_val298 = load i64, ptr %init_val233, align 8, !dbg !83, !tbaa !5
  %alloca299 = load i64, ptr %alloca, align 8, !dbg !83, !tbaa !5
  %call300 = call i64 @LLVMBuildStore(i64 %builder297, i64 %init_val298, i64 %alloca299), !dbg !83
  %st = alloca i64, align 8, !dbg !83
  store i64 %call300, ptr %st, align 8, !dbg !83
    #dbg_declare(ptr %st, !36, !DIExpression(), !84)
  %call301 = call i64 @tbaa_tag_store_ptr(i64 %call300), !dbg !83
  br label %merge293, !dbg !83

else292:                                          ; preds = %then281
  %ctx302 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !5
  %s.ptr303 = inttoptr i64 %ctx302 to ptr, !dbg !85
  %field304 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr303, i32 0, i32 2, !dbg !85
  %builder305 = load i64, ptr %field304, align 8, !dbg !85
  %init_val306 = load i64, ptr %init_val233, align 8, !dbg !85, !tbaa !5
  %ctx307 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !5
  %s.ptr308 = inttoptr i64 %ctx307 to ptr, !dbg !85
  %field309 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr308, i32 0, i32 13, !dbg !85
  %ty_ptr310 = load i64, ptr %field309, align 8, !dbg !85
  %call311 = call i64 @LLVMBuildIntToPtr(i64 %builder305, i64 %init_val306, i64 %ty_ptr310, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !85
  %as_ptr = alloca i64, align 8, !dbg !85
  store i64 %call311, ptr %as_ptr, align 8, !dbg !85
    #dbg_declare(ptr %as_ptr, !37, !DIExpression(), !86)
  %ctx312 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !5
  %s.ptr313 = inttoptr i64 %ctx312 to ptr, !dbg !87
  %field314 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr313, i32 0, i32 2, !dbg !87
  %builder315 = load i64, ptr %field314, align 8, !dbg !87
  %alloca316 = load i64, ptr %alloca, align 8, !dbg !87, !tbaa !5
  %call317 = call i64 @LLVMBuildStore(i64 %builder315, i64 %call311, i64 %alloca316), !dbg !87
  %st318 = alloca i64, align 8, !dbg !87
  store i64 %call317, ptr %st318, align 8, !dbg !87
    #dbg_declare(ptr %st318, !38, !DIExpression(), !88)
  %call319 = call i64 @tbaa_tag_store_ptr(i64 %call317), !dbg !87
  br label %merge293, !dbg !87

merge293:                                         ; preds = %else292, %then291
  %ifval320 = phi i64 [ %call301, %then291 ], [ %call319, %else292 ], !dbg !87
  br label %merge283, !dbg !87

then332:                                          ; preds = %else278
  %ctx335 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr336 = inttoptr i64 %ctx335 to ptr, !dbg !75
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr336, i32 0, i32 2, !dbg !75
  %builder338 = load i64, ptr %field337, align 8, !dbg !75
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr340 = inttoptr i64 %ctx339 to ptr, !dbg !75
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr340, i32 0, i32 13, !dbg !75
  %ty_ptr342 = load i64, ptr %field341, align 8, !dbg !75
  %call343 = call i64 @LLVMConstNull(i64 %ty_ptr342), !dbg !75
  %alloca344 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %call345 = call i64 @LLVMBuildStore(i64 %builder338, i64 %call343, i64 %alloca344), !dbg !75
  br label %merge334, !dbg !75

else333:                                          ; preds = %else278
  %ctx346 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr347 = inttoptr i64 %ctx346 to ptr, !dbg !75
  %field348 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr347, i32 0, i32 2, !dbg !75
  %builder349 = load i64, ptr %field348, align 8, !dbg !75
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %call351 = call i64 @codegen_target_ty_size(i64 %ctx350), !dbg !75
  %call352 = call i64 @LLVMConstInt(i64 %call351, i64 0, i64 0), !dbg !75
  %alloca353 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %call354 = call i64 @LLVMBuildStore(i64 %builder349, i64 %call352, i64 %alloca353), !dbg !75
  br label %merge334, !dbg !75

merge334:                                         ; preds = %else333, %then332
  %ifval355 = phi i64 [ %call345, %then332 ], [ %call354, %else333 ], !dbg !75
  br label %merge279, !dbg !75

match.arm357:                                     ; preds = %match.next231
  %cond360 = trunc i64 %and210 to i1, !dbg !75
  br i1 %cond360, label %then361, label %else362, !dbg !75

then361:                                          ; preds = %match.arm357
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr365 = inttoptr i64 %ctx364 to ptr, !dbg !75
  %field366 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr365, i32 0, i32 2, !dbg !75
  %builder367 = load i64, ptr %field366, align 8, !dbg !75
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr369 = inttoptr i64 %ctx368 to ptr, !dbg !75
  %field370 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr369, i32 0, i32 13, !dbg !75
  %ty_ptr371 = load i64, ptr %field370, align 8, !dbg !75
  %call372 = call i64 @LLVMConstNull(i64 %ty_ptr371), !dbg !75
  %alloca373 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %call374 = call i64 @LLVMBuildStore(i64 %builder367, i64 %call372, i64 %alloca373), !dbg !75
  br label %merge363, !dbg !75

else362:                                          ; preds = %match.arm357
  %ctx375 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s.ptr376 = inttoptr i64 %ctx375 to ptr, !dbg !75
  %field377 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr376, i32 0, i32 2, !dbg !75
  %builder378 = load i64, ptr %field377, align 8, !dbg !75
  %ctx379 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %call380 = call i64 @codegen_target_ty_size(i64 %ctx379), !dbg !75
  %call381 = call i64 @LLVMConstInt(i64 %call380, i64 0, i64 0), !dbg !75
  %alloca382 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %call383 = call i64 @LLVMBuildStore(i64 %builder378, i64 %call381, i64 %alloca382), !dbg !75
  br label %merge363, !dbg !75

merge363:                                         ; preds = %else362, %then361
  %ifval384 = phi i64 [ %call374, %then361 ], [ %call383, %else362 ], !dbg !75
  store i64 %ifval384, ptr %match.res225, align 8, !dbg !75
  br label %match.end227, !dbg !75

then391:                                          ; preds = %match.end227
  %ctx394 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s395 = load i64, ptr %s, align 8, !dbg !75, !tbaa !5
  %s.ptr396 = inttoptr i64 %s395 to ptr, !dbg !75
  %field397 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr396, i32 0, i32 1, !dbg !75
  %name398 = load i64, ptr %field397, align 8, !dbg !75
  %alloca399 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %type_name400 = load i64, ptr %type_name138, align 8, !dbg !75, !tbaa !5
  %call401 = call i64 @define_sym_typed(i64 %ctx394, i64 %name398, i64 %alloca399, i64 1, i64 %type_name400), !dbg !75
  br label %merge393, !dbg !75

else392:                                          ; preds = %match.end227
  %ctx402 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s403 = load i64, ptr %s, align 8, !dbg !75, !tbaa !5
  %s.ptr404 = inttoptr i64 %s403 to ptr, !dbg !75
  %field405 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr404, i32 0, i32 1, !dbg !75
  %name406 = load i64, ptr %field405, align 8, !dbg !75
  %alloca407 = load i64, ptr %alloca, align 8, !dbg !75, !tbaa !5
  %call408 = call i64 @define_sym(i64 %ctx402, i64 %name406, i64 %alloca407, i64 1), !dbg !75
  br label %merge393, !dbg !75

merge393:                                         ; preds = %else392, %then391
  %ifval409 = phi i64 [ %call401, %then391 ], [ %call408, %else392 ], !dbg !75
  %streq410 = call i64 @str_eq(i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !75
  %strne.cmp411 = icmp eq i64 %streq410, 0, !dbg !75
  %strne412 = zext i1 %strne.cmp411 to i64, !dbg !75
  %cond413 = trunc i64 %strne412 to i1, !dbg !75
  br i1 %cond413, label %then414, label %else415, !dbg !75

then414:                                          ; preds = %merge393
  %ctx417 = load i64, ptr %ctx, align 8, !dbg !75, !tbaa !5
  %s418 = load i64, ptr %s, align 8, !dbg !75, !tbaa !5
  %s.ptr419 = inttoptr i64 %s418 to ptr, !dbg !75
  %field420 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr419, i32 0, i32 1, !dbg !75
  %name421 = load i64, ptr %field420, align 8, !dbg !75
  %call422 = call i64 @set_sym_list_elem_type(i64 %ctx417, i64 %name421, i64 %call215), !dbg !75
  br label %merge416, !dbg !75

else415:                                          ; preds = %merge393
  br label %merge416, !dbg !75

merge416:                                         ; preds = %else415, %then414
  %ifval423 = phi i64 [ %call422, %then414 ], [ 0, %else415 ], !dbg !75
  %s424 = load i64, ptr %s, align 8, !dbg !89, !tbaa !5
  %s.ptr425 = inttoptr i64 %s424 to ptr, !dbg !89
  %field426 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr425, i32 0, i32 2, !dbg !89
  %type_expr427 = load i64, ptr %field426, align 8, !dbg !89
  %call428 = call i64 @extract_map_val_type_annotation(i64 %type_expr427), !dbg !89
  %var_map_vt = alloca i64, align 8, !dbg !89
  store i64 %call428, ptr %var_map_vt, align 8, !dbg !89
    #dbg_declare(ptr %var_map_vt, !40, !DIExpression(), !90)
  %streq429 = call i64 @str_eq(i64 %call428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !89
  %strne.cmp430 = icmp eq i64 %streq429, 0, !dbg !89
  %strne431 = zext i1 %strne.cmp430 to i64, !dbg !89
  %cond432 = trunc i64 %strne431 to i1, !dbg !89
  br i1 %cond432, label %then433, label %else434, !dbg !89

then433:                                          ; preds = %merge416
  %ctx436 = load i64, ptr %ctx, align 8, !dbg !89, !tbaa !5
  %s437 = load i64, ptr %s, align 8, !dbg !89, !tbaa !5
  %s.ptr438 = inttoptr i64 %s437 to ptr, !dbg !89
  %field439 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr438, i32 0, i32 1, !dbg !89
  %name440 = load i64, ptr %field439, align 8, !dbg !89
  %call441 = call i64 @set_sym_map_val_type(i64 %ctx436, i64 %name440, i64 %call428), !dbg !89
  br label %merge435, !dbg !89

else434:                                          ; preds = %merge416
  br label %merge435, !dbg !89

merge435:                                         ; preds = %else434, %then433
  %ifval442 = phi i64 [ %call441, %then433 ], [ 0, %else434 ], !dbg !89
  %ctx443 = load i64, ptr %ctx, align 8, !dbg !89, !tbaa !5
  %s444 = load i64, ptr %s, align 8, !dbg !89, !tbaa !5
  %s.ptr445 = inttoptr i64 %s444 to ptr, !dbg !89
  %field446 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr445, i32 0, i32 1, !dbg !89
  %name447 = load i64, ptr %field446, align 8, !dbg !89
  %alloca448 = load i64, ptr %alloca, align 8, !dbg !89, !tbaa !5
  %s449 = load i64, ptr %s, align 8, !dbg !89, !tbaa !5
  %s.ptr450 = inttoptr i64 %s449 to ptr, !dbg !89
  %field451 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr450, i32 0, i32 0, !dbg !89
  %pos = load i64, ptr %field451, align 8, !dbg !89
  %call452 = call i64 @pos_line(i64 %pos), !dbg !89
  %call453 = call i64 @emit_var_debug(i64 %ctx443, i64 %name447, i64 %alloca448, i64 %call452), !dbg !89
  %alloca454 = load i64, ptr %alloca, align 8, !dbg !91, !tbaa !5
  ret i64 %alloca454, !dbg !91
}

define internal i64 @codegen_const_decl(i64 %0, i64 %1) !dbg !92 {
entry:
  %ctx = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %ctx, align 8, !dbg !91
  %s = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %s, align 8, !dbg !91
  %s1 = load i64, ptr %s, align 8, !dbg !100, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !100
  %type_expr = load i64, ptr %field, align 8, !dbg !100
  %call = call i64 @extract_list_elem_type_annotation(i64 %type_expr), !dbg !100
  %cst_pre_elem_t = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %cst_pre_elem_t, align 8, !dbg !100
    #dbg_declare(ptr %cst_pre_elem_t, !94, !DIExpression(), !101)
  %s2 = load i64, ptr %s, align 8, !dbg !102, !tbaa !5
  %s.ptr3 = inttoptr i64 %s2 to ptr, !dbg !102
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !102
  %type_expr5 = load i64, ptr %field4, align 8, !dbg !102
  %call6 = call i64 @extract_map_val_type_annotation(i64 %type_expr5), !dbg !102
  %cst_pre_map_vt = alloca i64, align 8, !dbg !102
  store i64 %call6, ptr %cst_pre_map_vt, align 8, !dbg !102
    #dbg_declare(ptr %cst_pre_map_vt, !95, !DIExpression(), !103)
  %val = alloca i64, align 8, !dbg !104
  store i64 0, ptr %val, align 8, !dbg !104, !tbaa !5
    #dbg_declare(ptr %val, !96, !DIExpression(), !105)
  %streq = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !104
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !104
  %strne = zext i1 %strne.cmp to i64, !dbg !104
  %and.l = trunc i64 %strne to i1, !dbg !104
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !104

and.rhs:                                          ; preds = %entry
  %s7 = load i64, ptr %s, align 8, !dbg !104, !tbaa !5
  %s.ptr8 = inttoptr i64 %s7 to ptr, !dbg !104
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !104
  %value = load i64, ptr %field9, align 8, !dbg !104
  %call10 = call i64 @is_map_new_call(i64 %value), !dbg !104
  %and.r = trunc i64 %call10 to i1, !dbg !104
  br label %and.merge, !dbg !104

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %call10, %and.rhs ], !dbg !104
  %cond = trunc i64 %and to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %and.merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !106, !tbaa !5
  %call12 = call i64 @codegen_typed_map_new(i64 %ctx11, i64 %call6), !dbg !106
  store i64 %call12, ptr %val, align 8, !dbg !106, !tbaa !5
  br label %merge, !dbg !106

else:                                             ; preds = %and.merge
  %streq13 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !106
  %strne.cmp14 = icmp eq i64 %streq13, 0, !dbg !106
  %strne15 = zext i1 %strne.cmp14 to i64, !dbg !106
  %cond16 = trunc i64 %strne15 to i1, !dbg !106
  br i1 %cond16, label %then17, label %else18, !dbg !106

merge:                                            ; preds = %merge19, %then
  %ifval39 = phi i64 [ %call12, %then ], [ %ifval, %merge19 ], !dbg !107
  %type_name = alloca i64, align 8, !dbg !108
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !5
  %s41 = load i64, ptr %s, align 8, !dbg !108, !tbaa !5
  %s.ptr42 = inttoptr i64 %s41 to ptr, !dbg !108
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !108
  %value44 = load i64, ptr %field43, align 8, !dbg !108
  %call45 = call i64 @detect_expr_type(i64 %ctx40, i64 %value44), !dbg !108
  store i64 %call45, ptr %type_name, align 8, !dbg !108, !tbaa !5
    #dbg_declare(ptr %type_name, !97, !DIExpression(), !109)
  %type_name46 = load i64, ptr %type_name, align 8, !dbg !108, !tbaa !5
  %streq47 = call i64 @str_eq(i64 %type_name46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !108
  %cond48 = trunc i64 %streq47 to i1, !dbg !108
  br i1 %cond48, label %then49, label %else50, !dbg !108

then17:                                           ; preds = %else
  %s20 = load i64, ptr %s, align 8, !dbg !106, !tbaa !5
  %s.ptr21 = inttoptr i64 %s20 to ptr, !dbg !106
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !106
  %value23 = load i64, ptr %field22, align 8, !dbg !106
  %match.res = alloca i64, align 8, !dbg !106
  store i64 0, ptr %match.res, align 8, !dbg !106
  %tag = and i64 %value23, 255, !dbg !106
  %match.cmp = icmp eq i64 %tag, 15, !dbg !106
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !106

else18:                                           ; preds = %else
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !107, !tbaa !5
  %s34 = load i64, ptr %s, align 8, !dbg !107, !tbaa !5
  %s.ptr35 = inttoptr i64 %s34 to ptr, !dbg !107
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !107
  %value37 = load i64, ptr %field36, align 8, !dbg !107
  %call38 = call i64 @codegen_expr(i64 %ctx33, i64 %value37), !dbg !107
  store i64 %call38, ptr %val, align 8, !dbg !107, !tbaa !5
  br label %merge19, !dbg !107

merge19:                                          ; preds = %else18, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ %call38, %else18 ], !dbg !107
  br label %merge, !dbg !107

match.end:                                        ; preds = %match.arm26, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !110
  br label %merge19, !dbg !110

match.arm:                                        ; preds = %then17
  %payload = ashr i64 %value23, 8, !dbg !106
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !5
  %call25 = call i64 @codegen_typed_array_lit(i64 %ctx24, i64 %payload, i64 %call), !dbg !111
  store i64 %call25, ptr %val, align 8, !dbg !111, !tbaa !5
  store i64 %call25, ptr %match.res, align 8, !dbg !111
  br label %match.end, !dbg !111

match.next:                                       ; preds = %then17
  br label %match.arm26, !dbg !111

match.arm26:                                      ; preds = %match.next
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !110, !tbaa !5
  %s28 = load i64, ptr %s, align 8, !dbg !110, !tbaa !5
  %s.ptr29 = inttoptr i64 %s28 to ptr, !dbg !110
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !110
  %value31 = load i64, ptr %field30, align 8, !dbg !110
  %call32 = call i64 @codegen_expr(i64 %ctx27, i64 %value31), !dbg !110
  store i64 %call32, ptr %val, align 8, !dbg !110, !tbaa !5
  store i64 %call32, ptr %match.res, align 8, !dbg !110
  br label %match.end, !dbg !110

then49:                                           ; preds = %merge
  %s52 = load i64, ptr %s, align 8, !dbg !112, !tbaa !5
  %s.ptr53 = inttoptr i64 %s52 to ptr, !dbg !112
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !112
  %type_expr55 = load i64, ptr %field54, align 8, !dbg !112
  %call56 = call i64 @extract_type_annotation(i64 %type_expr55), !dbg !112
  store i64 %call56, ptr %type_name, align 8, !dbg !112, !tbaa !5
  br label %merge51, !dbg !112

else50:                                           ; preds = %merge
  br label %merge51, !dbg !112

merge51:                                          ; preds = %else50, %then49
  %ifval57 = phi i64 [ %call56, %then49 ], [ 0, %else50 ], !dbg !112
  %type_name58 = load i64, ptr %type_name, align 8, !dbg !112, !tbaa !5
  %streq59 = call i64 @str_eq(i64 %type_name58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !112
  %strne.cmp60 = icmp eq i64 %streq59, 0, !dbg !112
  %strne61 = zext i1 %strne.cmp60 to i64, !dbg !112
  %cond62 = trunc i64 %strne61 to i1, !dbg !112
  br i1 %cond62, label %then63, label %else64, !dbg !112

then63:                                           ; preds = %merge51
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !5
  %s67 = load i64, ptr %s, align 8, !dbg !112, !tbaa !5
  %s.ptr68 = inttoptr i64 %s67 to ptr, !dbg !112
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 1, !dbg !112
  %name = load i64, ptr %field69, align 8, !dbg !112
  %val70 = load i64, ptr %val, align 8, !dbg !112, !tbaa !5
  %type_name71 = load i64, ptr %type_name, align 8, !dbg !112, !tbaa !5
  %call72 = call i64 @define_sym_typed(i64 %ctx66, i64 %name, i64 %val70, i64 0, i64 %type_name71), !dbg !112
  br label %merge65, !dbg !112

else64:                                           ; preds = %merge51
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !5
  %s74 = load i64, ptr %s, align 8, !dbg !112, !tbaa !5
  %s.ptr75 = inttoptr i64 %s74 to ptr, !dbg !112
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !112
  %name77 = load i64, ptr %field76, align 8, !dbg !112
  %val78 = load i64, ptr %val, align 8, !dbg !112, !tbaa !5
  %call79 = call i64 @define_sym(i64 %ctx73, i64 %name77, i64 %val78, i64 0), !dbg !112
  br label %merge65, !dbg !112

merge65:                                          ; preds = %else64, %then63
  %ifval80 = phi i64 [ %call72, %then63 ], [ %call79, %else64 ], !dbg !112
  %streq81 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !112
  %strne.cmp82 = icmp eq i64 %streq81, 0, !dbg !112
  %strne83 = zext i1 %strne.cmp82 to i64, !dbg !112
  %cond84 = trunc i64 %strne83 to i1, !dbg !112
  br i1 %cond84, label %then85, label %else86, !dbg !112

then85:                                           ; preds = %merge65
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !5
  %s89 = load i64, ptr %s, align 8, !dbg !112, !tbaa !5
  %s.ptr90 = inttoptr i64 %s89 to ptr, !dbg !112
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 1, !dbg !112
  %name92 = load i64, ptr %field91, align 8, !dbg !112
  %call93 = call i64 @set_sym_list_elem_type(i64 %ctx88, i64 %name92, i64 %call), !dbg !112
  br label %merge87, !dbg !112

else86:                                           ; preds = %merge65
  br label %merge87, !dbg !112

merge87:                                          ; preds = %else86, %then85
  %ifval94 = phi i64 [ %call93, %then85 ], [ 0, %else86 ], !dbg !112
  %s95 = load i64, ptr %s, align 8, !dbg !113, !tbaa !5
  %s.ptr96 = inttoptr i64 %s95 to ptr, !dbg !113
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 2, !dbg !113
  %type_expr98 = load i64, ptr %field97, align 8, !dbg !113
  %call99 = call i64 @extract_map_val_type_annotation(i64 %type_expr98), !dbg !113
  %cst_map_vt = alloca i64, align 8, !dbg !113
  store i64 %call99, ptr %cst_map_vt, align 8, !dbg !113
    #dbg_declare(ptr %cst_map_vt, !98, !DIExpression(), !114)
  %streq100 = call i64 @str_eq(i64 %call99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !113
  %strne.cmp101 = icmp eq i64 %streq100, 0, !dbg !113
  %strne102 = zext i1 %strne.cmp101 to i64, !dbg !113
  %cond103 = trunc i64 %strne102 to i1, !dbg !113
  br i1 %cond103, label %then104, label %else105, !dbg !113

then104:                                          ; preds = %merge87
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !5
  %s108 = load i64, ptr %s, align 8, !dbg !113, !tbaa !5
  %s.ptr109 = inttoptr i64 %s108 to ptr, !dbg !113
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 1, !dbg !113
  %name111 = load i64, ptr %field110, align 8, !dbg !113
  %call112 = call i64 @set_sym_map_val_type(i64 %ctx107, i64 %name111, i64 %call99), !dbg !113
  br label %merge106, !dbg !113

else105:                                          ; preds = %merge87
  br label %merge106, !dbg !113

merge106:                                         ; preds = %else105, %then104
  %ifval113 = phi i64 [ %call112, %then104 ], [ 0, %else105 ], !dbg !113
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !5
  %s.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !113
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 64, !dbg !113
  %enable_debug = load i64, ptr %field116, align 8, !dbg !113
  %and.l117 = trunc i64 %enable_debug to i1, !dbg !113
  br i1 %and.l117, label %and.rhs118, label %and.merge119, !dbg !113

and.rhs118:                                       ; preds = %merge106
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !5
  %s.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !113
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 63, !dbg !113
  %di_scope = load i64, ptr %field122, align 8, !dbg !113
  %ne = icmp ne i64 %di_scope, 0, !dbg !113
  %ne.i64 = zext i1 %ne to i64, !dbg !113
  %and.r123 = trunc i64 %ne.i64 to i1, !dbg !113
  br label %and.merge119, !dbg !113

and.merge119:                                     ; preds = %and.rhs118, %merge106
  %and124 = phi i64 [ 0, %merge106 ], [ %ne.i64, %and.rhs118 ], !dbg !113
  %and.l125 = trunc i64 %and124 to i1, !dbg !113
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !113

and.rhs126:                                       ; preds = %and.merge119
  %val128 = load i64, ptr %val, align 8, !dbg !113, !tbaa !5
  %ne129 = icmp ne i64 %val128, 0, !dbg !113
  %ne.i64130 = zext i1 %ne129 to i64, !dbg !113
  %and.r131 = trunc i64 %ne.i64130 to i1, !dbg !113
  br label %and.merge127, !dbg !113

and.merge127:                                     ; preds = %and.rhs126, %and.merge119
  %and132 = phi i64 [ 0, %and.merge119 ], [ %ne.i64130, %and.rhs126 ], !dbg !113
  %and.l133 = trunc i64 %and132 to i1, !dbg !113
  br i1 %and.l133, label %and.rhs134, label %and.merge135, !dbg !113

and.rhs134:                                       ; preds = %and.merge127
  %call136 = call i64 @stackless_pre_stack_get(), !dbg !113
  %eq = icmp eq i64 %call136, 0, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %and.r137 = trunc i64 %eq.i64 to i1, !dbg !113
  br label %and.merge135, !dbg !113

and.merge135:                                     ; preds = %and.rhs134, %and.merge127
  %and138 = phi i64 [ 0, %and.merge127 ], [ %eq.i64, %and.rhs134 ], !dbg !113
  %cond139 = trunc i64 %and138 to i1, !dbg !113
  br i1 %cond139, label %then140, label %else141, !dbg !113

then140:                                          ; preds = %and.merge135
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !5
  %s.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !115
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 2, !dbg !115
  %builder = load i64, ptr %field145, align 8, !dbg !115
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !5
  %call147 = call i64 @codegen_target_ty_size(i64 %ctx146), !dbg !115
  %s148 = load i64, ptr %s, align 8, !dbg !115, !tbaa !5
  %s.ptr149 = inttoptr i64 %s148 to ptr, !dbg !115
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 1, !dbg !115
  %name151 = load i64, ptr %field150, align 8, !dbg !115
  %call152 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call147, i64 %name151), !dbg !115
  %dbg_alloca = alloca i64, align 8, !dbg !115
  store i64 %call152, ptr %dbg_alloca, align 8, !dbg !115
    #dbg_declare(ptr %dbg_alloca, !99, !DIExpression(), !116)
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !5
  %s.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !115
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 2, !dbg !115
  %builder156 = load i64, ptr %field155, align 8, !dbg !115
  %val157 = load i64, ptr %val, align 8, !dbg !115, !tbaa !5
  %call158 = call i64 @LLVMBuildStore(i64 %builder156, i64 %val157, i64 %call152), !dbg !115
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !5
  %s160 = load i64, ptr %s, align 8, !dbg !115, !tbaa !5
  %s.ptr161 = inttoptr i64 %s160 to ptr, !dbg !115
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 1, !dbg !115
  %name163 = load i64, ptr %field162, align 8, !dbg !115
  %s164 = load i64, ptr %s, align 8, !dbg !115, !tbaa !5
  %s.ptr165 = inttoptr i64 %s164 to ptr, !dbg !115
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 0, !dbg !115
  %pos = load i64, ptr %field166, align 8, !dbg !115
  %call167 = call i64 @pos_line(i64 %pos), !dbg !115
  %call168 = call i64 @emit_var_debug(i64 %ctx159, i64 %name163, i64 %call152, i64 %call167), !dbg !115
  br label %merge142, !dbg !115

else141:                                          ; preds = %and.merge135
  br label %merge142, !dbg !115

merge142:                                         ; preds = %else141, %then140
  %ifval169 = phi i64 [ %call168, %then140 ], [ 0, %else141 ], !dbg !115
  %val170 = load i64, ptr %val, align 8, !dbg !117, !tbaa !5
  ret i64 %val170, !dbg !117
}

define internal i64 @codegen_assign(i64 %0, i64 %1) !dbg !118 {
entry:
  %ctx = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %ctx, align 8, !dbg !155
  %s = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %s, align 8, !dbg !155
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !176, !tbaa !5
  %s2 = load i64, ptr %s, align 8, !dbg !176, !tbaa !5
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !176
  %value = load i64, ptr %field, align 8, !dbg !176
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %value), !dbg !176
  %rhs = alloca i64, align 8, !dbg !176
  store i64 %call, ptr %rhs, align 8, !dbg !176
    #dbg_declare(ptr %rhs, !120, !DIExpression(), !177)
  %call3 = call i64 @stackless_pre_stack_get(), !dbg !176
  %ne = icmp ne i64 %call3, 0, !dbg !176
  %ne.i64 = zext i1 %ne to i64, !dbg !176
  %cond = trunc i64 %ne.i64 to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %s4 = load i64, ptr %s, align 8, !dbg !176, !tbaa !5
  %s.ptr5 = inttoptr i64 %s4 to ptr, !dbg !176
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !176
  %target = load i64, ptr %field6, align 8, !dbg !176
  %match.res = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res, align 8, !dbg !176
  %tag = and i64 %target, 255, !dbg !176
  %match.cmp = icmp eq i64 %tag, 0, !dbg !176
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else, %match.end
  %ifval71 = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !178
  %effective_rhs72 = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %effective_rhs72, align 8, !dbg !179, !tbaa !5
    #dbg_declare(ptr %effective_rhs72, !125, !DIExpression(), !180)
  %s73 = load i64, ptr %s, align 8, !dbg !179, !tbaa !5
  %s.ptr74 = inttoptr i64 %s73 to ptr, !dbg !179
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !179
  %target76 = load i64, ptr %field75, align 8, !dbg !179
  %match.res77 = alloca i64, align 8, !dbg !179
  store i64 0, ptr %match.res77, align 8, !dbg !179
  %tag78 = and i64 %target76, 255, !dbg !179
  %match.cmp81 = icmp eq i64 %tag78, 0, !dbg !179
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !179

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !178
  br label %merge, !dbg !178

match.arm:                                        ; preds = %then
  %payload = ashr i64 %target, 8, !dbg !176
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !181
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !181
  %name = load i64, ptr %field8, align 8, !dbg !181
  %call9 = call i64 @mmio_lookup_register(i64 %name), !dbg !181
  %sl_reg_idx = alloca i64, align 8, !dbg !181
  store i64 %call9, ptr %sl_reg_idx, align 8, !dbg !181
    #dbg_declare(ptr %sl_reg_idx, !121, !DIExpression(), !182)
  %ne10 = icmp ne i64 %call9, -1, !dbg !181
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !181
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !181
  br i1 %cond12, label %then13, label %else14, !dbg !181

match.next:                                       ; preds = %then
  br label %match.arm68, !dbg !183

then13:                                           ; preds = %match.arm
  %sl_rhs = alloca i64, align 8, !dbg !184
  store i64 %call, ptr %sl_rhs, align 8, !dbg !184, !tbaa !5
    #dbg_declare(ptr %sl_rhs, !122, !DIExpression(), !185)
  %s16 = load i64, ptr %s, align 8, !dbg !184, !tbaa !5
  %s.ptr17 = inttoptr i64 %s16 to ptr, !dbg !184
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !184
  %op = load i64, ptr %field18, align 8, !dbg !184
  %call19 = call i64 @is_compound_assign(i64 %op), !dbg !184
  %ne20 = icmp ne i64 %call19, 0, !dbg !184
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !184
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !184
  br i1 %cond22, label %then23, label %else24, !dbg !184

else14:                                           ; preds = %match.arm
  br label %merge15, !dbg !186

merge15:                                          ; preds = %else14
  %effective_rhs = alloca i64, align 8, !dbg !187
  store i64 %call, ptr %effective_rhs, align 8, !dbg !187, !tbaa !5
    #dbg_declare(ptr %effective_rhs, !123, !DIExpression(), !188)
  %s38 = load i64, ptr %s, align 8, !dbg !187, !tbaa !5
  %s.ptr39 = inttoptr i64 %s38 to ptr, !dbg !187
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !187
  %op41 = load i64, ptr %field40, align 8, !dbg !187
  %call42 = call i64 @is_compound_assign(i64 %op41), !dbg !187
  %ne43 = icmp ne i64 %call42, 0, !dbg !187
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !187
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !187
  br i1 %cond45, label %then46, label %else47, !dbg !187

then23:                                           ; preds = %then13
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !5
  %s27 = load i64, ptr %s, align 8, !dbg !189, !tbaa !5
  %s.ptr28 = inttoptr i64 %s27 to ptr, !dbg !189
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !189
  %op30 = load i64, ptr %field29, align 8, !dbg !189
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !5
  %call32 = call i64 @codegen_target_ty_size(i64 %ctx31), !dbg !189
  %call33 = call i64 @LLVMConstInt(i64 %call32, i64 0, i64 0), !dbg !189
  %call34 = call i64 @apply_compound_op(i64 %ctx26, i64 %op30, i64 %call33, i64 %call), !dbg !189
  store i64 %call34, ptr %sl_rhs, align 8, !dbg !189, !tbaa !5
  br label %merge25, !dbg !189

else24:                                           ; preds = %then13
  br label %merge25, !dbg !189

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call34, %then23 ], [ 0, %else24 ], !dbg !189
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !5
  %sl_rhs36 = load i64, ptr %sl_rhs, align 8, !dbg !189, !tbaa !5
  %call37 = call i64 @mmio_codegen_reg_write_full(i64 %ctx35, i64 %call9, i64 %sl_rhs36), !dbg !189
  ret i64 0, !dbg !186

then46:                                           ; preds = %merge15
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !190, !tbaa !5
  %s.ptr50 = inttoptr i64 %payload to ptr, !dbg !190
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !190
  %name52 = load i64, ptr %field51, align 8, !dbg !190
  %call53 = call i64 @lookup_sym(i64 %ctx49, i64 %name52), !dbg !190
  %cur = alloca i64, align 8, !dbg !190
  store i64 %call53, ptr %cur, align 8, !dbg !190
    #dbg_declare(ptr %cur, !124, !DIExpression(), !191)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !5
  %s55 = load i64, ptr %s, align 8, !dbg !192, !tbaa !5
  %s.ptr56 = inttoptr i64 %s55 to ptr, !dbg !192
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !192
  %op58 = load i64, ptr %field57, align 8, !dbg !192
  %call59 = call i64 @apply_compound_op(i64 %ctx54, i64 %op58, i64 %call53, i64 %call), !dbg !192
  store i64 %call59, ptr %effective_rhs, align 8, !dbg !192, !tbaa !5
  br label %merge48, !dbg !192

else47:                                           ; preds = %merge15
  br label %merge48, !dbg !192

merge48:                                          ; preds = %else47, %then46
  %ifval60 = phi i64 [ %call59, %then46 ], [ 0, %else47 ], !dbg !192
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !5
  %s.ptr62 = inttoptr i64 %payload to ptr, !dbg !192
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !192
  %name64 = load i64, ptr %field63, align 8, !dbg !192
  %effective_rhs65 = load i64, ptr %effective_rhs, align 8, !dbg !192, !tbaa !5
  %call66 = call i64 @define_sym(i64 %ctx61, i64 %name64, i64 %effective_rhs65, i64 0), !dbg !192
  %effective_rhs67 = load i64, ptr %effective_rhs, align 8, !dbg !183, !tbaa !5
  ret i64 %effective_rhs67, !dbg !183

match.arm68:                                      ; preds = %match.next
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !183, !tbaa !5
  %call70 = call i64 @CodegenCtx.error(i64 %ctx69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !183
  ret i64 0, !dbg !178

match.end79:                                      ; preds = %match.arm438, %merge403, %match.end357, %match.end269, %merge107
  %match.val445 = load i64, ptr %match.res77, align 8, !dbg !193
  ret i64 %call, !dbg !194

match.arm80:                                      ; preds = %merge
  %payload83 = ashr i64 %target76, 8, !dbg !179
  %s.ptr84 = inttoptr i64 %payload83 to ptr, !dbg !195
  %field85 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr84, i32 0, i32 0, !dbg !195
  %name86 = load i64, ptr %field85, align 8, !dbg !195
  %call87 = call i64 @mmio_lookup_register(i64 %name86), !dbg !195
  %reg_idx = alloca i64, align 8, !dbg !195
  store i64 %call87, ptr %reg_idx, align 8, !dbg !195
    #dbg_declare(ptr %reg_idx, !126, !DIExpression(), !196)
  %ne88 = icmp ne i64 %call87, -1, !dbg !195
  %ne.i6489 = zext i1 %ne88 to i64, !dbg !195
  %cond90 = trunc i64 %ne.i6489 to i1, !dbg !195
  br i1 %cond90, label %then91, label %else92, !dbg !195

match.next82:                                     ; preds = %merge
  %match.cmp214 = icmp eq i64 %tag78, 8, !dbg !197
  br i1 %match.cmp214, label %match.arm213, label %match.next215, !dbg !197

then91:                                           ; preds = %match.arm80
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !195, !tbaa !5
  %effective_rhs95 = load i64, ptr %effective_rhs72, align 8, !dbg !195, !tbaa !5
  %call96 = call i64 @mmio_codegen_reg_write_full(i64 %ctx94, i64 %call87, i64 %effective_rhs95), !dbg !195
  ret i64 0, !dbg !198

else92:                                           ; preds = %match.arm80
  br label %merge93, !dbg !198

merge93:                                          ; preds = %else92
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !5
  %s.ptr98 = inttoptr i64 %payload83 to ptr, !dbg !199
  %field99 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr98, i32 0, i32 0, !dbg !199
  %name100 = load i64, ptr %field99, align 8, !dbg !199
  %call101 = call i64 @lookup_sym(i64 %ctx97, i64 %name100), !dbg !199
  %ptr = alloca i64, align 8, !dbg !199
  store i64 %call101, ptr %ptr, align 8, !dbg !199
    #dbg_declare(ptr %ptr, !127, !DIExpression(), !200)
  %ne102 = icmp ne i64 %call101, 0, !dbg !199
  %ne.i64103 = zext i1 %ne102 to i64, !dbg !199
  %cond104 = trunc i64 %ne.i64103 to i1, !dbg !199
  br i1 %cond104, label %then105, label %else106, !dbg !199

then105:                                          ; preds = %merge93
  %call108 = call i64 @vela_is_addressable(i64 %call101), !dbg !199
  %eq = icmp eq i64 %call108, 0, !dbg !199
  %eq.i64 = zext i1 %eq to i64, !dbg !199
  %cond109 = trunc i64 %eq.i64 to i1, !dbg !199
  br i1 %cond109, label %then110, label %else111, !dbg !199

else106:                                          ; preds = %merge93
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !5
  %call211 = call i64 @CodegenCtx.error(i64 %ctx210, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !197
  br label %merge107, !dbg !197

merge107:                                         ; preds = %else106, %merge146
  %ifval212 = phi i64 [ %ifval209, %merge146 ], [ %call211, %else106 ], !dbg !197
  store i64 %ifval212, ptr %match.res77, align 8, !dbg !197
  br label %match.end79, !dbg !197

then110:                                          ; preds = %then105
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !5
  %call114 = call i64 @CodegenCtx.error(i64 %ctx113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !199
  ret i64 0, !dbg !201

else111:                                          ; preds = %then105
  br label %merge112, !dbg !201

merge112:                                         ; preds = %else111
  %s115 = load i64, ptr %s, align 8, !dbg !201, !tbaa !5
  %s.ptr116 = inttoptr i64 %s115 to ptr, !dbg !201
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 1, !dbg !201
  %op118 = load i64, ptr %field117, align 8, !dbg !201
  %call119 = call i64 @is_compound_assign(i64 %op118), !dbg !201
  %ne120 = icmp ne i64 %call119, 0, !dbg !201
  %ne.i64121 = zext i1 %ne120 to i64, !dbg !201
  %cond122 = trunc i64 %ne.i64121 to i1, !dbg !201
  br i1 %cond122, label %then123, label %else124, !dbg !201

then123:                                          ; preds = %merge112
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !5
  %s.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !202
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 2, !dbg !202
  %builder = load i64, ptr %field128, align 8, !dbg !202
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !5
  %call130 = call i64 @codegen_target_ty_size(i64 %ctx129), !dbg !202
  %call131 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call130, i64 %call101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !202
  %cur132 = alloca i64, align 8, !dbg !202
  store i64 %call131, ptr %cur132, align 8, !dbg !202
    #dbg_declare(ptr %cur132, !128, !DIExpression(), !203)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !204, !tbaa !5
  %s134 = load i64, ptr %s, align 8, !dbg !204, !tbaa !5
  %s.ptr135 = inttoptr i64 %s134 to ptr, !dbg !204
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 1, !dbg !204
  %op137 = load i64, ptr %field136, align 8, !dbg !204
  %call138 = call i64 @apply_compound_op(i64 %ctx133, i64 %op137, i64 %call131, i64 %call), !dbg !204
  store i64 %call138, ptr %effective_rhs72, align 8, !dbg !204, !tbaa !5
  br label %merge125, !dbg !204

else124:                                          ; preds = %merge112
  br label %merge125, !dbg !204

merge125:                                         ; preds = %else124, %then123
  %ifval139 = phi i64 [ %call138, %then123 ], [ 0, %else124 ], !dbg !204
  %effective_rhs140 = load i64, ptr %effective_rhs72, align 8, !dbg !204, !tbaa !5
  %ne141 = icmp ne i64 %effective_rhs140, 0, !dbg !204
  %ne.i64142 = zext i1 %ne141 to i64, !dbg !204
  %cond143 = trunc i64 %ne.i64142 to i1, !dbg !204
  br i1 %cond143, label %then144, label %else145, !dbg !204

then144:                                          ; preds = %merge125
  %call147 = call i64 @abi_is_typed(), !dbg !204
  %ne148 = icmp ne i64 %call147, 0, !dbg !204
  %ne.i64149 = zext i1 %ne148 to i64, !dbg !204
  %cond150 = trunc i64 %ne.i64149 to i1, !dbg !204
  br i1 %cond150, label %then151, label %else152, !dbg !204

else145:                                          ; preds = %merge125
  br label %merge146, !dbg !197

merge146:                                         ; preds = %else145, %merge153
  %ifval209 = phi i64 [ %call208, %merge153 ], [ 0, %else145 ], !dbg !197
  br label %merge107, !dbg !197

then151:                                          ; preds = %then144
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !5
  %s.ptr155 = inttoptr i64 %payload83 to ptr, !dbg !205
  %field156 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr155, i32 0, i32 0, !dbg !205
  %name157 = load i64, ptr %field156, align 8, !dbg !205
  %call158 = call i64 @lookup_sym_type(i64 %ctx154, i64 %name157), !dbg !205
  %assign_type = alloca i64, align 8, !dbg !205
  store i64 %call158, ptr %assign_type, align 8, !dbg !205
    #dbg_declare(ptr %assign_type, !129, !DIExpression(), !206)
  %call159 = call i64 @is_ptr_type(i64 %call158), !dbg !205
  %cond160 = trunc i64 %call159 to i1, !dbg !205
  br i1 %cond160, label %then161, label %else162, !dbg !205

else152:                                          ; preds = %then144
  br label %merge153, !dbg !207

merge153:                                         ; preds = %else152, %merge163
  %ifval200 = phi i64 [ 0, %merge163 ], [ 0, %else152 ], !dbg !207
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !5
  %s.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !197
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 2, !dbg !197
  %builder204 = load i64, ptr %field203, align 8, !dbg !197
  %effective_rhs205 = load i64, ptr %effective_rhs72, align 8, !dbg !197, !tbaa !5
  %call206 = call i64 @LLVMBuildStore(i64 %builder204, i64 %effective_rhs205, i64 %call101), !dbg !197
  %st207 = alloca i64, align 8, !dbg !197
  store i64 %call206, ptr %st207, align 8, !dbg !197
    #dbg_declare(ptr %st207, !133, !DIExpression(), !208)
  %call208 = call i64 @tbaa_tag_store_i64(i64 %call206), !dbg !197
  br label %merge146, !dbg !197

then161:                                          ; preds = %then151
  %effective_rhs164 = load i64, ptr %effective_rhs72, align 8, !dbg !205, !tbaa !5
  %call165 = call i64 @LLVMTypeOf(i64 %effective_rhs164), !dbg !205
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !5
  %s.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !205
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 13, !dbg !205
  %ty_ptr = load i64, ptr %field168, align 8, !dbg !205
  %eq169 = icmp eq i64 %call165, %ty_ptr, !dbg !205
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !205
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !205
  br i1 %cond171, label %then172, label %else173, !dbg !205

else162:                                          ; preds = %then151
  br label %merge163, !dbg !207

merge163:                                         ; preds = %else162
  br label %merge153, !dbg !207

then172:                                          ; preds = %then161
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !5
  %s.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !209
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 2, !dbg !209
  %builder178 = load i64, ptr %field177, align 8, !dbg !209
  %effective_rhs179 = load i64, ptr %effective_rhs72, align 8, !dbg !209, !tbaa !5
  %call180 = call i64 @LLVMBuildStore(i64 %builder178, i64 %effective_rhs179, i64 %call101), !dbg !209
  %st = alloca i64, align 8, !dbg !209
  store i64 %call180, ptr %st, align 8, !dbg !209
    #dbg_declare(ptr %st, !130, !DIExpression(), !210)
  %call181 = call i64 @tbaa_tag_store_ptr(i64 %call180), !dbg !209
  br label %merge174, !dbg !209

else173:                                          ; preds = %then161
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !5
  %s.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !211
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 2, !dbg !211
  %builder185 = load i64, ptr %field184, align 8, !dbg !211
  %effective_rhs186 = load i64, ptr %effective_rhs72, align 8, !dbg !211, !tbaa !5
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !5
  %s.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !211
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 13, !dbg !211
  %ty_ptr190 = load i64, ptr %field189, align 8, !dbg !211
  %call191 = call i64 @LLVMBuildIntToPtr(i64 %builder185, i64 %effective_rhs186, i64 %ty_ptr190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !211
  %as_ptr = alloca i64, align 8, !dbg !211
  store i64 %call191, ptr %as_ptr, align 8, !dbg !211
    #dbg_declare(ptr %as_ptr, !131, !DIExpression(), !212)
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !5
  %s.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !213
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 2, !dbg !213
  %builder195 = load i64, ptr %field194, align 8, !dbg !213
  %call196 = call i64 @LLVMBuildStore(i64 %builder195, i64 %call191, i64 %call101), !dbg !213
  %st197 = alloca i64, align 8, !dbg !213
  store i64 %call196, ptr %st197, align 8, !dbg !213
    #dbg_declare(ptr %st197, !132, !DIExpression(), !214)
  %call198 = call i64 @tbaa_tag_store_ptr(i64 %call196), !dbg !213
  br label %merge174, !dbg !213

merge174:                                         ; preds = %else173, %then172
  %ifval199 = phi i64 [ %call181, %then172 ], [ %call198, %else173 ], !dbg !213
  ret i64 0, !dbg !207

match.arm213:                                     ; preds = %match.next82
  %payload216 = ashr i64 %target76, 8, !dbg !197
  %call217 = call i64 @FieldExpr.__field_get_field(i64 %payload216), !dbg !215
  %fe_field = alloca i64, align 8, !dbg !215
  store i64 %call217, ptr %fe_field, align 8, !dbg !215
    #dbg_declare(ptr %fe_field, !134, !DIExpression(), !216)
  %call218 = call i64 @FieldExpr.__field_get_x(i64 %payload216), !dbg !215
  %match.res219 = alloca i64, align 8, !dbg !215
  store i64 0, ptr %match.res219, align 8, !dbg !215
  %tag220 = and i64 %call218, 255, !dbg !215
  %match.cmp223 = icmp eq i64 %tag220, 0, !dbg !215
  br i1 %match.cmp223, label %match.arm222, label %match.next224, !dbg !215

match.next215:                                    ; preds = %match.next82
  %match.cmp338 = icmp eq i64 %tag78, 11, !dbg !217
  br i1 %match.cmp338, label %match.arm337, label %match.next339, !dbg !217

match.end221:                                     ; preds = %match.arm264, %match.end246, %merge234
  %match.val265 = load i64, ptr %match.res219, align 8, !dbg !218
  %call266 = call i64 @FieldExpr.__field_get_x(i64 %payload216), !dbg !218
  %match.res267 = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res267, align 8, !dbg !218
  %tag268 = and i64 %call266, 255, !dbg !218
  %match.cmp271 = icmp eq i64 %tag268, 0, !dbg !218
  br i1 %match.cmp271, label %match.arm270, label %match.next272, !dbg !218

match.arm222:                                     ; preds = %match.arm213
  %payload225 = ashr i64 %call218, 8, !dbg !215
  %call226 = call i64 @IdentExpr.__field_get_name(i64 %payload225), !dbg !219
  %id_name = alloca i64, align 8, !dbg !219
  store i64 %call226, ptr %id_name, align 8, !dbg !219
    #dbg_declare(ptr %id_name, !135, !DIExpression(), !220)
  %call227 = call i64 @mmio_lookup_register(i64 %call226), !dbg !221
  %reg_idx228 = alloca i64, align 8, !dbg !221
  store i64 %call227, ptr %reg_idx228, align 8, !dbg !221
    #dbg_declare(ptr %reg_idx228, !136, !DIExpression(), !222)
  %ne229 = icmp ne i64 %call227, -1, !dbg !221
  %ne.i64230 = zext i1 %ne229 to i64, !dbg !221
  %cond231 = trunc i64 %ne.i64230 to i1, !dbg !221
  br i1 %cond231, label %then232, label %else233, !dbg !221

match.next224:                                    ; preds = %match.arm213
  %match.cmp239 = icmp eq i64 %tag220, 8, !dbg !223
  br i1 %match.cmp239, label %match.arm238, label %match.next240, !dbg !223

then232:                                          ; preds = %match.arm222
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !5
  %effective_rhs236 = load i64, ptr %effective_rhs72, align 8, !dbg !221, !tbaa !5
  %call237 = call i64 @mmio_codegen_reg_write(i64 %ctx235, i64 %call227, i64 %call217, i64 %effective_rhs236), !dbg !221
  ret i64 0, !dbg !223

else233:                                          ; preds = %match.arm222
  br label %merge234, !dbg !223

merge234:                                         ; preds = %else233
  store i64 0, ptr %match.res219, align 8, !dbg !223
  br label %match.end221, !dbg !223

match.arm238:                                     ; preds = %match.next224
  %payload241 = ashr i64 %call218, 8, !dbg !223
  %call242 = call i64 @FieldExpr.__field_get_field(i64 %payload241), !dbg !224
  %entry_name = alloca i64, align 8, !dbg !224
  store i64 %call242, ptr %entry_name, align 8, !dbg !224
    #dbg_declare(ptr %entry_name, !137, !DIExpression(), !225)
  %call243 = call i64 @FieldExpr.__field_get_x(i64 %payload241), !dbg !224
  %match.res244 = alloca i64, align 8, !dbg !224
  store i64 0, ptr %match.res244, align 8, !dbg !224
  %tag245 = and i64 %call243, 255, !dbg !224
  %match.cmp248 = icmp eq i64 %tag245, 0, !dbg !224
  br i1 %match.cmp248, label %match.arm247, label %match.next249, !dbg !224

match.next240:                                    ; preds = %match.next224
  br label %match.arm264, !dbg !218

match.end246:                                     ; preds = %match.arm262, %merge258
  %match.val263 = load i64, ptr %match.res244, align 8, !dbg !218
  store i64 %match.val263, ptr %match.res219, align 8, !dbg !218
  br label %match.end221, !dbg !218

match.arm247:                                     ; preds = %match.arm238
  %payload250 = ashr i64 %call243, 8, !dbg !224
  %call251 = call i64 @IdentExpr.__field_get_name(i64 %payload250), !dbg !226
  %pname = alloca i64, align 8, !dbg !226
  store i64 %call251, ptr %pname, align 8, !dbg !226
    #dbg_declare(ptr %pname, !138, !DIExpression(), !227)
  %call252 = call i64 @mmio_lookup_periph(i64 %call251), !dbg !228
  %pidx = alloca i64, align 8, !dbg !228
  store i64 %call252, ptr %pidx, align 8, !dbg !228
    #dbg_declare(ptr %pidx, !139, !DIExpression(), !229)
  %ne253 = icmp ne i64 %call252, -1, !dbg !228
  %ne.i64254 = zext i1 %ne253 to i64, !dbg !228
  %cond255 = trunc i64 %ne.i64254 to i1, !dbg !228
  br i1 %cond255, label %then256, label %else257, !dbg !228

match.next249:                                    ; preds = %match.arm238
  br label %match.arm262, !dbg !218

then256:                                          ; preds = %match.arm247
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !5
  %effective_rhs260 = load i64, ptr %effective_rhs72, align 8, !dbg !228, !tbaa !5
  %call261 = call i64 @mmio_codegen_periph_write(i64 %ctx259, i64 %call252, i64 %call242, i64 %call217, i64 %effective_rhs260), !dbg !228
  ret i64 0, !dbg !218

else257:                                          ; preds = %match.arm247
  br label %merge258, !dbg !218

merge258:                                         ; preds = %else257
  store i64 0, ptr %match.res244, align 8, !dbg !218
  br label %match.end246, !dbg !218

match.arm262:                                     ; preds = %match.next249
  br label %match.end246, !dbg !218

match.arm264:                                     ; preds = %match.next240
  br label %match.end221, !dbg !218

match.end269:                                     ; preds = %merge331, %merge299
  %match.val336 = load i64, ptr %match.res267, align 8, !dbg !217
  store i64 %match.val336, ptr %match.res77, align 8, !dbg !217
  br label %match.end79, !dbg !217

match.arm270:                                     ; preds = %match.end221
  %payload273 = ashr i64 %call266, 8, !dbg !218
  %call274 = call i64 @IdentExpr.__field_get_name(i64 %payload273), !dbg !230
  %id_name275 = alloca i64, align 8, !dbg !230
  store i64 %call274, ptr %id_name275, align 8, !dbg !230
    #dbg_declare(ptr %id_name275, !140, !DIExpression(), !231)
  %ctx276 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !5
  %call277 = call i64 @lookup_sym_type(i64 %ctx276, i64 %call274), !dbg !232
  %sym_type = alloca i64, align 8, !dbg !232
  store i64 %call277, ptr %sym_type, align 8, !dbg !232
    #dbg_declare(ptr %sym_type, !141, !DIExpression(), !233)
  %streq = call i64 @str_eq(i64 %call277, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !232
  %cond278 = trunc i64 %streq to i1, !dbg !232
  br i1 %cond278, label %then279, label %else280, !dbg !232

match.next272:                                    ; preds = %match.end221
  br label %match.arm304, !dbg !234

then279:                                          ; preds = %match.arm270
  %ctx282 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !5
  %call283 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %call274, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !232
  %call284 = call i64 @CodegenCtx.error(i64 %ctx282, i64 %call283), !dbg !232
  ret i64 0, !dbg !235

else280:                                          ; preds = %match.arm270
  br label %merge281, !dbg !235

merge281:                                         ; preds = %else280
  %ctx285 = load i64, ptr %ctx, align 8, !dbg !236, !tbaa !5
  %call286 = call i64 @FieldExpr.__field_get_x(i64 %payload216), !dbg !236
  %call287 = call i64 @codegen_expr(i64 %ctx285, i64 %call286), !dbg !236
  %obj_val = alloca i64, align 8, !dbg !236
  store i64 %call287, ptr %obj_val, align 8, !dbg !236
    #dbg_declare(ptr %obj_val, !142, !DIExpression(), !237)
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !5
  %s289 = load i64, ptr %s, align 8, !dbg !234, !tbaa !5
  %s.ptr290 = inttoptr i64 %s289 to ptr, !dbg !234
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr290, i32 0, i32 1, !dbg !234
  %op292 = load i64, ptr %field291, align 8, !dbg !234
  %call293 = call i64 @codegen_field_store_at(i64 %ctx288, i64 %call287, i64 %call277, i64 %call217, i64 %op292, i64 %call), !dbg !234
  %ok = alloca i64, align 8, !dbg !234
  store i64 %call293, ptr %ok, align 8, !dbg !234
    #dbg_declare(ptr %ok, !143, !DIExpression(), !238)
  %eq294 = icmp eq i64 %call293, 0, !dbg !234
  %eq.i64295 = zext i1 %eq294 to i64, !dbg !234
  %cond296 = trunc i64 %eq.i64295 to i1, !dbg !234
  br i1 %cond296, label %then297, label %else298, !dbg !234

then297:                                          ; preds = %merge281
  %ctx300 = load i64, ptr %ctx, align 8, !dbg !234, !tbaa !5
  %call301 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %call217, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !234
  %call302 = call i64 @CodegenCtx.error(i64 %ctx300, i64 %call301), !dbg !234
  br label %merge299, !dbg !234

else298:                                          ; preds = %merge281
  br label %merge299, !dbg !234

merge299:                                         ; preds = %else298, %then297
  %ifval303 = phi i64 [ %call302, %then297 ], [ 0, %else298 ], !dbg !234
  store i64 %ifval303, ptr %match.res267, align 8, !dbg !234
  br label %match.end269, !dbg !234

match.arm304:                                     ; preds = %match.next272
  %call305 = call i64 @FieldExpr.__field_get_x(i64 %payload216), !dbg !239
  %inner_x = alloca i64, align 8, !dbg !239
  store i64 %call305, ptr %inner_x, align 8, !dbg !239
    #dbg_declare(ptr %inner_x, !144, !DIExpression(), !240)
  %ctx306 = load i64, ptr %ctx, align 8, !dbg !241, !tbaa !5
  %call307 = call i64 @infer_field_expr_type(i64 %ctx306, i64 %call305), !dbg !241
  %inner_type = alloca i64, align 8, !dbg !241
  store i64 %call307, ptr %inner_type, align 8, !dbg !241
    #dbg_declare(ptr %inner_type, !145, !DIExpression(), !242)
  %streq308 = call i64 @str_eq(i64 %call307, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !241
  %cond309 = trunc i64 %streq308 to i1, !dbg !241
  br i1 %cond309, label %then310, label %else311, !dbg !241

then310:                                          ; preds = %match.arm304
  %ctx313 = load i64, ptr %ctx, align 8, !dbg !241, !tbaa !5
  %call314 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %call217, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [85 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !241
  %call315 = call i64 @CodegenCtx.error(i64 %ctx313, i64 %call314), !dbg !241
  ret i64 0, !dbg !243

else311:                                          ; preds = %match.arm304
  br label %merge312, !dbg !243

merge312:                                         ; preds = %else311
  %ctx316 = load i64, ptr %ctx, align 8, !dbg !244, !tbaa !5
  %call317 = call i64 @codegen_expr(i64 %ctx316, i64 %call305), !dbg !244
  %obj_val318 = alloca i64, align 8, !dbg !244
  store i64 %call317, ptr %obj_val318, align 8, !dbg !244
    #dbg_declare(ptr %obj_val318, !146, !DIExpression(), !245)
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !5
  %s320 = load i64, ptr %s, align 8, !dbg !217, !tbaa !5
  %s.ptr321 = inttoptr i64 %s320 to ptr, !dbg !217
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr321, i32 0, i32 1, !dbg !217
  %op323 = load i64, ptr %field322, align 8, !dbg !217
  %call324 = call i64 @codegen_field_store_at(i64 %ctx319, i64 %call317, i64 %call307, i64 %call217, i64 %op323, i64 %call), !dbg !217
  %ok325 = alloca i64, align 8, !dbg !217
  store i64 %call324, ptr %ok325, align 8, !dbg !217
    #dbg_declare(ptr %ok325, !147, !DIExpression(), !246)
  %eq326 = icmp eq i64 %call324, 0, !dbg !217
  %eq.i64327 = zext i1 %eq326 to i64, !dbg !217
  %cond328 = trunc i64 %eq.i64327 to i1, !dbg !217
  br i1 %cond328, label %then329, label %else330, !dbg !217

then329:                                          ; preds = %merge312
  %ctx332 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !5
  %call333 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %call217, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !217
  %call334 = call i64 @CodegenCtx.error(i64 %ctx332, i64 %call333), !dbg !217
  br label %merge331, !dbg !217

else330:                                          ; preds = %merge312
  br label %merge331, !dbg !217

merge331:                                         ; preds = %else330, %then329
  %ifval335 = phi i64 [ %call334, %then329 ], [ 0, %else330 ], !dbg !217
  store i64 %ifval335, ptr %match.res267, align 8, !dbg !217
  br label %match.end269, !dbg !217

match.arm337:                                     ; preds = %match.next215
  %payload340 = ashr i64 %target76, 8, !dbg !217
  %s341 = load i64, ptr %s, align 8, !dbg !217, !tbaa !5
  %s.ptr342 = inttoptr i64 %s341 to ptr, !dbg !217
  %field343 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr342, i32 0, i32 1, !dbg !217
  %op344 = load i64, ptr %field343, align 8, !dbg !217
  %call345 = call i64 @is_compound_assign(i64 %op344), !dbg !217
  %ne346 = icmp ne i64 %call345, 0, !dbg !217
  %ne.i64347 = zext i1 %ne346 to i64, !dbg !217
  %cond348 = trunc i64 %ne.i64347 to i1, !dbg !217
  br i1 %cond348, label %then349, label %else350, !dbg !217

match.next339:                                    ; preds = %match.next215
  %match.cmp394 = icmp eq i64 %tag78, 6, !dbg !247
  br i1 %match.cmp394, label %match.arm393, label %match.next395, !dbg !247

then349:                                          ; preds = %match.arm337
  %ctx352 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !5
  %call353 = call i64 @CodegenCtx.error(i64 %ctx352, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !217
  ret i64 0, !dbg !248

else350:                                          ; preds = %match.arm337
  br label %merge351, !dbg !248

merge351:                                         ; preds = %else350
  %call354 = call i64 @BitSliceExpr.__field_get_x(i64 %payload340), !dbg !249
  %bs_x = alloca i64, align 8, !dbg !249
  store i64 %call354, ptr %bs_x, align 8, !dbg !249
    #dbg_declare(ptr %bs_x, !148, !DIExpression(), !250)
  %match.res355 = alloca i64, align 8, !dbg !249
  store i64 0, ptr %match.res355, align 8, !dbg !249
  %tag356 = and i64 %call354, 255, !dbg !249
  %match.cmp359 = icmp eq i64 %tag356, 0, !dbg !249
  br i1 %match.cmp359, label %match.arm358, label %match.next360, !dbg !249

match.end357:                                     ; preds = %match.arm389, %merge371
  %match.val392 = load i64, ptr %match.res355, align 8, !dbg !247
  store i64 %match.val392, ptr %match.res77, align 8, !dbg !247
  br label %match.end79, !dbg !247

match.arm358:                                     ; preds = %merge351
  %payload361 = ashr i64 %call354, 8, !dbg !249
  %ctx362 = load i64, ptr %ctx, align 8, !dbg !251, !tbaa !5
  %call363 = call i64 @IdentExpr.__field_get_name(i64 %payload361), !dbg !251
  %call364 = call i64 @lookup_sym(i64 %ctx362, i64 %call363), !dbg !251
  %ptr365 = alloca i64, align 8, !dbg !251
  store i64 %call364, ptr %ptr365, align 8, !dbg !251
    #dbg_declare(ptr %ptr365, !149, !DIExpression(), !252)
  %ne366 = icmp ne i64 %call364, 0, !dbg !251
  %ne.i64367 = zext i1 %ne366 to i64, !dbg !251
  %cond368 = trunc i64 %ne.i64367 to i1, !dbg !251
  br i1 %cond368, label %then369, label %else370, !dbg !251

match.next360:                                    ; preds = %merge351
  br label %match.arm389, !dbg !247

then369:                                          ; preds = %match.arm358
  %ctx372 = load i64, ptr %ctx, align 8, !dbg !253, !tbaa !5
  %s.ptr373 = inttoptr i64 %ctx372 to ptr, !dbg !253
  %field374 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr373, i32 0, i32 2, !dbg !253
  %builder375 = load i64, ptr %field374, align 8, !dbg !253
  %ctx376 = load i64, ptr %ctx, align 8, !dbg !253, !tbaa !5
  %call377 = call i64 @codegen_target_ty_size(i64 %ctx376), !dbg !253
  %call378 = call i64 @LLVMBuildLoad2(i64 %builder375, i64 %call377, i64 %call364, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !253
  %cur379 = alloca i64, align 8, !dbg !253
  store i64 %call378, ptr %cur379, align 8, !dbg !253
    #dbg_declare(ptr %cur379, !150, !DIExpression(), !254)
  %ctx380 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !5
  %effective_rhs381 = load i64, ptr %effective_rhs72, align 8, !dbg !247, !tbaa !5
  %call382 = call i64 @bitslice_insert(i64 %ctx380, i64 %call378, i64 %effective_rhs381, i64 %payload340), !dbg !247
  %updated = alloca i64, align 8, !dbg !247
  store i64 %call382, ptr %updated, align 8, !dbg !247
    #dbg_declare(ptr %updated, !151, !DIExpression(), !255)
  %ctx383 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !5
  %s.ptr384 = inttoptr i64 %ctx383 to ptr, !dbg !247
  %field385 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr384, i32 0, i32 2, !dbg !247
  %builder386 = load i64, ptr %field385, align 8, !dbg !247
  %call387 = call i64 @LLVMBuildStore(i64 %builder386, i64 %call382, i64 %call364), !dbg !247
  br label %merge371, !dbg !247

else370:                                          ; preds = %match.arm358
  br label %merge371, !dbg !247

merge371:                                         ; preds = %else370, %then369
  %ifval388 = phi i64 [ %call387, %then369 ], [ 0, %else370 ], !dbg !247
  store i64 %ifval388, ptr %match.res355, align 8, !dbg !247
  br label %match.end357, !dbg !247

match.arm389:                                     ; preds = %match.next360
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !5
  %call391 = call i64 @CodegenCtx.error(i64 %ctx390, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !247
  store i64 %call391, ptr %match.res355, align 8, !dbg !247
  br label %match.end357, !dbg !247

match.arm393:                                     ; preds = %match.next339
  %payload396 = ashr i64 %target76, 8, !dbg !247
  %call397 = call i64 @UnaryExpr.__field_get_op(i64 %payload396), !dbg !247
  %eq398 = icmp eq i64 %call397, 75, !dbg !247
  %eq.i64399 = zext i1 %eq398 to i64, !dbg !247
  %cond400 = trunc i64 %eq.i64399 to i1, !dbg !247
  br i1 %cond400, label %then401, label %else402, !dbg !247

match.next395:                                    ; preds = %match.next339
  br label %match.arm438, !dbg !256

then401:                                          ; preds = %match.arm393
  %call404 = call i64 @UnaryExpr.__field_get_x(i64 %payload396), !dbg !257
  %ptr_expr = alloca i64, align 8, !dbg !257
  store i64 %call404, ptr %ptr_expr, align 8, !dbg !257
    #dbg_declare(ptr %ptr_expr, !152, !DIExpression(), !258)
  %ptr_val = alloca i64, align 8, !dbg !259
  %ctx405 = load i64, ptr %ctx, align 8, !dbg !259, !tbaa !5
  %call406 = call i64 @codegen_expr(i64 %ctx405, i64 %call404), !dbg !259
  store i64 %call406, ptr %ptr_val, align 8, !dbg !259, !tbaa !5
    #dbg_declare(ptr %ptr_val, !153, !DIExpression(), !260)
  %ptr_val407 = load i64, ptr %ptr_val, align 8, !dbg !259, !tbaa !5
  %call408 = call i64 @LLVMTypeOf(i64 %ptr_val407), !dbg !259
  %ctx409 = load i64, ptr %ctx, align 8, !dbg !259, !tbaa !5
  %s.ptr410 = inttoptr i64 %ctx409 to ptr, !dbg !259
  %field411 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr410, i32 0, i32 13, !dbg !259
  %ty_ptr412 = load i64, ptr %field411, align 8, !dbg !259
  %ne413 = icmp ne i64 %call408, %ty_ptr412, !dbg !259
  %ne.i64414 = zext i1 %ne413 to i64, !dbg !259
  %cond415 = trunc i64 %ne.i64414 to i1, !dbg !259
  br i1 %cond415, label %then416, label %else417, !dbg !259

else402:                                          ; preds = %match.arm393
  br label %merge403, !dbg !256

merge403:                                         ; preds = %else402, %merge418
  %ifval437 = phi i64 [ %call436, %merge418 ], [ 0, %else402 ], !dbg !256
  store i64 %ifval437, ptr %match.res77, align 8, !dbg !256
  br label %match.end79, !dbg !256

then416:                                          ; preds = %then401
  %ctx419 = load i64, ptr %ctx, align 8, !dbg !256, !tbaa !5
  %s.ptr420 = inttoptr i64 %ctx419 to ptr, !dbg !256
  %field421 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr420, i32 0, i32 2, !dbg !256
  %builder422 = load i64, ptr %field421, align 8, !dbg !256
  %ptr_val423 = load i64, ptr %ptr_val, align 8, !dbg !256, !tbaa !5
  %ctx424 = load i64, ptr %ctx, align 8, !dbg !256, !tbaa !5
  %s.ptr425 = inttoptr i64 %ctx424 to ptr, !dbg !256
  %field426 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr425, i32 0, i32 13, !dbg !256
  %ty_ptr427 = load i64, ptr %field426, align 8, !dbg !256
  %call428 = call i64 @LLVMBuildIntToPtr(i64 %builder422, i64 %ptr_val423, i64 %ty_ptr427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !256
  store i64 %call428, ptr %ptr_val, align 8, !dbg !256, !tbaa !5
  br label %merge418, !dbg !256

else417:                                          ; preds = %then401
  br label %merge418, !dbg !256

merge418:                                         ; preds = %else417, %then416
  %ifval429 = phi i64 [ %call428, %then416 ], [ 0, %else417 ], !dbg !256
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !256, !tbaa !5
  %s.ptr431 = inttoptr i64 %ctx430 to ptr, !dbg !256
  %field432 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr431, i32 0, i32 2, !dbg !256
  %builder433 = load i64, ptr %field432, align 8, !dbg !256
  %effective_rhs434 = load i64, ptr %effective_rhs72, align 8, !dbg !256, !tbaa !5
  %ptr_val435 = load i64, ptr %ptr_val, align 8, !dbg !256, !tbaa !5
  %call436 = call i64 @LLVMBuildStore(i64 %builder433, i64 %effective_rhs434, i64 %ptr_val435), !dbg !256
  br label %merge403, !dbg !256

match.arm438:                                     ; preds = %match.next395
  %ctx439 = load i64, ptr %ctx, align 8, !dbg !193, !tbaa !5
  %s440 = load i64, ptr %s, align 8, !dbg !193, !tbaa !5
  %s.ptr441 = inttoptr i64 %s440 to ptr, !dbg !193
  %field442 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr441, i32 0, i32 0, !dbg !193
  %target443 = load i64, ptr %field442, align 8, !dbg !193
  %call444 = call i64 @codegen_expr(i64 %ctx439, i64 %target443), !dbg !193
  %_target = alloca i64, align 8, !dbg !193
  store i64 %call444, ptr %_target, align 8, !dbg !193
    #dbg_declare(ptr %_target, !154, !DIExpression(), !261)
  store i64 %call444, ptr %match.res77, align 8, !dbg !193
  br label %match.end79, !dbg !193
}

define internal i64 @codegen_return(i64 %0, i64 %1) !dbg !262 {
entry:
  %ctx = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %ctx, align 8, !dbg !194
  %s = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %s, align 8, !dbg !194
  %s1 = load i64, ptr %s, align 8, !dbg !277, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !277
  %value = load i64, ptr %field, align 8, !dbg !277
  %ret_val = alloca i64, align 8, !dbg !277
  store i64 %value, ptr %ret_val, align 8, !dbg !277
    #dbg_declare(ptr %ret_val, !264, !DIExpression(), !278)
  %call = call i64 @abi_is_typed(), !dbg !279
  %ne = icmp ne i64 %call, 0, !dbg !279
  %ne.i64 = zext i1 %ne to i64, !dbg !279
  %use_typed = alloca i64, align 8, !dbg !279
  store i64 %ne.i64, ptr %use_typed, align 8, !dbg !279
    #dbg_declare(ptr %use_typed, !265, !DIExpression(), !280)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !281
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !281, !tbaa !5
    #dbg_declare(ptr %actual_ret_is_ptr, !266, !DIExpression(), !282)
  %and.l = trunc i64 %ne.i64 to i1, !dbg !281
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !281

and.rhs:                                          ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !5
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !281
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 22, !dbg !281
  %current_fn = load i64, ptr %field4, align 8, !dbg !281
  %ne5 = icmp ne i64 %current_fn, 0, !dbg !281
  %ne.i646 = zext i1 %ne5 to i64, !dbg !281
  %and.r = trunc i64 %ne.i646 to i1, !dbg !281
  br label %and.merge, !dbg !281

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i646, %and.rhs ], !dbg !281
  %cond = trunc i64 %and to i1, !dbg !281
  br i1 %cond, label %then, label %else, !dbg !281

then:                                             ; preds = %and.merge
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !5
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !283
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 22, !dbg !283
  %current_fn10 = load i64, ptr %field9, align 8, !dbg !283
  %call11 = call i64 @LLVMGlobalGetValueType(i64 %current_fn10), !dbg !283
  %fn_llvm_ty = alloca i64, align 8, !dbg !283
  store i64 %call11, ptr %fn_llvm_ty, align 8, !dbg !283
    #dbg_declare(ptr %fn_llvm_ty, !267, !DIExpression(), !284)
  %call12 = call i64 @LLVMGetReturnType(i64 %call11), !dbg !285
  %fn_ret_llvm = alloca i64, align 8, !dbg !285
  store i64 %call12, ptr %fn_ret_llvm, align 8, !dbg !285
    #dbg_declare(ptr %fn_ret_llvm, !268, !DIExpression(), !286)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !5
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !287
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 13, !dbg !287
  %ty_ptr = load i64, ptr %field15, align 8, !dbg !287
  %eq = icmp eq i64 %call12, %ty_ptr, !dbg !287
  %eq.i64 = zext i1 %eq to i64, !dbg !287
  store i64 %eq.i64, ptr %actual_ret_is_ptr, align 8, !dbg !287, !tbaa !5
  br label %merge, !dbg !287

else:                                             ; preds = %and.merge
  br label %merge, !dbg !287

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %eq.i64, %then ], [ 0, %else ], !dbg !287
  %match.res = alloca i64, align 8, !dbg !287
  store i64 0, ptr %match.res, align 8, !dbg !287
  %tag = and i64 %value, 255, !dbg !287
  %tag.val = call i64 @Option.Some(), !dbg !287
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !287
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !287

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !288
  ret i64 0, !dbg !289

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %value, 8, !dbg !287
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !290, !tbaa !5
  %call17 = call i64 @codegen_expr(i64 %ctx16, i64 %payload), !dbg !290
  %val = alloca i64, align 8, !dbg !290
  store i64 %call17, ptr %val, align 8, !dbg !290
    #dbg_declare(ptr %val, !269, !DIExpression(), !291)
  %rv = alloca i64, align 8, !dbg !292
  store i64 %call17, ptr %rv, align 8, !dbg !292, !tbaa !5
    #dbg_declare(ptr %rv, !270, !DIExpression(), !293)
  %rv18 = load i64, ptr %rv, align 8, !dbg !292, !tbaa !5
  %eq19 = icmp eq i64 %rv18, 0, !dbg !292
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !292
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !292
  br i1 %cond21, label %then22, label %else23, !dbg !292

match.next:                                       ; preds = %merge
  %tag.val144 = call i64 @Option.None(), !dbg !294
  %match.cmp145 = icmp eq i64 %tag, %tag.val144, !dbg !294
  br i1 %match.cmp145, label %match.arm143, label %match.end, !dbg !294

then22:                                           ; preds = %match.arm
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !5
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !295
  %call27 = call i64 @LLVMConstInt(i64 %call26, i64 0, i64 0), !dbg !295
  store i64 %call27, ptr %rv, align 8, !dbg !295, !tbaa !5
  br label %merge24, !dbg !295

else23:                                           ; preds = %match.arm
  br label %merge24, !dbg !295

merge24:                                          ; preds = %else23, %then22
  %ifval28 = phi i64 [ %call27, %then22 ], [ 0, %else23 ], !dbg !295
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !5
  %rv30 = load i64, ptr %rv, align 8, !dbg !295, !tbaa !5
  %call31 = call i64 @emit_defer_cleanup(i64 %ctx29, i64 %rv30), !dbg !295
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !295
  br i1 %cond32, label %then33, label %else34, !dbg !295

then33:                                           ; preds = %merge24
  %call36 = call i64 @abi_get_fn_ret(), !dbg !296
  %ret_name = alloca i64, align 8, !dbg !296
  store i64 %call36, ptr %ret_name, align 8, !dbg !296
    #dbg_declare(ptr %ret_name, !271, !DIExpression(), !297)
  %streq = call i64 @str_eq(i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !296
  %cond37 = trunc i64 %streq to i1, !dbg !296
  br i1 %cond37, label %then38, label %else39, !dbg !296

else34:                                           ; preds = %merge24
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !298, !tbaa !5
  %s.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !298
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !298
  %builder139 = load i64, ptr %field138, align 8, !dbg !298
  %rv140 = load i64, ptr %rv, align 8, !dbg !298, !tbaa !5
  %call141 = call i64 @LLVMBuildRet(i64 %builder139, i64 %rv140), !dbg !298
  br label %merge35, !dbg !298

merge35:                                          ; preds = %else34, %merge40
  %ifval142 = phi i64 [ %ifval135, %merge40 ], [ %call141, %else34 ], !dbg !298
  ret i64 %call17, !dbg !294

then38:                                           ; preds = %then33
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !296, !tbaa !5
  %s.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !296
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !296
  %builder = load i64, ptr %field43, align 8, !dbg !296
  %call44 = call i64 @LLVMBuildRetVoid(i64 %builder), !dbg !296
  br label %merge40, !dbg !296

else39:                                           ; preds = %then33
  %typed_rv = alloca i64, align 8, !dbg !299
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !299
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !299
  %builder48 = load i64, ptr %field47, align 8, !dbg !299
  %rv49 = load i64, ptr %rv, align 8, !dbg !299, !tbaa !5
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !299
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 6, !dbg !299
  %ty_i1 = load i64, ptr %field52, align 8, !dbg !299
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !299
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 7, !dbg !299
  %ty_i8 = load i64, ptr %field55, align 8, !dbg !299
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !299
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 8, !dbg !299
  %ty_i16 = load i64, ptr %field58, align 8, !dbg !299
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !299
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 9, !dbg !299
  %ty_i32 = load i64, ptr %field61, align 8, !dbg !299
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !299
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 10, !dbg !299
  %ty_i64 = load i64, ptr %field64, align 8, !dbg !299
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !299
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 12, !dbg !299
  %ty_f64 = load i64, ptr %field67, align 8, !dbg !299
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %s.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !299
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 13, !dbg !299
  %ty_ptr71 = load i64, ptr %field70, align 8, !dbg !299
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !5
  %call73 = call i64 @codegen_target_ptr_bits(i64 %ctx72), !dbg !299
  %call74 = call i64 @i64_to_typed_ret(i64 %builder48, i64 %rv49, i64 %call36, i64 %ty_i1, i64 %ty_i8, i64 %ty_i16, i64 %ty_i32, i64 %ty_i64, i64 %ty_f64, i64 %ty_ptr71, i64 %call73), !dbg !299
  store i64 %call74, ptr %typed_rv, align 8, !dbg !299, !tbaa !5
    #dbg_declare(ptr %typed_rv, !272, !DIExpression(), !300)
  %actual_ret_is_ptr75 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !299, !tbaa !5
  %and.l76 = trunc i64 %actual_ret_is_ptr75 to i1, !dbg !299
  br i1 %and.l76, label %and.rhs77, label %and.merge78, !dbg !299

merge40:                                          ; preds = %merge119, %then38
  %ifval135 = phi i64 [ %call44, %then38 ], [ %call134, %merge119 ], !dbg !298
  br label %merge35, !dbg !298

and.rhs77:                                        ; preds = %else39
  %typed_rv79 = load i64, ptr %typed_rv, align 8, !dbg !299, !tbaa !5
  %rv80 = load i64, ptr %rv, align 8, !dbg !299, !tbaa !5
  %eq81 = icmp eq i64 %typed_rv79, %rv80, !dbg !299
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !299
  %and.r83 = trunc i64 %eq.i6482 to i1, !dbg !299
  br label %and.merge78, !dbg !299

and.merge78:                                      ; preds = %and.rhs77, %else39
  %and84 = phi i64 [ 0, %else39 ], [ %eq.i6482, %and.rhs77 ], !dbg !299
  %cond85 = trunc i64 %and84 to i1, !dbg !299
  br i1 %cond85, label %then86, label %else87, !dbg !299

then86:                                           ; preds = %and.merge78
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !301, !tbaa !5
  %s.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !301
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !301
  %builder92 = load i64, ptr %field91, align 8, !dbg !301
  %rv93 = load i64, ptr %rv, align 8, !dbg !301, !tbaa !5
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !301, !tbaa !5
  %s.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !301
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 13, !dbg !301
  %ty_ptr97 = load i64, ptr %field96, align 8, !dbg !301
  %call98 = call i64 @LLVMBuildIntToPtr(i64 %builder92, i64 %rv93, i64 %ty_ptr97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !301
  store i64 %call98, ptr %typed_rv, align 8, !dbg !301, !tbaa !5
  br label %merge88, !dbg !301

else87:                                           ; preds = %and.merge78
  br label %merge88, !dbg !301

merge88:                                          ; preds = %else87, %then86
  %ifval99 = phi i64 [ %call98, %then86 ], [ 0, %else87 ], !dbg !301
  %actual_ret_is_ptr100 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !301, !tbaa !5
  %eq101 = icmp eq i64 %actual_ret_is_ptr100, 0, !dbg !301
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !301
  %and.l103 = trunc i64 %eq.i64102 to i1, !dbg !301
  br i1 %and.l103, label %and.rhs104, label %and.merge105, !dbg !301

and.rhs104:                                       ; preds = %merge88
  %typed_rv106 = load i64, ptr %typed_rv, align 8, !dbg !301, !tbaa !5
  %call107 = call i64 @LLVMTypeOf(i64 %typed_rv106), !dbg !301
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !301, !tbaa !5
  %s.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !301
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 13, !dbg !301
  %ty_ptr111 = load i64, ptr %field110, align 8, !dbg !301
  %eq112 = icmp eq i64 %call107, %ty_ptr111, !dbg !301
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !301
  %and.r114 = trunc i64 %eq.i64113 to i1, !dbg !301
  br label %and.merge105, !dbg !301

and.merge105:                                     ; preds = %and.rhs104, %merge88
  %and115 = phi i64 [ 0, %merge88 ], [ %eq.i64113, %and.rhs104 ], !dbg !301
  %cond116 = trunc i64 %and115 to i1, !dbg !301
  br i1 %cond116, label %then117, label %else118, !dbg !301

then117:                                          ; preds = %and.merge105
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !298, !tbaa !5
  %s.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !298
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 2, !dbg !298
  %builder123 = load i64, ptr %field122, align 8, !dbg !298
  %typed_rv124 = load i64, ptr %typed_rv, align 8, !dbg !298, !tbaa !5
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !298, !tbaa !5
  %call126 = call i64 @codegen_target_ty_size(i64 %ctx125), !dbg !298
  %call127 = call i64 @LLVMBuildPtrToInt(i64 %builder123, i64 %typed_rv124, i64 %call126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !298
  store i64 %call127, ptr %typed_rv, align 8, !dbg !298, !tbaa !5
  br label %merge119, !dbg !298

else118:                                          ; preds = %and.merge105
  br label %merge119, !dbg !298

merge119:                                         ; preds = %else118, %then117
  %ifval128 = phi i64 [ %call127, %then117 ], [ 0, %else118 ], !dbg !298
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !298, !tbaa !5
  %s.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !298
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 2, !dbg !298
  %builder132 = load i64, ptr %field131, align 8, !dbg !298
  %typed_rv133 = load i64, ptr %typed_rv, align 8, !dbg !298, !tbaa !5
  %call134 = call i64 @LLVMBuildRet(i64 %builder132, i64 %typed_rv133), !dbg !298
  br label %merge40, !dbg !298

match.arm143:                                     ; preds = %match.next
  %cond146 = trunc i64 %ne.i64 to i1, !dbg !294
  br i1 %cond146, label %then147, label %else148, !dbg !294

then147:                                          ; preds = %match.arm143
  %call150 = call i64 @abi_get_fn_ret(), !dbg !302
  %ret_name151 = alloca i64, align 8, !dbg !302
  store i64 %call150, ptr %ret_name151, align 8, !dbg !302
    #dbg_declare(ptr %ret_name151, !273, !DIExpression(), !303)
  %streq152 = call i64 @str_eq(i64 %call150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !302
  %cond153 = trunc i64 %streq152 to i1, !dbg !302
  br i1 %cond153, label %then154, label %else155, !dbg !302

else148:                                          ; preds = %match.arm143
  %ctx234 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !5
  %call235 = call i64 @codegen_target_ty_size(i64 %ctx234), !dbg !304
  %call236 = call i64 @LLVMConstInt(i64 %call235, i64 0, i64 0), !dbg !304
  %zero237 = alloca i64, align 8, !dbg !304
  store i64 %call236, ptr %zero237, align 8, !dbg !304
    #dbg_declare(ptr %zero237, !276, !DIExpression(), !305)
  %ctx238 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !5
  %call239 = call i64 @emit_defer_cleanup(i64 %ctx238, i64 %call236), !dbg !304
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !5
  %s.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !304
  %field242 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr241, i32 0, i32 2, !dbg !304
  %builder243 = load i64, ptr %field242, align 8, !dbg !304
  %call244 = call i64 @LLVMBuildRet(i64 %builder243, i64 %call236), !dbg !304
  br label %merge149, !dbg !304

merge149:                                         ; preds = %else148, %merge156
  %ifval245 = phi i64 [ %ifval233, %merge156 ], [ %call244, %else148 ], !dbg !304
  ret i64 0, !dbg !288

then154:                                          ; preds = %then147
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !302, !tbaa !5
  %call158 = call i64 @emit_defer_cleanup(i64 %ctx157, i64 0), !dbg !302
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !302, !tbaa !5
  %s.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !302
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 2, !dbg !302
  %builder162 = load i64, ptr %field161, align 8, !dbg !302
  %call163 = call i64 @LLVMBuildRetVoid(i64 %builder162), !dbg !302
  br label %merge156, !dbg !302

else155:                                          ; preds = %then147
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !306, !tbaa !5
  %call165 = call i64 @codegen_target_ty_size(i64 %ctx164), !dbg !306
  %call166 = call i64 @LLVMConstInt(i64 %call165, i64 0, i64 0), !dbg !306
  %zero = alloca i64, align 8, !dbg !306
  store i64 %call166, ptr %zero, align 8, !dbg !306
    #dbg_declare(ptr %zero, !274, !DIExpression(), !307)
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !306, !tbaa !5
  %call168 = call i64 @emit_defer_cleanup(i64 %ctx167, i64 %call166), !dbg !306
  %typed_zero = alloca i64, align 8, !dbg !308
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr170 = inttoptr i64 %ctx169 to ptr, !dbg !308
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 2, !dbg !308
  %builder172 = load i64, ptr %field171, align 8, !dbg !308
  %ctx173 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr174 = inttoptr i64 %ctx173 to ptr, !dbg !308
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr174, i32 0, i32 6, !dbg !308
  %ty_i1176 = load i64, ptr %field175, align 8, !dbg !308
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !308
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 7, !dbg !308
  %ty_i8180 = load i64, ptr %field179, align 8, !dbg !308
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !308
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 8, !dbg !308
  %ty_i16184 = load i64, ptr %field183, align 8, !dbg !308
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr186 = inttoptr i64 %ctx185 to ptr, !dbg !308
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 9, !dbg !308
  %ty_i32188 = load i64, ptr %field187, align 8, !dbg !308
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr190 = inttoptr i64 %ctx189 to ptr, !dbg !308
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 10, !dbg !308
  %ty_i64192 = load i64, ptr %field191, align 8, !dbg !308
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr194 = inttoptr i64 %ctx193 to ptr, !dbg !308
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 12, !dbg !308
  %ty_f64196 = load i64, ptr %field195, align 8, !dbg !308
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %s.ptr198 = inttoptr i64 %ctx197 to ptr, !dbg !308
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 13, !dbg !308
  %ty_ptr200 = load i64, ptr %field199, align 8, !dbg !308
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %call202 = call i64 @codegen_target_ptr_bits(i64 %ctx201), !dbg !308
  %call203 = call i64 @i64_to_typed_ret(i64 %builder172, i64 %call166, i64 %call150, i64 %ty_i1176, i64 %ty_i8180, i64 %ty_i16184, i64 %ty_i32188, i64 %ty_i64192, i64 %ty_f64196, i64 %ty_ptr200, i64 %call202), !dbg !308
  store i64 %call203, ptr %typed_zero, align 8, !dbg !308, !tbaa !5
    #dbg_declare(ptr %typed_zero, !275, !DIExpression(), !309)
  %actual_ret_is_ptr204 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !308, !tbaa !5
  %and.l205 = trunc i64 %actual_ret_is_ptr204 to i1, !dbg !308
  br i1 %and.l205, label %and.rhs206, label %and.merge207, !dbg !308

merge156:                                         ; preds = %merge216, %then154
  %ifval233 = phi i64 [ %call163, %then154 ], [ %call232, %merge216 ], !dbg !310
  br label %merge149, !dbg !310

and.rhs206:                                       ; preds = %else155
  %typed_zero208 = load i64, ptr %typed_zero, align 8, !dbg !308, !tbaa !5
  %eq209 = icmp eq i64 %typed_zero208, %call166, !dbg !308
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !308
  %and.r211 = trunc i64 %eq.i64210 to i1, !dbg !308
  br label %and.merge207, !dbg !308

and.merge207:                                     ; preds = %and.rhs206, %else155
  %and212 = phi i64 [ 0, %else155 ], [ %eq.i64210, %and.rhs206 ], !dbg !308
  %cond213 = trunc i64 %and212 to i1, !dbg !308
  br i1 %cond213, label %then214, label %else215, !dbg !308

then214:                                          ; preds = %and.merge207
  %ctx217 = load i64, ptr %ctx, align 8, !dbg !310, !tbaa !5
  %s.ptr218 = inttoptr i64 %ctx217 to ptr, !dbg !310
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr218, i32 0, i32 2, !dbg !310
  %builder220 = load i64, ptr %field219, align 8, !dbg !310
  %ctx221 = load i64, ptr %ctx, align 8, !dbg !310, !tbaa !5
  %s.ptr222 = inttoptr i64 %ctx221 to ptr, !dbg !310
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 13, !dbg !310
  %ty_ptr224 = load i64, ptr %field223, align 8, !dbg !310
  %call225 = call i64 @LLVMBuildIntToPtr(i64 %builder220, i64 %call166, i64 %ty_ptr224, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !310
  store i64 %call225, ptr %typed_zero, align 8, !dbg !310, !tbaa !5
  br label %merge216, !dbg !310

else215:                                          ; preds = %and.merge207
  br label %merge216, !dbg !310

merge216:                                         ; preds = %else215, %then214
  %ifval226 = phi i64 [ %call225, %then214 ], [ 0, %else215 ], !dbg !310
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !310, !tbaa !5
  %s.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !310
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 2, !dbg !310
  %builder230 = load i64, ptr %field229, align 8, !dbg !310
  %typed_zero231 = load i64, ptr %typed_zero, align 8, !dbg !310, !tbaa !5
  %call232 = call i64 @LLVMBuildRet(i64 %builder230, i64 %typed_zero231), !dbg !310
  br label %merge156, !dbg !310
}

declare i64 @codegen_expr(i64, i64)

declare i64 @codegen_for(i64, i64)

declare i64 @codegen_break(i64)

declare i64 @codegen_continue(i64)

declare i64 @codegen_defer_call(i64, i64, i64)

declare i64 @Option.Some()

declare i64 @str_eq(i64, i64)

declare i64 @Option.None()

define i64 @detect_expr_type(i64 %0, i64 %1) !dbg !311 {
entry:
  %ctx = alloca i64, align 8, !dbg !331
  store i64 %0, ptr %ctx, align 8, !dbg !331
  %expr = alloca i64, align 8, !dbg !331
  store i64 %1, ptr %expr, align 8, !dbg !331
  %expr1 = load i64, ptr %expr, align 8, !dbg !335, !tbaa !5
  %call = call i64 @detect_struct_type(i64 %expr1), !dbg !335
  %st = alloca i64, align 8, !dbg !335
  store i64 %call, ptr %st, align 8, !dbg !335
    #dbg_declare(ptr %st, !313, !DIExpression(), !336)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !335
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !335
  %strne = zext i1 %strne.cmp to i64, !dbg !335
  %cond = trunc i64 %strne to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  ret i64 %call, !dbg !337

else:                                             ; preds = %entry
  br label %merge, !dbg !337

merge:                                            ; preds = %else
  %expr2 = load i64, ptr %expr, align 8, !dbg !337, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !337
  store i64 0, ptr %match.res, align 8, !dbg !337
  %tag = and i64 %expr2, 255, !dbg !337
  %match.cmp = icmp eq i64 %tag, 3, !dbg !337
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !337

match.end:                                        ; preds = %match.arm239, %merge193, %match.end171, %merge120, %match.end42, %merge34, %merge20
  %match.val240 = load i64, ptr %match.res, align 8, !dbg !338
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !339

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %expr2, 8, !dbg !337
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !340

match.next:                                       ; preds = %merge
  %match.cmp4 = icmp eq i64 %tag, 2, !dbg !340
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !340

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %expr2, 8, !dbg !340
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !341

match.next5:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 0, !dbg !341
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !341

match.arm7:                                       ; preds = %match.next5
  %payload10 = ashr i64 %expr2, 8, !dbg !341
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !342, !tbaa !5
  %call12 = call i64 @IdentExpr.__field_get_name(i64 %payload10), !dbg !342
  %call13 = call i64 @lookup_sym_type(i64 %ctx11, i64 %call12), !dbg !342
  %t = alloca i64, align 8, !dbg !342
  store i64 %call13, ptr %t, align 8, !dbg !342
    #dbg_declare(ptr %t, !314, !DIExpression(), !343)
  %streq14 = call i64 @str_eq(i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !342
  %strne.cmp15 = icmp eq i64 %streq14, 0, !dbg !342
  %strne16 = zext i1 %strne.cmp15 to i64, !dbg !342
  %cond17 = trunc i64 %strne16 to i1, !dbg !342
  br i1 %cond17, label %then18, label %else19, !dbg !342

match.next9:                                      ; preds = %match.next5
  %match.cmp22 = icmp eq i64 %tag, 8, !dbg !344
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !344

then18:                                           ; preds = %match.arm7
  ret i64 %call13, !dbg !344

else19:                                           ; preds = %match.arm7
  br label %merge20, !dbg !344

merge20:                                          ; preds = %else19
  store i64 0, ptr %match.res, align 8, !dbg !344
  br label %match.end, !dbg !344

match.arm21:                                      ; preds = %match.next9
  %payload24 = ashr i64 %expr2, 8, !dbg !344
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !345, !tbaa !5
  %expr26 = load i64, ptr %expr, align 8, !dbg !345, !tbaa !5
  %call27 = call i64 @infer_field_expr_type(i64 %ctx25, i64 %expr26), !dbg !345
  %ft = alloca i64, align 8, !dbg !345
  store i64 %call27, ptr %ft, align 8, !dbg !345
    #dbg_declare(ptr %ft, !315, !DIExpression(), !346)
  %streq28 = call i64 @str_eq(i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !345
  %strne.cmp29 = icmp eq i64 %streq28, 0, !dbg !345
  %strne30 = zext i1 %strne.cmp29 to i64, !dbg !345
  %cond31 = trunc i64 %strne30 to i1, !dbg !345
  br i1 %cond31, label %then32, label %else33, !dbg !345

match.next23:                                     ; preds = %match.next9
  %match.cmp36 = icmp eq i64 %tag, 7, !dbg !347
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !347

then32:                                           ; preds = %match.arm21
  ret i64 %call27, !dbg !347

else33:                                           ; preds = %match.arm21
  br label %merge34, !dbg !347

merge34:                                          ; preds = %else33
  store i64 0, ptr %match.res, align 8, !dbg !347
  br label %match.end, !dbg !347

match.arm35:                                      ; preds = %match.next23
  %payload38 = ashr i64 %expr2, 8, !dbg !347
  %call39 = call i64 @CallExpr.__field_get_func(i64 %payload38), !dbg !348
  %callee = alloca i64, align 8, !dbg !348
  store i64 %call39, ptr %callee, align 8, !dbg !348
    #dbg_declare(ptr %callee, !316, !DIExpression(), !349)
  %match.res40 = alloca i64, align 8, !dbg !348
  store i64 0, ptr %match.res40, align 8, !dbg !348
  %tag41 = and i64 %call39, 255, !dbg !348
  %match.cmp44 = icmp eq i64 %tag41, 0, !dbg !348
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !348

match.next37:                                     ; preds = %match.next23
  %match.cmp100 = icmp eq i64 %tag, 9, !dbg !350
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !350

match.end42:                                      ; preds = %match.arm97, %merge96, %merge56
  %match.val98 = load i64, ptr %match.res40, align 8, !dbg !350
  store i64 %match.val98, ptr %match.res, align 8, !dbg !350
  br label %match.end, !dbg !350

match.arm43:                                      ; preds = %match.arm35
  %payload46 = ashr i64 %call39, 8, !dbg !348
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !351, !tbaa !5
  %call48 = call i64 @IdentExpr.__field_get_name(i64 %payload46), !dbg !351
  %call49 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx47, i64 %call48), !dbg !351
  %ret = alloca i64, align 8, !dbg !351
  store i64 %call49, ptr %ret, align 8, !dbg !351
    #dbg_declare(ptr %ret, !317, !DIExpression(), !352)
  %streq50 = call i64 @str_eq(i64 %call49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !351
  %strne.cmp51 = icmp eq i64 %streq50, 0, !dbg !351
  %strne52 = zext i1 %strne.cmp51 to i64, !dbg !351
  %cond53 = trunc i64 %strne52 to i1, !dbg !351
  br i1 %cond53, label %then54, label %else55, !dbg !351

match.next45:                                     ; preds = %match.arm35
  %match.cmp58 = icmp eq i64 %tag41, 8, !dbg !353
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !353

then54:                                           ; preds = %match.arm43
  ret i64 %call49, !dbg !353

else55:                                           ; preds = %match.arm43
  br label %merge56, !dbg !353

merge56:                                          ; preds = %else55
  store i64 0, ptr %match.res40, align 8, !dbg !353
  br label %match.end42, !dbg !353

match.arm57:                                      ; preds = %match.next45
  %payload60 = ashr i64 %call39, 8, !dbg !353
  %call61 = call i64 @FieldExpr.__field_get_field(i64 %payload60), !dbg !354
  %field_name = alloca i64, align 8, !dbg !354
  store i64 %call61, ptr %field_name, align 8, !dbg !354
    #dbg_declare(ptr %field_name, !318, !DIExpression(), !355)
  %call62 = call i64 @FieldExpr.__field_get_x(i64 %payload60), !dbg !356
  %x = alloca i64, align 8, !dbg !356
  store i64 %call62, ptr %x, align 8, !dbg !356
    #dbg_declare(ptr %x, !319, !DIExpression(), !357)
  %match.res63 = alloca i64, align 8, !dbg !356
  store i64 0, ptr %match.res63, align 8, !dbg !356
  %tag64 = and i64 %call62, 255, !dbg !356
  %match.cmp67 = icmp eq i64 %tag64, 0, !dbg !356
  br i1 %match.cmp67, label %match.arm66, label %match.next68, !dbg !356

match.next59:                                     ; preds = %match.next45
  br label %match.arm97, !dbg !350

match.end65:                                      ; preds = %match.arm91, %merge79
  %match.val = load i64, ptr %match.res63, align 8, !dbg !358
  %call92 = call i64 @is_string_method(i64 %call61), !dbg !358
  %cond93 = trunc i64 %call92 to i1, !dbg !358
  br i1 %cond93, label %then94, label %else95, !dbg !358

match.arm66:                                      ; preds = %match.arm57
  %payload69 = ashr i64 %call62, 8, !dbg !356
  %call70 = call i64 @IdentExpr.__field_get_name(i64 %payload69), !dbg !359
  %obj_name = alloca i64, align 8, !dbg !359
  store i64 %call70, ptr %obj_name, align 8, !dbg !359
    #dbg_declare(ptr %obj_name, !320, !DIExpression(), !360)
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !361, !tbaa !5
  %call72 = call i64 @lookup_sym_type(i64 %ctx71, i64 %call70), !dbg !361
  %obj_type = alloca i64, align 8, !dbg !361
  store i64 %call72, ptr %obj_type, align 8, !dbg !361
    #dbg_declare(ptr %obj_type, !321, !DIExpression(), !362)
  %streq73 = call i64 @str_eq(i64 %call72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !361
  %strne.cmp74 = icmp eq i64 %streq73, 0, !dbg !361
  %strne75 = zext i1 %strne.cmp74 to i64, !dbg !361
  %cond76 = trunc i64 %strne75 to i1, !dbg !361
  br i1 %cond76, label %then77, label %else78, !dbg !361

match.next68:                                     ; preds = %match.arm57
  br label %match.arm91, !dbg !358

then77:                                           ; preds = %match.arm66
  %call80 = call i64 @vela_str_concat3(i64 %call72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 %call61), !dbg !363
  %mangled = alloca i64, align 8, !dbg !363
  store i64 %call80, ptr %mangled, align 8, !dbg !363
    #dbg_declare(ptr %mangled, !322, !DIExpression(), !364)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !365, !tbaa !5
  %call82 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx81, i64 %call80), !dbg !365
  %ret83 = alloca i64, align 8, !dbg !365
  store i64 %call82, ptr %ret83, align 8, !dbg !365
    #dbg_declare(ptr %ret83, !323, !DIExpression(), !366)
  %streq84 = call i64 @str_eq(i64 %call82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !365
  %strne.cmp85 = icmp eq i64 %streq84, 0, !dbg !365
  %strne86 = zext i1 %strne.cmp85 to i64, !dbg !365
  %cond87 = trunc i64 %strne86 to i1, !dbg !365
  br i1 %cond87, label %then88, label %else89, !dbg !365

else78:                                           ; preds = %match.arm66
  br label %merge79, !dbg !358

merge79:                                          ; preds = %else78, %merge90
  %ifval = phi i64 [ 0, %merge90 ], [ 0, %else78 ], !dbg !358
  store i64 %ifval, ptr %match.res63, align 8, !dbg !358
  br label %match.end65, !dbg !358

then88:                                           ; preds = %then77
  ret i64 %call82, !dbg !358

else89:                                           ; preds = %then77
  br label %merge90, !dbg !358

merge90:                                          ; preds = %else89
  br label %merge79, !dbg !358

match.arm91:                                      ; preds = %match.next68
  br label %match.end65, !dbg !358

then94:                                           ; preds = %match.end65
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !350

else95:                                           ; preds = %match.end65
  br label %merge96, !dbg !350

merge96:                                          ; preds = %else95
  store i64 0, ptr %match.res40, align 8, !dbg !350
  br label %match.end42, !dbg !350

match.arm97:                                      ; preds = %match.next59
  br label %match.end42, !dbg !350

match.arm99:                                      ; preds = %match.next37
  %payload102 = ashr i64 %expr2, 8, !dbg !350
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !367, !tbaa !5
  %call104 = call i64 @infer_index_elem_type(i64 %ctx103, i64 %payload102), !dbg !367
  %elem = alloca i64, align 8, !dbg !367
  store i64 %call104, ptr %elem, align 8, !dbg !367
    #dbg_declare(ptr %elem, !324, !DIExpression(), !368)
  %streq105 = call i64 @str_eq(i64 %call104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !367
  %strne.cmp106 = icmp eq i64 %streq105, 0, !dbg !367
  %strne107 = zext i1 %strne.cmp106 to i64, !dbg !367
  %cond108 = trunc i64 %strne107 to i1, !dbg !367
  br i1 %cond108, label %then109, label %else110, !dbg !367

match.next101:                                    ; preds = %match.next37
  %match.cmp165 = icmp eq i64 %tag, 25, !dbg !369
  br i1 %match.cmp165, label %match.arm164, label %match.next166, !dbg !369

then109:                                          ; preds = %match.arm99
  ret i64 %call104, !dbg !370

else110:                                          ; preds = %match.arm99
  br label %merge111, !dbg !370

merge111:                                         ; preds = %else110
  %call112 = call i64 @IndexExpr.__field_get_x(i64 %payload102), !dbg !371
  %x113 = alloca i64, align 8, !dbg !371
  store i64 %call112, ptr %x113, align 8, !dbg !371
    #dbg_declare(ptr %x113, !325, !DIExpression(), !372)
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !373, !tbaa !5
  %call115 = call i64 @detect_expr_type(i64 %ctx114, i64 %call112), !dbg !373
  %xt = alloca i64, align 8, !dbg !373
  store i64 %call115, ptr %xt, align 8, !dbg !373
    #dbg_declare(ptr %xt, !326, !DIExpression(), !374)
  %call116 = call i64 @strlen(i64 %call115), !dbg !375
  %n = alloca i64, align 8, !dbg !375
  store i64 %call116, ptr %n, align 8, !dbg !375
    #dbg_declare(ptr %n, !327, !DIExpression(), !376)
  %ge = icmp sge i64 %call116, 7, !dbg !375
  %ge.i64 = zext i1 %ge to i64, !dbg !375
  %cond117 = trunc i64 %ge.i64 to i1, !dbg !375
  br i1 %cond117, label %then118, label %else119, !dbg !375

then118:                                          ; preds = %merge111
  %call121 = call i64 @byte_at(i64 %call115, i64 0), !dbg !375
  %eq = icmp eq i64 %call121, 76, !dbg !375
  %eq.i64 = zext i1 %eq to i64, !dbg !375
  %and.l = trunc i64 %eq.i64 to i1, !dbg !375
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !375

else119:                                          ; preds = %merge111
  br label %merge120, !dbg !369

merge120:                                         ; preds = %else119, %merge160
  %ifval163 = phi i64 [ 0, %merge160 ], [ 0, %else119 ], !dbg !369
  store i64 %ifval163, ptr %match.res, align 8, !dbg !369
  br label %match.end, !dbg !369

and.rhs:                                          ; preds = %then118
  %call122 = call i64 @byte_at(i64 %call115, i64 1), !dbg !375
  %eq123 = icmp eq i64 %call122, 105, !dbg !375
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !375
  %and.r = trunc i64 %eq.i64124 to i1, !dbg !375
  br label %and.merge, !dbg !375

and.merge:                                        ; preds = %and.rhs, %then118
  %and = phi i64 [ 0, %then118 ], [ %eq.i64124, %and.rhs ], !dbg !375
  %and.l125 = trunc i64 %and to i1, !dbg !375
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !375

and.rhs126:                                       ; preds = %and.merge
  %call128 = call i64 @byte_at(i64 %call115, i64 2), !dbg !375
  %eq129 = icmp eq i64 %call128, 115, !dbg !375
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !375
  %and.r131 = trunc i64 %eq.i64130 to i1, !dbg !375
  br label %and.merge127, !dbg !375

and.merge127:                                     ; preds = %and.rhs126, %and.merge
  %and132 = phi i64 [ 0, %and.merge ], [ %eq.i64130, %and.rhs126 ], !dbg !375
  %and.l133 = trunc i64 %and132 to i1, !dbg !375
  br i1 %and.l133, label %and.rhs134, label %and.merge135, !dbg !375

and.rhs134:                                       ; preds = %and.merge127
  %call136 = call i64 @byte_at(i64 %call115, i64 3), !dbg !375
  %eq137 = icmp eq i64 %call136, 116, !dbg !375
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !375
  %and.r139 = trunc i64 %eq.i64138 to i1, !dbg !375
  br label %and.merge135, !dbg !375

and.merge135:                                     ; preds = %and.rhs134, %and.merge127
  %and140 = phi i64 [ 0, %and.merge127 ], [ %eq.i64138, %and.rhs134 ], !dbg !375
  %and.l141 = trunc i64 %and140 to i1, !dbg !375
  br i1 %and.l141, label %and.rhs142, label %and.merge143, !dbg !375

and.rhs142:                                       ; preds = %and.merge135
  %call144 = call i64 @byte_at(i64 %call115, i64 4), !dbg !375
  %eq145 = icmp eq i64 %call144, 60, !dbg !375
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !375
  %and.r147 = trunc i64 %eq.i64146 to i1, !dbg !375
  br label %and.merge143, !dbg !375

and.merge143:                                     ; preds = %and.rhs142, %and.merge135
  %and148 = phi i64 [ 0, %and.merge135 ], [ %eq.i64146, %and.rhs142 ], !dbg !375
  %and.l149 = trunc i64 %and148 to i1, !dbg !375
  br i1 %and.l149, label %and.rhs150, label %and.merge151, !dbg !375

and.rhs150:                                       ; preds = %and.merge143
  %sub = sub i64 %call116, 1, !dbg !375
  %call152 = call i64 @byte_at(i64 %call115, i64 %sub), !dbg !375
  %eq153 = icmp eq i64 %call152, 62, !dbg !375
  %eq.i64154 = zext i1 %eq153 to i64, !dbg !375
  %and.r155 = trunc i64 %eq.i64154 to i1, !dbg !375
  br label %and.merge151, !dbg !375

and.merge151:                                     ; preds = %and.rhs150, %and.merge143
  %and156 = phi i64 [ 0, %and.merge143 ], [ %eq.i64154, %and.rhs150 ], !dbg !375
  %cond157 = trunc i64 %and156 to i1, !dbg !375
  br i1 %cond157, label %then158, label %else159, !dbg !375

then158:                                          ; preds = %and.merge151
  %sub161 = sub i64 %call116, 1, !dbg !369
  %call162 = call i64 @slice(i64 %call115, i64 5, i64 %sub161), !dbg !369
  ret i64 %call162, !dbg !369

else159:                                          ; preds = %and.merge151
  br label %merge160, !dbg !369

merge160:                                         ; preds = %else159
  br label %merge120, !dbg !369

match.arm164:                                     ; preds = %match.next101
  %payload167 = ashr i64 %expr2, 8, !dbg !369
  %call168 = call i64 @CastExpr.__field_get_target_type(i64 %payload167), !dbg !377
  %target = alloca i64, align 8, !dbg !377
  store i64 %call168, ptr %target, align 8, !dbg !377
    #dbg_declare(ptr %target, !328, !DIExpression(), !378)
  %match.res169 = alloca i64, align 8, !dbg !377
  store i64 0, ptr %match.res169, align 8, !dbg !377
  %tag170 = and i64 %call168, 255, !dbg !377
  %match.cmp173 = icmp eq i64 %tag170, 3, !dbg !377
  br i1 %match.cmp173, label %match.arm172, label %match.next174, !dbg !377

match.next166:                                    ; preds = %match.next101
  %match.cmp184 = icmp eq i64 %tag, 5, !dbg !379
  br i1 %match.cmp184, label %match.arm183, label %match.next185, !dbg !379

match.end171:                                     ; preds = %match.arm181
  %match.val182 = load i64, ptr %match.res169, align 8, !dbg !379
  store i64 %match.val182, ptr %match.res, align 8, !dbg !379
  br label %match.end, !dbg !379

match.arm172:                                     ; preds = %match.arm164
  %payload175 = ashr i64 %call168, 8, !dbg !377
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !380

match.next174:                                    ; preds = %match.arm164
  %match.cmp177 = icmp eq i64 %tag170, 0, !dbg !380
  br i1 %match.cmp177, label %match.arm176, label %match.next178, !dbg !380

match.arm176:                                     ; preds = %match.next174
  %payload179 = ashr i64 %call168, 8, !dbg !380
  %call180 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload179), !dbg !379
  ret i64 %call180, !dbg !379

match.next178:                                    ; preds = %match.next174
  br label %match.arm181, !dbg !379

match.arm181:                                     ; preds = %match.next178
  br label %match.end171, !dbg !379

match.arm183:                                     ; preds = %match.next166
  %payload186 = ashr i64 %expr2, 8, !dbg !379
  %call187 = call i64 @BinaryExpr.__field_get_op(i64 %payload186), !dbg !379
  %eq188 = icmp eq i64 %call187, 73, !dbg !379
  %eq.i64189 = zext i1 %eq188 to i64, !dbg !379
  %cond190 = trunc i64 %eq.i64189 to i1, !dbg !379
  br i1 %cond190, label %then191, label %else192, !dbg !379

match.next185:                                    ; preds = %match.next166
  br label %match.arm239, !dbg !338

then191:                                          ; preds = %match.arm183
  %call194 = call i64 @BinaryExpr.__field_get_left(i64 %payload186), !dbg !381
  %left = alloca i64, align 8, !dbg !381
  store i64 %call194, ptr %left, align 8, !dbg !381
    #dbg_declare(ptr %left, !329, !DIExpression(), !382)
  %match.res195 = alloca i64, align 8, !dbg !381
  store i64 0, ptr %match.res195, align 8, !dbg !381
  %tag196 = and i64 %call194, 255, !dbg !381
  %match.cmp199 = icmp eq i64 %tag196, 3, !dbg !381
  br i1 %match.cmp199, label %match.arm198, label %match.next200, !dbg !381

else192:                                          ; preds = %match.arm183
  br label %merge193, !dbg !338

merge193:                                         ; preds = %else192, %match.end219
  %ifval238 = phi i64 [ %match.val237, %match.end219 ], [ 0, %else192 ], !dbg !338
  store i64 %ifval238, ptr %match.res, align 8, !dbg !338
  br label %match.end, !dbg !338

match.end197:                                     ; preds = %match.arm214, %merge213
  %match.val215 = load i64, ptr %match.res195, align 8, !dbg !383
  %call216 = call i64 @BinaryExpr.__field_get_right(i64 %payload186), !dbg !384
  %right = alloca i64, align 8, !dbg !384
  store i64 %call216, ptr %right, align 8, !dbg !384
    #dbg_declare(ptr %right, !330, !DIExpression(), !385)
  %match.res217 = alloca i64, align 8, !dbg !384
  store i64 0, ptr %match.res217, align 8, !dbg !384
  %tag218 = and i64 %call216, 255, !dbg !384
  %match.cmp221 = icmp eq i64 %tag218, 3, !dbg !384
  br i1 %match.cmp221, label %match.arm220, label %match.next222, !dbg !384

match.arm198:                                     ; preds = %then191
  %payload201 = ashr i64 %call194, 8, !dbg !381
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !386

match.next200:                                    ; preds = %then191
  %match.cmp203 = icmp eq i64 %tag196, 0, !dbg !386
  br i1 %match.cmp203, label %match.arm202, label %match.next204, !dbg !386

match.arm202:                                     ; preds = %match.next200
  %payload205 = ashr i64 %call194, 8, !dbg !386
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !386, !tbaa !5
  %call207 = call i64 @IdentExpr.__field_get_name(i64 %payload205), !dbg !386
  %call208 = call i64 @lookup_sym_type(i64 %ctx206, i64 %call207), !dbg !386
  %streq209 = call i64 @str_eq(i64 %call208, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !386
  %cond210 = trunc i64 %streq209 to i1, !dbg !386
  br i1 %cond210, label %then211, label %else212, !dbg !386

match.next204:                                    ; preds = %match.next200
  br label %match.arm214, !dbg !383

then211:                                          ; preds = %match.arm202
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !383

else212:                                          ; preds = %match.arm202
  br label %merge213, !dbg !383

merge213:                                         ; preds = %else212
  store i64 0, ptr %match.res195, align 8, !dbg !383
  br label %match.end197, !dbg !383

match.arm214:                                     ; preds = %match.next204
  br label %match.end197, !dbg !383

match.end219:                                     ; preds = %match.arm236, %merge235
  %match.val237 = load i64, ptr %match.res217, align 8, !dbg !338
  br label %merge193, !dbg !338

match.arm220:                                     ; preds = %match.end197
  %payload223 = ashr i64 %call216, 8, !dbg !384
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !387

match.next222:                                    ; preds = %match.end197
  %match.cmp225 = icmp eq i64 %tag218, 0, !dbg !387
  br i1 %match.cmp225, label %match.arm224, label %match.next226, !dbg !387

match.arm224:                                     ; preds = %match.next222
  %payload227 = ashr i64 %call216, 8, !dbg !387
  %ctx228 = load i64, ptr %ctx, align 8, !dbg !387, !tbaa !5
  %call229 = call i64 @IdentExpr.__field_get_name(i64 %payload227), !dbg !387
  %call230 = call i64 @lookup_sym_type(i64 %ctx228, i64 %call229), !dbg !387
  %streq231 = call i64 @str_eq(i64 %call230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !387
  %cond232 = trunc i64 %streq231 to i1, !dbg !387
  br i1 %cond232, label %then233, label %else234, !dbg !387

match.next226:                                    ; preds = %match.next222
  br label %match.arm236, !dbg !338

then233:                                          ; preds = %match.arm224
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !338

else234:                                          ; preds = %match.arm224
  br label %merge235, !dbg !338

merge235:                                         ; preds = %else234
  store i64 0, ptr %match.res217, align 8, !dbg !338
  br label %match.end219, !dbg !338

match.arm236:                                     ; preds = %match.next226
  br label %match.end219, !dbg !338

match.arm239:                                     ; preds = %match.next185
  br label %match.end, !dbg !338
}

define i64 @extract_type_annotation(i64 %0) !dbg !388 {
entry:
  %te_opt = alloca i64, align 8, !dbg !389
  store i64 %0, ptr %te_opt, align 8, !dbg !389
  %te_opt1 = load i64, ptr %te_opt, align 8, !dbg !389, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !389
  store i64 0, ptr %match.res, align 8, !dbg !389
  %tag = and i64 %te_opt1, 255, !dbg !389
  %tag.val = call i64 @Option.Some(), !dbg !389
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !389
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !389

match.end:                                        ; preds = %match.next, %match.end4
  %match.val24 = load i64, ptr %match.res, align 8, !dbg !397
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !398

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te_opt1, 8, !dbg !389
  %match.res2 = alloca i64, align 8, !dbg !389
  store i64 0, ptr %match.res2, align 8, !dbg !389
  %tag3 = and i64 %payload, 255, !dbg !389
  %match.cmp6 = icmp eq i64 %tag3, 0, !dbg !389
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !389

match.next:                                       ; preds = %entry
  %tag.val22 = call i64 @Option.None(), !dbg !399
  %match.cmp23 = icmp eq i64 %tag, %tag.val22, !dbg !399
  br i1 %match.cmp23, label %match.arm21, label %match.end, !dbg !399

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !399
  store i64 %match.val, ptr %match.res, align 8, !dbg !399
  br label %match.end, !dbg !399

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %payload, 8, !dbg !389
  %s.ptr = inttoptr i64 %payload8 to ptr, !dbg !400
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !400
  %name = load i64, ptr %field, align 8, !dbg !400
  ret i64 %name, !dbg !400

match.next7:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag3, 2, !dbg !400
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !400

match.arm9:                                       ; preds = %match.next7
  %payload12 = ashr i64 %payload, 8, !dbg !400
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !401

match.next11:                                     ; preds = %match.next7
  %match.cmp14 = icmp eq i64 %tag3, 1, !dbg !401
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !401

match.arm13:                                      ; preds = %match.next11
  %payload16 = ashr i64 %payload, 8, !dbg !401
  %s.ptr17 = inttoptr i64 %payload16 to ptr, !dbg !402
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !402
  %name19 = load i64, ptr %field18, align 8, !dbg !402
  ret i64 %name19, !dbg !402

match.next15:                                     ; preds = %match.next11
  br label %match.arm20, !dbg !402

match.arm20:                                      ; preds = %match.next15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !399

match.arm21:                                      ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !397
}

define i64 @is_map_new_call(i64 %0) !dbg !403 {
entry:
  %e = alloca i64, align 8, !dbg !398
  store i64 %0, ptr %e, align 8, !dbg !398
  %e1 = load i64, ptr %e, align 8, !dbg !398, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !398
  store i64 0, ptr %match.res, align 8, !dbg !398
  %tag = and i64 %e1, 255, !dbg !398
  %match.cmp = icmp eq i64 %tag, 7, !dbg !398
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !398

match.end:                                        ; No predecessors!
  %match.val25 = load i64, ptr %match.res, align 8, !dbg !409
  ret i64 0, !dbg !410

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !398
  %call = call i64 @CallExpr.__field_get_func(i64 %payload), !dbg !411
  %func = alloca i64, align 8, !dbg !411
  store i64 %call, ptr %func, align 8, !dbg !411
    #dbg_declare(ptr %func, !405, !DIExpression(), !412)
  %match.res2 = alloca i64, align 8, !dbg !411
  store i64 0, ptr %match.res2, align 8, !dbg !411
  %tag3 = and i64 %call, 255, !dbg !411
  %match.cmp6 = icmp eq i64 %tag3, 8, !dbg !411
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !411

match.next:                                       ; preds = %entry
  br label %match.arm24, !dbg !413

match.end4:                                       ; No predecessors!
  %match.val23 = load i64, ptr %match.res2, align 8, !dbg !414
  ret i64 0, !dbg !413

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %call, 8, !dbg !411
  %call9 = call i64 @FieldExpr.__field_get_field(i64 %payload8), !dbg !415
  %field_name = alloca i64, align 8, !dbg !415
  store i64 %call9, ptr %field_name, align 8, !dbg !415
    #dbg_declare(ptr %field_name, !406, !DIExpression(), !416)
  %call10 = call i64 @__expr_str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !415
  %not.cmp = icmp eq i64 %call10, 0, !dbg !415
  %not = zext i1 %not.cmp to i64, !dbg !415
  %cond = trunc i64 %not to i1, !dbg !415
  br i1 %cond, label %then, label %else, !dbg !415

match.next7:                                      ; preds = %match.arm
  br label %match.arm22, !dbg !417

then:                                             ; preds = %match.arm5
  ret i64 0, !dbg !418

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !418

merge:                                            ; preds = %else
  %call11 = call i64 @FieldExpr.__field_get_x(i64 %payload8), !dbg !419
  %x = alloca i64, align 8, !dbg !419
  store i64 %call11, ptr %x, align 8, !dbg !419
    #dbg_declare(ptr %x, !407, !DIExpression(), !420)
  %match.res12 = alloca i64, align 8, !dbg !419
  store i64 0, ptr %match.res12, align 8, !dbg !419
  %tag13 = and i64 %call11, 255, !dbg !419
  %match.cmp16 = icmp eq i64 %tag13, 0, !dbg !419
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !419

match.end14:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res12, align 8, !dbg !421
  ret i64 0, !dbg !417

match.arm15:                                      ; preds = %merge
  %payload18 = ashr i64 %call11, 8, !dbg !419
  %call19 = call i64 @IdentExpr.__field_get_name(i64 %payload18), !dbg !422
  %name = alloca i64, align 8, !dbg !422
  store i64 %call19, ptr %name, align 8, !dbg !422
    #dbg_declare(ptr %name, !408, !DIExpression(), !423)
  %call20 = call i64 @__expr_str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !424
  ret i64 %call20, !dbg !424

match.next17:                                     ; preds = %merge
  br label %match.arm21, !dbg !424

match.arm21:                                      ; preds = %match.next17
  ret i64 0, !dbg !421

match.arm22:                                      ; preds = %match.next7
  ret i64 0, !dbg !414

match.arm24:                                      ; preds = %match.next
  ret i64 0, !dbg !409
}

define internal i64 @apply_compound_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !425 {
entry:
  %ctx = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %ctx, align 8, !dbg !117
  %op = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %op, align 8, !dbg !117
  %lhs = alloca i64, align 8, !dbg !117
  store i64 %2, ptr %lhs, align 8, !dbg !117
  %rhs = alloca i64, align 8, !dbg !117
  store i64 %3, ptr %rhs, align 8, !dbg !117
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !430, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !430
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !430
  %builder = load i64, ptr %field, align 8, !dbg !430
  %b = alloca i64, align 8, !dbg !430
  store i64 %builder, ptr %b, align 8, !dbg !430
    #dbg_declare(ptr %b, !427, !DIExpression(), !431)
  %l = alloca i64, align 8, !dbg !432
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !432, !tbaa !5
  store i64 %lhs2, ptr %l, align 8, !dbg !432, !tbaa !5
    #dbg_declare(ptr %l, !428, !DIExpression(), !433)
  %l3 = load i64, ptr %l, align 8, !dbg !432, !tbaa !5
  %call = call i64 @LLVMTypeOf(i64 %l3), !dbg !432
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !432, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !432
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 13, !dbg !432
  %ty_ptr = load i64, ptr %field6, align 8, !dbg !432
  %eq = icmp eq i64 %call, %ty_ptr, !dbg !432
  %eq.i64 = zext i1 %eq to i64, !dbg !432
  %cond = trunc i64 %eq.i64 to i1, !dbg !432
  br i1 %cond, label %then, label %else, !dbg !432

then:                                             ; preds = %entry
  %l7 = load i64, ptr %l, align 8, !dbg !434, !tbaa !5
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !5
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !434
  %call10 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %l7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !434
  store i64 %call10, ptr %l, align 8, !dbg !434, !tbaa !5
  br label %merge, !dbg !434

else:                                             ; preds = %entry
  br label %merge, !dbg !434

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !434
  %r = alloca i64, align 8, !dbg !435
  %rhs11 = load i64, ptr %rhs, align 8, !dbg !435, !tbaa !5
  store i64 %rhs11, ptr %r, align 8, !dbg !435, !tbaa !5
    #dbg_declare(ptr %r, !429, !DIExpression(), !436)
  %r12 = load i64, ptr %r, align 8, !dbg !435, !tbaa !5
  %call13 = call i64 @LLVMTypeOf(i64 %r12), !dbg !435
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !435, !tbaa !5
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !435
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 13, !dbg !435
  %ty_ptr17 = load i64, ptr %field16, align 8, !dbg !435
  %eq18 = icmp eq i64 %call13, %ty_ptr17, !dbg !435
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !435
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !435
  br i1 %cond20, label %then21, label %else22, !dbg !435

then21:                                           ; preds = %merge
  %r24 = load i64, ptr %r, align 8, !dbg !437, !tbaa !5
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !437, !tbaa !5
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !437
  %call27 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %r24, i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !437
  store i64 %call27, ptr %r, align 8, !dbg !437, !tbaa !5
  br label %merge23, !dbg !437

else22:                                           ; preds = %merge
  br label %merge23, !dbg !437

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ %call27, %then21 ], [ 0, %else22 ], !dbg !437
  %op29 = load i64, ptr %op, align 8, !dbg !437, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !437
  store i64 0, ptr %match.res, align 8, !dbg !437
  %tag = and i64 %op29, 255, !dbg !437
  %match.cmp = icmp eq i64 %tag, 84, !dbg !437
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !437

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !438
  %r89 = load i64, ptr %r, align 8, !dbg !439, !tbaa !5
  ret i64 %r89, !dbg !439

match.arm:                                        ; preds = %merge23
  %l30 = load i64, ptr %l, align 8, !dbg !440, !tbaa !5
  %r31 = load i64, ptr %r, align 8, !dbg !440, !tbaa !5
  %call32 = call i64 @LLVMBuildAdd(i64 %builder, i64 %l30, i64 %r31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !440
  ret i64 %call32, !dbg !440

match.next:                                       ; preds = %merge23
  %match.cmp34 = icmp eq i64 %tag, 85, !dbg !440
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !440

match.arm33:                                      ; preds = %match.next
  %l36 = load i64, ptr %l, align 8, !dbg !441, !tbaa !5
  %r37 = load i64, ptr %r, align 8, !dbg !441, !tbaa !5
  %call38 = call i64 @LLVMBuildSub(i64 %builder, i64 %l36, i64 %r37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !441
  ret i64 %call38, !dbg !441

match.next35:                                     ; preds = %match.next
  %match.cmp40 = icmp eq i64 %tag, 86, !dbg !441
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !441

match.arm39:                                      ; preds = %match.next35
  %l42 = load i64, ptr %l, align 8, !dbg !442, !tbaa !5
  %r43 = load i64, ptr %r, align 8, !dbg !442, !tbaa !5
  %call44 = call i64 @LLVMBuildMul(i64 %builder, i64 %l42, i64 %r43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !442
  ret i64 %call44, !dbg !442

match.next41:                                     ; preds = %match.next35
  %match.cmp46 = icmp eq i64 %tag, 87, !dbg !442
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !442

match.arm45:                                      ; preds = %match.next41
  %l48 = load i64, ptr %l, align 8, !dbg !443, !tbaa !5
  %r49 = load i64, ptr %r, align 8, !dbg !443, !tbaa !5
  %call50 = call i64 @LLVMBuildSDiv(i64 %builder, i64 %l48, i64 %r49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !443
  ret i64 %call50, !dbg !443

match.next47:                                     ; preds = %match.next41
  %match.cmp52 = icmp eq i64 %tag, 88, !dbg !443
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !443

match.arm51:                                      ; preds = %match.next47
  %l54 = load i64, ptr %l, align 8, !dbg !444, !tbaa !5
  %r55 = load i64, ptr %r, align 8, !dbg !444, !tbaa !5
  %call56 = call i64 @LLVMBuildSRem(i64 %builder, i64 %l54, i64 %r55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !444
  ret i64 %call56, !dbg !444

match.next53:                                     ; preds = %match.next47
  %match.cmp58 = icmp eq i64 %tag, 89, !dbg !444
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !444

match.arm57:                                      ; preds = %match.next53
  %l60 = load i64, ptr %l, align 8, !dbg !445, !tbaa !5
  %r61 = load i64, ptr %r, align 8, !dbg !445, !tbaa !5
  %call62 = call i64 @LLVMBuildAnd(i64 %builder, i64 %l60, i64 %r61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !445
  ret i64 %call62, !dbg !445

match.next59:                                     ; preds = %match.next53
  %match.cmp64 = icmp eq i64 %tag, 90, !dbg !445
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !445

match.arm63:                                      ; preds = %match.next59
  %l66 = load i64, ptr %l, align 8, !dbg !446, !tbaa !5
  %r67 = load i64, ptr %r, align 8, !dbg !446, !tbaa !5
  %call68 = call i64 @LLVMBuildOr(i64 %builder, i64 %l66, i64 %r67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !446
  ret i64 %call68, !dbg !446

match.next65:                                     ; preds = %match.next59
  %match.cmp70 = icmp eq i64 %tag, 91, !dbg !446
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !446

match.arm69:                                      ; preds = %match.next65
  %l72 = load i64, ptr %l, align 8, !dbg !447, !tbaa !5
  %r73 = load i64, ptr %r, align 8, !dbg !447, !tbaa !5
  %call74 = call i64 @LLVMBuildXor(i64 %builder, i64 %l72, i64 %r73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !447
  ret i64 %call74, !dbg !447

match.next71:                                     ; preds = %match.next65
  %match.cmp76 = icmp eq i64 %tag, 92, !dbg !447
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !447

match.arm75:                                      ; preds = %match.next71
  %l78 = load i64, ptr %l, align 8, !dbg !448, !tbaa !5
  %r79 = load i64, ptr %r, align 8, !dbg !448, !tbaa !5
  %call80 = call i64 @LLVMBuildShl(i64 %builder, i64 %l78, i64 %r79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !448
  ret i64 %call80, !dbg !448

match.next77:                                     ; preds = %match.next71
  %match.cmp82 = icmp eq i64 %tag, 93, !dbg !448
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !448

match.arm81:                                      ; preds = %match.next77
  %l84 = load i64, ptr %l, align 8, !dbg !449, !tbaa !5
  %r85 = load i64, ptr %r, align 8, !dbg !449, !tbaa !5
  %call86 = call i64 @LLVMBuildAShr(i64 %builder, i64 %l84, i64 %r85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !449
  ret i64 %call86, !dbg !449

match.next83:                                     ; preds = %match.next77
  br label %match.arm87, !dbg !449

match.arm87:                                      ; preds = %match.next83
  %r88 = load i64, ptr %r, align 8, !dbg !438, !tbaa !5
  ret i64 %r88, !dbg !438
}

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

define internal i64 @is_compound_assign(i64 %0) !dbg !450 {
entry:
  %op = alloca i64, align 8, !dbg !439
  store i64 %0, ptr %op, align 8, !dbg !439
  %op1 = load i64, ptr %op, align 8, !dbg !439, !tbaa !5
  %eq = icmp eq i64 %op1, 66, !dbg !439
  %eq.i64 = zext i1 %eq to i64, !dbg !439
  %cond = trunc i64 %eq.i64 to i1, !dbg !439
  br i1 %cond, label %then, label %else, !dbg !439

then:                                             ; preds = %entry
  ret i64 0, !dbg !451

else:                                             ; preds = %entry
  br label %merge, !dbg !451

merge:                                            ; preds = %else
  ret i64 1, !dbg !452
}

define internal i64 @codegen_field_store_at(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !156 {
entry:
  %ctx = alloca i64, align 8, !dbg !452
  store i64 %0, ptr %ctx, align 8, !dbg !452
  %recv_val = alloca i64, align 8, !dbg !452
  store i64 %1, ptr %recv_val, align 8, !dbg !452
  %struct_type = alloca i64, align 8, !dbg !452
  store i64 %2, ptr %struct_type, align 8, !dbg !452
  %field = alloca i64, align 8, !dbg !452
  store i64 %3, ptr %field, align 8, !dbg !452
  %op = alloca i64, align 8, !dbg !452
  store i64 %4, ptr %op, align 8, !dbg !452
  %rhs = alloca i64, align 8, !dbg !452
  store i64 %5, ptr %rhs, align 8, !dbg !452
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !453, !tbaa !5
  %struct_type2 = load i64, ptr %struct_type, align 8, !dbg !453, !tbaa !5
  %call = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx1, i64 %struct_type2), !dbg !453
  %fcount = alloca i64, align 8, !dbg !453
  store i64 %call, ptr %fcount, align 8, !dbg !453
    #dbg_declare(ptr %fcount, !158, !DIExpression(), !454)
  %gt = icmp sgt i64 %call, 0, !dbg !453
  %gt.i64 = zext i1 %gt to i64, !dbg !453
  %cond = trunc i64 %gt.i64 to i1, !dbg !453
  br i1 %cond, label %then, label %else, !dbg !453

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !455, !tbaa !5
  %struct_type4 = load i64, ptr %struct_type, align 8, !dbg !455, !tbaa !5
  %field5 = load i64, ptr %field, align 8, !dbg !455, !tbaa !5
  %call6 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx3, i64 %struct_type4, i64 %field5), !dbg !455
  %fidx = alloca i64, align 8, !dbg !455
  store i64 %call6, ptr %fidx, align 8, !dbg !455
    #dbg_declare(ptr %fidx, !159, !DIExpression(), !456)
  %eq = icmp eq i64 %call6, -1, !dbg !455
  %eq.i64 = zext i1 %eq to i64, !dbg !455
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !455
  br i1 %cond7, label %then8, label %else9, !dbg !455

else:                                             ; preds = %entry
  br label %merge, !dbg !457

merge:                                            ; preds = %else
  %op105 = load i64, ptr %op, align 8, !dbg !457, !tbaa !5
  %call106 = call i64 @is_compound_assign(i64 %op105), !dbg !457
  %ne107 = icmp ne i64 %call106, 0, !dbg !457
  %ne.i64108 = zext i1 %ne107 to i64, !dbg !457
  %cond109 = trunc i64 %ne.i64108 to i1, !dbg !457
  br i1 %cond109, label %then110, label %else111, !dbg !457

then8:                                            ; preds = %then
  ret i64 0, !dbg !458

else9:                                            ; preds = %then
  br label %merge10, !dbg !458

merge10:                                          ; preds = %else9
  %call11 = call i64 @abi_is_typed(), !dbg !459
  %ne = icmp ne i64 %call11, 0, !dbg !459
  %ne.i64 = zext i1 %ne to i64, !dbg !459
  %use_typed = alloca i64, align 8, !dbg !459
  store i64 %ne.i64, ptr %use_typed, align 8, !dbg !459
    #dbg_declare(ptr %use_typed, !160, !DIExpression(), !460)
  %ptr_val = alloca i64, align 8, !dbg !461
  store i64 0, ptr %ptr_val, align 8, !dbg !461, !tbaa !5
    #dbg_declare(ptr %ptr_val, !161, !DIExpression(), !462)
  %struct_ty = alloca i64, align 8, !dbg !463
  store i64 0, ptr %struct_ty, align 8, !dbg !463, !tbaa !5
    #dbg_declare(ptr %struct_ty, !162, !DIExpression(), !464)
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !463
  br i1 %cond12, label %then13, label %else14, !dbg !463

then13:                                           ; preds = %merge10
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !465, !tbaa !5
  %s.ptr = inttoptr i64 %ctx16 to ptr, !dbg !465
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !465
  %builder = load i64, ptr %field17, align 8, !dbg !465
  %recv_val18 = load i64, ptr %recv_val, align 8, !dbg !465, !tbaa !5
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !465, !tbaa !5
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !465
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 13, !dbg !465
  %ty_ptr = load i64, ptr %field21, align 8, !dbg !465
  %call22 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %recv_val18, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !465
  store i64 %call22, ptr %ptr_val, align 8, !dbg !465, !tbaa !5
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !466, !tbaa !5
  %struct_type24 = load i64, ptr %struct_type, align 8, !dbg !466, !tbaa !5
  %call25 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx23, i64 %struct_type24), !dbg !466
  store i64 %call25, ptr %struct_ty, align 8, !dbg !466, !tbaa !5
  %struct_ty26 = load i64, ptr %struct_ty, align 8, !dbg !466, !tbaa !5
  %eq27 = icmp eq i64 %struct_ty26, 0, !dbg !466
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !466
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !466
  br i1 %cond29, label %then30, label %else31, !dbg !466

else14:                                           ; preds = %merge10
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !467, !tbaa !5
  %s.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !467
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !467
  %llvm_ctx40 = load i64, ptr %field39, align 8, !dbg !467
  %call41 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx40, i64 %call), !dbg !467
  store i64 %call41, ptr %struct_ty, align 8, !dbg !467, !tbaa !5
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !468, !tbaa !5
  %s.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !468
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !468
  %builder45 = load i64, ptr %field44, align 8, !dbg !468
  %recv_val46 = load i64, ptr %recv_val, align 8, !dbg !468, !tbaa !5
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !468, !tbaa !5
  %s.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !468
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 13, !dbg !468
  %ty_ptr50 = load i64, ptr %field49, align 8, !dbg !468
  %call51 = call i64 @LLVMBuildIntToPtr(i64 %builder45, i64 %recv_val46, i64 %ty_ptr50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !468
  store i64 %call51, ptr %ptr_val, align 8, !dbg !468, !tbaa !5
  br label %merge15, !dbg !468

merge15:                                          ; preds = %else14, %merge32
  %ifval52 = phi i64 [ %ifval, %merge32 ], [ %call51, %else14 ], !dbg !468
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !469, !tbaa !5
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !469
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !469
  %builder56 = load i64, ptr %field55, align 8, !dbg !469
  %struct_ty57 = load i64, ptr %struct_ty, align 8, !dbg !469, !tbaa !5
  %ptr_val58 = load i64, ptr %ptr_val, align 8, !dbg !469, !tbaa !5
  %call59 = call i64 @vela_build_struct_gep(i64 %builder56, i64 %struct_ty57, i64 %ptr_val58, i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !469
  %gep = alloca i64, align 8, !dbg !469
  store i64 %call59, ptr %gep, align 8, !dbg !469
    #dbg_declare(ptr %gep, !163, !DIExpression(), !470)
  %store_val = alloca i64, align 8, !dbg !471
  %rhs60 = load i64, ptr %rhs, align 8, !dbg !471, !tbaa !5
  store i64 %rhs60, ptr %store_val, align 8, !dbg !471, !tbaa !5
    #dbg_declare(ptr %store_val, !164, !DIExpression(), !472)
  %op61 = load i64, ptr %op, align 8, !dbg !471, !tbaa !5
  %call62 = call i64 @is_compound_assign(i64 %op61), !dbg !471
  %ne63 = icmp ne i64 %call62, 0, !dbg !471
  %ne.i6464 = zext i1 %ne63 to i64, !dbg !471
  %cond65 = trunc i64 %ne.i6464 to i1, !dbg !471
  br i1 %cond65, label %then66, label %else67, !dbg !471

then30:                                           ; preds = %then13
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !473, !tbaa !5
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !473
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !473
  %llvm_ctx = load i64, ptr %field35, align 8, !dbg !473
  %call36 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx, i64 %call), !dbg !473
  store i64 %call36, ptr %struct_ty, align 8, !dbg !473, !tbaa !5
  br label %merge32, !dbg !473

else31:                                           ; preds = %then13
  br label %merge32, !dbg !473

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %call36, %then30 ], [ 0, %else31 ], !dbg !473
  br label %merge15, !dbg !473

then66:                                           ; preds = %merge15
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !474, !tbaa !5
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !474
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !474
  %builder72 = load i64, ptr %field71, align 8, !dbg !474
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !474, !tbaa !5
  %call74 = call i64 @codegen_target_ty_size(i64 %ctx73), !dbg !474
  %call75 = call i64 @LLVMBuildLoad2(i64 %builder72, i64 %call74, i64 %call59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !474
  %cur_raw = alloca i64, align 8, !dbg !474
  store i64 %call75, ptr %cur_raw, align 8, !dbg !474
    #dbg_declare(ptr %cur_raw, !165, !DIExpression(), !475)
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !5
  %struct_type77 = load i64, ptr %struct_type, align 8, !dbg !476, !tbaa !5
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !5
  %call79 = call i64 @codegen_target_ty_size(i64 %ctx78), !dbg !476
  %call80 = call i64 @endian_swap_on_load(i64 %ctx76, i64 %call75, i64 %struct_type77, i64 %call79), !dbg !476
  %cur = alloca i64, align 8, !dbg !476
  store i64 %call80, ptr %cur, align 8, !dbg !476
    #dbg_declare(ptr %cur, !166, !DIExpression(), !477)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !478, !tbaa !5
  %op82 = load i64, ptr %op, align 8, !dbg !478, !tbaa !5
  %rhs83 = load i64, ptr %rhs, align 8, !dbg !478, !tbaa !5
  %call84 = call i64 @apply_compound_op(i64 %ctx81, i64 %op82, i64 %call80, i64 %rhs83), !dbg !478
  store i64 %call84, ptr %store_val, align 8, !dbg !478, !tbaa !5
  br label %merge68, !dbg !478

else67:                                           ; preds = %merge15
  br label %merge68, !dbg !478

merge68:                                          ; preds = %else67, %then66
  %ifval85 = phi i64 [ %call84, %then66 ], [ 0, %else67 ], !dbg !478
  %store_val86 = load i64, ptr %store_val, align 8, !dbg !478, !tbaa !5
  %ne87 = icmp ne i64 %store_val86, 0, !dbg !478
  %ne.i6488 = zext i1 %ne87 to i64, !dbg !478
  %cond89 = trunc i64 %ne.i6488 to i1, !dbg !478
  br i1 %cond89, label %then90, label %else91, !dbg !478

then90:                                           ; preds = %merge68
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !479, !tbaa !5
  %store_val94 = load i64, ptr %store_val, align 8, !dbg !479, !tbaa !5
  %struct_type95 = load i64, ptr %struct_type, align 8, !dbg !479, !tbaa !5
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !479, !tbaa !5
  %call97 = call i64 @codegen_target_ty_size(i64 %ctx96), !dbg !479
  %call98 = call i64 @endian_swap_on_store(i64 %ctx93, i64 %store_val94, i64 %struct_type95, i64 %call97), !dbg !479
  %swapped = alloca i64, align 8, !dbg !479
  store i64 %call98, ptr %swapped, align 8, !dbg !479
    #dbg_declare(ptr %swapped, !167, !DIExpression(), !480)
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !479, !tbaa !5
  %s.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !479
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !479
  %builder102 = load i64, ptr %field101, align 8, !dbg !479
  %call103 = call i64 @LLVMBuildStore(i64 %builder102, i64 %call98, i64 %call59), !dbg !479
  br label %merge92, !dbg !479

else91:                                           ; preds = %merge68
  br label %merge92, !dbg !479

merge92:                                          ; preds = %else91, %then90
  %ifval104 = phi i64 [ %call103, %then90 ], [ 0, %else91 ], !dbg !479
  ret i64 1, !dbg !457

then110:                                          ; preds = %merge
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !457, !tbaa !5
  %field114 = load i64, ptr %field, align 8, !dbg !457, !tbaa !5
  %call115 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %field114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !457
  %call116 = call i64 @CodegenCtx.error(i64 %ctx113, i64 %call115), !dbg !457
  ret i64 1, !dbg !481

else111:                                          ; preds = %merge
  br label %merge112, !dbg !481

merge112:                                         ; preds = %else111
  %struct_type117 = load i64, ptr %struct_type, align 8, !dbg !482, !tbaa !5
  %field118 = load i64, ptr %field, align 8, !dbg !482, !tbaa !5
  %call119 = call i64 @vela_str_concat3(i64 %struct_type117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %field118), !dbg !482
  %setter = alloca i64, align 8, !dbg !482
  store i64 %call119, ptr %setter, align 8, !dbg !482
    #dbg_declare(ptr %setter, !168, !DIExpression(), !483)
  %rhs_safe = alloca i64, align 8, !dbg !484
  %rhs120 = load i64, ptr %rhs, align 8, !dbg !484, !tbaa !5
  store i64 %rhs120, ptr %rhs_safe, align 8, !dbg !484, !tbaa !5
    #dbg_declare(ptr %rhs_safe, !169, !DIExpression(), !485)
  %rhs_safe121 = load i64, ptr %rhs_safe, align 8, !dbg !484, !tbaa !5
  %eq122 = icmp eq i64 %rhs_safe121, 0, !dbg !484
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !484
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !484
  br i1 %cond124, label %then125, label %else126, !dbg !484

then125:                                          ; preds = %merge112
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !486, !tbaa !5
  %call129 = call i64 @codegen_target_ty_size(i64 %ctx128), !dbg !486
  %call130 = call i64 @LLVMConstInt(i64 %call129, i64 0, i64 0), !dbg !486
  store i64 %call130, ptr %rhs_safe, align 8, !dbg !486, !tbaa !5
  br label %merge127, !dbg !486

else126:                                          ; preds = %merge112
  br label %merge127, !dbg !486

merge127:                                         ; preds = %else126, %then125
  %ifval131 = phi i64 [ %call130, %then125 ], [ 0, %else126 ], !dbg !486
  %set_args = alloca i64, align 8, !dbg !487
  %call132 = call i64 @List.new(), !dbg !487
  store i64 %call132, ptr %set_args, align 8, !dbg !487, !tbaa !5
    #dbg_declare(ptr %set_args, !170, !DIExpression(), !488)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !489, !tbaa !5
  %call134 = call i64 @stmt_get_or_declare_fn(i64 %ctx133, i64 %call119, i64 2), !dbg !489
  %fn_ref = alloca i64, align 8, !dbg !489
  store i64 %call134, ptr %fn_ref, align 8, !dbg !489
    #dbg_declare(ptr %fn_ref, !171, !DIExpression(), !490)
  %call135 = call i64 @abi_is_typed(), !dbg !489
  %ne136 = icmp ne i64 %call135, 0, !dbg !489
  %ne.i64137 = zext i1 %ne136 to i64, !dbg !489
  %cond138 = trunc i64 %ne.i64137 to i1, !dbg !489
  br i1 %cond138, label %then139, label %else140, !dbg !489

then139:                                          ; preds = %merge127
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !491, !tbaa !5
  %s.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !491
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 2, !dbg !491
  %builder145 = load i64, ptr %field144, align 8, !dbg !491
  %recv_val146 = load i64, ptr %recv_val, align 8, !dbg !491, !tbaa !5
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !491, !tbaa !5
  %s.ptr148 = inttoptr i64 %ctx147 to ptr, !dbg !491
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 13, !dbg !491
  %ty_ptr150 = load i64, ptr %field149, align 8, !dbg !491
  %call151 = call i64 @LLVMBuildIntToPtr(i64 %builder145, i64 %recv_val146, i64 %ty_ptr150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !491
  %recv_ptr = alloca i64, align 8, !dbg !491
  store i64 %call151, ptr %recv_ptr, align 8, !dbg !491
    #dbg_declare(ptr %recv_ptr, !172, !DIExpression(), !492)
  %set_args152 = load i64, ptr %set_args, align 8, !dbg !491, !tbaa !5
  %call153 = call i64 @List.push(i64 %set_args152, i64 %call151), !dbg !491
  %set_args154 = load i64, ptr %set_args, align 8, !dbg !491, !tbaa !5
  %rhs_safe155 = load i64, ptr %rhs_safe, align 8, !dbg !491, !tbaa !5
  %call156 = call i64 @List.push(i64 %set_args154, i64 %rhs_safe155), !dbg !491
  %st = alloca i64, align 8, !dbg !493
  %call157 = call i64 @List.new(), !dbg !493
  store i64 %call157, ptr %st, align 8, !dbg !493, !tbaa !5
    #dbg_declare(ptr %st, !173, !DIExpression(), !494)
  %st158 = load i64, ptr %st, align 8, !dbg !493, !tbaa !5
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !493, !tbaa !5
  %s.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !493
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 13, !dbg !493
  %ty_ptr162 = load i64, ptr %field161, align 8, !dbg !493
  %call163 = call i64 @List.push(i64 %st158, i64 %ty_ptr162), !dbg !493
  %st164 = load i64, ptr %st, align 8, !dbg !493, !tbaa !5
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !493, !tbaa !5
  %call166 = call i64 @codegen_target_ty_size(i64 %ctx165), !dbg !493
  %call167 = call i64 @List.push(i64 %st164, i64 %call166), !dbg !493
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !495, !tbaa !5
  %call169 = call i64 @codegen_target_ty_size(i64 %ctx168), !dbg !495
  %st170 = load i64, ptr %st, align 8, !dbg !495, !tbaa !5
  %call171 = call i64 @vela_make_fn_type_typed(i64 %call169, i64 %st170, i64 0), !dbg !495
  %fn_ty = alloca i64, align 8, !dbg !495
  store i64 %call171, ptr %fn_ty, align 8, !dbg !495
    #dbg_declare(ptr %fn_ty, !174, !DIExpression(), !496)
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !495, !tbaa !5
  %s.ptr173 = inttoptr i64 %ctx172 to ptr, !dbg !495
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 2, !dbg !495
  %builder175 = load i64, ptr %field174, align 8, !dbg !495
  %set_args176 = load i64, ptr %set_args, align 8, !dbg !495, !tbaa !5
  %call177 = call i64 @vela_build_call(i64 %builder175, i64 %call171, i64 %call134, i64 %set_args176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !495
  br label %merge141, !dbg !495

else140:                                          ; preds = %merge127
  %set_args178 = load i64, ptr %set_args, align 8, !dbg !495, !tbaa !5
  %recv_val179 = load i64, ptr %recv_val, align 8, !dbg !495, !tbaa !5
  %call180 = call i64 @List.push(i64 %set_args178, i64 %recv_val179), !dbg !495
  %set_args181 = load i64, ptr %set_args, align 8, !dbg !495, !tbaa !5
  %rhs_safe182 = load i64, ptr %rhs_safe, align 8, !dbg !495, !tbaa !5
  %call183 = call i64 @List.push(i64 %set_args181, i64 %rhs_safe182), !dbg !495
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !497, !tbaa !5
  %call185 = call i64 @codegen_target_ty_size(i64 %ctx184), !dbg !497
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !497, !tbaa !5
  %call187 = call i64 @codegen_target_ty_size(i64 %ctx186), !dbg !497
  %call188 = call i64 @vela_make_fn_type_i64(i64 %call185, i64 %call187, i64 2, i64 0), !dbg !497
  %fn_ty189 = alloca i64, align 8, !dbg !497
  store i64 %call188, ptr %fn_ty189, align 8, !dbg !497
    #dbg_declare(ptr %fn_ty189, !175, !DIExpression(), !498)
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !497, !tbaa !5
  %s.ptr191 = inttoptr i64 %ctx190 to ptr, !dbg !497
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 2, !dbg !497
  %builder193 = load i64, ptr %field192, align 8, !dbg !497
  %set_args194 = load i64, ptr %set_args, align 8, !dbg !497, !tbaa !5
  %call195 = call i64 @vela_build_call(i64 %builder193, i64 %call188, i64 %call134, i64 %set_args194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !497
  br label %merge141, !dbg !497

merge141:                                         ; preds = %else140, %then139
  %ifval196 = phi i64 [ %call177, %then139 ], [ %call195, %else140 ], !dbg !497
  ret i64 1, !dbg !155
}

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @List.new()

define i64 @stmt_get_or_declare_fn(i64 %0, i64 %1, i64 %2) !dbg !499 {
entry:
  %ctx = alloca i64, align 8, !dbg !410
  store i64 %0, ptr %ctx, align 8, !dbg !410
  %name = alloca i64, align 8, !dbg !410
  store i64 %1, ptr %name, align 8, !dbg !410
  %arg_count = alloca i64, align 8, !dbg !410
  store i64 %2, ptr %arg_count, align 8, !dbg !410
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !503, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !503
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !503
  %module = load i64, ptr %field, align 8, !dbg !503
  %name2 = load i64, ptr %name, align 8, !dbg !503, !tbaa !5
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !503
  %existing = alloca i64, align 8, !dbg !503
  store i64 %call, ptr %existing, align 8, !dbg !503
    #dbg_declare(ptr %existing, !501, !DIExpression(), !504)
  %ne = icmp ne i64 %call, 0, !dbg !503
  %ne.i64 = zext i1 %ne to i64, !dbg !503
  %cond = trunc i64 %ne.i64 to i1, !dbg !503
  br i1 %cond, label %then, label %else, !dbg !503

then:                                             ; preds = %entry
  ret i64 %call, !dbg !505

else:                                             ; preds = %entry
  br label %merge, !dbg !505

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !506, !tbaa !5
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !506
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !506, !tbaa !5
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !506
  %arg_count7 = load i64, ptr %arg_count, align 8, !dbg !506, !tbaa !5
  %call8 = call i64 @vela_make_fn_type_i64(i64 %call4, i64 %call6, i64 %arg_count7, i64 0), !dbg !506
  %fn_ty = alloca i64, align 8, !dbg !506
  store i64 %call8, ptr %fn_ty, align 8, !dbg !506
    #dbg_declare(ptr %fn_ty, !502, !DIExpression(), !507)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !508, !tbaa !5
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !508
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !508
  %module12 = load i64, ptr %field11, align 8, !dbg !508
  %name13 = load i64, ptr %name, align 8, !dbg !508, !tbaa !5
  %call14 = call i64 @LLVMAddFunction(i64 %module12, i64 %name13, i64 %call8), !dbg !508
  ret i64 %call14, !dbg !508
}

declare i64 @List.push(i64, i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

define internal i64 @bitslice_insert(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !509 {
entry:
  %ctx = alloca i64, align 8, !dbg !508
  store i64 %0, ptr %ctx, align 8, !dbg !508
  %cur = alloca i64, align 8, !dbg !508
  store i64 %1, ptr %cur, align 8, !dbg !508
  %val = alloca i64, align 8, !dbg !508
  store i64 %2, ptr %val, align 8, !dbg !508
  %bs = alloca i64, align 8, !dbg !508
  store i64 %3, ptr %bs, align 8, !dbg !508
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !527, !tbaa !5
  %bs2 = load i64, ptr %bs, align 8, !dbg !527, !tbaa !5
  %s.ptr = inttoptr i64 %bs2 to ptr, !dbg !527
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !527
  %hi = load i64, ptr %field, align 8, !dbg !527
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %hi), !dbg !527
  %hi_val = alloca i64, align 8, !dbg !527
  store i64 %call, ptr %hi_val, align 8, !dbg !527
    #dbg_declare(ptr %hi_val, !511, !DIExpression(), !528)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !529, !tbaa !5
  %bs4 = load i64, ptr %bs, align 8, !dbg !529, !tbaa !5
  %s.ptr5 = inttoptr i64 %bs4 to ptr, !dbg !529
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !529
  %lo = load i64, ptr %field6, align 8, !dbg !529
  %call7 = call i64 @codegen_expr(i64 %ctx3, i64 %lo), !dbg !529
  %lo_val = alloca i64, align 8, !dbg !529
  store i64 %call7, ptr %lo_val, align 8, !dbg !529
    #dbg_declare(ptr %lo_val, !512, !DIExpression(), !530)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !531, !tbaa !5
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !531
  %call10 = call i64 @LLVMConstInt(i64 %call9, i64 1, i64 0), !dbg !531
  %one = alloca i64, align 8, !dbg !531
  store i64 %call10, ptr %one, align 8, !dbg !531
    #dbg_declare(ptr %one, !513, !DIExpression(), !532)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !533, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !533
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !533
  %builder = load i64, ptr %field13, align 8, !dbg !533
  %call14 = call i64 @LLVMBuildSub(i64 %builder, i64 %call, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !533
  %diff = alloca i64, align 8, !dbg !533
  store i64 %call14, ptr %diff, align 8, !dbg !533
    #dbg_declare(ptr %diff, !514, !DIExpression(), !534)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !535, !tbaa !5
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !535
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !535
  %builder18 = load i64, ptr %field17, align 8, !dbg !535
  %call19 = call i64 @LLVMBuildAdd(i64 %builder18, i64 %call14, i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !535
  %width = alloca i64, align 8, !dbg !535
  store i64 %call19, ptr %width, align 8, !dbg !535
    #dbg_declare(ptr %width, !515, !DIExpression(), !536)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !537, !tbaa !5
  %call21 = call i64 @codegen_target_ty_size(i64 %ctx20), !dbg !537
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !537, !tbaa !5
  %call23 = call i64 @codegen_target_ptr_bits(i64 %ctx22), !dbg !537
  %call24 = call i64 @LLVMConstInt(i64 %call21, i64 %call23, i64 0), !dbg !537
  %c64 = alloca i64, align 8, !dbg !537
  store i64 %call24, ptr %c64, align 8, !dbg !537
    #dbg_declare(ptr %c64, !516, !DIExpression(), !538)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !539, !tbaa !5
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !539
  %call27 = call i64 @LLVMConstInt(i64 %call26, i64 -1, i64 0), !dbg !539
  %all_ones = alloca i64, align 8, !dbg !539
  store i64 %call27, ptr %all_ones, align 8, !dbg !539
    #dbg_declare(ptr %all_ones, !517, !DIExpression(), !540)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !541, !tbaa !5
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !541
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !541
  %builder31 = load i64, ptr %field30, align 8, !dbg !541
  %call32 = call i64 @LLVMBuildICmp(i64 %builder31, i64 35, i64 %call19, i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !541
  %is_full = alloca i64, align 8, !dbg !541
  store i64 %call32, ptr %is_full, align 8, !dbg !541
    #dbg_declare(ptr %is_full, !518, !DIExpression(), !542)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !543, !tbaa !5
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !543
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !543
  %builder36 = load i64, ptr %field35, align 8, !dbg !543
  %call37 = call i64 @LLVMBuildShl(i64 %builder36, i64 %call10, i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !543
  %shl = alloca i64, align 8, !dbg !543
  store i64 %call37, ptr %shl, align 8, !dbg !543
    #dbg_declare(ptr %shl, !519, !DIExpression(), !544)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !545, !tbaa !5
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !545
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !545
  %builder41 = load i64, ptr %field40, align 8, !dbg !545
  %call42 = call i64 @LLVMBuildSub(i64 %builder41, i64 %call37, i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !545
  %narrow_mask = alloca i64, align 8, !dbg !545
  store i64 %call42, ptr %narrow_mask, align 8, !dbg !545
    #dbg_declare(ptr %narrow_mask, !520, !DIExpression(), !546)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !547, !tbaa !5
  %s.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !547
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !547
  %builder46 = load i64, ptr %field45, align 8, !dbg !547
  %call47 = call i64 @LLVMBuildSelect(i64 %builder46, i64 %call32, i64 %call27, i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !547
  %mask = alloca i64, align 8, !dbg !547
  store i64 %call47, ptr %mask, align 8, !dbg !547
    #dbg_declare(ptr %mask, !521, !DIExpression(), !548)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !549, !tbaa !5
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !549
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !549
  %builder51 = load i64, ptr %field50, align 8, !dbg !549
  %call52 = call i64 @LLVMBuildShl(i64 %builder51, i64 %call47, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !549
  %shifted_mask = alloca i64, align 8, !dbg !549
  store i64 %call52, ptr %shifted_mask, align 8, !dbg !549
    #dbg_declare(ptr %shifted_mask, !522, !DIExpression(), !550)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !551, !tbaa !5
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !551
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !551
  %builder56 = load i64, ptr %field55, align 8, !dbg !551
  %call57 = call i64 @LLVMBuildNot(i64 %builder56, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !551
  %inv_mask = alloca i64, align 8, !dbg !551
  store i64 %call57, ptr %inv_mask, align 8, !dbg !551
    #dbg_declare(ptr %inv_mask, !523, !DIExpression(), !552)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !553, !tbaa !5
  %s.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !553
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !553
  %builder61 = load i64, ptr %field60, align 8, !dbg !553
  %cur62 = load i64, ptr %cur, align 8, !dbg !553, !tbaa !5
  %call63 = call i64 @LLVMBuildAnd(i64 %builder61, i64 %cur62, i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !553
  %cleared = alloca i64, align 8, !dbg !553
  store i64 %call63, ptr %cleared, align 8, !dbg !553
    #dbg_declare(ptr %cleared, !524, !DIExpression(), !554)
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !555, !tbaa !5
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !555
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !555
  %builder67 = load i64, ptr %field66, align 8, !dbg !555
  %val68 = load i64, ptr %val, align 8, !dbg !555, !tbaa !5
  %call69 = call i64 @LLVMBuildAnd(i64 %builder67, i64 %val68, i64 %call47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !555
  %masked_val = alloca i64, align 8, !dbg !555
  store i64 %call69, ptr %masked_val, align 8, !dbg !555
    #dbg_declare(ptr %masked_val, !525, !DIExpression(), !556)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !557, !tbaa !5
  %s.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !557
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !557
  %builder73 = load i64, ptr %field72, align 8, !dbg !557
  %call74 = call i64 @LLVMBuildShl(i64 %builder73, i64 %call69, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !557
  %shifted_val = alloca i64, align 8, !dbg !557
  store i64 %call74, ptr %shifted_val, align 8, !dbg !557
    #dbg_declare(ptr %shifted_val, !526, !DIExpression(), !558)
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !559, !tbaa !5
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !559
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !559
  %builder78 = load i64, ptr %field77, align 8, !dbg !559
  %call79 = call i64 @LLVMBuildOr(i64 %builder78, i64 %call63, i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !559
  ret i64 %call79, !dbg !559
}

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @emit_defer_cleanup(i64, i64)

define i64 @detect_struct_type(i64 %0) !dbg !332 {
entry:
  %expr = alloca i64, align 8, !dbg !289
  store i64 %0, ptr %expr, align 8, !dbg !289
  %expr1 = load i64, ptr %expr, align 8, !dbg !289, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !289
  store i64 0, ptr %match.res, align 8, !dbg !289
  %tag = and i64 %expr1, 255, !dbg !289
  %match.cmp = icmp eq i64 %tag, 14, !dbg !289
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !289

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !560
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !331

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !289
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !561
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !561
  %type_name = load i64, ptr %field, align 8, !dbg !561
  ret i64 %type_name, !dbg !561

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !561
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !561

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %expr1, 8, !dbg !561
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !562

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 4, !dbg !562
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !562

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %expr1, 8, !dbg !562
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !563

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 7, !dbg !563
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !563

match.arm10:                                      ; preds = %match.next8
  %payload13 = ashr i64 %expr1, 8, !dbg !563
  %call = call i64 @CallExpr.__field_get_func(i64 %payload13), !dbg !564
  %func = alloca i64, align 8, !dbg !564
  store i64 %call, ptr %func, align 8, !dbg !564
    #dbg_declare(ptr %func, !334, !DIExpression(), !565)
  %call14 = call i64 @detect_type_from_callee(i64 %call), !dbg !566
  ret i64 %call14, !dbg !566

match.next12:                                     ; preds = %match.next8
  br label %match.arm15, !dbg !566

match.arm15:                                      ; preds = %match.next12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !560
}

declare i64 @CallExpr.__field_get_func(i64)

define i64 @detect_type_from_callee(i64 %0) !dbg !390 {
entry:
  %expr = alloca i64, align 8, !dbg !567
  store i64 %0, ptr %expr, align 8, !dbg !567
  %expr1 = load i64, ptr %expr, align 8, !dbg !567, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !567
  store i64 0, ptr %match.res, align 8, !dbg !567
  %tag = and i64 %expr1, 255, !dbg !567
  %match.cmp = icmp eq i64 %tag, 8, !dbg !567
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !567

match.end:                                        ; preds = %match.arm18, %match.end6
  %match.val19 = load i64, ptr %match.res, align 8, !dbg !569
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !389

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !567
  %call = call i64 @FieldExpr.__field_get_field(i64 %payload), !dbg !570
  %field_name = alloca i64, align 8, !dbg !570
  store i64 %call, ptr %field_name, align 8, !dbg !570
    #dbg_declare(ptr %field_name, !392, !DIExpression(), !571)
  %call2 = call i64 @byte_at(i64 %call, i64 0), !dbg !572
  %fc = alloca i64, align 8, !dbg !572
  store i64 %call2, ptr %fc, align 8, !dbg !572
    #dbg_declare(ptr %fc, !393, !DIExpression(), !573)
  %eq = icmp eq i64 %call2, 95, !dbg !572
  %eq.i64 = zext i1 %eq to i64, !dbg !572
  %cond = trunc i64 %eq.i64 to i1, !dbg !572
  br i1 %cond, label %then, label %else, !dbg !572

match.next:                                       ; preds = %entry
  br label %match.arm18, !dbg !569

then:                                             ; preds = %match.arm
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !574

else:                                             ; preds = %match.arm
  br label %merge, !dbg !574

merge:                                            ; preds = %else
  %call3 = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !575
  %x = alloca i64, align 8, !dbg !575
  store i64 %call3, ptr %x, align 8, !dbg !575
    #dbg_declare(ptr %x, !394, !DIExpression(), !576)
  %match.res4 = alloca i64, align 8, !dbg !575
  store i64 0, ptr %match.res4, align 8, !dbg !575
  %tag5 = and i64 %call3, 255, !dbg !575
  %match.cmp8 = icmp eq i64 %tag5, 0, !dbg !575
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !575

match.end6:                                       ; preds = %match.arm17, %merge16
  %match.val = load i64, ptr %match.res4, align 8, !dbg !569
  store i64 %match.val, ptr %match.res, align 8, !dbg !569
  br label %match.end, !dbg !569

match.arm7:                                       ; preds = %merge
  %payload10 = ashr i64 %call3, 8, !dbg !575
  %call11 = call i64 @IdentExpr.__field_get_name(i64 %payload10), !dbg !577
  %name = alloca i64, align 8, !dbg !577
  store i64 %call11, ptr %name, align 8, !dbg !577
    #dbg_declare(ptr %name, !395, !DIExpression(), !578)
  %call12 = call i64 @byte_at(i64 %call11, i64 0), !dbg !579
  %ch = alloca i64, align 8, !dbg !579
  store i64 %call12, ptr %ch, align 8, !dbg !579
    #dbg_declare(ptr %ch, !396, !DIExpression(), !580)
  %ge = icmp sge i64 %call12, 65, !dbg !579
  %ge.i64 = zext i1 %ge to i64, !dbg !579
  %and.l = trunc i64 %ge.i64 to i1, !dbg !579
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !579

match.next9:                                      ; preds = %merge
  br label %match.arm17, !dbg !569

and.rhs:                                          ; preds = %match.arm7
  %le = icmp sle i64 %call12, 90, !dbg !579
  %le.i64 = zext i1 %le to i64, !dbg !579
  %and.r = trunc i64 %le.i64 to i1, !dbg !579
  br label %and.merge, !dbg !579

and.merge:                                        ; preds = %and.rhs, %match.arm7
  %and = phi i64 [ 0, %match.arm7 ], [ %le.i64, %and.rhs ], !dbg !579
  %cond13 = trunc i64 %and to i1, !dbg !579
  br i1 %cond13, label %then14, label %else15, !dbg !579

then14:                                           ; preds = %and.merge
  ret i64 %call11, !dbg !569

else15:                                           ; preds = %and.merge
  br label %merge16, !dbg !569

merge16:                                          ; preds = %else15
  store i64 0, ptr %match.res4, align 8, !dbg !569
  br label %match.end6, !dbg !569

match.arm17:                                      ; preds = %match.next9
  br label %match.end6, !dbg !569

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !569
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define i64 @is_string_method(i64 %0) !dbg !568 {
entry:
  %name = alloca i64, align 8, !dbg !339
  store i64 %0, ptr %name, align 8, !dbg !339
  %name1 = load i64, ptr %name, align 8, !dbg !339, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !339
  %cond = trunc i64 %streq to i1, !dbg !339
  br i1 %cond, label %then, label %else, !dbg !339

then:                                             ; preds = %entry
  ret i64 1, !dbg !581

else:                                             ; preds = %entry
  br label %merge, !dbg !581

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !581, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !581
  %cond4 = trunc i64 %streq3 to i1, !dbg !581
  br i1 %cond4, label %then5, label %else6, !dbg !581

then5:                                            ; preds = %merge
  ret i64 1, !dbg !582

else6:                                            ; preds = %merge
  br label %merge7, !dbg !582

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !582, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !582
  %cond10 = trunc i64 %streq9 to i1, !dbg !582
  br i1 %cond10, label %then11, label %else12, !dbg !582

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !583

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !583

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !583, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !583
  %cond16 = trunc i64 %streq15 to i1, !dbg !583
  br i1 %cond16, label %then17, label %else18, !dbg !583

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !584

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !584

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !584, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !584
  %cond22 = trunc i64 %streq21 to i1, !dbg !584
  br i1 %cond22, label %then23, label %else24, !dbg !584

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !585

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !585

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !585, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !585
  %cond28 = trunc i64 %streq27 to i1, !dbg !585
  br i1 %cond28, label %then29, label %else30, !dbg !585

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !586

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !586

merge31:                                          ; preds = %else30
  ret i64 0, !dbg !567
}

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @CastExpr.__field_get_target_type(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/stmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_stmt", linkageName: "codegen_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 178, column: 13, scope: !2)
!10 = !DILocation(line: 181, column: 5, scope: !2)
!11 = !DILocation(line: 142, column: 13, scope: !2)
!12 = !DILocation(line: 146, column: 13, scope: !2)
!13 = !DILocation(line: 150, column: 13, scope: !2)
!14 = !DILocation(line: 154, column: 13, scope: !2)
!15 = !DILocation(line: 158, column: 13, scope: !2)
!16 = !DILocation(line: 162, column: 13, scope: !2)
!17 = !DILocation(line: 166, column: 13, scope: !2)
!18 = !DILocation(line: 170, column: 13, scope: !2)
!19 = !DILocation(line: 174, column: 13, scope: !2)
!20 = distinct !DISubprogram(name: "codegen_var_decl", linkageName: "codegen_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40}
!22 = !DILocalVariable(name: "val", scope: !20, file: !1, line: 191, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocalVariable(name: "stk_pre_elem_t", scope: !20, file: !1, line: 193, type: !23)
!25 = !DILocalVariable(name: "init_val", scope: !20, file: !1, line: 202, type: !23)
!26 = !DILocalVariable(name: "init_val", scope: !20, file: !1, line: 207, type: !23)
!27 = !DILocalVariable(name: "type_name", scope: !20, file: !1, line: 213, type: !23)
!28 = !DILocalVariable(name: "stk_elem_t", scope: !20, file: !1, line: 226, type: !23)
!29 = !DILocalVariable(name: "stk_map_vt", scope: !20, file: !1, line: 230, type: !23)
!30 = !DILocalVariable(name: "type_name", scope: !20, file: !1, line: 238, type: !23)
!31 = !DILocalVariable(name: "alloca", scope: !20, file: !1, line: 250, type: !23)
!32 = !DILocalVariable(name: "is_struct_alloca", scope: !20, file: !1, line: 258, type: !23)
!33 = !DILocalVariable(name: "var_pre_elem_t", scope: !20, file: !1, line: 262, type: !23)
!34 = !DILocalVariable(name: "var_pre_map_vt", scope: !20, file: !1, line: 263, type: !23)
!35 = !DILocalVariable(name: "init_val", scope: !20, file: !1, line: 266, type: !23)
!36 = !DILocalVariable(name: "st", scope: !20, file: !1, line: 287, type: !23)
!37 = !DILocalVariable(name: "as_ptr", scope: !20, file: !1, line: 290, type: !23)
!38 = !DILocalVariable(name: "st", scope: !20, file: !1, line: 291, type: !23)
!39 = !DILocalVariable(name: "st", scope: !20, file: !1, line: 295, type: !23)
!40 = !DILocalVariable(name: "var_map_vt", scope: !20, file: !1, line: 329, type: !23)
!41 = !DILocation(line: 191, column: 9, scope: !20)
!42 = !DILocation(line: 191, scope: !20)
!43 = !DILocation(line: 193, column: 9, scope: !20)
!44 = !DILocation(line: 193, scope: !20)
!45 = !DILocation(line: 234, column: 9, scope: !20)
!46 = !DILocation(line: 238, column: 5, scope: !20)
!47 = !DILocation(line: 238, scope: !20)
!48 = !DILocation(line: 208, column: 44, scope: !20)
!49 = !DILocation(line: 213, column: 9, scope: !20)
!50 = !DILocation(line: 213, scope: !20)
!51 = !DILocation(line: 207, column: 21, scope: !20)
!52 = !DILocation(line: 207, scope: !20)
!53 = !DILocation(line: 203, column: 52, scope: !20)
!54 = !DILocation(line: 199, column: 33, scope: !20)
!55 = !DILocation(line: 202, column: 29, scope: !20)
!56 = !DILocation(line: 202, scope: !20)
!57 = !DILocation(line: 215, column: 44, scope: !20)
!58 = !DILocation(line: 219, column: 23, scope: !20)
!59 = !DILocation(line: 226, column: 9, scope: !20)
!60 = !DILocation(line: 226, scope: !20)
!61 = !DILocation(line: 230, column: 9, scope: !20)
!62 = !DILocation(line: 230, scope: !20)
!63 = !DILocation(line: 241, column: 23, scope: !20)
!64 = !DILocation(line: 246, column: 19, scope: !20)
!65 = !DILocation(line: 250, column: 5, scope: !20)
!66 = !DILocation(line: 250, scope: !20)
!67 = !DILocation(line: 252, column: 16, scope: !20)
!68 = !DILocation(line: 254, column: 16, scope: !20)
!69 = !DILocation(line: 258, column: 5, scope: !20)
!70 = !DILocation(line: 258, scope: !20)
!71 = !DILocation(line: 262, column: 5, scope: !20)
!72 = !DILocation(line: 262, scope: !20)
!73 = !DILocation(line: 263, column: 5, scope: !20)
!74 = !DILocation(line: 263, scope: !20)
!75 = !DILocation(line: 295, column: 21, scope: !20)
!76 = !DILocation(line: 266, column: 13, scope: !20)
!77 = !DILocation(line: 266, scope: !20)
!78 = !DILocation(line: 269, column: 26, scope: !20)
!79 = !DILocation(line: 280, column: 26, scope: !20)
!80 = !DILocation(line: 276, column: 34, scope: !20)
!81 = !DILocation(line: 273, column: 34, scope: !20)
!82 = !DILocation(line: 295, scope: !20)
!83 = !DILocation(line: 287, column: 25, scope: !20)
!84 = !DILocation(line: 287, scope: !20)
!85 = !DILocation(line: 290, column: 25, scope: !20)
!86 = !DILocation(line: 290, scope: !20)
!87 = !DILocation(line: 291, column: 25, scope: !20)
!88 = !DILocation(line: 291, scope: !20)
!89 = !DILocation(line: 329, column: 5, scope: !20)
!90 = !DILocation(line: 329, scope: !20)
!91 = !DILocation(line: 337, column: 5, scope: !20)
!92 = distinct !DISubprogram(name: "codegen_const_decl", linkageName: "codegen_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99}
!94 = !DILocalVariable(name: "cst_pre_elem_t", scope: !92, file: !1, line: 344, type: !23)
!95 = !DILocalVariable(name: "cst_pre_map_vt", scope: !92, file: !1, line: 345, type: !23)
!96 = !DILocalVariable(name: "val", scope: !92, file: !1, line: 346, type: !23)
!97 = !DILocalVariable(name: "type_name", scope: !92, file: !1, line: 364, type: !23)
!98 = !DILocalVariable(name: "cst_map_vt", scope: !92, file: !1, line: 380, type: !23)
!99 = !DILocalVariable(name: "dbg_alloca", scope: !92, file: !1, line: 389, type: !23)
!100 = !DILocation(line: 344, column: 5, scope: !92)
!101 = !DILocation(line: 344, scope: !92)
!102 = !DILocation(line: 345, column: 5, scope: !92)
!103 = !DILocation(line: 345, scope: !92)
!104 = !DILocation(line: 346, column: 5, scope: !92)
!105 = !DILocation(line: 346, scope: !92)
!106 = !DILocation(line: 349, column: 13, scope: !92)
!107 = !DILocation(line: 360, column: 13, scope: !92)
!108 = !DILocation(line: 364, column: 5, scope: !92)
!109 = !DILocation(line: 364, scope: !92)
!110 = !DILocation(line: 356, column: 21, scope: !92)
!111 = !DILocation(line: 353, column: 21, scope: !92)
!112 = !DILocation(line: 366, column: 19, scope: !92)
!113 = !DILocation(line: 380, column: 5, scope: !92)
!114 = !DILocation(line: 380, scope: !92)
!115 = !DILocation(line: 389, column: 9, scope: !92)
!116 = !DILocation(line: 389, scope: !92)
!117 = !DILocation(line: 394, column: 5, scope: !92)
!118 = distinct !DISubprogram(name: "codegen_assign", linkageName: "codegen_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154}
!120 = !DILocalVariable(name: "rhs", scope: !118, file: !1, line: 511, type: !23)
!121 = !DILocalVariable(name: "sl_reg_idx", scope: !118, file: !1, line: 518, type: !23)
!122 = !DILocalVariable(name: "sl_rhs", scope: !118, file: !1, line: 520, type: !23)
!123 = !DILocalVariable(name: "effective_rhs", scope: !118, file: !1, line: 527, type: !23)
!124 = !DILocalVariable(name: "cur", scope: !118, file: !1, line: 529, type: !23)
!125 = !DILocalVariable(name: "effective_rhs", scope: !118, file: !1, line: 544, type: !23)
!126 = !DILocalVariable(name: "reg_idx", scope: !118, file: !1, line: 549, type: !23)
!127 = !DILocalVariable(name: "ptr", scope: !118, file: !1, line: 555, type: !23)
!128 = !DILocalVariable(name: "cur", scope: !118, file: !1, line: 564, type: !23)
!129 = !DILocalVariable(name: "assign_type", scope: !118, file: !1, line: 571, type: !23)
!130 = !DILocalVariable(name: "st", scope: !118, file: !1, line: 574, type: !23)
!131 = !DILocalVariable(name: "as_ptr", scope: !118, file: !1, line: 577, type: !23)
!132 = !DILocalVariable(name: "st", scope: !118, file: !1, line: 578, type: !23)
!133 = !DILocalVariable(name: "st", scope: !118, file: !1, line: 584, type: !23)
!134 = !DILocalVariable(name: "fe_field", scope: !118, file: !1, line: 593, type: !23)
!135 = !DILocalVariable(name: "id_name", scope: !118, file: !1, line: 596, type: !23)
!136 = !DILocalVariable(name: "reg_idx", scope: !118, file: !1, line: 599, type: !23)
!137 = !DILocalVariable(name: "entry_name", scope: !118, file: !1, line: 607, type: !23)
!138 = !DILocalVariable(name: "pname", scope: !118, file: !1, line: 610, type: !23)
!139 = !DILocalVariable(name: "pidx", scope: !118, file: !1, line: 611, type: !23)
!140 = !DILocalVariable(name: "id_name", scope: !118, file: !1, line: 628, type: !23)
!141 = !DILocalVariable(name: "sym_type", scope: !118, file: !1, line: 629, type: !23)
!142 = !DILocalVariable(name: "obj_val", scope: !118, file: !1, line: 637, type: !23)
!143 = !DILocalVariable(name: "ok", scope: !118, file: !1, line: 638, type: !23)
!144 = !DILocalVariable(name: "inner_x", scope: !118, file: !1, line: 648, type: !23)
!145 = !DILocalVariable(name: "inner_type", scope: !118, file: !1, line: 649, type: !23)
!146 = !DILocalVariable(name: "obj_val", scope: !118, file: !1, line: 654, type: !23)
!147 = !DILocalVariable(name: "ok", scope: !118, file: !1, line: 655, type: !23)
!148 = !DILocalVariable(name: "bs_x", scope: !118, file: !1, line: 669, type: !23)
!149 = !DILocalVariable(name: "ptr", scope: !118, file: !1, line: 672, type: !23)
!150 = !DILocalVariable(name: "cur", scope: !118, file: !1, line: 674, type: !23)
!151 = !DILocalVariable(name: "updated", scope: !118, file: !1, line: 675, type: !23)
!152 = !DILocalVariable(name: "ptr_expr", scope: !118, file: !1, line: 687, type: !23)
!153 = !DILocalVariable(name: "ptr_val", scope: !118, file: !1, line: 688, type: !23)
!154 = !DILocalVariable(name: "_target", scope: !118, file: !1, line: 697, type: !23)
!155 = !DILocation(line: 506, column: 5, scope: !156)
!156 = distinct !DISubprogram(name: "codegen_field_store_at", linkageName: "codegen_field_store_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175}
!158 = !DILocalVariable(name: "fcount", scope: !156, file: !1, line: 442, type: !23)
!159 = !DILocalVariable(name: "fidx", scope: !156, file: !1, line: 444, type: !23)
!160 = !DILocalVariable(name: "use_typed", scope: !156, file: !1, line: 448, type: !23)
!161 = !DILocalVariable(name: "ptr_val", scope: !156, file: !1, line: 449, type: !23)
!162 = !DILocalVariable(name: "struct_ty", scope: !156, file: !1, line: 450, type: !23)
!163 = !DILocalVariable(name: "gep", scope: !156, file: !1, line: 461, type: !23)
!164 = !DILocalVariable(name: "store_val", scope: !156, file: !1, line: 462, type: !23)
!165 = !DILocalVariable(name: "cur_raw", scope: !156, file: !1, line: 464, type: !23)
!166 = !DILocalVariable(name: "cur", scope: !156, file: !1, line: 465, type: !23)
!167 = !DILocalVariable(name: "swapped", scope: !156, file: !1, line: 469, type: !23)
!168 = !DILocalVariable(name: "setter", scope: !156, file: !1, line: 482, type: !23)
!169 = !DILocalVariable(name: "rhs_safe", scope: !156, file: !1, line: 483, type: !23)
!170 = !DILocalVariable(name: "set_args", scope: !156, file: !1, line: 487, type: !23)
!171 = !DILocalVariable(name: "fn_ref", scope: !156, file: !1, line: 488, type: !23)
!172 = !DILocalVariable(name: "recv_ptr", scope: !156, file: !1, line: 492, type: !23)
!173 = !DILocalVariable(name: "st", scope: !156, file: !1, line: 495, type: !23)
!174 = !DILocalVariable(name: "fn_ty", scope: !156, file: !1, line: 498, type: !23)
!175 = !DILocalVariable(name: "fn_ty", scope: !156, file: !1, line: 503, type: !23)
!176 = !DILocation(line: 511, column: 5, scope: !118)
!177 = !DILocation(line: 511, scope: !118)
!178 = !DILocation(line: 538, column: 17, scope: !118)
!179 = !DILocation(line: 544, column: 5, scope: !118)
!180 = !DILocation(line: 544, scope: !118)
!181 = !DILocation(line: 518, column: 17, scope: !118)
!182 = !DILocation(line: 518, scope: !118)
!183 = !DILocation(line: 534, column: 17, scope: !118)
!184 = !DILocation(line: 520, column: 21, scope: !118)
!185 = !DILocation(line: 520, scope: !118)
!186 = !DILocation(line: 525, column: 21, scope: !118)
!187 = !DILocation(line: 527, column: 17, scope: !118)
!188 = !DILocation(line: 527, scope: !118)
!189 = !DILocation(line: 522, column: 32, scope: !118)
!190 = !DILocation(line: 529, column: 21, scope: !118)
!191 = !DILocation(line: 529, scope: !118)
!192 = !DILocation(line: 530, column: 35, scope: !118)
!193 = !DILocation(line: 697, column: 13, scope: !118)
!194 = !DILocation(line: 700, column: 5, scope: !118)
!195 = !DILocation(line: 549, column: 13, scope: !118)
!196 = !DILocation(line: 549, scope: !118)
!197 = !DILocation(line: 584, column: 21, scope: !118)
!198 = !DILocation(line: 552, column: 17, scope: !118)
!199 = !DILocation(line: 555, column: 13, scope: !118)
!200 = !DILocation(line: 555, scope: !118)
!201 = !DILocation(line: 561, column: 21, scope: !118)
!202 = !DILocation(line: 564, column: 21, scope: !118)
!203 = !DILocation(line: 564, scope: !118)
!204 = !DILocation(line: 565, column: 35, scope: !118)
!205 = !DILocation(line: 571, column: 25, scope: !118)
!206 = !DILocation(line: 571, scope: !118)
!207 = !DILocation(line: 581, column: 29, scope: !118)
!208 = !DILocation(line: 584, scope: !118)
!209 = !DILocation(line: 574, column: 33, scope: !118)
!210 = !DILocation(line: 574, scope: !118)
!211 = !DILocation(line: 577, column: 33, scope: !118)
!212 = !DILocation(line: 577, scope: !118)
!213 = !DILocation(line: 578, column: 33, scope: !118)
!214 = !DILocation(line: 578, scope: !118)
!215 = !DILocation(line: 593, column: 13, scope: !118)
!216 = !DILocation(line: 593, scope: !118)
!217 = !DILocation(line: 655, column: 21, scope: !118)
!218 = !DILocation(line: 614, column: 33, scope: !118)
!219 = !DILocation(line: 596, column: 21, scope: !118)
!220 = !DILocation(line: 596, scope: !118)
!221 = !DILocation(line: 599, column: 21, scope: !118)
!222 = !DILocation(line: 599, scope: !118)
!223 = !DILocation(line: 602, column: 25, scope: !118)
!224 = !DILocation(line: 607, column: 21, scope: !118)
!225 = !DILocation(line: 607, scope: !118)
!226 = !DILocation(line: 610, column: 29, scope: !118)
!227 = !DILocation(line: 610, scope: !118)
!228 = !DILocation(line: 611, column: 29, scope: !118)
!229 = !DILocation(line: 611, scope: !118)
!230 = !DILocation(line: 628, column: 21, scope: !118)
!231 = !DILocation(line: 628, scope: !118)
!232 = !DILocation(line: 629, column: 21, scope: !118)
!233 = !DILocation(line: 629, scope: !118)
!234 = !DILocation(line: 638, column: 21, scope: !118)
!235 = !DILocation(line: 635, column: 25, scope: !118)
!236 = !DILocation(line: 637, column: 21, scope: !118)
!237 = !DILocation(line: 637, scope: !118)
!238 = !DILocation(line: 638, scope: !118)
!239 = !DILocation(line: 648, column: 21, scope: !118)
!240 = !DILocation(line: 648, scope: !118)
!241 = !DILocation(line: 649, column: 21, scope: !118)
!242 = !DILocation(line: 649, scope: !118)
!243 = !DILocation(line: 652, column: 25, scope: !118)
!244 = !DILocation(line: 654, column: 21, scope: !118)
!245 = !DILocation(line: 654, scope: !118)
!246 = !DILocation(line: 655, scope: !118)
!247 = !DILocation(line: 675, column: 25, scope: !118)
!248 = !DILocation(line: 667, column: 17, scope: !118)
!249 = !DILocation(line: 669, column: 13, scope: !118)
!250 = !DILocation(line: 669, scope: !118)
!251 = !DILocation(line: 672, column: 21, scope: !118)
!252 = !DILocation(line: 672, scope: !118)
!253 = !DILocation(line: 674, column: 25, scope: !118)
!254 = !DILocation(line: 674, scope: !118)
!255 = !DILocation(line: 675, scope: !118)
!256 = !DILocation(line: 690, column: 29, scope: !118)
!257 = !DILocation(line: 687, column: 17, scope: !118)
!258 = !DILocation(line: 687, scope: !118)
!259 = !DILocation(line: 688, column: 17, scope: !118)
!260 = !DILocation(line: 688, scope: !118)
!261 = !DILocation(line: 697, scope: !118)
!262 = distinct !DISubprogram(name: "codegen_return", linkageName: "codegen_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !263)
!263 = !{!264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276}
!264 = !DILocalVariable(name: "ret_val", scope: !262, file: !1, line: 708, type: !23)
!265 = !DILocalVariable(name: "use_typed", scope: !262, file: !1, line: 709, type: !23)
!266 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !262, file: !1, line: 712, type: !23)
!267 = !DILocalVariable(name: "fn_llvm_ty", scope: !262, file: !1, line: 714, type: !23)
!268 = !DILocalVariable(name: "fn_ret_llvm", scope: !262, file: !1, line: 715, type: !23)
!269 = !DILocalVariable(name: "val", scope: !262, file: !1, line: 720, type: !23)
!270 = !DILocalVariable(name: "rv", scope: !262, file: !1, line: 721, type: !23)
!271 = !DILocalVariable(name: "ret_name", scope: !262, file: !1, line: 725, type: !23)
!272 = !DILocalVariable(name: "typed_rv", scope: !262, file: !1, line: 730, type: !23)
!273 = !DILocalVariable(name: "ret_name", scope: !262, file: !1, line: 748, type: !23)
!274 = !DILocalVariable(name: "zero", scope: !262, file: !1, line: 753, type: !23)
!275 = !DILocalVariable(name: "typed_zero", scope: !262, file: !1, line: 755, type: !23)
!276 = !DILocalVariable(name: "zero", scope: !262, file: !1, line: 762, type: !23)
!277 = !DILocation(line: 708, column: 5, scope: !262)
!278 = !DILocation(line: 708, scope: !262)
!279 = !DILocation(line: 709, column: 5, scope: !262)
!280 = !DILocation(line: 709, scope: !262)
!281 = !DILocation(line: 712, column: 5, scope: !262)
!282 = !DILocation(line: 712, scope: !262)
!283 = !DILocation(line: 714, column: 9, scope: !262)
!284 = !DILocation(line: 714, scope: !262)
!285 = !DILocation(line: 715, column: 9, scope: !262)
!286 = !DILocation(line: 715, scope: !262)
!287 = !DILocation(line: 716, column: 27, scope: !262)
!288 = !DILocation(line: 766, column: 13, scope: !262)
!289 = !DILocation(line: 769, column: 5, scope: !262)
!290 = !DILocation(line: 720, column: 13, scope: !262)
!291 = !DILocation(line: 720, scope: !262)
!292 = !DILocation(line: 721, column: 13, scope: !262)
!293 = !DILocation(line: 721, scope: !262)
!294 = !DILocation(line: 744, column: 13, scope: !262)
!295 = !DILocation(line: 722, column: 29, scope: !262)
!296 = !DILocation(line: 725, column: 17, scope: !262)
!297 = !DILocation(line: 725, scope: !262)
!298 = !DILocation(line: 737, column: 34, scope: !262)
!299 = !DILocation(line: 730, column: 21, scope: !262)
!300 = !DILocation(line: 730, scope: !262)
!301 = !DILocation(line: 733, column: 34, scope: !262)
!302 = !DILocation(line: 748, column: 17, scope: !262)
!303 = !DILocation(line: 748, scope: !262)
!304 = !DILocation(line: 762, column: 17, scope: !262)
!305 = !DILocation(line: 762, scope: !262)
!306 = !DILocation(line: 753, column: 21, scope: !262)
!307 = !DILocation(line: 753, scope: !262)
!308 = !DILocation(line: 755, column: 21, scope: !262)
!309 = !DILocation(line: 755, scope: !262)
!310 = !DILocation(line: 757, column: 36, scope: !262)
!311 = distinct !DISubprogram(name: "detect_expr_type", linkageName: "detect_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !312)
!312 = !{!313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330}
!313 = !DILocalVariable(name: "st", scope: !311, file: !1, line: 790, type: !23)
!314 = !DILocalVariable(name: "t", scope: !311, file: !1, line: 798, type: !23)
!315 = !DILocalVariable(name: "ft", scope: !311, file: !1, line: 804, type: !23)
!316 = !DILocalVariable(name: "callee", scope: !311, file: !1, line: 808, type: !23)
!317 = !DILocalVariable(name: "ret", scope: !311, file: !1, line: 811, type: !23)
!318 = !DILocalVariable(name: "field_name", scope: !311, file: !1, line: 816, type: !23)
!319 = !DILocalVariable(name: "x", scope: !311, file: !1, line: 817, type: !23)
!320 = !DILocalVariable(name: "obj_name", scope: !311, file: !1, line: 820, type: !23)
!321 = !DILocalVariable(name: "obj_type", scope: !311, file: !1, line: 821, type: !23)
!322 = !DILocalVariable(name: "mangled", scope: !311, file: !1, line: 823, type: !23)
!323 = !DILocalVariable(name: "ret", scope: !311, file: !1, line: 824, type: !23)
!324 = !DILocalVariable(name: "elem", scope: !311, file: !1, line: 850, type: !23)
!325 = !DILocalVariable(name: "x", scope: !311, file: !1, line: 855, type: !23)
!326 = !DILocalVariable(name: "xt", scope: !311, file: !1, line: 856, type: !23)
!327 = !DILocalVariable(name: "n", scope: !311, file: !1, line: 857, type: !23)
!328 = !DILocalVariable(name: "target", scope: !311, file: !1, line: 867, type: !23)
!329 = !DILocalVariable(name: "left", scope: !311, file: !1, line: 877, type: !23)
!330 = !DILocalVariable(name: "right", scope: !311, file: !1, line: 887, type: !23)
!331 = !DILocation(line: 784, column: 5, scope: !332)
!332 = distinct !DISubprogram(name: "detect_struct_type", linkageName: "detect_struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334}
!334 = !DILocalVariable(name: "func", scope: !332, file: !1, line: 779, type: !23)
!335 = !DILocation(line: 790, column: 5, scope: !311)
!336 = !DILocation(line: 790, scope: !311)
!337 = !DILocation(line: 791, column: 19, scope: !311)
!338 = !DILocation(line: 892, column: 29, scope: !311)
!339 = !DILocation(line: 901, column: 5, scope: !311)
!340 = !DILocation(line: 794, column: 32, scope: !311)
!341 = !DILocation(line: 795, column: 31, scope: !311)
!342 = !DILocation(line: 798, column: 13, scope: !311)
!343 = !DILocation(line: 798, scope: !311)
!344 = !DILocation(line: 799, column: 26, scope: !311)
!345 = !DILocation(line: 804, column: 13, scope: !311)
!346 = !DILocation(line: 804, scope: !311)
!347 = !DILocation(line: 805, column: 27, scope: !311)
!348 = !DILocation(line: 808, column: 13, scope: !311)
!349 = !DILocation(line: 808, scope: !311)
!350 = !DILocation(line: 831, column: 55, scope: !311)
!351 = !DILocation(line: 811, column: 21, scope: !311)
!352 = !DILocation(line: 811, scope: !311)
!353 = !DILocation(line: 812, column: 36, scope: !311)
!354 = !DILocation(line: 816, column: 21, scope: !311)
!355 = !DILocation(line: 816, scope: !311)
!356 = !DILocation(line: 817, column: 21, scope: !311)
!357 = !DILocation(line: 817, scope: !311)
!358 = !DILocation(line: 825, column: 48, scope: !311)
!359 = !DILocation(line: 820, column: 29, scope: !311)
!360 = !DILocation(line: 820, scope: !311)
!361 = !DILocation(line: 821, column: 29, scope: !311)
!362 = !DILocation(line: 821, scope: !311)
!363 = !DILocation(line: 823, column: 33, scope: !311)
!364 = !DILocation(line: 823, scope: !311)
!365 = !DILocation(line: 824, column: 33, scope: !311)
!366 = !DILocation(line: 824, scope: !311)
!367 = !DILocation(line: 850, column: 13, scope: !311)
!368 = !DILocation(line: 850, scope: !311)
!369 = !DILocation(line: 861, column: 21, scope: !311)
!370 = !DILocation(line: 851, column: 29, scope: !311)
!371 = !DILocation(line: 855, column: 13, scope: !311)
!372 = !DILocation(line: 855, scope: !311)
!373 = !DILocation(line: 856, column: 13, scope: !311)
!374 = !DILocation(line: 856, scope: !311)
!375 = !DILocation(line: 857, column: 13, scope: !311)
!376 = !DILocation(line: 857, scope: !311)
!377 = !DILocation(line: 867, column: 13, scope: !311)
!378 = !DILocation(line: 867, scope: !311)
!379 = !DILocation(line: 870, column: 41, scope: !311)
!380 = !DILocation(line: 869, column: 41, scope: !311)
!381 = !DILocation(line: 877, column: 17, scope: !311)
!382 = !DILocation(line: 877, scope: !311)
!383 = !DILocation(line: 882, column: 29, scope: !311)
!384 = !DILocation(line: 887, column: 17, scope: !311)
!385 = !DILocation(line: 887, scope: !311)
!386 = !DILocation(line: 879, column: 44, scope: !311)
!387 = !DILocation(line: 889, column: 44, scope: !311)
!388 = distinct !DISubprogram(name: "extract_type_annotation", linkageName: "extract_type_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!389 = !DILocation(line: 936, column: 5, scope: !390)
!390 = distinct !DISubprogram(name: "detect_type_from_callee", linkageName: "detect_type_from_callee", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !391)
!391 = !{!392, !393, !394, !395, !396}
!392 = !DILocalVariable(name: "field_name", scope: !390, file: !1, line: 919, type: !23)
!393 = !DILocalVariable(name: "fc", scope: !390, file: !1, line: 921, type: !23)
!394 = !DILocalVariable(name: "x", scope: !390, file: !1, line: 923, type: !23)
!395 = !DILocalVariable(name: "name", scope: !390, file: !1, line: 926, type: !23)
!396 = !DILocalVariable(name: "ch", scope: !390, file: !1, line: 928, type: !23)
!397 = !DILocation(line: 956, column: 26, scope: !388)
!398 = !DILocation(line: 958, column: 5, scope: !388)
!399 = !DILocation(line: 953, column: 24, scope: !388)
!400 = !DILocation(line: 944, column: 40, scope: !388)
!401 = !DILocation(line: 947, column: 21, scope: !388)
!402 = !DILocation(line: 951, column: 21, scope: !388)
!403 = distinct !DISubprogram(name: "is_map_new_call", linkageName: "is_map_new_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !404)
!404 = !{!405, !406, !407, !408}
!405 = !DILocalVariable(name: "func", scope: !403, file: !1, line: 968, type: !23)
!406 = !DILocalVariable(name: "field_name", scope: !403, file: !1, line: 971, type: !23)
!407 = !DILocalVariable(name: "x", scope: !403, file: !1, line: 973, type: !23)
!408 = !DILocalVariable(name: "name", scope: !403, file: !1, line: 976, type: !23)
!409 = !DILocation(line: 987, column: 16, scope: !403)
!410 = !DILocation(line: 989, column: 5, scope: !403)
!411 = !DILocation(line: 968, column: 13, scope: !403)
!412 = !DILocation(line: 968, scope: !403)
!413 = !DILocation(line: 985, column: 13, scope: !403)
!414 = !DILocation(line: 983, column: 24, scope: !403)
!415 = !DILocation(line: 971, column: 21, scope: !403)
!416 = !DILocation(line: 971, scope: !403)
!417 = !DILocation(line: 981, column: 21, scope: !403)
!418 = !DILocation(line: 972, column: 63, scope: !403)
!419 = !DILocation(line: 973, column: 21, scope: !403)
!420 = !DILocation(line: 973, scope: !403)
!421 = !DILocation(line: 979, column: 32, scope: !403)
!422 = !DILocation(line: 976, column: 29, scope: !403)
!423 = !DILocation(line: 976, scope: !403)
!424 = !DILocation(line: 977, column: 29, scope: !403)
!425 = distinct !DISubprogram(name: "apply_compound_op", linkageName: "apply_compound_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !426)
!426 = !{!427, !428, !429}
!427 = !DILocalVariable(name: "b", scope: !425, file: !1, line: 402, type: !23)
!428 = !DILocalVariable(name: "l", scope: !425, file: !1, line: 404, type: !23)
!429 = !DILocalVariable(name: "r", scope: !425, file: !1, line: 408, type: !23)
!430 = !DILocation(line: 402, column: 5, scope: !425)
!431 = !DILocation(line: 402, scope: !425)
!432 = !DILocation(line: 404, column: 5, scope: !425)
!433 = !DILocation(line: 404, scope: !425)
!434 = !DILocation(line: 406, column: 11, scope: !425)
!435 = !DILocation(line: 408, column: 5, scope: !425)
!436 = !DILocation(line: 408, scope: !425)
!437 = !DILocation(line: 410, column: 11, scope: !425)
!438 = !DILocation(line: 423, column: 16, scope: !425)
!439 = !DILocation(line: 425, column: 5, scope: !425)
!440 = !DILocation(line: 413, column: 31, scope: !425)
!441 = !DILocation(line: 414, column: 32, scope: !425)
!442 = !DILocation(line: 415, column: 31, scope: !425)
!443 = !DILocation(line: 416, column: 32, scope: !425)
!444 = !DILocation(line: 417, column: 34, scope: !425)
!445 = !DILocation(line: 418, column: 30, scope: !425)
!446 = !DILocation(line: 419, column: 31, scope: !425)
!447 = !DILocation(line: 420, column: 32, scope: !425)
!448 = !DILocation(line: 421, column: 30, scope: !425)
!449 = !DILocation(line: 422, column: 30, scope: !425)
!450 = distinct !DISubprogram(name: "is_compound_assign", linkageName: "is_compound_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!451 = !DILocation(line: 429, column: 33, scope: !450)
!452 = !DILocation(line: 430, column: 5, scope: !450)
!453 = !DILocation(line: 442, column: 5, scope: !156)
!454 = !DILocation(line: 442, scope: !156)
!455 = !DILocation(line: 444, column: 9, scope: !156)
!456 = !DILocation(line: 444, scope: !156)
!457 = !DILocation(line: 472, column: 9, scope: !156)
!458 = !DILocation(line: 446, column: 13, scope: !156)
!459 = !DILocation(line: 448, column: 9, scope: !156)
!460 = !DILocation(line: 448, scope: !156)
!461 = !DILocation(line: 449, column: 9, scope: !156)
!462 = !DILocation(line: 449, scope: !156)
!463 = !DILocation(line: 450, column: 9, scope: !156)
!464 = !DILocation(line: 450, scope: !156)
!465 = !DILocation(line: 452, column: 21, scope: !156)
!466 = !DILocation(line: 453, column: 23, scope: !156)
!467 = !DILocation(line: 458, column: 23, scope: !156)
!468 = !DILocation(line: 459, column: 21, scope: !156)
!469 = !DILocation(line: 461, column: 9, scope: !156)
!470 = !DILocation(line: 461, scope: !156)
!471 = !DILocation(line: 462, column: 9, scope: !156)
!472 = !DILocation(line: 462, scope: !156)
!473 = !DILocation(line: 455, column: 27, scope: !156)
!474 = !DILocation(line: 464, column: 13, scope: !156)
!475 = !DILocation(line: 464, scope: !156)
!476 = !DILocation(line: 465, column: 13, scope: !156)
!477 = !DILocation(line: 465, scope: !156)
!478 = !DILocation(line: 466, column: 23, scope: !156)
!479 = !DILocation(line: 469, column: 13, scope: !156)
!480 = !DILocation(line: 469, scope: !156)
!481 = !DILocation(line: 480, column: 9, scope: !156)
!482 = !DILocation(line: 482, column: 5, scope: !156)
!483 = !DILocation(line: 482, scope: !156)
!484 = !DILocation(line: 483, column: 5, scope: !156)
!485 = !DILocation(line: 483, scope: !156)
!486 = !DILocation(line: 485, column: 18, scope: !156)
!487 = !DILocation(line: 487, column: 5, scope: !156)
!488 = !DILocation(line: 487, scope: !156)
!489 = !DILocation(line: 488, column: 5, scope: !156)
!490 = !DILocation(line: 488, scope: !156)
!491 = !DILocation(line: 492, column: 9, scope: !156)
!492 = !DILocation(line: 492, scope: !156)
!493 = !DILocation(line: 495, column: 9, scope: !156)
!494 = !DILocation(line: 495, scope: !156)
!495 = !DILocation(line: 498, column: 9, scope: !156)
!496 = !DILocation(line: 498, scope: !156)
!497 = !DILocation(line: 503, column: 9, scope: !156)
!498 = !DILocation(line: 503, scope: !156)
!499 = distinct !DISubprogram(name: "stmt_get_or_declare_fn", linkageName: "stmt_get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !500)
!500 = !{!501, !502}
!501 = !DILocalVariable(name: "existing", scope: !499, file: !1, line: 994, type: !23)
!502 = !DILocalVariable(name: "fn_ty", scope: !499, file: !1, line: 996, type: !23)
!503 = !DILocation(line: 994, column: 5, scope: !499)
!504 = !DILocation(line: 994, scope: !499)
!505 = !DILocation(line: 995, column: 24, scope: !499)
!506 = !DILocation(line: 996, column: 5, scope: !499)
!507 = !DILocation(line: 996, scope: !499)
!508 = !DILocation(line: 997, column: 5, scope: !499)
!509 = distinct !DISubprogram(name: "bitslice_insert", linkageName: "bitslice_insert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !510)
!510 = !{!511, !512, !513, !514, !515, !516, !517, !518, !519, !520, !521, !522, !523, !524, !525, !526}
!511 = !DILocalVariable(name: "hi_val", scope: !509, file: !1, line: 1005, type: !23)
!512 = !DILocalVariable(name: "lo_val", scope: !509, file: !1, line: 1006, type: !23)
!513 = !DILocalVariable(name: "one", scope: !509, file: !1, line: 1007, type: !23)
!514 = !DILocalVariable(name: "diff", scope: !509, file: !1, line: 1008, type: !23)
!515 = !DILocalVariable(name: "width", scope: !509, file: !1, line: 1009, type: !23)
!516 = !DILocalVariable(name: "c64", scope: !509, file: !1, line: 1011, type: !23)
!517 = !DILocalVariable(name: "all_ones", scope: !509, file: !1, line: 1012, type: !23)
!518 = !DILocalVariable(name: "is_full", scope: !509, file: !1, line: 1013, type: !23)
!519 = !DILocalVariable(name: "shl", scope: !509, file: !1, line: 1014, type: !23)
!520 = !DILocalVariable(name: "narrow_mask", scope: !509, file: !1, line: 1015, type: !23)
!521 = !DILocalVariable(name: "mask", scope: !509, file: !1, line: 1016, type: !23)
!522 = !DILocalVariable(name: "shifted_mask", scope: !509, file: !1, line: 1017, type: !23)
!523 = !DILocalVariable(name: "inv_mask", scope: !509, file: !1, line: 1018, type: !23)
!524 = !DILocalVariable(name: "cleared", scope: !509, file: !1, line: 1019, type: !23)
!525 = !DILocalVariable(name: "masked_val", scope: !509, file: !1, line: 1020, type: !23)
!526 = !DILocalVariable(name: "shifted_val", scope: !509, file: !1, line: 1021, type: !23)
!527 = !DILocation(line: 1005, column: 5, scope: !509)
!528 = !DILocation(line: 1005, scope: !509)
!529 = !DILocation(line: 1006, column: 5, scope: !509)
!530 = !DILocation(line: 1006, scope: !509)
!531 = !DILocation(line: 1007, column: 5, scope: !509)
!532 = !DILocation(line: 1007, scope: !509)
!533 = !DILocation(line: 1008, column: 5, scope: !509)
!534 = !DILocation(line: 1008, scope: !509)
!535 = !DILocation(line: 1009, column: 5, scope: !509)
!536 = !DILocation(line: 1009, scope: !509)
!537 = !DILocation(line: 1011, column: 5, scope: !509)
!538 = !DILocation(line: 1011, scope: !509)
!539 = !DILocation(line: 1012, column: 5, scope: !509)
!540 = !DILocation(line: 1012, scope: !509)
!541 = !DILocation(line: 1013, column: 5, scope: !509)
!542 = !DILocation(line: 1013, scope: !509)
!543 = !DILocation(line: 1014, column: 5, scope: !509)
!544 = !DILocation(line: 1014, scope: !509)
!545 = !DILocation(line: 1015, column: 5, scope: !509)
!546 = !DILocation(line: 1015, scope: !509)
!547 = !DILocation(line: 1016, column: 5, scope: !509)
!548 = !DILocation(line: 1016, scope: !509)
!549 = !DILocation(line: 1017, column: 5, scope: !509)
!550 = !DILocation(line: 1017, scope: !509)
!551 = !DILocation(line: 1018, column: 5, scope: !509)
!552 = !DILocation(line: 1018, scope: !509)
!553 = !DILocation(line: 1019, column: 5, scope: !509)
!554 = !DILocation(line: 1019, scope: !509)
!555 = !DILocation(line: 1020, column: 5, scope: !509)
!556 = !DILocation(line: 1020, scope: !509)
!557 = !DILocation(line: 1021, column: 5, scope: !509)
!558 = !DILocation(line: 1021, scope: !509)
!559 = !DILocation(line: 1022, column: 5, scope: !509)
!560 = !DILocation(line: 782, column: 16, scope: !332)
!561 = !DILocation(line: 774, column: 36, scope: !332)
!562 = !DILocation(line: 775, column: 32, scope: !332)
!563 = !DILocation(line: 776, column: 30, scope: !332)
!564 = !DILocation(line: 779, column: 13, scope: !332)
!565 = !DILocation(line: 779, scope: !332)
!566 = !DILocation(line: 780, column: 13, scope: !332)
!567 = !DILocation(line: 912, column: 5, scope: !568)
!568 = distinct !DISubprogram(name: "is_string_method", linkageName: "is_string_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!569 = !DILocation(line: 929, column: 48, scope: !390)
!570 = !DILocation(line: 919, column: 13, scope: !390)
!571 = !DILocation(line: 919, scope: !390)
!572 = !DILocation(line: 921, column: 13, scope: !390)
!573 = !DILocation(line: 921, scope: !390)
!574 = !DILocation(line: 922, column: 27, scope: !390)
!575 = !DILocation(line: 923, column: 13, scope: !390)
!576 = !DILocation(line: 923, scope: !390)
!577 = !DILocation(line: 926, column: 21, scope: !390)
!578 = !DILocation(line: 926, scope: !390)
!579 = !DILocation(line: 928, column: 21, scope: !390)
!580 = !DILocation(line: 928, scope: !390)
!581 = !DILocation(line: 906, column: 26, scope: !568)
!582 = !DILocation(line: 907, column: 25, scope: !568)
!583 = !DILocation(line: 908, column: 29, scope: !568)
!584 = !DILocation(line: 909, column: 29, scope: !568)
!585 = !DILocation(line: 910, column: 28, scope: !568)
!586 = !DILocation(line: 911, column: 27, scope: !568)

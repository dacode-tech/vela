; ModuleID = 'bootstrap/stage2/src/codegen/ir_builder.vl'
source_filename = "bootstrap/stage2/src/codegen/ir_builder.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ICMP_EQ = constant i64 32
@ICMP_NE = constant i64 33
@ICMP_UGT = constant i64 34
@ICMP_UGE = constant i64 35
@ICMP_ULT = constant i64 36
@ICMP_ULE = constant i64 37
@ICMP_SGT = constant i64 38
@ICMP_SGE = constant i64 39
@ICMP_SLT = constant i64 40
@ICMP_SLE = constant i64 41
@FCMP_OEQ = constant i64 1
@FCMP_OGT = constant i64 2
@FCMP_OGE = constant i64 3
@FCMP_OLT = constant i64 4
@FCMP_OLE = constant i64 5
@FCMP_ONE = constant i64 6
@FCMP_ORD = constant i64 7
@FCMP_UNO = constant i64 8
@FCMP_UEQ = constant i64 9
@FCMP_UGT = constant i64 10
@FCMP_UGE = constant i64 11
@FCMP_ULT = constant i64 12
@FCMP_ULE = constant i64 13
@FCMP_UNE = constant i64 14
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare i64 @LLVMDisposeBuilder(i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildUnreachable(i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildSub(i64, i64, i64, i64)

declare i64 @LLVMBuildMul(i64, i64, i64, i64)

declare i64 @LLVMBuildSDiv(i64, i64, i64, i64)

declare i64 @LLVMBuildUDiv(i64, i64, i64, i64)

declare i64 @LLVMBuildSRem(i64, i64, i64, i64)

declare i64 @LLVMBuildURem(i64, i64, i64, i64)

declare i64 @LLVMBuildAnd(i64, i64, i64, i64)

declare i64 @LLVMBuildOr(i64, i64, i64, i64)

declare i64 @LLVMBuildXor(i64, i64, i64, i64)

declare i64 @LLVMBuildShl(i64, i64, i64, i64)

declare i64 @LLVMBuildAShr(i64, i64, i64, i64)

declare i64 @LLVMBuildLShr(i64, i64, i64, i64)

declare i64 @LLVMBuildNeg(i64, i64, i64)

declare i64 @LLVMBuildNot(i64, i64, i64)

declare i64 @LLVMBuildFAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildFSub(i64, i64, i64, i64)

declare i64 @LLVMBuildFMul(i64, i64, i64, i64)

declare i64 @LLVMBuildFDiv(i64, i64, i64, i64)

declare i64 @LLVMBuildFNeg(i64, i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildGEP2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMBuildStructGEP2(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildGlobalStringPtr(i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildFCmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildFPToSI(i64, i64, i64, i64)

declare i64 @LLVMBuildFPToUI(i64, i64, i64, i64)

declare i64 @LLVMBuildSIToFP(i64, i64, i64, i64)

declare i64 @LLVMBuildUIToFP(i64, i64, i64, i64)

declare i64 @LLVMBuildFPTrunc(i64, i64, i64, i64)

declare i64 @LLVMBuildFPExt(i64, i64, i64, i64)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMBuildSelect(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, i64)

declare i64 @LLVMBuildSwitch(i64, i64, i64, i64)

declare i64 @LLVMAddIncoming(i64, i64, i64, i64)

declare i64 @LLVMAddCase(i64, i64, i64)

define i64 @IrBuilder.__field_get_handle(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %handle = load i64, ptr %f.ptr, align 8
  ret i64 %handle
}

define i64 @IrBuilder.__field_set_handle(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IrBuilder.new(i64 %0) !dbg !2 {
entry:
  %ctx_handle = alloca i64, align 8
  store i64 %0, ptr %ctx_handle, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %ctx_handle1 = load i64, ptr %ctx_handle, align 8, !dbg !5, !tbaa !6
  %call = call i64 @LLVMCreateBuilderInContext(i64 %ctx_handle1), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @IrBuilder.dispose(i64 %0) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %handle = load i64, ptr %field, align 8, !dbg !5
  %call = call i64 @LLVMDisposeBuilder(i64 %handle), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @IrBuilder.position_at_end(i64 %0, i64 %1) !dbg !11 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %block = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %block, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %handle = load i64, ptr %field, align 8, !dbg !5
  %block2 = load i64, ptr %block, align 8, !dbg !5, !tbaa !6
  %call = call i64 @LLVMPositionBuilderAtEnd(i64 %handle, i64 %block2), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @IrBuilder.get_insert_block(i64 %0) !dbg !12 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %handle = load i64, ptr %field, align 8, !dbg !13
  %call = call i64 @LLVMGetInsertBlock(i64 %handle), !dbg !13
  ret i64 %call, !dbg !13
}

define i64 @IrBuilder.ret(i64 %0, i64 %1) !dbg !14 {
entry:
  %self = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %self, align 8, !dbg !13
  %val = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %val, align 8, !dbg !13
  %self1 = load i64, ptr %self, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %handle = load i64, ptr %field, align 8, !dbg !15
  %val2 = load i64, ptr %val, align 8, !dbg !15, !tbaa !6
  %call = call i64 @LLVMBuildRet(i64 %handle, i64 %val2), !dbg !15
  ret i64 %call, !dbg !15
}

define i64 @IrBuilder.ret_void(i64 %0) !dbg !16 {
entry:
  %self = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %self, align 8, !dbg !15
  %self1 = load i64, ptr %self, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %handle = load i64, ptr %field, align 8, !dbg !17
  %call = call i64 @LLVMBuildRetVoid(i64 %handle), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @IrBuilder.br(i64 %0, i64 %1) !dbg !18 {
entry:
  %self = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %self, align 8, !dbg !17
  %dest = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %dest, align 8, !dbg !17
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %handle = load i64, ptr %field, align 8, !dbg !19
  %dest2 = load i64, ptr %dest, align 8, !dbg !19, !tbaa !6
  %call = call i64 @LLVMBuildBr(i64 %handle, i64 %dest2), !dbg !19
  ret i64 %call, !dbg !19
}

define i64 @IrBuilder.cond_br(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !20 {
entry:
  %self = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %self, align 8, !dbg !19
  %cond = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %cond, align 8, !dbg !19
  %then_bb = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %then_bb, align 8, !dbg !19
  %else_bb = alloca i64, align 8, !dbg !19
  store i64 %3, ptr %else_bb, align 8, !dbg !19
  %self1 = load i64, ptr %self, align 8, !dbg !21, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %handle = load i64, ptr %field, align 8, !dbg !21
  %cond2 = load i64, ptr %cond, align 8, !dbg !21, !tbaa !6
  %then_bb3 = load i64, ptr %then_bb, align 8, !dbg !21, !tbaa !6
  %else_bb4 = load i64, ptr %else_bb, align 8, !dbg !21, !tbaa !6
  %call = call i64 @LLVMBuildCondBr(i64 %handle, i64 %cond2, i64 %then_bb3, i64 %else_bb4), !dbg !21
  ret i64 %call, !dbg !21
}

define i64 @IrBuilder.unreachable(i64 %0) !dbg !22 {
entry:
  %self = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %self, align 8, !dbg !21
  %self1 = load i64, ptr %self, align 8, !dbg !23, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !23
  %handle = load i64, ptr %field, align 8, !dbg !23
  %call = call i64 @LLVMBuildUnreachable(i64 %handle), !dbg !23
  ret i64 %call, !dbg !23
}

define i64 @IrBuilder.add(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !24 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %lhs = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %lhs, align 8, !dbg !23
  %rhs = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %rhs, align 8, !dbg !23
  %name = alloca i64, align 8, !dbg !23
  store i64 %3, ptr %name, align 8, !dbg !23
  %self1 = load i64, ptr %self, align 8, !dbg !25, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %handle = load i64, ptr %field, align 8, !dbg !25
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !25, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !25, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !25, !tbaa !6
  %call = call i64 @LLVMBuildAdd(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !25
  ret i64 %call, !dbg !25
}

define i64 @IrBuilder.sub(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !26 {
entry:
  %self = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %self, align 8, !dbg !25
  %lhs = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %lhs, align 8, !dbg !25
  %rhs = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %rhs, align 8, !dbg !25
  %name = alloca i64, align 8, !dbg !25
  store i64 %3, ptr %name, align 8, !dbg !25
  %self1 = load i64, ptr %self, align 8, !dbg !27, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %handle = load i64, ptr %field, align 8, !dbg !27
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !27, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !27, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !27, !tbaa !6
  %call = call i64 @LLVMBuildSub(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !27
  ret i64 %call, !dbg !27
}

define i64 @IrBuilder.mul(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !28 {
entry:
  %self = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %self, align 8, !dbg !27
  %lhs = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %lhs, align 8, !dbg !27
  %rhs = alloca i64, align 8, !dbg !27
  store i64 %2, ptr %rhs, align 8, !dbg !27
  %name = alloca i64, align 8, !dbg !27
  store i64 %3, ptr %name, align 8, !dbg !27
  %self1 = load i64, ptr %self, align 8, !dbg !29, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %handle = load i64, ptr %field, align 8, !dbg !29
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !29, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !29, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !29, !tbaa !6
  %call = call i64 @LLVMBuildMul(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !29
  ret i64 %call, !dbg !29
}

define i64 @IrBuilder.sdiv(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !30 {
entry:
  %self = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %self, align 8, !dbg !29
  %lhs = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %lhs, align 8, !dbg !29
  %rhs = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %rhs, align 8, !dbg !29
  %name = alloca i64, align 8, !dbg !29
  store i64 %3, ptr %name, align 8, !dbg !29
  %self1 = load i64, ptr %self, align 8, !dbg !31, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %handle = load i64, ptr %field, align 8, !dbg !31
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !31, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !31, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !31, !tbaa !6
  %call = call i64 @LLVMBuildSDiv(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !31
  ret i64 %call, !dbg !31
}

define i64 @IrBuilder.udiv(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !32 {
entry:
  %self = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %self, align 8, !dbg !31
  %lhs = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %lhs, align 8, !dbg !31
  %rhs = alloca i64, align 8, !dbg !31
  store i64 %2, ptr %rhs, align 8, !dbg !31
  %name = alloca i64, align 8, !dbg !31
  store i64 %3, ptr %name, align 8, !dbg !31
  %self1 = load i64, ptr %self, align 8, !dbg !33, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !33
  %handle = load i64, ptr %field, align 8, !dbg !33
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !33, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !33, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !33, !tbaa !6
  %call = call i64 @LLVMBuildUDiv(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !33
  ret i64 %call, !dbg !33
}

define i64 @IrBuilder.srem(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !34 {
entry:
  %self = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %self, align 8, !dbg !33
  %lhs = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %lhs, align 8, !dbg !33
  %rhs = alloca i64, align 8, !dbg !33
  store i64 %2, ptr %rhs, align 8, !dbg !33
  %name = alloca i64, align 8, !dbg !33
  store i64 %3, ptr %name, align 8, !dbg !33
  %self1 = load i64, ptr %self, align 8, !dbg !35, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %handle = load i64, ptr %field, align 8, !dbg !35
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !35, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !35, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !35, !tbaa !6
  %call = call i64 @LLVMBuildSRem(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !35
  ret i64 %call, !dbg !35
}

define i64 @IrBuilder.urem(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !36 {
entry:
  %self = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %self, align 8, !dbg !35
  %lhs = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %lhs, align 8, !dbg !35
  %rhs = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %rhs, align 8, !dbg !35
  %name = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %name, align 8, !dbg !35
  %self1 = load i64, ptr %self, align 8, !dbg !37, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %handle = load i64, ptr %field, align 8, !dbg !37
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !37, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !37, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !37, !tbaa !6
  %call = call i64 @LLVMBuildURem(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !37
  ret i64 %call, !dbg !37
}

define i64 @IrBuilder.and_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !38 {
entry:
  %self = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %self, align 8, !dbg !37
  %lhs = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %lhs, align 8, !dbg !37
  %rhs = alloca i64, align 8, !dbg !37
  store i64 %2, ptr %rhs, align 8, !dbg !37
  %name = alloca i64, align 8, !dbg !37
  store i64 %3, ptr %name, align 8, !dbg !37
  %self1 = load i64, ptr %self, align 8, !dbg !39, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %handle = load i64, ptr %field, align 8, !dbg !39
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !39, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !39, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !39, !tbaa !6
  %call = call i64 @LLVMBuildAnd(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !39
  ret i64 %call, !dbg !39
}

define i64 @IrBuilder.or_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !40 {
entry:
  %self = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %self, align 8, !dbg !39
  %lhs = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %lhs, align 8, !dbg !39
  %rhs = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %rhs, align 8, !dbg !39
  %name = alloca i64, align 8, !dbg !39
  store i64 %3, ptr %name, align 8, !dbg !39
  %self1 = load i64, ptr %self, align 8, !dbg !41, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %handle = load i64, ptr %field, align 8, !dbg !41
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !41, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !41, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !41, !tbaa !6
  %call = call i64 @LLVMBuildOr(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !41
  ret i64 %call, !dbg !41
}

define i64 @IrBuilder.xor_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !42 {
entry:
  %self = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %self, align 8, !dbg !41
  %lhs = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %lhs, align 8, !dbg !41
  %rhs = alloca i64, align 8, !dbg !41
  store i64 %2, ptr %rhs, align 8, !dbg !41
  %name = alloca i64, align 8, !dbg !41
  store i64 %3, ptr %name, align 8, !dbg !41
  %self1 = load i64, ptr %self, align 8, !dbg !43, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %handle = load i64, ptr %field, align 8, !dbg !43
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !43, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !43, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !43, !tbaa !6
  %call = call i64 @LLVMBuildXor(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !43
  ret i64 %call, !dbg !43
}

define i64 @IrBuilder.shl(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !44 {
entry:
  %self = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %self, align 8, !dbg !43
  %lhs = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %lhs, align 8, !dbg !43
  %rhs = alloca i64, align 8, !dbg !43
  store i64 %2, ptr %rhs, align 8, !dbg !43
  %name = alloca i64, align 8, !dbg !43
  store i64 %3, ptr %name, align 8, !dbg !43
  %self1 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %handle = load i64, ptr %field, align 8, !dbg !45
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !45, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !45, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !45, !tbaa !6
  %call = call i64 @LLVMBuildShl(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !45
  ret i64 %call, !dbg !45
}

define i64 @IrBuilder.ashr(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !46 {
entry:
  %self = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %self, align 8, !dbg !45
  %lhs = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %lhs, align 8, !dbg !45
  %rhs = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %rhs, align 8, !dbg !45
  %name = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %name, align 8, !dbg !45
  %self1 = load i64, ptr %self, align 8, !dbg !47, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %handle = load i64, ptr %field, align 8, !dbg !47
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !47, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !47, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !47, !tbaa !6
  %call = call i64 @LLVMBuildAShr(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !47
  ret i64 %call, !dbg !47
}

define i64 @IrBuilder.lshr(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %self, align 8, !dbg !47
  %lhs = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %lhs, align 8, !dbg !47
  %rhs = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %rhs, align 8, !dbg !47
  %name = alloca i64, align 8, !dbg !47
  store i64 %3, ptr %name, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !49, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %handle = load i64, ptr %field, align 8, !dbg !49
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !49, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !49, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !49, !tbaa !6
  %call = call i64 @LLVMBuildLShr(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !49
  ret i64 %call, !dbg !49
}

define i64 @IrBuilder.neg(i64 %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %self = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %self, align 8, !dbg !49
  %val = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %val, align 8, !dbg !49
  %name = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %name, align 8, !dbg !49
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %handle = load i64, ptr %field, align 8, !dbg !51
  %val2 = load i64, ptr %val, align 8, !dbg !51, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !51, !tbaa !6
  %call = call i64 @LLVMBuildNeg(i64 %handle, i64 %val2, i64 %name3), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @IrBuilder.not_op(i64 %0, i64 %1, i64 %2) !dbg !52 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %val = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %val, align 8, !dbg !51
  %name = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %name, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !53, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %handle = load i64, ptr %field, align 8, !dbg !53
  %val2 = load i64, ptr %val, align 8, !dbg !53, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %call = call i64 @LLVMBuildNot(i64 %handle, i64 %val2, i64 %name3), !dbg !53
  ret i64 %call, !dbg !53
}

define i64 @IrBuilder.fadd(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !54 {
entry:
  %self = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %self, align 8, !dbg !53
  %lhs = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %lhs, align 8, !dbg !53
  %rhs = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %rhs, align 8, !dbg !53
  %name = alloca i64, align 8, !dbg !53
  store i64 %3, ptr %name, align 8, !dbg !53
  %self1 = load i64, ptr %self, align 8, !dbg !55, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %handle = load i64, ptr %field, align 8, !dbg !55
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !55, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !55, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !55, !tbaa !6
  %call = call i64 @LLVMBuildFAdd(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !55
  ret i64 %call, !dbg !55
}

define i64 @IrBuilder.fsub(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !56 {
entry:
  %self = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %self, align 8, !dbg !55
  %lhs = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %lhs, align 8, !dbg !55
  %rhs = alloca i64, align 8, !dbg !55
  store i64 %2, ptr %rhs, align 8, !dbg !55
  %name = alloca i64, align 8, !dbg !55
  store i64 %3, ptr %name, align 8, !dbg !55
  %self1 = load i64, ptr %self, align 8, !dbg !57, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %handle = load i64, ptr %field, align 8, !dbg !57
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !57, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !57, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !57, !tbaa !6
  %call = call i64 @LLVMBuildFSub(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !57
  ret i64 %call, !dbg !57
}

define i64 @IrBuilder.fmul(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !58 {
entry:
  %self = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %self, align 8, !dbg !57
  %lhs = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %lhs, align 8, !dbg !57
  %rhs = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %rhs, align 8, !dbg !57
  %name = alloca i64, align 8, !dbg !57
  store i64 %3, ptr %name, align 8, !dbg !57
  %self1 = load i64, ptr %self, align 8, !dbg !59, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %handle = load i64, ptr %field, align 8, !dbg !59
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !59, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !59, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !59, !tbaa !6
  %call = call i64 @LLVMBuildFMul(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !59
  ret i64 %call, !dbg !59
}

define i64 @IrBuilder.fdiv(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !60 {
entry:
  %self = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %self, align 8, !dbg !59
  %lhs = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %lhs, align 8, !dbg !59
  %rhs = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %rhs, align 8, !dbg !59
  %name = alloca i64, align 8, !dbg !59
  store i64 %3, ptr %name, align 8, !dbg !59
  %self1 = load i64, ptr %self, align 8, !dbg !61, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %handle = load i64, ptr %field, align 8, !dbg !61
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !61, !tbaa !6
  %rhs3 = load i64, ptr %rhs, align 8, !dbg !61, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !61, !tbaa !6
  %call = call i64 @LLVMBuildFDiv(i64 %handle, i64 %lhs2, i64 %rhs3, i64 %name4), !dbg !61
  ret i64 %call, !dbg !61
}

define i64 @IrBuilder.fneg(i64 %0, i64 %1, i64 %2) !dbg !62 {
entry:
  %self = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %self, align 8, !dbg !61
  %val = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %val, align 8, !dbg !61
  %name = alloca i64, align 8, !dbg !61
  store i64 %2, ptr %name, align 8, !dbg !61
  %self1 = load i64, ptr %self, align 8, !dbg !63, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %handle = load i64, ptr %field, align 8, !dbg !63
  %val2 = load i64, ptr %val, align 8, !dbg !63, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !63, !tbaa !6
  %call = call i64 @LLVMBuildFNeg(i64 %handle, i64 %val2, i64 %name3), !dbg !63
  ret i64 %call, !dbg !63
}

define i64 @IrBuilder.alloca(i64 %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %self = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %self, align 8, !dbg !63
  %ty = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %ty, align 8, !dbg !63
  %name = alloca i64, align 8, !dbg !63
  store i64 %2, ptr %name, align 8, !dbg !63
  %self1 = load i64, ptr %self, align 8, !dbg !65, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %handle = load i64, ptr %field, align 8, !dbg !65
  %ty2 = load i64, ptr %ty, align 8, !dbg !65, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !65, !tbaa !6
  %call = call i64 @LLVMBuildAlloca(i64 %handle, i64 %ty2, i64 %name3), !dbg !65
  ret i64 %call, !dbg !65
}

define i64 @IrBuilder.load(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !66 {
entry:
  %self = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %self, align 8, !dbg !65
  %ty = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %ty, align 8, !dbg !65
  %ptr = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %ptr, align 8, !dbg !65
  %name = alloca i64, align 8, !dbg !65
  store i64 %3, ptr %name, align 8, !dbg !65
  %self1 = load i64, ptr %self, align 8, !dbg !67, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %handle = load i64, ptr %field, align 8, !dbg !67
  %ty2 = load i64, ptr %ty, align 8, !dbg !67, !tbaa !6
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !67, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !67, !tbaa !6
  %call = call i64 @LLVMBuildLoad2(i64 %handle, i64 %ty2, i64 %ptr3, i64 %name4), !dbg !67
  ret i64 %call, !dbg !67
}

define i64 @IrBuilder.store(i64 %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %self = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %self, align 8, !dbg !67
  %val = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %val, align 8, !dbg !67
  %ptr = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %ptr, align 8, !dbg !67
  %self1 = load i64, ptr %self, align 8, !dbg !69, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  %handle = load i64, ptr %field, align 8, !dbg !69
  %val2 = load i64, ptr %val, align 8, !dbg !69, !tbaa !6
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !69, !tbaa !6
  %call = call i64 @LLVMBuildStore(i64 %handle, i64 %val2, i64 %ptr3), !dbg !69
  ret i64 %call, !dbg !69
}

define i64 @IrBuilder.gep(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !70 {
entry:
  %self = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %self, align 8, !dbg !69
  %ty = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %ty, align 8, !dbg !69
  %ptr = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %ptr, align 8, !dbg !69
  %indices_ptr = alloca i64, align 8, !dbg !69
  store i64 %3, ptr %indices_ptr, align 8, !dbg !69
  %num_indices = alloca i64, align 8, !dbg !69
  store i64 %4, ptr %num_indices, align 8, !dbg !69
  %name = alloca i64, align 8, !dbg !69
  store i64 %5, ptr %name, align 8, !dbg !69
  %self1 = load i64, ptr %self, align 8, !dbg !71, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %handle = load i64, ptr %field, align 8, !dbg !71
  %ty2 = load i64, ptr %ty, align 8, !dbg !71, !tbaa !6
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !71, !tbaa !6
  %indices_ptr4 = load i64, ptr %indices_ptr, align 8, !dbg !71, !tbaa !6
  %num_indices5 = load i64, ptr %num_indices, align 8, !dbg !71, !tbaa !6
  %name6 = load i64, ptr %name, align 8, !dbg !71, !tbaa !6
  %call = call i64 @LLVMBuildGEP2(i64 %handle, i64 %ty2, i64 %ptr3, i64 %indices_ptr4, i64 %num_indices5, i64 %name6), !dbg !71
  ret i64 %call, !dbg !71
}

define i64 @IrBuilder.struct_gep(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !72 {
entry:
  %self = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %self, align 8, !dbg !71
  %ty = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %ty, align 8, !dbg !71
  %ptr = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %ptr, align 8, !dbg !71
  %index = alloca i64, align 8, !dbg !71
  store i64 %3, ptr %index, align 8, !dbg !71
  %name = alloca i64, align 8, !dbg !71
  store i64 %4, ptr %name, align 8, !dbg !71
  %self1 = load i64, ptr %self, align 8, !dbg !73, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !73
  %handle = load i64, ptr %field, align 8, !dbg !73
  %ty2 = load i64, ptr %ty, align 8, !dbg !73, !tbaa !6
  %ptr3 = load i64, ptr %ptr, align 8, !dbg !73, !tbaa !6
  %index4 = load i64, ptr %index, align 8, !dbg !73, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !73, !tbaa !6
  %call = call i64 @LLVMBuildStructGEP2(i64 %handle, i64 %ty2, i64 %ptr3, i64 %index4, i64 %name5), !dbg !73
  ret i64 %call, !dbg !73
}

define i64 @IrBuilder.global_string_ptr(i64 %0, i64 %1, i64 %2) !dbg !74 {
entry:
  %self = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %self, align 8, !dbg !73
  %text = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %text, align 8, !dbg !73
  %name = alloca i64, align 8, !dbg !73
  store i64 %2, ptr %name, align 8, !dbg !73
  %self1 = load i64, ptr %self, align 8, !dbg !75, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %handle = load i64, ptr %field, align 8, !dbg !75
  %text2 = load i64, ptr %text, align 8, !dbg !75, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !75, !tbaa !6
  %call = call i64 @LLVMBuildGlobalStringPtr(i64 %handle, i64 %text2, i64 %name3), !dbg !75
  ret i64 %call, !dbg !75
}

define i64 @IrBuilder.icmp(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !76 {
entry:
  %self = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %self, align 8, !dbg !75
  %pred = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %pred, align 8, !dbg !75
  %lhs = alloca i64, align 8, !dbg !75
  store i64 %2, ptr %lhs, align 8, !dbg !75
  %rhs = alloca i64, align 8, !dbg !75
  store i64 %3, ptr %rhs, align 8, !dbg !75
  %name = alloca i64, align 8, !dbg !75
  store i64 %4, ptr %name, align 8, !dbg !75
  %self1 = load i64, ptr %self, align 8, !dbg !77, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %handle = load i64, ptr %field, align 8, !dbg !77
  %pred2 = load i64, ptr %pred, align 8, !dbg !77, !tbaa !6
  %lhs3 = load i64, ptr %lhs, align 8, !dbg !77, !tbaa !6
  %rhs4 = load i64, ptr %rhs, align 8, !dbg !77, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !77, !tbaa !6
  %call = call i64 @LLVMBuildICmp(i64 %handle, i64 %pred2, i64 %lhs3, i64 %rhs4, i64 %name5), !dbg !77
  ret i64 %call, !dbg !77
}

define i64 @IrBuilder.fcmp(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !78 {
entry:
  %self = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %self, align 8, !dbg !77
  %pred = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pred, align 8, !dbg !77
  %lhs = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %lhs, align 8, !dbg !77
  %rhs = alloca i64, align 8, !dbg !77
  store i64 %3, ptr %rhs, align 8, !dbg !77
  %name = alloca i64, align 8, !dbg !77
  store i64 %4, ptr %name, align 8, !dbg !77
  %self1 = load i64, ptr %self, align 8, !dbg !79, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %handle = load i64, ptr %field, align 8, !dbg !79
  %pred2 = load i64, ptr %pred, align 8, !dbg !79, !tbaa !6
  %lhs3 = load i64, ptr %lhs, align 8, !dbg !79, !tbaa !6
  %rhs4 = load i64, ptr %rhs, align 8, !dbg !79, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !79, !tbaa !6
  %call = call i64 @LLVMBuildFCmp(i64 %handle, i64 %pred2, i64 %lhs3, i64 %rhs4, i64 %name5), !dbg !79
  ret i64 %call, !dbg !79
}

define i64 @IrBuilder.trunc(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !80 {
entry:
  %self = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %self, align 8, !dbg !79
  %val = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %val, align 8, !dbg !79
  %dest_ty = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %dest_ty, align 8, !dbg !79
  %name = alloca i64, align 8, !dbg !79
  store i64 %3, ptr %name, align 8, !dbg !79
  %self1 = load i64, ptr %self, align 8, !dbg !81, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %handle = load i64, ptr %field, align 8, !dbg !81
  %val2 = load i64, ptr %val, align 8, !dbg !81, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !81, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !81, !tbaa !6
  %call = call i64 @LLVMBuildTrunc(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !81
  ret i64 %call, !dbg !81
}

define i64 @IrBuilder.zext(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !82 {
entry:
  %self = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %self, align 8, !dbg !81
  %val = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %val, align 8, !dbg !81
  %dest_ty = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %dest_ty, align 8, !dbg !81
  %name = alloca i64, align 8, !dbg !81
  store i64 %3, ptr %name, align 8, !dbg !81
  %self1 = load i64, ptr %self, align 8, !dbg !83, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !83
  %handle = load i64, ptr %field, align 8, !dbg !83
  %val2 = load i64, ptr %val, align 8, !dbg !83, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !83, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !83, !tbaa !6
  %call = call i64 @LLVMBuildZExt(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !83
  ret i64 %call, !dbg !83
}

define i64 @IrBuilder.sext(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !84 {
entry:
  %self = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %self, align 8, !dbg !83
  %val = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %val, align 8, !dbg !83
  %dest_ty = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %dest_ty, align 8, !dbg !83
  %name = alloca i64, align 8, !dbg !83
  store i64 %3, ptr %name, align 8, !dbg !83
  %self1 = load i64, ptr %self, align 8, !dbg !85, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !85
  %handle = load i64, ptr %field, align 8, !dbg !85
  %val2 = load i64, ptr %val, align 8, !dbg !85, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !85, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !85, !tbaa !6
  %call = call i64 @LLVMBuildSExt(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !85
  ret i64 %call, !dbg !85
}

define i64 @IrBuilder.bitcast(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !86 {
entry:
  %self = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %self, align 8, !dbg !85
  %val = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %val, align 8, !dbg !85
  %dest_ty = alloca i64, align 8, !dbg !85
  store i64 %2, ptr %dest_ty, align 8, !dbg !85
  %name = alloca i64, align 8, !dbg !85
  store i64 %3, ptr %name, align 8, !dbg !85
  %self1 = load i64, ptr %self, align 8, !dbg !87, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %handle = load i64, ptr %field, align 8, !dbg !87
  %val2 = load i64, ptr %val, align 8, !dbg !87, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !87, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !87, !tbaa !6
  %call = call i64 @LLVMBuildBitCast(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !87
  ret i64 %call, !dbg !87
}

define i64 @IrBuilder.int_to_ptr(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !88 {
entry:
  %self = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %self, align 8, !dbg !87
  %val = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %val, align 8, !dbg !87
  %dest_ty = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %dest_ty, align 8, !dbg !87
  %name = alloca i64, align 8, !dbg !87
  store i64 %3, ptr %name, align 8, !dbg !87
  %self1 = load i64, ptr %self, align 8, !dbg !89, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !89
  %handle = load i64, ptr %field, align 8, !dbg !89
  %val2 = load i64, ptr %val, align 8, !dbg !89, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !89, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !89, !tbaa !6
  %call = call i64 @LLVMBuildIntToPtr(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !89
  ret i64 %call, !dbg !89
}

define i64 @IrBuilder.ptr_to_int(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !90 {
entry:
  %self = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %self, align 8, !dbg !89
  %val = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %val, align 8, !dbg !89
  %dest_ty = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %dest_ty, align 8, !dbg !89
  %name = alloca i64, align 8, !dbg !89
  store i64 %3, ptr %name, align 8, !dbg !89
  %self1 = load i64, ptr %self, align 8, !dbg !91, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %handle = load i64, ptr %field, align 8, !dbg !91
  %val2 = load i64, ptr %val, align 8, !dbg !91, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !91, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !91, !tbaa !6
  %call = call i64 @LLVMBuildPtrToInt(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !91
  ret i64 %call, !dbg !91
}

define i64 @IrBuilder.fp_to_si(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !92 {
entry:
  %self = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %self, align 8, !dbg !91
  %val = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %val, align 8, !dbg !91
  %dest_ty = alloca i64, align 8, !dbg !91
  store i64 %2, ptr %dest_ty, align 8, !dbg !91
  %name = alloca i64, align 8, !dbg !91
  store i64 %3, ptr %name, align 8, !dbg !91
  %self1 = load i64, ptr %self, align 8, !dbg !93, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !93
  %handle = load i64, ptr %field, align 8, !dbg !93
  %val2 = load i64, ptr %val, align 8, !dbg !93, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !93, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !93, !tbaa !6
  %call = call i64 @LLVMBuildFPToSI(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !93
  ret i64 %call, !dbg !93
}

define i64 @IrBuilder.fp_to_ui(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !94 {
entry:
  %self = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %self, align 8, !dbg !93
  %val = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %val, align 8, !dbg !93
  %dest_ty = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %dest_ty, align 8, !dbg !93
  %name = alloca i64, align 8, !dbg !93
  store i64 %3, ptr %name, align 8, !dbg !93
  %self1 = load i64, ptr %self, align 8, !dbg !95, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !95
  %handle = load i64, ptr %field, align 8, !dbg !95
  %val2 = load i64, ptr %val, align 8, !dbg !95, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !95, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !95, !tbaa !6
  %call = call i64 @LLVMBuildFPToUI(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !95
  ret i64 %call, !dbg !95
}

define i64 @IrBuilder.si_to_fp(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !96 {
entry:
  %self = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %self, align 8, !dbg !95
  %val = alloca i64, align 8, !dbg !95
  store i64 %1, ptr %val, align 8, !dbg !95
  %dest_ty = alloca i64, align 8, !dbg !95
  store i64 %2, ptr %dest_ty, align 8, !dbg !95
  %name = alloca i64, align 8, !dbg !95
  store i64 %3, ptr %name, align 8, !dbg !95
  %self1 = load i64, ptr %self, align 8, !dbg !97, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !97
  %handle = load i64, ptr %field, align 8, !dbg !97
  %val2 = load i64, ptr %val, align 8, !dbg !97, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !97, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !97, !tbaa !6
  %call = call i64 @LLVMBuildSIToFP(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !97
  ret i64 %call, !dbg !97
}

define i64 @IrBuilder.ui_to_fp(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !98 {
entry:
  %self = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %self, align 8, !dbg !97
  %val = alloca i64, align 8, !dbg !97
  store i64 %1, ptr %val, align 8, !dbg !97
  %dest_ty = alloca i64, align 8, !dbg !97
  store i64 %2, ptr %dest_ty, align 8, !dbg !97
  %name = alloca i64, align 8, !dbg !97
  store i64 %3, ptr %name, align 8, !dbg !97
  %self1 = load i64, ptr %self, align 8, !dbg !99, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %handle = load i64, ptr %field, align 8, !dbg !99
  %val2 = load i64, ptr %val, align 8, !dbg !99, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !99, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !99, !tbaa !6
  %call = call i64 @LLVMBuildUIToFP(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !99
  ret i64 %call, !dbg !99
}

define i64 @IrBuilder.fp_trunc(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !100 {
entry:
  %self = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %self, align 8, !dbg !99
  %val = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %val, align 8, !dbg !99
  %dest_ty = alloca i64, align 8, !dbg !99
  store i64 %2, ptr %dest_ty, align 8, !dbg !99
  %name = alloca i64, align 8, !dbg !99
  store i64 %3, ptr %name, align 8, !dbg !99
  %self1 = load i64, ptr %self, align 8, !dbg !101, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !101
  %handle = load i64, ptr %field, align 8, !dbg !101
  %val2 = load i64, ptr %val, align 8, !dbg !101, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !101, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !101, !tbaa !6
  %call = call i64 @LLVMBuildFPTrunc(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !101
  ret i64 %call, !dbg !101
}

define i64 @IrBuilder.fp_ext(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !102 {
entry:
  %self = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %self, align 8, !dbg !101
  %val = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %val, align 8, !dbg !101
  %dest_ty = alloca i64, align 8, !dbg !101
  store i64 %2, ptr %dest_ty, align 8, !dbg !101
  %name = alloca i64, align 8, !dbg !101
  store i64 %3, ptr %name, align 8, !dbg !101
  %self1 = load i64, ptr %self, align 8, !dbg !103, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %handle = load i64, ptr %field, align 8, !dbg !103
  %val2 = load i64, ptr %val, align 8, !dbg !103, !tbaa !6
  %dest_ty3 = load i64, ptr %dest_ty, align 8, !dbg !103, !tbaa !6
  %name4 = load i64, ptr %name, align 8, !dbg !103, !tbaa !6
  %call = call i64 @LLVMBuildFPExt(i64 %handle, i64 %val2, i64 %dest_ty3, i64 %name4), !dbg !103
  ret i64 %call, !dbg !103
}

define i64 @IrBuilder.call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !104 {
entry:
  %self = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %self, align 8, !dbg !103
  %fn_ty = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %fn_ty, align 8, !dbg !103
  %fn_val = alloca i64, align 8, !dbg !103
  store i64 %2, ptr %fn_val, align 8, !dbg !103
  %args_ptr = alloca i64, align 8, !dbg !103
  store i64 %3, ptr %args_ptr, align 8, !dbg !103
  %num_args = alloca i64, align 8, !dbg !103
  store i64 %4, ptr %num_args, align 8, !dbg !103
  %name = alloca i64, align 8, !dbg !103
  store i64 %5, ptr %name, align 8, !dbg !103
  %self1 = load i64, ptr %self, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %handle = load i64, ptr %field, align 8, !dbg !105
  %fn_ty2 = load i64, ptr %fn_ty, align 8, !dbg !105, !tbaa !6
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !105, !tbaa !6
  %args_ptr4 = load i64, ptr %args_ptr, align 8, !dbg !105, !tbaa !6
  %num_args5 = load i64, ptr %num_args, align 8, !dbg !105, !tbaa !6
  %name6 = load i64, ptr %name, align 8, !dbg !105, !tbaa !6
  %call = call i64 @LLVMBuildCall2(i64 %handle, i64 %fn_ty2, i64 %fn_val3, i64 %args_ptr4, i64 %num_args5, i64 %name6), !dbg !105
  ret i64 %call, !dbg !105
}

define i64 @IrBuilder.call_void(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !106 {
entry:
  %self = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %self, align 8, !dbg !105
  %fn_ty = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %fn_ty, align 8, !dbg !105
  %fn_val = alloca i64, align 8, !dbg !105
  store i64 %2, ptr %fn_val, align 8, !dbg !105
  %args_ptr = alloca i64, align 8, !dbg !105
  store i64 %3, ptr %args_ptr, align 8, !dbg !105
  %num_args = alloca i64, align 8, !dbg !105
  store i64 %4, ptr %num_args, align 8, !dbg !105
  %self1 = load i64, ptr %self, align 8, !dbg !107, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %handle = load i64, ptr %field, align 8, !dbg !107
  %fn_ty2 = load i64, ptr %fn_ty, align 8, !dbg !107, !tbaa !6
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !107, !tbaa !6
  %args_ptr4 = load i64, ptr %args_ptr, align 8, !dbg !107, !tbaa !6
  %num_args5 = load i64, ptr %num_args, align 8, !dbg !107, !tbaa !6
  %call = call i64 @LLVMBuildCall2(i64 %handle, i64 %fn_ty2, i64 %fn_val3, i64 %args_ptr4, i64 %num_args5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !107
  ret i64 %call, !dbg !107
}

define i64 @IrBuilder.select(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !108 {
entry:
  %self = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %self, align 8, !dbg !107
  %cond = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %cond, align 8, !dbg !107
  %then_val = alloca i64, align 8, !dbg !107
  store i64 %2, ptr %then_val, align 8, !dbg !107
  %else_val = alloca i64, align 8, !dbg !107
  store i64 %3, ptr %else_val, align 8, !dbg !107
  %name = alloca i64, align 8, !dbg !107
  store i64 %4, ptr %name, align 8, !dbg !107
  %self1 = load i64, ptr %self, align 8, !dbg !109, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !109
  %handle = load i64, ptr %field, align 8, !dbg !109
  %cond2 = load i64, ptr %cond, align 8, !dbg !109, !tbaa !6
  %then_val3 = load i64, ptr %then_val, align 8, !dbg !109, !tbaa !6
  %else_val4 = load i64, ptr %else_val, align 8, !dbg !109, !tbaa !6
  %name5 = load i64, ptr %name, align 8, !dbg !109, !tbaa !6
  %call = call i64 @LLVMBuildSelect(i64 %handle, i64 %cond2, i64 %then_val3, i64 %else_val4, i64 %name5), !dbg !109
  ret i64 %call, !dbg !109
}

define i64 @IrBuilder.phi(i64 %0, i64 %1, i64 %2) !dbg !110 {
entry:
  %self = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %self, align 8, !dbg !109
  %ty = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %ty, align 8, !dbg !109
  %name = alloca i64, align 8, !dbg !109
  store i64 %2, ptr %name, align 8, !dbg !109
  %self1 = load i64, ptr %self, align 8, !dbg !111, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !111
  %handle = load i64, ptr %field, align 8, !dbg !111
  %ty2 = load i64, ptr %ty, align 8, !dbg !111, !tbaa !6
  %name3 = load i64, ptr %name, align 8, !dbg !111, !tbaa !6
  %call = call i64 @LLVMBuildPhi(i64 %handle, i64 %ty2, i64 %name3), !dbg !111
  ret i64 %call, !dbg !111
}

define i64 @IrBuilder.switch_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !112 {
entry:
  %self = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %self, align 8, !dbg !111
  %val = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %val, align 8, !dbg !111
  %else_bb = alloca i64, align 8, !dbg !111
  store i64 %2, ptr %else_bb, align 8, !dbg !111
  %num_cases = alloca i64, align 8, !dbg !111
  store i64 %3, ptr %num_cases, align 8, !dbg !111
  %self1 = load i64, ptr %self, align 8, !dbg !113, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !113
  %handle = load i64, ptr %field, align 8, !dbg !113
  %val2 = load i64, ptr %val, align 8, !dbg !113, !tbaa !6
  %else_bb3 = load i64, ptr %else_bb, align 8, !dbg !113, !tbaa !6
  %num_cases4 = load i64, ptr %num_cases, align 8, !dbg !113, !tbaa !6
  %call = call i64 @LLVMBuildSwitch(i64 %handle, i64 %val2, i64 %else_bb3, i64 %num_cases4), !dbg !113
  ret i64 %call, !dbg !113
}

define i64 @phi_add_incoming(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !114 {
entry:
  %phi_val = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %phi_val, align 8, !dbg !113
  %vals_ptr = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %vals_ptr, align 8, !dbg !113
  %blocks_ptr = alloca i64, align 8, !dbg !113
  store i64 %2, ptr %blocks_ptr, align 8, !dbg !113
  %count = alloca i64, align 8, !dbg !113
  store i64 %3, ptr %count, align 8, !dbg !113
  %phi_val1 = load i64, ptr %phi_val, align 8, !dbg !113, !tbaa !6
  %vals_ptr2 = load i64, ptr %vals_ptr, align 8, !dbg !113, !tbaa !6
  %blocks_ptr3 = load i64, ptr %blocks_ptr, align 8, !dbg !113, !tbaa !6
  %count4 = load i64, ptr %count, align 8, !dbg !113, !tbaa !6
  %call = call i64 @LLVMAddIncoming(i64 %phi_val1, i64 %vals_ptr2, i64 %blocks_ptr3, i64 %count4), !dbg !113
  ret i64 %call, !dbg !113
}

define i64 @switch_add_case(i64 %0, i64 %1, i64 %2) !dbg !115 {
entry:
  %switch_val = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %switch_val, align 8, !dbg !113
  %on_val = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %on_val, align 8, !dbg !113
  %dest = alloca i64, align 8, !dbg !113
  store i64 %2, ptr %dest, align 8, !dbg !113
  %switch_val1 = load i64, ptr %switch_val, align 8, !dbg !113, !tbaa !6
  %on_val2 = load i64, ptr %on_val, align 8, !dbg !113, !tbaa !6
  %dest3 = load i64, ptr %dest, align 8, !dbg !113, !tbaa !6
  %call = call i64 @LLVMAddCase(i64 %switch_val1, i64 %on_val2, i64 %dest3), !dbg !113
  ret i64 %call, !dbg !113
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ir_builder.vl", directory: ".")
!2 = distinct !DISubprogram(name: "IrBuilder.new", linkageName: "IrBuilder.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 127, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "IrBuilder.dispose", linkageName: "IrBuilder.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "IrBuilder.position_at_end", linkageName: "IrBuilder.position_at_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "IrBuilder.get_insert_block", linkageName: "IrBuilder.get_insert_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 141, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "IrBuilder.ret", linkageName: "IrBuilder.ret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 147, column: 9, scope: !14)
!16 = distinct !DISubprogram(name: "IrBuilder.ret_void", linkageName: "IrBuilder.ret_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 151, column: 9, scope: !16)
!18 = distinct !DISubprogram(name: "IrBuilder.br", linkageName: "IrBuilder.br", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 155, column: 9, scope: !18)
!20 = distinct !DISubprogram(name: "IrBuilder.cond_br", linkageName: "IrBuilder.cond_br", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 159, column: 9, scope: !20)
!22 = distinct !DISubprogram(name: "IrBuilder.unreachable", linkageName: "IrBuilder.unreachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 163, column: 9, scope: !22)
!24 = distinct !DISubprogram(name: "IrBuilder.add", linkageName: "IrBuilder.add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 169, column: 9, scope: !24)
!26 = distinct !DISubprogram(name: "IrBuilder.sub", linkageName: "IrBuilder.sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 173, column: 9, scope: !26)
!28 = distinct !DISubprogram(name: "IrBuilder.mul", linkageName: "IrBuilder.mul", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 177, column: 9, scope: !28)
!30 = distinct !DISubprogram(name: "IrBuilder.sdiv", linkageName: "IrBuilder.sdiv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 181, column: 9, scope: !30)
!32 = distinct !DISubprogram(name: "IrBuilder.udiv", linkageName: "IrBuilder.udiv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 185, column: 9, scope: !32)
!34 = distinct !DISubprogram(name: "IrBuilder.srem", linkageName: "IrBuilder.srem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 189, column: 9, scope: !34)
!36 = distinct !DISubprogram(name: "IrBuilder.urem", linkageName: "IrBuilder.urem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 193, column: 9, scope: !36)
!38 = distinct !DISubprogram(name: "IrBuilder.and_op", linkageName: "IrBuilder.and_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 199, column: 9, scope: !38)
!40 = distinct !DISubprogram(name: "IrBuilder.or_op", linkageName: "IrBuilder.or_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 203, column: 9, scope: !40)
!42 = distinct !DISubprogram(name: "IrBuilder.xor_op", linkageName: "IrBuilder.xor_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 207, column: 9, scope: !42)
!44 = distinct !DISubprogram(name: "IrBuilder.shl", linkageName: "IrBuilder.shl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 211, column: 9, scope: !44)
!46 = distinct !DISubprogram(name: "IrBuilder.ashr", linkageName: "IrBuilder.ashr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 215, column: 9, scope: !46)
!48 = distinct !DISubprogram(name: "IrBuilder.lshr", linkageName: "IrBuilder.lshr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 219, column: 9, scope: !48)
!50 = distinct !DISubprogram(name: "IrBuilder.neg", linkageName: "IrBuilder.neg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 223, column: 9, scope: !50)
!52 = distinct !DISubprogram(name: "IrBuilder.not_op", linkageName: "IrBuilder.not_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 227, column: 9, scope: !52)
!54 = distinct !DISubprogram(name: "IrBuilder.fadd", linkageName: "IrBuilder.fadd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 233, column: 9, scope: !54)
!56 = distinct !DISubprogram(name: "IrBuilder.fsub", linkageName: "IrBuilder.fsub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 237, column: 9, scope: !56)
!58 = distinct !DISubprogram(name: "IrBuilder.fmul", linkageName: "IrBuilder.fmul", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 241, column: 9, scope: !58)
!60 = distinct !DISubprogram(name: "IrBuilder.fdiv", linkageName: "IrBuilder.fdiv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 245, column: 9, scope: !60)
!62 = distinct !DISubprogram(name: "IrBuilder.fneg", linkageName: "IrBuilder.fneg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 249, column: 9, scope: !62)
!64 = distinct !DISubprogram(name: "IrBuilder.alloca", linkageName: "IrBuilder.alloca", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 255, column: 9, scope: !64)
!66 = distinct !DISubprogram(name: "IrBuilder.load", linkageName: "IrBuilder.load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 259, column: 9, scope: !66)
!68 = distinct !DISubprogram(name: "IrBuilder.store", linkageName: "IrBuilder.store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 263, column: 9, scope: !68)
!70 = distinct !DISubprogram(name: "IrBuilder.gep", linkageName: "IrBuilder.gep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 268, column: 9, scope: !70)
!72 = distinct !DISubprogram(name: "IrBuilder.struct_gep", linkageName: "IrBuilder.struct_gep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 272, column: 9, scope: !72)
!74 = distinct !DISubprogram(name: "IrBuilder.global_string_ptr", linkageName: "IrBuilder.global_string_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 276, column: 9, scope: !74)
!76 = distinct !DISubprogram(name: "IrBuilder.icmp", linkageName: "IrBuilder.icmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 282, column: 9, scope: !76)
!78 = distinct !DISubprogram(name: "IrBuilder.fcmp", linkageName: "IrBuilder.fcmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 286, column: 9, scope: !78)
!80 = distinct !DISubprogram(name: "IrBuilder.trunc", linkageName: "IrBuilder.trunc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 292, column: 9, scope: !80)
!82 = distinct !DISubprogram(name: "IrBuilder.zext", linkageName: "IrBuilder.zext", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 296, column: 9, scope: !82)
!84 = distinct !DISubprogram(name: "IrBuilder.sext", linkageName: "IrBuilder.sext", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 300, column: 9, scope: !84)
!86 = distinct !DISubprogram(name: "IrBuilder.bitcast", linkageName: "IrBuilder.bitcast", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 304, column: 9, scope: !86)
!88 = distinct !DISubprogram(name: "IrBuilder.int_to_ptr", linkageName: "IrBuilder.int_to_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 308, column: 9, scope: !88)
!90 = distinct !DISubprogram(name: "IrBuilder.ptr_to_int", linkageName: "IrBuilder.ptr_to_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 312, column: 9, scope: !90)
!92 = distinct !DISubprogram(name: "IrBuilder.fp_to_si", linkageName: "IrBuilder.fp_to_si", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 318, column: 9, scope: !92)
!94 = distinct !DISubprogram(name: "IrBuilder.fp_to_ui", linkageName: "IrBuilder.fp_to_ui", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 322, column: 9, scope: !94)
!96 = distinct !DISubprogram(name: "IrBuilder.si_to_fp", linkageName: "IrBuilder.si_to_fp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 326, column: 9, scope: !96)
!98 = distinct !DISubprogram(name: "IrBuilder.ui_to_fp", linkageName: "IrBuilder.ui_to_fp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 330, column: 9, scope: !98)
!100 = distinct !DISubprogram(name: "IrBuilder.fp_trunc", linkageName: "IrBuilder.fp_trunc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 334, column: 9, scope: !100)
!102 = distinct !DISubprogram(name: "IrBuilder.fp_ext", linkageName: "IrBuilder.fp_ext", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 338, column: 9, scope: !102)
!104 = distinct !DISubprogram(name: "IrBuilder.call", linkageName: "IrBuilder.call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 345, column: 9, scope: !104)
!106 = distinct !DISubprogram(name: "IrBuilder.call_void", linkageName: "IrBuilder.call_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 349, column: 9, scope: !106)
!108 = distinct !DISubprogram(name: "IrBuilder.select", linkageName: "IrBuilder.select", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 353, column: 9, scope: !108)
!110 = distinct !DISubprogram(name: "IrBuilder.phi", linkageName: "IrBuilder.phi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 357, column: 9, scope: !110)
!112 = distinct !DISubprogram(name: "IrBuilder.switch_op", linkageName: "IrBuilder.switch_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 361, column: 9, scope: !112)
!114 = distinct !DISubprogram(name: "phi_add_incoming", linkageName: "phi_add_incoming", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = distinct !DISubprogram(name: "switch_add_case", linkageName: "switch_add_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)

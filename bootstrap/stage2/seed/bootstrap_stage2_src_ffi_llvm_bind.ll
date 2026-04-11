; ModuleID = 'bootstrap/stage2/src/ffi/llvm_bind.vl'
source_filename = "bootstrap/stage2/src/ffi/llvm_bind.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@LLVM_DECL_CONTEXT_COUNT = constant i64 3
@LLVM_DECL_MODULE_COUNT = constant i64 7
@LLVM_DECL_TYPE_COUNT = constant i64 14
@LLVM_DECL_CONST_COUNT = constant i64 12
@LLVM_DECL_FUNCTION_COUNT = constant i64 10
@LLVM_DECL_BUILDER_COUNT = constant i64 8
@LLVM_DECL_ARITH_COUNT = constant i64 20
@LLVM_DECL_MEMORY_COUNT = constant i64 6
@LLVM_DECL_COMPARE_COUNT = constant i64 14
@LLVM_DECL_CALL_COUNT = constant i64 6
@LLVM_DECL_VALUE_COUNT = constant i64 6
@LLVM_DECL_GLOBAL_COUNT = constant i64 4
@LLVM_DECL_VERIFY_COUNT = constant i64 3
@LLVM_DECL_TARGET_COUNT = constant i64 28
@LLVM_DECL_TOTAL_COUNT = constant i64 149
@LLVM_INT_EQ = constant i64 32
@LLVM_INT_NE = constant i64 33
@LLVM_INT_UGT = constant i64 34
@LLVM_INT_UGE = constant i64 35
@LLVM_INT_ULT = constant i64 36
@LLVM_INT_ULE = constant i64 37
@LLVM_INT_SGT = constant i64 38
@LLVM_INT_SGE = constant i64 39
@LLVM_INT_SLT = constant i64 40
@LLVM_INT_SLE = constant i64 41
@LLVM_REAL_OEQ = constant i64 1
@LLVM_REAL_OGT = constant i64 2
@LLVM_REAL_OGE = constant i64 3
@LLVM_REAL_OLT = constant i64 4
@LLVM_REAL_OLE = constant i64 5
@LLVM_REAL_ONE = constant i64 6
@LLVM_REAL_ORD = constant i64 7
@LLVM_REAL_UNO = constant i64 8
@LLVM_REAL_UEQ = constant i64 9
@LLVM_REAL_UGT = constant i64 10
@LLVM_REAL_UGE = constant i64 11
@LLVM_REAL_ULT = constant i64 12
@LLVM_REAL_ULE = constant i64 13
@LLVM_REAL_UNE = constant i64 14
@LLVM_EXTERNAL_LINKAGE = constant i64 0
@LLVM_LINKONCE_ODR_LINKAGE = constant i64 3
@LLVM_INTERNAL_LINKAGE = constant i64 8
@LLVM_PRIVATE_LINKAGE = constant i64 9
@LLVM_ABORT_PROCESS = constant i64 0
@LLVM_PRINT_MESSAGE = constant i64 1
@LLVM_RETURN_STATUS = constant i64 2
@LLVM_CODE_GEN_OPT_NONE = constant i64 0
@LLVM_CODE_GEN_OPT_LESS = constant i64 1
@LLVM_CODE_GEN_OPT_DEFAULT = constant i64 2
@LLVM_CODE_GEN_OPT_AGGRESSIVE = constant i64 3
@LLVM_RELOC_DEFAULT = constant i64 0
@LLVM_RELOC_STATIC = constant i64 1
@LLVM_RELOC_PIC = constant i64 2
@LLVM_CODE_MODEL_DEFAULT = constant i64 0
@LLVM_CODE_MODEL_SMALL = constant i64 3
@LLVM_CODE_MODEL_LARGE = constant i64 6
@LLVM_ASM_FILE = constant i64 0
@LLVM_OBJECT_FILE = constant i64 1
@LLVM_VOID_TYPE_KIND = constant i64 0
@LLVM_FLOAT_TYPE_KIND = constant i64 2
@LLVM_DOUBLE_TYPE_KIND = constant i64 3
@LLVM_INTEGER_TYPE_KIND = constant i64 8
@LLVM_FUNCTION_TYPE_KIND = constant i64 9
@LLVM_STRUCT_TYPE_KIND = constant i64 10
@LLVM_ARRAY_TYPE_KIND = constant i64 11
@LLVM_POINTER_TYPE_KIND = constant i64 12
@LLVM_NO_UNNAMED_ADDR = constant i64 0
@LLVM_LOCAL_UNNAMED_ADDR = constant i64 1
@LLVM_GLOBAL_UNNAMED_ADDR = constant i64 2
@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMContextCreate()

declare void @LLVMContextDispose(i64)

declare i64 @LLVMGetGlobalContext()

declare i64 @LLVMModuleCreateWithNameInContext(i64, i64)

declare void @LLVMDisposeModule(i64)

declare void @LLVMSetTarget(i64, i64)

declare void @LLVMSetDataLayout(i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i32 @LLVMPrintModuleToFile(i64, i64, i64)

declare void @LLVMDisposeMessage(i64)

declare i64 @LLVMVoidTypeInContext(i64)

declare i64 @LLVMInt1TypeInContext(i64)

declare i64 @LLVMInt8TypeInContext(i64)

declare i64 @LLVMInt16TypeInContext(i64)

declare i64 @LLVMInt32TypeInContext(i64)

declare i64 @LLVMInt64TypeInContext(i64)

declare i64 @LLVMIntTypeInContext(i64, i64)

declare i64 @LLVMFloatTypeInContext(i64)

declare i64 @LLVMDoubleTypeInContext(i64)

declare i64 @LLVMPointerTypeInContext(i64, i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i32)

declare i64 @LLVMStructTypeInContext(i64, i64, i64, i32)

declare i64 @LLVMArrayType2(i64, i64)

declare i32 @LLVMGetTypeKind(i64)

declare i64 @LLVMConstInt(i64, i64, i32)

declare i64 @LLVMConstReal(i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMConstPointerNull(i64)

declare i64 @LLVMConstString(i64, i64, i32)

declare i64 @LLVMConstStringInContext(i64, i64, i64, i32)

declare i64 @LLVMConstArray2(i64, i64, i64)

declare i64 @LLVMConstStruct(i64, i64, i32)

declare i64 @LLVMConstStructInContext(i64, i64, i64, i32)

declare i64 @LLVMGetUndef(i64)

declare i32 @LLVMIsNull(i64)

declare i64 @LLVMSizeOf(i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMCountParams(i64)

declare void @LLVMSetLinkage(i64, i32)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMCreateBasicBlockInContext(i64, i64)

declare i64 @LLVMGetEntryBasicBlock(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare void @LLVMDeleteBasicBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare void @LLVMDisposeBuilder(i64)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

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

declare i64 @LLVMBuildICmp(i64, i32, i64, i64, i64)

declare i64 @LLVMBuildFCmp(i64, i32, i64, i64, i64)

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

declare void @LLVMAddIncoming(i64, i64, i64, i64)

declare i64 @LLVMBuildSwitch(i64, i64, i64, i64)

declare void @LLVMAddCase(i64, i64, i64)

declare i64 @LLVMTypeOf(i64)

declare void @LLVMSetValueName2(i64, i64, i64)

declare i64 @LLVMGetValueName2(i64, i64)

declare void @LLVMDumpValue(i64)

declare i32 @LLVMIsConstant(i64)

declare i32 @LLVMIsUndef(i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare void @LLVMSetInitializer(i64, i64)

declare void @LLVMSetGlobalConstant(i64, i32)

declare void @LLVMSetUnnamedAddress(i64, i32)

declare i32 @LLVMVerifyModule(i64, i32, i64)

declare i32 @LLVMVerifyFunction(i64, i32)

declare void @LLVMViewFunctionCFG(i64)

declare i64 @LLVMGetDefaultTargetTriple()

declare i32 @LLVMGetTargetFromTriple(i64, i64, i64)

declare i64 @LLVMCreateTargetMachine(i64, i64, i64, i64, i32, i32, i32)

declare void @LLVMDisposeTargetMachine(i64)

declare i32 @LLVMTargetMachineEmitToFile(i64, i64, i64, i32, i64)

declare i64 @LLVMCreateTargetDataLayout(i64)

declare i64 @LLVMCopyStringRepOfTargetData(i64)

declare void @LLVMSetModuleDataLayout(i64, i64)

declare void @LLVMInitializeAArch64TargetInfo()

declare void @LLVMInitializeAArch64Target()

declare void @LLVMInitializeAArch64TargetMC()

declare void @LLVMInitializeAArch64AsmPrinter()

declare void @LLVMInitializeX86TargetInfo()

declare void @LLVMInitializeX86Target()

declare void @LLVMInitializeX86TargetMC()

declare void @LLVMInitializeX86AsmPrinter()

declare void @LLVMInitializeWebAssemblyTargetInfo()

declare void @LLVMInitializeWebAssemblyTarget()

declare void @LLVMInitializeWebAssemblyTargetMC()

declare void @LLVMInitializeWebAssemblyAsmPrinter()

declare void @LLVMInitializeAVRTargetInfo()

declare void @LLVMInitializeAVRTarget()

declare void @LLVMInitializeAVRTargetMC()

declare void @LLVMInitializeAVRAsmPrinter()

declare void @LLVMInitializeRISCVTargetInfo()

declare void @LLVMInitializeRISCVTarget()

declare void @LLVMInitializeRISCVTargetMC()

declare void @LLVMInitializeRISCVAsmPrinter()

declare i64 @LLVMCreatePassBuilderOptions()

declare void @LLVMPassBuilderOptionsSetVerifyEach(i64, i32)

declare void @LLVMPassBuilderOptionsSetDebugLogging(i64, i32)

declare void @LLVMDisposePassBuilderOptions(i64)

declare i64 @LLVMRunPasses(i64, i64, i64, i64)

declare i64 @LLVMGetErrorMessage(i64)

declare void @LLVMDisposeErrorMessage(i64)

define i32 @llvm_int_pred(ptr %0) !dbg !2 {
entry:
  %op = alloca ptr, align 8
  store ptr %0, ptr %op, align 8
  %op1 = load ptr, ptr %op, align 8
  %v.i64 = ptrtoint ptr %op1 to i64
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i32 32, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %op2 = load ptr, ptr %op, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %op2 to i64, !dbg !5
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !5
  %cond5 = trunc i64 %streq4 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret i32 33, !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %op9 = load ptr, ptr %op, align 8, !dbg !6
  %v.i6410 = ptrtoint ptr %op9 to i64, !dbg !6
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !6
  %cond12 = trunc i64 %streq11 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret i32 40, !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %op16 = load ptr, ptr %op, align 8, !dbg !7
  %v.i6417 = ptrtoint ptr %op16 to i64, !dbg !7
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !7
  %cond19 = trunc i64 %streq18 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret i32 41, !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %op23 = load ptr, ptr %op, align 8, !dbg !8
  %v.i6424 = ptrtoint ptr %op23 to i64, !dbg !8
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !8
  %cond26 = trunc i64 %streq25 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret i32 38, !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %op30 = load ptr, ptr %op, align 8, !dbg !9
  %v.i6431 = ptrtoint ptr %op30 to i64, !dbg !9
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !9
  %cond33 = trunc i64 %streq32 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret i32 39, !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  ret i32 32, !dbg !11
}

declare i64 @str_eq(ptr, ptr)

define i32 @llvm_real_pred(ptr %0) !dbg !12 {
entry:
  %op = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %op, align 8, !dbg !11
  %op1 = load ptr, ptr %op, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !11
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !11
  %cond = trunc i64 %streq to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i32 1, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %op2 = load ptr, ptr %op, align 8, !dbg !13
  %v.i643 = ptrtoint ptr %op2 to i64, !dbg !13
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !13
  %cond5 = trunc i64 %streq4 to i1, !dbg !13
  br i1 %cond5, label %then6, label %else7, !dbg !13

then6:                                            ; preds = %merge
  ret i32 6, !dbg !14

else7:                                            ; preds = %merge
  br label %merge8, !dbg !14

merge8:                                           ; preds = %else7
  %op9 = load ptr, ptr %op, align 8, !dbg !14
  %v.i6410 = ptrtoint ptr %op9 to i64, !dbg !14
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !14
  %cond12 = trunc i64 %streq11 to i1, !dbg !14
  br i1 %cond12, label %then13, label %else14, !dbg !14

then13:                                           ; preds = %merge8
  ret i32 4, !dbg !15

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !15

merge15:                                          ; preds = %else14
  %op16 = load ptr, ptr %op, align 8, !dbg !15
  %v.i6417 = ptrtoint ptr %op16 to i64, !dbg !15
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !15
  %cond19 = trunc i64 %streq18 to i1, !dbg !15
  br i1 %cond19, label %then20, label %else21, !dbg !15

then20:                                           ; preds = %merge15
  ret i32 5, !dbg !16

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !16

merge22:                                          ; preds = %else21
  %op23 = load ptr, ptr %op, align 8, !dbg !16
  %v.i6424 = ptrtoint ptr %op23 to i64, !dbg !16
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !16
  %cond26 = trunc i64 %streq25 to i1, !dbg !16
  br i1 %cond26, label %then27, label %else28, !dbg !16

then27:                                           ; preds = %merge22
  ret i32 2, !dbg !17

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !17

merge29:                                          ; preds = %else28
  %op30 = load ptr, ptr %op, align 8, !dbg !17
  %v.i6431 = ptrtoint ptr %op30 to i64, !dbg !17
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !17
  %cond33 = trunc i64 %streq32 to i1, !dbg !17
  br i1 %cond33, label %then34, label %else35, !dbg !17

then34:                                           ; preds = %merge29
  ret i32 3, !dbg !18

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !18

merge36:                                          ; preds = %else35
  ret i32 1, !dbg !19
}

define i32 @llvm_linkage(i1 %0) !dbg !20 {
entry:
  %is_pub = alloca i64, align 8, !dbg !19
  %p.i64 = zext i1 %0 to i64, !dbg !19
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !19
  %is_pub1 = load i64, ptr %is_pub, align 8, !dbg !19
  %cond = trunc i64 %is_pub1 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i32 0, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  ret i32 8, !dbg !22
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/llvm_bind.vl", directory: ".")
!2 = distinct !DISubprogram(name: "llvm_int_pred", linkageName: "llvm_int_pred", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 339, column: 21, scope: !2)
!6 = !DILocation(line: 340, column: 21, scope: !2)
!7 = !DILocation(line: 341, column: 20, scope: !2)
!8 = !DILocation(line: 342, column: 21, scope: !2)
!9 = !DILocation(line: 343, column: 20, scope: !2)
!10 = !DILocation(line: 344, column: 21, scope: !2)
!11 = !DILocation(line: 345, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "llvm_real_pred", linkageName: "llvm_real_pred", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 349, column: 21, scope: !12)
!14 = !DILocation(line: 350, column: 21, scope: !12)
!15 = !DILocation(line: 351, column: 20, scope: !12)
!16 = !DILocation(line: 352, column: 21, scope: !12)
!17 = !DILocation(line: 353, column: 20, scope: !12)
!18 = !DILocation(line: 354, column: 21, scope: !12)
!19 = !DILocation(line: 355, column: 5, scope: !12)
!20 = distinct !DISubprogram(name: "llvm_linkage", linkageName: "llvm_linkage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 360, column: 9, scope: !20)
!22 = !DILocation(line: 362, column: 5, scope: !20)

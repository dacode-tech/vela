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

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMContextCreate()

declare i64 @LLVMContextDispose(i64)

declare i64 @LLVMGetGlobalContext()

declare i64 @LLVMModuleCreateWithNameInContext(i64, i64)

declare i64 @LLVMDisposeModule(i64)

declare i64 @LLVMSetTarget(i64, i64)

declare i64 @LLVMSetDataLayout(i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMPrintModuleToFile(i64, i64, i64)

declare i64 @LLVMDisposeMessage(i64)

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

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMStructTypeInContext(i64, i64, i64, i64)

declare i64 @LLVMArrayType2(i64, i64)

declare i64 @LLVMGetTypeKind(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstReal(i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMConstPointerNull(i64)

declare i64 @LLVMConstString(i64, i64, i64)

declare i64 @LLVMConstStringInContext(i64, i64, i64, i64)

declare i64 @LLVMConstArray2(i64, i64, i64)

declare i64 @LLVMConstStruct(i64, i64, i64)

declare i64 @LLVMConstStructInContext(i64, i64, i64, i64)

declare i64 @LLVMGetUndef(i64)

declare i64 @LLVMIsNull(i64)

declare i64 @LLVMSizeOf(i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMCountParams(i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMCreateBasicBlockInContext(i64, i64)

declare i64 @LLVMGetEntryBasicBlock(i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMDeleteBasicBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare i64 @LLVMDisposeBuilder(i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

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

declare i64 @LLVMAddIncoming(i64, i64, i64, i64)

declare i64 @LLVMBuildSwitch(i64, i64, i64, i64)

declare i64 @LLVMAddCase(i64, i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @LLVMSetValueName2(i64, i64, i64)

declare i64 @LLVMGetValueName2(i64, i64)

declare i64 @LLVMDumpValue(i64)

declare i64 @LLVMIsConstant(i64)

declare i64 @LLVMIsUndef(i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare i64 @LLVMSetInitializer(i64, i64)

declare i64 @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMSetUnnamedAddress(i64, i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

declare i64 @LLVMVerifyFunction(i64, i64)

declare i64 @LLVMViewFunctionCFG(i64)

declare i64 @LLVMGetDefaultTargetTriple()

declare i64 @LLVMGetTargetFromTriple(i64, i64, i64)

declare i64 @LLVMCreateTargetMachine(i64, i64, i64, i64, i64, i64, i64)

declare i64 @LLVMDisposeTargetMachine(i64)

declare i64 @LLVMTargetMachineEmitToFile(i64, i64, i64, i64, i64)

declare i64 @LLVMCreateTargetDataLayout(i64)

declare i64 @LLVMCopyStringRepOfTargetData(i64)

declare i64 @LLVMSetModuleDataLayout(i64, i64)

declare i64 @LLVMInitializeAArch64TargetInfo()

declare i64 @LLVMInitializeAArch64Target()

declare i64 @LLVMInitializeAArch64TargetMC()

declare i64 @LLVMInitializeAArch64AsmPrinter()

declare i64 @LLVMInitializeX86TargetInfo()

declare i64 @LLVMInitializeX86Target()

declare i64 @LLVMInitializeX86TargetMC()

declare i64 @LLVMInitializeX86AsmPrinter()

declare i64 @LLVMInitializeWebAssemblyTargetInfo()

declare i64 @LLVMInitializeWebAssemblyTarget()

declare i64 @LLVMInitializeWebAssemblyTargetMC()

declare i64 @LLVMInitializeWebAssemblyAsmPrinter()

declare i64 @LLVMInitializeAVRTargetInfo()

declare i64 @LLVMInitializeAVRTarget()

declare i64 @LLVMInitializeAVRTargetMC()

declare i64 @LLVMInitializeAVRAsmPrinter()

declare i64 @LLVMInitializeRISCVTargetInfo()

declare i64 @LLVMInitializeRISCVTarget()

declare i64 @LLVMInitializeRISCVTargetMC()

declare i64 @LLVMInitializeRISCVAsmPrinter()

declare i64 @LLVMCreatePassBuilderOptions()

declare i64 @LLVMPassBuilderOptionsSetVerifyEach(i64, i64)

declare i64 @LLVMPassBuilderOptionsSetDebugLogging(i64, i64)

declare i64 @LLVMDisposePassBuilderOptions(i64)

declare i64 @LLVMRunPasses(i64, i64, i64, i64)

declare i64 @LLVMGetErrorMessage(i64)

declare i64 @LLVMDisposeErrorMessage(i64)

define i64 @llvm_int_pred(i64 %0) !dbg !2 {
entry:
  %op = alloca i64, align 8
  store i64 %0, ptr %op, align 8
  %op1 = load i64, ptr %op, align 8, !tbaa !5
  %streq = call i64 @str_eq(i64 %op1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 32, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !9, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %op2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !9
  %cond4 = trunc i64 %streq3 to i1, !dbg !9
  br i1 %cond4, label %then5, label %else6, !dbg !9

then5:                                            ; preds = %merge
  ret i64 33, !dbg !10

else6:                                            ; preds = %merge
  br label %merge7, !dbg !10

merge7:                                           ; preds = %else6
  %op8 = load i64, ptr %op, align 8, !dbg !10, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %op8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !10
  %cond10 = trunc i64 %streq9 to i1, !dbg !10
  br i1 %cond10, label %then11, label %else12, !dbg !10

then11:                                           ; preds = %merge7
  ret i64 40, !dbg !11

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !11

merge13:                                          ; preds = %else12
  %op14 = load i64, ptr %op, align 8, !dbg !11, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %op14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %cond16 = trunc i64 %streq15 to i1, !dbg !11
  br i1 %cond16, label %then17, label %else18, !dbg !11

then17:                                           ; preds = %merge13
  ret i64 41, !dbg !12

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !12

merge19:                                          ; preds = %else18
  %op20 = load i64, ptr %op, align 8, !dbg !12, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %op20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !12
  %cond22 = trunc i64 %streq21 to i1, !dbg !12
  br i1 %cond22, label %then23, label %else24, !dbg !12

then23:                                           ; preds = %merge19
  ret i64 38, !dbg !13

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !13

merge25:                                          ; preds = %else24
  %op26 = load i64, ptr %op, align 8, !dbg !13, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %op26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !13
  %cond28 = trunc i64 %streq27 to i1, !dbg !13
  br i1 %cond28, label %then29, label %else30, !dbg !13

then29:                                           ; preds = %merge25
  ret i64 39, !dbg !14

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !14

merge31:                                          ; preds = %else30
  ret i64 32, !dbg !15
}

declare i64 @str_eq(i64, i64)

define i64 @llvm_real_pred(i64 %0) !dbg !16 {
entry:
  %op = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %op, align 8, !dbg !15
  %op1 = load i64, ptr %op, align 8, !dbg !15, !tbaa !5
  %streq = call i64 @str_eq(i64 %op1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !15
  %cond = trunc i64 %streq to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 1, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !17, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %op2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !17
  %cond4 = trunc i64 %streq3 to i1, !dbg !17
  br i1 %cond4, label %then5, label %else6, !dbg !17

then5:                                            ; preds = %merge
  ret i64 6, !dbg !18

else6:                                            ; preds = %merge
  br label %merge7, !dbg !18

merge7:                                           ; preds = %else6
  %op8 = load i64, ptr %op, align 8, !dbg !18, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %op8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !18
  %cond10 = trunc i64 %streq9 to i1, !dbg !18
  br i1 %cond10, label %then11, label %else12, !dbg !18

then11:                                           ; preds = %merge7
  ret i64 4, !dbg !19

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !19

merge13:                                          ; preds = %else12
  %op14 = load i64, ptr %op, align 8, !dbg !19, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %op14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !19
  %cond16 = trunc i64 %streq15 to i1, !dbg !19
  br i1 %cond16, label %then17, label %else18, !dbg !19

then17:                                           ; preds = %merge13
  ret i64 5, !dbg !20

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !20

merge19:                                          ; preds = %else18
  %op20 = load i64, ptr %op, align 8, !dbg !20, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %op20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !20
  %cond22 = trunc i64 %streq21 to i1, !dbg !20
  br i1 %cond22, label %then23, label %else24, !dbg !20

then23:                                           ; preds = %merge19
  ret i64 2, !dbg !21

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !21

merge25:                                          ; preds = %else24
  %op26 = load i64, ptr %op, align 8, !dbg !21, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %op26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !21
  %cond28 = trunc i64 %streq27 to i1, !dbg !21
  br i1 %cond28, label %then29, label %else30, !dbg !21

then29:                                           ; preds = %merge25
  ret i64 3, !dbg !22

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !22

merge31:                                          ; preds = %else30
  ret i64 1, !dbg !23
}

define i64 @llvm_linkage(i64 %0) !dbg !24 {
entry:
  %is_pub = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %is_pub, align 8, !dbg !23
  %is_pub1 = load i64, ptr %is_pub, align 8, !dbg !23, !tbaa !5
  %cond = trunc i64 %is_pub1 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i64 0, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  ret i64 8, !dbg !26
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/llvm_bind.vl", directory: ".")
!2 = distinct !DISubprogram(name: "llvm_int_pred", linkageName: "llvm_int_pred", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 339, column: 21, scope: !2)
!10 = !DILocation(line: 340, column: 21, scope: !2)
!11 = !DILocation(line: 341, column: 20, scope: !2)
!12 = !DILocation(line: 342, column: 21, scope: !2)
!13 = !DILocation(line: 343, column: 20, scope: !2)
!14 = !DILocation(line: 344, column: 21, scope: !2)
!15 = !DILocation(line: 345, column: 5, scope: !2)
!16 = distinct !DISubprogram(name: "llvm_real_pred", linkageName: "llvm_real_pred", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 349, column: 21, scope: !16)
!18 = !DILocation(line: 350, column: 21, scope: !16)
!19 = !DILocation(line: 351, column: 20, scope: !16)
!20 = !DILocation(line: 352, column: 21, scope: !16)
!21 = !DILocation(line: 353, column: 20, scope: !16)
!22 = !DILocation(line: 354, column: 21, scope: !16)
!23 = !DILocation(line: 355, column: 5, scope: !16)
!24 = distinct !DISubprogram(name: "llvm_linkage", linkageName: "llvm_linkage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 360, column: 9, scope: !24)
!26 = !DILocation(line: 362, column: 5, scope: !24)

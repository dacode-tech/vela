; ModuleID = 'bootstrap/stage2/src/codegen/llvm_api.vl'
source_filename = "bootstrap/stage2/src/codegen/llvm_api.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@LINKAGE_EXTERNAL = constant i64 0
@LINKAGE_LINKONCE_ODR = constant i64 3
@LINKAGE_INTERNAL = constant i64 8
@LINKAGE_PRIVATE = constant i64 9
@VERIFY_ABORT = constant i64 0
@VERIFY_PRINT = constant i64 1
@VERIFY_RETURN = constant i64 2
@UNNAMED_ADDR_NONE = constant i64 0
@UNNAMED_ADDR_LOCAL = constant i64 1
@UNNAMED_ADDR_GLOBAL = constant i64 2
@OPT_NONE = constant i64 0
@OPT_LESS = constant i64 1
@OPT_DEFAULT = constant i64 2
@OPT_AGGRESSIVE = constant i64 3
@RELOC_DEFAULT = constant i64 0
@RELOC_STATIC = constant i64 1
@RELOC_PIC = constant i64 2
@CODE_MODEL_DEFAULT = constant i64 0
@CODE_MODEL_SMALL = constant i64 3
@CODE_MODEL_LARGE = constant i64 6
@FILE_TYPE_ASM = constant i64 0
@FILE_TYPE_OBJECT = constant i64 1

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMContextCreate()

declare i64 @LLVMContextDispose(i64)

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

declare i64 @LLVMModuleCreateWithNameInContext(i64, i64)

declare i64 @LLVMDisposeModule(i64)

declare i64 @LLVMSetTarget(i64, i64)

declare i64 @LLVMSetDataLayout(i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMPrintModuleToFile(i64, i64, i64)

declare i64 @LLVMDisposeMessage(i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMCountParams(i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMGetEntryBasicBlock(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMConstPointerNull(i64)

declare i64 @LLVMConstStringInContext(i64, i64, i64, i64)

declare i64 @LLVMGetUndef(i64)

declare i64 @LLVMSizeOf(i64)

declare i64 @LLVMConstReal(i64, i64)

declare i64 @LLVMConstRealOfStringAndSize(i64, i64, i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare i64 @LLVMSetInitializer(i64, i64)

declare i64 @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMSetUnnamedAddress(i64, i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

declare i64 @LLVMVerifyFunction(i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @LLVMSetValueName2(i64, i64, i64)

declare i64 @LLVMIsConstant(i64)

declare i64 @LLVMIsNull(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare i64 @LLVMDisposeBuilder(i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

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

declare i64 @LLVMInitializeARMTargetInfo()

declare i64 @LLVMInitializeARMTarget()

declare i64 @LLVMInitializeARMTargetMC()

declare i64 @LLVMInitializeARMAsmPrinter()

declare i64 @LLVMDisposeTargetData(i64)

declare i64 @LLVMGetDefaultTargetTriple()

declare i64 @LLVMGetTargetFromTriple(i64, i64, i64)

declare i64 @LLVMCreateTargetMachine(i64, i64, i64, i64, i64, i64, i64)

declare i64 @LLVMDisposeTargetMachine(i64)

declare i64 @LLVMTargetMachineEmitToFile(i64, i64, i64, i64, i64)

declare i64 @LLVMCreateTargetDataLayout(i64)

declare i64 @LLVMCopyStringRepOfTargetData(i64)

declare i64 @LLVMSetModuleDataLayout(i64, i64)

define i64 @IrContext.__field_get_handle(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %handle = load i64, ptr %f.ptr, align 8
  ret i64 %handle
}

define i64 @IrContext.__field_set_handle(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IrContext.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @LLVMContextCreate(), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @IrContext.dispose(i64 %0) !dbg !6 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !5, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %handle = load i64, ptr %field, align 8, !dbg !5
  %call = call i64 @LLVMContextDispose(i64 %handle), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @IrContext.void_type(i64 %0) !dbg !11 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !12, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !12
  %handle = load i64, ptr %field, align 8, !dbg !12
  %call = call i64 @LLVMVoidTypeInContext(i64 %handle), !dbg !12
  ret i64 %call, !dbg !12
}

define i64 @IrContext.i1_type(i64 %0) !dbg !13 {
entry:
  %self = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %self, align 8, !dbg !12
  %self1 = load i64, ptr %self, align 8, !dbg !14, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %handle = load i64, ptr %field, align 8, !dbg !14
  %call = call i64 @LLVMInt1TypeInContext(i64 %handle), !dbg !14
  ret i64 %call, !dbg !14
}

define i64 @IrContext.i8_type(i64 %0) !dbg !15 {
entry:
  %self = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %self, align 8, !dbg !14
  %self1 = load i64, ptr %self, align 8, !dbg !16, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %handle = load i64, ptr %field, align 8, !dbg !16
  %call = call i64 @LLVMInt8TypeInContext(i64 %handle), !dbg !16
  ret i64 %call, !dbg !16
}

define i64 @IrContext.i16_type(i64 %0) !dbg !17 {
entry:
  %self = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %self, align 8, !dbg !16
  %self1 = load i64, ptr %self, align 8, !dbg !18, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  %handle = load i64, ptr %field, align 8, !dbg !18
  %call = call i64 @LLVMInt16TypeInContext(i64 %handle), !dbg !18
  ret i64 %call, !dbg !18
}

define i64 @IrContext.i32_type(i64 %0) !dbg !19 {
entry:
  %self = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %self, align 8, !dbg !18
  %self1 = load i64, ptr %self, align 8, !dbg !20, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !20
  %handle = load i64, ptr %field, align 8, !dbg !20
  %call = call i64 @LLVMInt32TypeInContext(i64 %handle), !dbg !20
  ret i64 %call, !dbg !20
}

define i64 @IrContext.i64_type(i64 %0) !dbg !21 {
entry:
  %self = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %self, align 8, !dbg !20
  %self1 = load i64, ptr %self, align 8, !dbg !22, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %handle = load i64, ptr %field, align 8, !dbg !22
  %call = call i64 @LLVMInt64TypeInContext(i64 %handle), !dbg !22
  ret i64 %call, !dbg !22
}

define i64 @IrContext.int_type(i64 %0, i64 %1) !dbg !23 {
entry:
  %self = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %self, align 8, !dbg !22
  %bits = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %bits, align 8, !dbg !22
  %self1 = load i64, ptr %self, align 8, !dbg !24, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %handle = load i64, ptr %field, align 8, !dbg !24
  %bits2 = load i64, ptr %bits, align 8, !dbg !24, !tbaa !7
  %call = call i64 @LLVMIntTypeInContext(i64 %handle, i64 %bits2), !dbg !24
  ret i64 %call, !dbg !24
}

define i64 @IrContext.float_type(i64 %0) !dbg !25 {
entry:
  %self = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %self, align 8, !dbg !24
  %self1 = load i64, ptr %self, align 8, !dbg !26, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %handle = load i64, ptr %field, align 8, !dbg !26
  %call = call i64 @LLVMFloatTypeInContext(i64 %handle), !dbg !26
  ret i64 %call, !dbg !26
}

define i64 @IrContext.double_type(i64 %0) !dbg !27 {
entry:
  %self = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %self, align 8, !dbg !26
  %self1 = load i64, ptr %self, align 8, !dbg !28, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %handle = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @LLVMDoubleTypeInContext(i64 %handle), !dbg !28
  ret i64 %call, !dbg !28
}

define i64 @IrContext.ptr_type(i64 %0, i64 %1) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %addr_space = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %addr_space, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !30, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %handle = load i64, ptr %field, align 8, !dbg !30
  %addr_space2 = load i64, ptr %addr_space, align 8, !dbg !30, !tbaa !7
  %call = call i64 @LLVMPointerTypeInContext(i64 %handle, i64 %addr_space2), !dbg !30
  ret i64 %call, !dbg !30
}

define i64 @IrContext.fn_type(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !31 {
entry:
  %self = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %self, align 8, !dbg !30
  %ret = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %ret, align 8, !dbg !30
  %params_ptr = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %params_ptr, align 8, !dbg !30
  %num_params = alloca i64, align 8, !dbg !30
  store i64 %3, ptr %num_params, align 8, !dbg !30
  %is_vararg = alloca i64, align 8, !dbg !30
  store i64 %4, ptr %is_vararg, align 8, !dbg !30
  %ret1 = load i64, ptr %ret, align 8, !dbg !32, !tbaa !7
  %params_ptr2 = load i64, ptr %params_ptr, align 8, !dbg !32, !tbaa !7
  %num_params3 = load i64, ptr %num_params, align 8, !dbg !32, !tbaa !7
  %is_vararg4 = load i64, ptr %is_vararg, align 8, !dbg !32, !tbaa !7
  %call = call i64 @LLVMFunctionType(i64 %ret1, i64 %params_ptr2, i64 %num_params3, i64 %is_vararg4), !dbg !32
  ret i64 %call, !dbg !32
}

define i64 @IrContext.fn_type_0(i64 %0, i64 %1) !dbg !33 {
entry:
  %self = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %self, align 8, !dbg !32
  %ret = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %ret, align 8, !dbg !32
  %ret1 = load i64, ptr %ret, align 8, !dbg !34, !tbaa !7
  %call = call i64 @LLVMFunctionType(i64 %ret1, i64 0, i64 0, i64 0), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @IrContext.struct_type(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !35 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %fields_ptr = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %fields_ptr, align 8, !dbg !34
  %count = alloca i64, align 8, !dbg !34
  store i64 %2, ptr %count, align 8, !dbg !34
  %packed = alloca i64, align 8, !dbg !34
  store i64 %3, ptr %packed, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !36, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %handle = load i64, ptr %field, align 8, !dbg !36
  %fields_ptr2 = load i64, ptr %fields_ptr, align 8, !dbg !36, !tbaa !7
  %count3 = load i64, ptr %count, align 8, !dbg !36, !tbaa !7
  %packed4 = load i64, ptr %packed, align 8, !dbg !36, !tbaa !7
  %call = call i64 @LLVMStructTypeInContext(i64 %handle, i64 %fields_ptr2, i64 %count3, i64 %packed4), !dbg !36
  ret i64 %call, !dbg !36
}

define i64 @IrContext.array_type(i64 %0, i64 %1, i64 %2) !dbg !37 {
entry:
  %self = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %self, align 8, !dbg !36
  %elem = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %elem, align 8, !dbg !36
  %count = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %count, align 8, !dbg !36
  %elem1 = load i64, ptr %elem, align 8, !dbg !38, !tbaa !7
  %count2 = load i64, ptr %count, align 8, !dbg !38, !tbaa !7
  %call = call i64 @LLVMArrayType2(i64 %elem1, i64 %count2), !dbg !38
  ret i64 %call, !dbg !38
}

define i64 @IrContext.create_module(i64 %0, i64 %1) !dbg !39 {
entry:
  %self = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %self, align 8, !dbg !38
  %name = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %name, align 8, !dbg !38
  %name1 = load i64, ptr %name, align 8, !dbg !43, !tbaa !7
  %self2 = load i64, ptr %self, align 8, !dbg !43, !tbaa !7
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %handle = load i64, ptr %field, align 8, !dbg !43
  %call = call i64 @LLVMModuleCreateWithNameInContext(i64 %name1, i64 %handle), !dbg !43
  %h = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %h, align 8, !dbg !43
    #dbg_declare(ptr %h, !41, !DIExpression(), !44)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %call, ptr %field3, align 8, !dbg !45
  %self4 = load i64, ptr %self, align 8, !dbg !45, !tbaa !7
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !45
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !45
  %handle7 = load i64, ptr %field6, align 8, !dbg !45
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %handle7, ptr %field8, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

define i64 @IrContext.create_builder_handle(i64 %0) !dbg !46 {
entry:
  %self = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %self, align 8, !dbg !45
  %self1 = load i64, ptr %self, align 8, !dbg !47, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %handle = load i64, ptr %field, align 8, !dbg !47
  %call = call i64 @LLVMCreateBuilderInContext(i64 %handle), !dbg !47
  ret i64 %call, !dbg !47
}

define i64 @IrContext.append_block(i64 %0, i64 %1, i64 %2) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %self, align 8, !dbg !47
  %func = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %func, align 8, !dbg !47
  %name = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %name, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !49, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %handle = load i64, ptr %field, align 8, !dbg !49
  %func2 = load i64, ptr %func, align 8, !dbg !49, !tbaa !7
  %name3 = load i64, ptr %name, align 8, !dbg !49, !tbaa !7
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %handle, i64 %func2, i64 %name3), !dbg !49
  ret i64 %call, !dbg !49
}

define i64 @IrContext.const_string(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !50 {
entry:
  %self = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %self, align 8, !dbg !49
  %text = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %text, align 8, !dbg !49
  %len = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %len, align 8, !dbg !49
  %no_null = alloca i64, align 8, !dbg !49
  store i64 %3, ptr %no_null, align 8, !dbg !49
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %handle = load i64, ptr %field, align 8, !dbg !51
  %text2 = load i64, ptr %text, align 8, !dbg !51, !tbaa !7
  %len3 = load i64, ptr %len, align 8, !dbg !51, !tbaa !7
  %no_null4 = load i64, ptr %no_null, align 8, !dbg !51, !tbaa !7
  %call = call i64 @LLVMConstStringInContext(i64 %handle, i64 %text2, i64 %len3, i64 %no_null4), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @IrModule.__field_get_handle(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %handle = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %handle, !dbg !51
}

define i64 @IrModule.__field_set_handle(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @IrModule.__field_get_ctx(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  %ctx = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %ctx, !dbg !51
}

define i64 @IrModule.__field_set_ctx(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @IrModule.set_target(i64 %0, i64 %1) !dbg !52 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %triple = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %triple, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %handle = load i64, ptr %field, align 8, !dbg !51
  %triple2 = load i64, ptr %triple, align 8, !dbg !51, !tbaa !7
  %call = call i64 @LLVMSetTarget(i64 %handle, i64 %triple2), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @IrModule.set_data_layout(i64 %0, i64 %1) !dbg !53 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %layout = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %layout, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %handle = load i64, ptr %field, align 8, !dbg !51
  %layout2 = load i64, ptr %layout, align 8, !dbg !51, !tbaa !7
  %call = call i64 @LLVMSetDataLayout(i64 %handle, i64 %layout2), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @IrModule.add_function(i64 %0, i64 %1, i64 %2) !dbg !54 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %name = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %name, align 8, !dbg !51
  %fn_ty = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %fn_ty, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !55, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %handle = load i64, ptr %field, align 8, !dbg !55
  %name2 = load i64, ptr %name, align 8, !dbg !55, !tbaa !7
  %fn_ty3 = load i64, ptr %fn_ty, align 8, !dbg !55, !tbaa !7
  %call = call i64 @LLVMAddFunction(i64 %handle, i64 %name2, i64 %fn_ty3), !dbg !55
  ret i64 %call, !dbg !55
}

define i64 @IrModule.get_function(i64 %0, i64 %1) !dbg !56 {
entry:
  %self = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %self, align 8, !dbg !55
  %name = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %name, align 8, !dbg !55
  %self1 = load i64, ptr %self, align 8, !dbg !57, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %handle = load i64, ptr %field, align 8, !dbg !57
  %name2 = load i64, ptr %name, align 8, !dbg !57, !tbaa !7
  %call = call i64 @LLVMGetNamedFunction(i64 %handle, i64 %name2), !dbg !57
  ret i64 %call, !dbg !57
}

define i64 @IrModule.add_global(i64 %0, i64 %1, i64 %2) !dbg !58 {
entry:
  %self = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %self, align 8, !dbg !57
  %ty = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %ty, align 8, !dbg !57
  %name = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %name, align 8, !dbg !57
  %self1 = load i64, ptr %self, align 8, !dbg !59, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %handle = load i64, ptr %field, align 8, !dbg !59
  %ty2 = load i64, ptr %ty, align 8, !dbg !59, !tbaa !7
  %name3 = load i64, ptr %name, align 8, !dbg !59, !tbaa !7
  %call = call i64 @LLVMAddGlobal(i64 %handle, i64 %ty2, i64 %name3), !dbg !59
  ret i64 %call, !dbg !59
}

define i64 @IrModule.verify(i64 %0) !dbg !60 {
entry:
  %self = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %self, align 8, !dbg !59
  %self1 = load i64, ptr %self, align 8, !dbg !61, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %handle = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @LLVMVerifyModule(i64 %handle, i64 2, i64 0), !dbg !61
  ret i64 %call, !dbg !61
}

define i64 @IrModule.print_ir(i64 %0) !dbg !62 {
entry:
  %self = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %self, align 8, !dbg !61
  %self1 = load i64, ptr %self, align 8, !dbg !63, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %handle = load i64, ptr %field, align 8, !dbg !63
  %call = call i64 @LLVMPrintModuleToString(i64 %handle), !dbg !63
  ret i64 %call, !dbg !63
}

define i64 @IrModule.print_to_file(i64 %0, i64 %1) !dbg !64 {
entry:
  %self = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %self, align 8, !dbg !63
  %path = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %path, align 8, !dbg !63
  %self1 = load i64, ptr %self, align 8, !dbg !65, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %handle = load i64, ptr %field, align 8, !dbg !65
  %path2 = load i64, ptr %path, align 8, !dbg !65, !tbaa !7
  %call = call i64 @LLVMPrintModuleToFile(i64 %handle, i64 %path2, i64 0), !dbg !65
  ret i64 %call, !dbg !65
}

define i64 @IrModule.dispose(i64 %0) !dbg !66 {
entry:
  %self = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %self, align 8, !dbg !65
  %self1 = load i64, ptr %self, align 8, !dbg !65, !tbaa !7
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %handle = load i64, ptr %field, align 8, !dbg !65
  %call = call i64 @LLVMDisposeModule(i64 %handle), !dbg !65
  ret i64 %call, !dbg !65
}

define i64 @init_target_aarch64() !dbg !67 {
entry:
  %call = call i64 @LLVMInitializeAArch64TargetInfo(), !dbg !65
  %call1 = call i64 @LLVMInitializeAArch64Target(), !dbg !65
  %call2 = call i64 @LLVMInitializeAArch64TargetMC(), !dbg !65
  %call3 = call i64 @LLVMInitializeAArch64AsmPrinter(), !dbg !65
  ret i64 %call3, !dbg !65
}

define i64 @init_target_x86() !dbg !68 {
entry:
  %call = call i64 @LLVMInitializeX86TargetInfo(), !dbg !65
  %call1 = call i64 @LLVMInitializeX86Target(), !dbg !65
  %call2 = call i64 @LLVMInitializeX86TargetMC(), !dbg !65
  %call3 = call i64 @LLVMInitializeX86AsmPrinter(), !dbg !65
  ret i64 %call3, !dbg !65
}

define i64 @init_target_wasm() !dbg !69 {
entry:
  %call = call i64 @LLVMInitializeWebAssemblyTargetInfo(), !dbg !65
  %call1 = call i64 @LLVMInitializeWebAssemblyTarget(), !dbg !65
  %call2 = call i64 @LLVMInitializeWebAssemblyTargetMC(), !dbg !65
  %call3 = call i64 @LLVMInitializeWebAssemblyAsmPrinter(), !dbg !65
  ret i64 %call3, !dbg !65
}

define i64 @init_target_avr() !dbg !70 {
entry:
  %call = call i64 @LLVMInitializeAVRTargetInfo(), !dbg !65
  %call1 = call i64 @LLVMInitializeAVRTarget(), !dbg !65
  %call2 = call i64 @LLVMInitializeAVRTargetMC(), !dbg !65
  %call3 = call i64 @LLVMInitializeAVRAsmPrinter(), !dbg !65
  ret i64 %call3, !dbg !65
}

define i64 @init_target_riscv() !dbg !71 {
entry:
  %call = call i64 @LLVMInitializeRISCVTargetInfo(), !dbg !65
  %call1 = call i64 @LLVMInitializeRISCVTarget(), !dbg !65
  %call2 = call i64 @LLVMInitializeRISCVTargetMC(), !dbg !65
  %call3 = call i64 @LLVMInitializeRISCVAsmPrinter(), !dbg !65
  ret i64 %call3, !dbg !65
}

define i64 @init_target_arm() !dbg !72 {
entry:
  %call = call i64 @LLVMInitializeARMTargetInfo(), !dbg !65
  %call1 = call i64 @LLVMInitializeARMTarget(), !dbg !65
  %call2 = call i64 @LLVMInitializeARMTargetMC(), !dbg !65
  %call3 = call i64 @LLVMInitializeARMAsmPrinter(), !dbg !65
  ret i64 %call3, !dbg !65
}

define i64 @init_all_targets() !dbg !73 {
entry:
  %call = call i64 @init_target_aarch64(), !dbg !65
  %call1 = call i64 @init_target_x86(), !dbg !65
  %call2 = call i64 @init_target_wasm(), !dbg !65
  %call3 = call i64 @init_target_avr(), !dbg !65
  %call4 = call i64 @init_target_riscv(), !dbg !65
  %call5 = call i64 @init_target_arm(), !dbg !65
  ret i64 %call5, !dbg !65
}

define i64 @create_target_machine(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !74 {
entry:
  %target = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %target, align 8, !dbg !65
  %triple = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %triple, align 8, !dbg !65
  %cpu = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %cpu, align 8, !dbg !65
  %features = alloca i64, align 8, !dbg !65
  store i64 %3, ptr %features, align 8, !dbg !65
  %opt = alloca i64, align 8, !dbg !65
  store i64 %4, ptr %opt, align 8, !dbg !65
  %reloc = alloca i64, align 8, !dbg !65
  store i64 %5, ptr %reloc, align 8, !dbg !65
  %model = alloca i64, align 8, !dbg !65
  store i64 %6, ptr %model, align 8, !dbg !65
  %target1 = load i64, ptr %target, align 8, !dbg !75, !tbaa !7
  %triple2 = load i64, ptr %triple, align 8, !dbg !75, !tbaa !7
  %cpu3 = load i64, ptr %cpu, align 8, !dbg !75, !tbaa !7
  %features4 = load i64, ptr %features, align 8, !dbg !75, !tbaa !7
  %opt5 = load i64, ptr %opt, align 8, !dbg !75, !tbaa !7
  %reloc6 = load i64, ptr %reloc, align 8, !dbg !75, !tbaa !7
  %model7 = load i64, ptr %model, align 8, !dbg !75, !tbaa !7
  %call = call i64 @LLVMCreateTargetMachine(i64 %target1, i64 %triple2, i64 %cpu3, i64 %features4, i64 %opt5, i64 %reloc6, i64 %model7), !dbg !75
  ret i64 %call, !dbg !75
}

define i64 @dispose_target_machine(i64 %0) !dbg !76 {
entry:
  %tm = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %tm, align 8, !dbg !75
  %tm1 = load i64, ptr %tm, align 8, !dbg !75, !tbaa !7
  %call = call i64 @LLVMDisposeTargetMachine(i64 %tm1), !dbg !75
  ret i64 %call, !dbg !75
}

define i64 @emit_to_file(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !77 {
entry:
  %tm = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %tm, align 8, !dbg !75
  %mod_handle = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %mod_handle, align 8, !dbg !75
  %path = alloca i64, align 8, !dbg !75
  store i64 %2, ptr %path, align 8, !dbg !75
  %file_type = alloca i64, align 8, !dbg !75
  store i64 %3, ptr %file_type, align 8, !dbg !75
  %tm1 = load i64, ptr %tm, align 8, !dbg !78, !tbaa !7
  %mod_handle2 = load i64, ptr %mod_handle, align 8, !dbg !78, !tbaa !7
  %path3 = load i64, ptr %path, align 8, !dbg !78, !tbaa !7
  %file_type4 = load i64, ptr %file_type, align 8, !dbg !78, !tbaa !7
  %call = call i64 @LLVMTargetMachineEmitToFile(i64 %tm1, i64 %mod_handle2, i64 %path3, i64 %file_type4, i64 0), !dbg !78
  ret i64 %call, !dbg !78
}

define i64 @apply_data_layout(i64 %0, i64 %1) !dbg !79 {
entry:
  %tm = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %tm, align 8, !dbg !78
  %mod_handle = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %mod_handle, align 8, !dbg !78
  %tm1 = load i64, ptr %tm, align 8, !dbg !82, !tbaa !7
  %call = call i64 @LLVMCreateTargetDataLayout(i64 %tm1), !dbg !82
  %dl = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %dl, align 8, !dbg !82
    #dbg_declare(ptr %dl, !81, !DIExpression(), !83)
  %mod_handle2 = load i64, ptr %mod_handle, align 8, !dbg !82, !tbaa !7
  %call3 = call i64 @LLVMSetModuleDataLayout(i64 %mod_handle2, i64 %call), !dbg !82
  %call4 = call i64 @LLVMDisposeTargetData(i64 %call), !dbg !82
  ret i64 %call4, !dbg !82
}

define i64 @get_data_layout_string(i64 %0) !dbg !84 {
entry:
  %tm = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %tm, align 8, !dbg !82
  %tm1 = load i64, ptr %tm, align 8, !dbg !88, !tbaa !7
  %call = call i64 @LLVMCreateTargetDataLayout(i64 %tm1), !dbg !88
  %dl = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %dl, align 8, !dbg !88
    #dbg_declare(ptr %dl, !86, !DIExpression(), !89)
  %call2 = call i64 @LLVMCopyStringRepOfTargetData(i64 %call), !dbg !90
  %s = alloca i64, align 8, !dbg !90
  store i64 %call2, ptr %s, align 8, !dbg !90
    #dbg_declare(ptr %s, !87, !DIExpression(), !91)
  %call3 = call i64 @LLVMDisposeTargetData(i64 %call), !dbg !90
  ret i64 %call2, !dbg !92
}

define i64 @get_default_triple() !dbg !93 {
entry:
  %call = call i64 @LLVMGetDefaultTargetTriple(), !dbg !94
  ret i64 %call, !dbg !94
}

define i64 @const_int(i64 %0, i64 %1, i64 %2) !dbg !95 {
entry:
  %ty = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %ty, align 8, !dbg !94
  %val = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %val, align 8, !dbg !94
  %sign_extend = alloca i64, align 8, !dbg !94
  store i64 %2, ptr %sign_extend, align 8, !dbg !94
  %ty1 = load i64, ptr %ty, align 8, !dbg !96, !tbaa !7
  %val2 = load i64, ptr %val, align 8, !dbg !96, !tbaa !7
  %sign_extend3 = load i64, ptr %sign_extend, align 8, !dbg !96, !tbaa !7
  %call = call i64 @LLVMConstInt(i64 %ty1, i64 %val2, i64 %sign_extend3), !dbg !96
  ret i64 %call, !dbg !96
}

define i64 @const_real(i64 %0, i64 %1) !dbg !97 {
entry:
  %ty = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %ty, align 8, !dbg !96
  %val_bits = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %val_bits, align 8, !dbg !96
  %ty1 = load i64, ptr %ty, align 8, !dbg !98, !tbaa !7
  %val_bits2 = load i64, ptr %val_bits, align 8, !dbg !98, !tbaa !7
  %call = call i64 @LLVMConstReal(i64 %ty1, i64 %val_bits2), !dbg !98
  ret i64 %call, !dbg !98
}

define i64 @const_null(i64 %0) !dbg !99 {
entry:
  %ty = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %ty, align 8, !dbg !98
  %ty1 = load i64, ptr %ty, align 8, !dbg !100, !tbaa !7
  %call = call i64 @LLVMConstNull(i64 %ty1), !dbg !100
  ret i64 %call, !dbg !100
}

define i64 @const_ptr_null(i64 %0) !dbg !101 {
entry:
  %ty = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %ty, align 8, !dbg !100
  %ty1 = load i64, ptr %ty, align 8, !dbg !102, !tbaa !7
  %call = call i64 @LLVMConstPointerNull(i64 %ty1), !dbg !102
  ret i64 %call, !dbg !102
}

define i64 @get_undef(i64 %0) !dbg !103 {
entry:
  %ty = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %ty, align 8, !dbg !102
  %ty1 = load i64, ptr %ty, align 8, !dbg !104, !tbaa !7
  %call = call i64 @LLVMGetUndef(i64 %ty1), !dbg !104
  ret i64 %call, !dbg !104
}

define i64 @size_of(i64 %0) !dbg !105 {
entry:
  %ty = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %ty, align 8, !dbg !104
  %ty1 = load i64, ptr %ty, align 8, !dbg !106, !tbaa !7
  %call = call i64 @LLVMSizeOf(i64 %ty1), !dbg !106
  ret i64 %call, !dbg !106
}

define i64 @get_param(i64 %0, i64 %1) !dbg !107 {
entry:
  %func = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %func, align 8, !dbg !106
  %index = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %index, align 8, !dbg !106
  %func1 = load i64, ptr %func, align 8, !dbg !108, !tbaa !7
  %index2 = load i64, ptr %index, align 8, !dbg !108, !tbaa !7
  %call = call i64 @LLVMGetParam(i64 %func1, i64 %index2), !dbg !108
  ret i64 %call, !dbg !108
}

define i64 @count_params(i64 %0) !dbg !109 {
entry:
  %func = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %func, align 8, !dbg !108
  %func1 = load i64, ptr %func, align 8, !dbg !110, !tbaa !7
  %call = call i64 @LLVMCountParams(i64 %func1), !dbg !110
  ret i64 %call, !dbg !110
}

define i64 @get_entry_block(i64 %0) !dbg !111 {
entry:
  %func = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %func, align 8, !dbg !110
  %func1 = load i64, ptr %func, align 8, !dbg !112, !tbaa !7
  %call = call i64 @LLVMGetEntryBasicBlock(i64 %func1), !dbg !112
  ret i64 %call, !dbg !112
}

define i64 @set_linkage(i64 %0, i64 %1) !dbg !113 {
entry:
  %val = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %val, align 8, !dbg !112
  %linkage = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %linkage, align 8, !dbg !112
  %val1 = load i64, ptr %val, align 8, !dbg !112, !tbaa !7
  %linkage2 = load i64, ptr %linkage, align 8, !dbg !112, !tbaa !7
  %call = call i64 @LLVMSetLinkage(i64 %val1, i64 %linkage2), !dbg !112
  ret i64 %call, !dbg !112
}

define i64 @set_global_init(i64 %0, i64 %1) !dbg !114 {
entry:
  %global = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %global, align 8, !dbg !112
  %init_val = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %init_val, align 8, !dbg !112
  %global1 = load i64, ptr %global, align 8, !dbg !112, !tbaa !7
  %init_val2 = load i64, ptr %init_val, align 8, !dbg !112, !tbaa !7
  %call = call i64 @LLVMSetInitializer(i64 %global1, i64 %init_val2), !dbg !112
  ret i64 %call, !dbg !112
}

define i64 @set_global_const(i64 %0, i64 %1) !dbg !115 {
entry:
  %global = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %global, align 8, !dbg !112
  %is_const = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %is_const, align 8, !dbg !112
  %global1 = load i64, ptr %global, align 8, !dbg !112, !tbaa !7
  %is_const2 = load i64, ptr %is_const, align 8, !dbg !112, !tbaa !7
  %call = call i64 @LLVMSetGlobalConstant(i64 %global1, i64 %is_const2), !dbg !112
  ret i64 %call, !dbg !112
}

define i64 @set_unnamed_addr(i64 %0, i64 %1) !dbg !116 {
entry:
  %global = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %global, align 8, !dbg !112
  %kind = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %kind, align 8, !dbg !112
  %global1 = load i64, ptr %global, align 8, !dbg !112, !tbaa !7
  %kind2 = load i64, ptr %kind, align 8, !dbg !112, !tbaa !7
  %call = call i64 @LLVMSetUnnamedAddress(i64 %global1, i64 %kind2), !dbg !112
  ret i64 %call, !dbg !112
}

define i64 @type_of(i64 %0) !dbg !117 {
entry:
  %val = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %val, align 8, !dbg !112
  %val1 = load i64, ptr %val, align 8, !dbg !118, !tbaa !7
  %call = call i64 @LLVMTypeOf(i64 %val1), !dbg !118
  ret i64 %call, !dbg !118
}

define i64 @set_value_name(i64 %0, i64 %1, i64 %2) !dbg !119 {
entry:
  %val = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %val, align 8, !dbg !118
  %name = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %name, align 8, !dbg !118
  %len = alloca i64, align 8, !dbg !118
  store i64 %2, ptr %len, align 8, !dbg !118
  %val1 = load i64, ptr %val, align 8, !dbg !118, !tbaa !7
  %name2 = load i64, ptr %name, align 8, !dbg !118, !tbaa !7
  %len3 = load i64, ptr %len, align 8, !dbg !118, !tbaa !7
  %call = call i64 @LLVMSetValueName2(i64 %val1, i64 %name2, i64 %len3), !dbg !118
  ret i64 %call, !dbg !118
}

define i64 @is_constant(i64 %0) !dbg !120 {
entry:
  %val = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %val, align 8, !dbg !118
  %val1 = load i64, ptr %val, align 8, !dbg !121, !tbaa !7
  %call = call i64 @LLVMIsConstant(i64 %val1), !dbg !121
  ret i64 %call, !dbg !121
}

define i64 @is_null_val(i64 %0) !dbg !122 {
entry:
  %val = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %val, align 8, !dbg !121
  %val1 = load i64, ptr %val, align 8, !dbg !123, !tbaa !7
  %call = call i64 @LLVMIsNull(i64 %val1), !dbg !123
  ret i64 %call, !dbg !123
}

define i64 @verify_function(i64 %0) !dbg !124 {
entry:
  %func = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %func, align 8, !dbg !123
  %func1 = load i64, ptr %func, align 8, !dbg !125, !tbaa !7
  %call = call i64 @LLVMVerifyFunction(i64 %func1, i64 2), !dbg !125
  ret i64 %call, !dbg !125
}

define i64 @dispose_message(i64 %0) !dbg !126 {
entry:
  %msg = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %msg, align 8, !dbg !125
  %msg1 = load i64, ptr %msg, align 8, !dbg !125, !tbaa !7
  %call = call i64 @LLVMDisposeMessage(i64 %msg1), !dbg !125
  ret i64 %call, !dbg !125
}

define i64 @dispose_builder(i64 %0) !dbg !127 {
entry:
  %b = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %b, align 8, !dbg !125
  %b1 = load i64, ptr %b, align 8, !dbg !125, !tbaa !7
  %call = call i64 @LLVMDisposeBuilder(i64 %b1), !dbg !125
  ret i64 %call, !dbg !125
}

declare i64 @vela_di_create_builder(i64)

declare i64 @vela_di_finalize(i64)

declare i64 @vela_di_dispose(i64)

declare i64 @vela_di_create_file(i64, i64, i64)

declare i64 @vela_di_create_compile_unit(i64, i64)

declare i64 @vela_di_create_function(i64, i64, i64, i64, i64)

declare i64 @vela_di_set_subprogram(i64, i64)

declare i64 @vela_di_create_basic_type(i64, i64, i64, i64)

declare i64 @vela_di_create_pointer_type(i64, i64, i64)

declare i64 @vela_di_create_debug_location(i64, i64, i64, i64)

declare i64 @vela_di_set_location(i64, i64)

declare i64 @vela_di_clear_location(i64)

declare i64 @vela_di_set_file(i64)

declare i64 @vela_di_set_module(i64)

declare i64 @vela_di_create_auto_variable(i64, i64, i64, i64, i64)

declare i64 @vela_di_empty_expression(i64)

declare i64 @vela_di_insert_declare(i64, i64, i64, i64, i64)

define i64 @di_create_builder(i64 %0) !dbg !128 {
entry:
  %module = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %module, align 8, !dbg !125
  %module1 = load i64, ptr %module, align 8, !dbg !129, !tbaa !7
  %call = call i64 @vela_di_create_builder(i64 %module1), !dbg !129
  ret i64 %call, !dbg !129
}

define i64 @di_finalize(i64 %0) !dbg !130 {
entry:
  %builder = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %builder, align 8, !dbg !129
  %builder1 = load i64, ptr %builder, align 8, !dbg !129, !tbaa !7
  %call = call i64 @vela_di_finalize(i64 %builder1), !dbg !129
  ret i64 %call, !dbg !129
}

define i64 @di_dispose(i64 %0) !dbg !131 {
entry:
  %builder = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %builder, align 8, !dbg !129
  %builder1 = load i64, ptr %builder, align 8, !dbg !129, !tbaa !7
  %call = call i64 @vela_di_dispose(i64 %builder1), !dbg !129
  ret i64 %call, !dbg !129
}

define i64 @di_create_file(i64 %0, i64 %1, i64 %2) !dbg !132 {
entry:
  %builder = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %builder, align 8, !dbg !129
  %name = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %name, align 8, !dbg !129
  %dir = alloca i64, align 8, !dbg !129
  store i64 %2, ptr %dir, align 8, !dbg !129
  %builder1 = load i64, ptr %builder, align 8, !dbg !133, !tbaa !7
  %name2 = load i64, ptr %name, align 8, !dbg !133, !tbaa !7
  %dir3 = load i64, ptr %dir, align 8, !dbg !133, !tbaa !7
  %call = call i64 @vela_di_create_file(i64 %builder1, i64 %name2, i64 %dir3), !dbg !133
  ret i64 %call, !dbg !133
}

define i64 @di_create_compile_unit(i64 %0, i64 %1) !dbg !134 {
entry:
  %builder = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %builder, align 8, !dbg !133
  %file = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %file, align 8, !dbg !133
  %builder1 = load i64, ptr %builder, align 8, !dbg !135, !tbaa !7
  %file2 = load i64, ptr %file, align 8, !dbg !135, !tbaa !7
  %call = call i64 @vela_di_create_compile_unit(i64 %builder1, i64 %file2), !dbg !135
  ret i64 %call, !dbg !135
}

define i64 @di_create_function(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !136 {
entry:
  %builder = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %builder, align 8, !dbg !135
  %scope = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %scope, align 8, !dbg !135
  %name = alloca i64, align 8, !dbg !135
  store i64 %2, ptr %name, align 8, !dbg !135
  %file = alloca i64, align 8, !dbg !135
  store i64 %3, ptr %file, align 8, !dbg !135
  %line = alloca i64, align 8, !dbg !135
  store i64 %4, ptr %line, align 8, !dbg !135
  %builder1 = load i64, ptr %builder, align 8, !dbg !137, !tbaa !7
  %scope2 = load i64, ptr %scope, align 8, !dbg !137, !tbaa !7
  %name3 = load i64, ptr %name, align 8, !dbg !137, !tbaa !7
  %file4 = load i64, ptr %file, align 8, !dbg !137, !tbaa !7
  %line5 = load i64, ptr %line, align 8, !dbg !137, !tbaa !7
  %call = call i64 @vela_di_create_function(i64 %builder1, i64 %scope2, i64 %name3, i64 %file4, i64 %line5), !dbg !137
  ret i64 %call, !dbg !137
}

define i64 @di_set_subprogram(i64 %0, i64 %1) !dbg !138 {
entry:
  %func = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %func, align 8, !dbg !137
  %sp = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %sp, align 8, !dbg !137
  %func1 = load i64, ptr %func, align 8, !dbg !137, !tbaa !7
  %sp2 = load i64, ptr %sp, align 8, !dbg !137, !tbaa !7
  %call = call i64 @vela_di_set_subprogram(i64 %func1, i64 %sp2), !dbg !137
  ret i64 %call, !dbg !137
}

define i64 @di_create_basic_type(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !139 {
entry:
  %builder = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %builder, align 8, !dbg !137
  %name = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %name, align 8, !dbg !137
  %size = alloca i64, align 8, !dbg !137
  store i64 %2, ptr %size, align 8, !dbg !137
  %enc = alloca i64, align 8, !dbg !137
  store i64 %3, ptr %enc, align 8, !dbg !137
  %builder1 = load i64, ptr %builder, align 8, !dbg !140, !tbaa !7
  %name2 = load i64, ptr %name, align 8, !dbg !140, !tbaa !7
  %size3 = load i64, ptr %size, align 8, !dbg !140, !tbaa !7
  %enc4 = load i64, ptr %enc, align 8, !dbg !140, !tbaa !7
  %call = call i64 @vela_di_create_basic_type(i64 %builder1, i64 %name2, i64 %size3, i64 %enc4), !dbg !140
  ret i64 %call, !dbg !140
}

define i64 @di_create_pointer_type(i64 %0, i64 %1, i64 %2) !dbg !141 {
entry:
  %builder = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %builder, align 8, !dbg !140
  %pointee = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %pointee, align 8, !dbg !140
  %size = alloca i64, align 8, !dbg !140
  store i64 %2, ptr %size, align 8, !dbg !140
  %builder1 = load i64, ptr %builder, align 8, !dbg !142, !tbaa !7
  %pointee2 = load i64, ptr %pointee, align 8, !dbg !142, !tbaa !7
  %size3 = load i64, ptr %size, align 8, !dbg !142, !tbaa !7
  %call = call i64 @vela_di_create_pointer_type(i64 %builder1, i64 %pointee2, i64 %size3), !dbg !142
  ret i64 %call, !dbg !142
}

define i64 @di_create_debug_location(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !143 {
entry:
  %ctx = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %ctx, align 8, !dbg !142
  %line = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %line, align 8, !dbg !142
  %col = alloca i64, align 8, !dbg !142
  store i64 %2, ptr %col, align 8, !dbg !142
  %scope = alloca i64, align 8, !dbg !142
  store i64 %3, ptr %scope, align 8, !dbg !142
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !144, !tbaa !7
  %line2 = load i64, ptr %line, align 8, !dbg !144, !tbaa !7
  %col3 = load i64, ptr %col, align 8, !dbg !144, !tbaa !7
  %scope4 = load i64, ptr %scope, align 8, !dbg !144, !tbaa !7
  %call = call i64 @vela_di_create_debug_location(i64 %ctx1, i64 %line2, i64 %col3, i64 %scope4), !dbg !144
  ret i64 %call, !dbg !144
}

define i64 @di_set_location(i64 %0, i64 %1) !dbg !145 {
entry:
  %irbuilder = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %irbuilder, align 8, !dbg !144
  %loc = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %loc, align 8, !dbg !144
  %irbuilder1 = load i64, ptr %irbuilder, align 8, !dbg !144, !tbaa !7
  %loc2 = load i64, ptr %loc, align 8, !dbg !144, !tbaa !7
  %call = call i64 @vela_di_set_location(i64 %irbuilder1, i64 %loc2), !dbg !144
  ret i64 %call, !dbg !144
}

define i64 @di_clear_location(i64 %0) !dbg !146 {
entry:
  %irbuilder = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %irbuilder, align 8, !dbg !144
  %irbuilder1 = load i64, ptr %irbuilder, align 8, !dbg !144, !tbaa !7
  %call = call i64 @vela_di_clear_location(i64 %irbuilder1), !dbg !144
  ret i64 %call, !dbg !144
}

define i64 @di_set_file(i64 %0) !dbg !147 {
entry:
  %file = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %file, align 8, !dbg !144
  %file1 = load i64, ptr %file, align 8, !dbg !144, !tbaa !7
  %call = call i64 @vela_di_set_file(i64 %file1), !dbg !144
  ret i64 %call, !dbg !144
}

define i64 @di_set_module(i64 %0) !dbg !148 {
entry:
  %module = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %module, align 8, !dbg !144
  %module1 = load i64, ptr %module, align 8, !dbg !144, !tbaa !7
  %call = call i64 @vela_di_set_module(i64 %module1), !dbg !144
  ret i64 %call, !dbg !144
}

define i64 @di_create_auto_variable(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !149 {
entry:
  %builder = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %builder, align 8, !dbg !144
  %scope = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %scope, align 8, !dbg !144
  %name = alloca i64, align 8, !dbg !144
  store i64 %2, ptr %name, align 8, !dbg !144
  %type_ref = alloca i64, align 8, !dbg !144
  store i64 %3, ptr %type_ref, align 8, !dbg !144
  %line = alloca i64, align 8, !dbg !144
  store i64 %4, ptr %line, align 8, !dbg !144
  %builder1 = load i64, ptr %builder, align 8, !dbg !150, !tbaa !7
  %scope2 = load i64, ptr %scope, align 8, !dbg !150, !tbaa !7
  %name3 = load i64, ptr %name, align 8, !dbg !150, !tbaa !7
  %type_ref4 = load i64, ptr %type_ref, align 8, !dbg !150, !tbaa !7
  %line5 = load i64, ptr %line, align 8, !dbg !150, !tbaa !7
  %call = call i64 @vela_di_create_auto_variable(i64 %builder1, i64 %scope2, i64 %name3, i64 %type_ref4, i64 %line5), !dbg !150
  ret i64 %call, !dbg !150
}

define i64 @di_empty_expression(i64 %0) !dbg !151 {
entry:
  %builder = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %builder, align 8, !dbg !150
  %builder1 = load i64, ptr %builder, align 8, !dbg !152, !tbaa !7
  %call = call i64 @vela_di_empty_expression(i64 %builder1), !dbg !152
  ret i64 %call, !dbg !152
}

define i64 @di_insert_declare(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !153 {
entry:
  %builder = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %builder, align 8, !dbg !152
  %alloca = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %alloca, align 8, !dbg !152
  %var_info = alloca i64, align 8, !dbg !152
  store i64 %2, ptr %var_info, align 8, !dbg !152
  %loc = alloca i64, align 8, !dbg !152
  store i64 %3, ptr %loc, align 8, !dbg !152
  %bb = alloca i64, align 8, !dbg !152
  store i64 %4, ptr %bb, align 8, !dbg !152
  %builder1 = load i64, ptr %builder, align 8, !dbg !154, !tbaa !7
  %alloca2 = load i64, ptr %alloca, align 8, !dbg !154, !tbaa !7
  %var_info3 = load i64, ptr %var_info, align 8, !dbg !154, !tbaa !7
  %loc4 = load i64, ptr %loc, align 8, !dbg !154, !tbaa !7
  %bb5 = load i64, ptr %bb, align 8, !dbg !154, !tbaa !7
  %call = call i64 @vela_di_insert_declare(i64 %builder1, i64 %alloca2, i64 %var_info3, i64 %loc4, i64 %bb5), !dbg !154
  ret i64 %call, !dbg !154
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/llvm_api.vl", directory: ".")
!2 = distinct !DISubprogram(name: "IrContext.new", linkageName: "IrContext.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 163, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "IrContext.dispose", linkageName: "IrContext.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !{!8, !8, i64 0}
!8 = !{!"vela_i64", !9, i64 0}
!9 = !{!"omnipotent_char", !10, i64 0}
!10 = !{!"Vela TBAA"}
!11 = distinct !DISubprogram(name: "IrContext.void_type", linkageName: "IrContext.void_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 173, column: 9, scope: !11)
!13 = distinct !DISubprogram(name: "IrContext.i1_type", linkageName: "IrContext.i1_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 177, column: 9, scope: !13)
!15 = distinct !DISubprogram(name: "IrContext.i8_type", linkageName: "IrContext.i8_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 181, column: 9, scope: !15)
!17 = distinct !DISubprogram(name: "IrContext.i16_type", linkageName: "IrContext.i16_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 185, column: 9, scope: !17)
!19 = distinct !DISubprogram(name: "IrContext.i32_type", linkageName: "IrContext.i32_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 189, column: 9, scope: !19)
!21 = distinct !DISubprogram(name: "IrContext.i64_type", linkageName: "IrContext.i64_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 193, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "IrContext.int_type", linkageName: "IrContext.int_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 197, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "IrContext.float_type", linkageName: "IrContext.float_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 201, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "IrContext.double_type", linkageName: "IrContext.double_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 205, column: 9, scope: !27)
!29 = distinct !DISubprogram(name: "IrContext.ptr_type", linkageName: "IrContext.ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 209, column: 9, scope: !29)
!31 = distinct !DISubprogram(name: "IrContext.fn_type", linkageName: "IrContext.fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 217, column: 9, scope: !31)
!33 = distinct !DISubprogram(name: "IrContext.fn_type_0", linkageName: "IrContext.fn_type_0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 221, column: 9, scope: !33)
!35 = distinct !DISubprogram(name: "IrContext.struct_type", linkageName: "IrContext.struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 225, column: 9, scope: !35)
!37 = distinct !DISubprogram(name: "IrContext.array_type", linkageName: "IrContext.array_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 229, column: 9, scope: !37)
!39 = distinct !DISubprogram(name: "IrContext.create_module", linkageName: "IrContext.create_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "h", scope: !39, file: !1, line: 235, type: !42)
!42 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!43 = !DILocation(line: 235, column: 9, scope: !39)
!44 = !DILocation(line: 235, scope: !39)
!45 = !DILocation(line: 236, column: 9, scope: !39)
!46 = distinct !DISubprogram(name: "IrContext.create_builder_handle", linkageName: "IrContext.create_builder_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 240, column: 9, scope: !46)
!48 = distinct !DISubprogram(name: "IrContext.append_block", linkageName: "IrContext.append_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 244, column: 9, scope: !48)
!50 = distinct !DISubprogram(name: "IrContext.const_string", linkageName: "IrContext.const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 250, column: 9, scope: !50)
!52 = distinct !DISubprogram(name: "IrModule.set_target", linkageName: "IrModule.set_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = distinct !DISubprogram(name: "IrModule.set_data_layout", linkageName: "IrModule.set_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = distinct !DISubprogram(name: "IrModule.add_function", linkageName: "IrModule.add_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 271, column: 9, scope: !54)
!56 = distinct !DISubprogram(name: "IrModule.get_function", linkageName: "IrModule.get_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 275, column: 9, scope: !56)
!58 = distinct !DISubprogram(name: "IrModule.add_global", linkageName: "IrModule.add_global", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 279, column: 9, scope: !58)
!60 = distinct !DISubprogram(name: "IrModule.verify", linkageName: "IrModule.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 284, column: 9, scope: !60)
!62 = distinct !DISubprogram(name: "IrModule.print_ir", linkageName: "IrModule.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 288, column: 9, scope: !62)
!64 = distinct !DISubprogram(name: "IrModule.print_to_file", linkageName: "IrModule.print_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 292, column: 9, scope: !64)
!66 = distinct !DISubprogram(name: "IrModule.dispose", linkageName: "IrModule.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = distinct !DISubprogram(name: "init_target_aarch64", linkageName: "init_target_aarch64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = distinct !DISubprogram(name: "init_target_x86", linkageName: "init_target_x86", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = distinct !DISubprogram(name: "init_target_wasm", linkageName: "init_target_wasm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = distinct !DISubprogram(name: "init_target_avr", linkageName: "init_target_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = distinct !DISubprogram(name: "init_target_riscv", linkageName: "init_target_riscv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = distinct !DISubprogram(name: "init_target_arm", linkageName: "init_target_arm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = distinct !DISubprogram(name: "init_all_targets", linkageName: "init_all_targets", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = distinct !DISubprogram(name: "create_target_machine", linkageName: "create_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 362, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "dispose_target_machine", linkageName: "dispose_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = distinct !DISubprogram(name: "emit_to_file", linkageName: "emit_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 371, column: 5, scope: !77)
!79 = distinct !DISubprogram(name: "apply_data_layout", linkageName: "apply_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81}
!81 = !DILocalVariable(name: "dl", scope: !79, file: !1, line: 375, type: !42)
!82 = !DILocation(line: 375, column: 5, scope: !79)
!83 = !DILocation(line: 375, scope: !79)
!84 = distinct !DISubprogram(name: "get_data_layout_string", linkageName: "get_data_layout_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "dl", scope: !84, file: !1, line: 381, type: !42)
!87 = !DILocalVariable(name: "s", scope: !84, file: !1, line: 382, type: !42)
!88 = !DILocation(line: 381, column: 5, scope: !84)
!89 = !DILocation(line: 381, scope: !84)
!90 = !DILocation(line: 382, column: 5, scope: !84)
!91 = !DILocation(line: 382, scope: !84)
!92 = !DILocation(line: 384, column: 5, scope: !84)
!93 = distinct !DISubprogram(name: "get_default_triple", linkageName: "get_default_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 388, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "const_int", linkageName: "const_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 396, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "const_real", linkageName: "const_real", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 402, column: 5, scope: !97)
!99 = distinct !DISubprogram(name: "const_null", linkageName: "const_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 406, column: 5, scope: !99)
!101 = distinct !DISubprogram(name: "const_ptr_null", linkageName: "const_ptr_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 410, column: 5, scope: !101)
!103 = distinct !DISubprogram(name: "get_undef", linkageName: "get_undef", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 414, column: 5, scope: !103)
!105 = distinct !DISubprogram(name: "size_of", linkageName: "size_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = !DILocation(line: 418, column: 5, scope: !105)
!107 = distinct !DISubprogram(name: "get_param", linkageName: "get_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = !DILocation(line: 422, column: 5, scope: !107)
!109 = distinct !DISubprogram(name: "count_params", linkageName: "count_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 426, column: 5, scope: !109)
!111 = distinct !DISubprogram(name: "get_entry_block", linkageName: "get_entry_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 430, column: 5, scope: !111)
!113 = distinct !DISubprogram(name: "set_linkage", linkageName: "set_linkage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = distinct !DISubprogram(name: "set_global_init", linkageName: "set_global_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = distinct !DISubprogram(name: "set_global_const", linkageName: "set_global_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = distinct !DISubprogram(name: "set_unnamed_addr", linkageName: "set_unnamed_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = distinct !DISubprogram(name: "type_of", linkageName: "type_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 450, column: 5, scope: !117)
!119 = distinct !DISubprogram(name: "set_value_name", linkageName: "set_value_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = distinct !DISubprogram(name: "is_constant", linkageName: "is_constant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 458, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "is_null_val", linkageName: "is_null_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 462, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "verify_function", linkageName: "verify_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 466, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "dispose_message", linkageName: "dispose_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = distinct !DISubprogram(name: "dispose_builder", linkageName: "dispose_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = distinct !DISubprogram(name: "di_create_builder", linkageName: "di_create_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 504, column: 5, scope: !128)
!130 = distinct !DISubprogram(name: "di_finalize", linkageName: "di_finalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = distinct !DISubprogram(name: "di_dispose", linkageName: "di_dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = distinct !DISubprogram(name: "di_create_file", linkageName: "di_create_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 516, column: 5, scope: !132)
!134 = distinct !DISubprogram(name: "di_create_compile_unit", linkageName: "di_create_compile_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 520, column: 5, scope: !134)
!136 = distinct !DISubprogram(name: "di_create_function", linkageName: "di_create_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 524, column: 5, scope: !136)
!138 = distinct !DISubprogram(name: "di_set_subprogram", linkageName: "di_set_subprogram", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = distinct !DISubprogram(name: "di_create_basic_type", linkageName: "di_create_basic_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 532, column: 5, scope: !139)
!141 = distinct !DISubprogram(name: "di_create_pointer_type", linkageName: "di_create_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = !DILocation(line: 536, column: 5, scope: !141)
!143 = distinct !DISubprogram(name: "di_create_debug_location", linkageName: "di_create_debug_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 540, column: 5, scope: !143)
!145 = distinct !DISubprogram(name: "di_set_location", linkageName: "di_set_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = distinct !DISubprogram(name: "di_clear_location", linkageName: "di_clear_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = distinct !DISubprogram(name: "di_set_file", linkageName: "di_set_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = distinct !DISubprogram(name: "di_set_module", linkageName: "di_set_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = distinct !DISubprogram(name: "di_create_auto_variable", linkageName: "di_create_auto_variable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 560, column: 5, scope: !149)
!151 = distinct !DISubprogram(name: "di_empty_expression", linkageName: "di_empty_expression", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 564, column: 5, scope: !151)
!153 = distinct !DISubprogram(name: "di_insert_declare", linkageName: "di_insert_declare", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 568, column: 5, scope: !153)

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

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMContextCreate()

declare void @LLVMContextDispose(i64)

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

declare i64 @LLVMModuleCreateWithNameInContext(ptr, i64)

declare void @LLVMDisposeModule(i64)

declare void @LLVMSetTarget(i64, ptr)

declare void @LLVMSetDataLayout(i64, ptr)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMPrintModuleToFile(i64, ptr, i64)

declare void @LLVMDisposeMessage(i64)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMCountParams(i64)

declare void @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare i64 @LLVMGetEntryBasicBlock(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMConstPointerNull(i64)

declare i64 @LLVMConstStringInContext(i64, ptr, i64, i64)

declare i64 @LLVMGetUndef(i64)

declare i64 @LLVMSizeOf(i64)

declare i64 @LLVMConstReal(i64, i64)

declare i64 @LLVMConstRealOfStringAndSize(i64, ptr, i64)

declare i64 @LLVMAddGlobal(i64, i64, ptr)

declare void @LLVMSetInitializer(i64, i64)

declare void @LLVMSetGlobalConstant(i64, i64)

declare void @LLVMSetUnnamedAddress(i64, i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

declare i64 @LLVMVerifyFunction(i64, i64)

declare i64 @LLVMTypeOf(i64)

declare void @LLVMSetValueName2(i64, ptr, i64)

declare i64 @LLVMIsConstant(i64)

declare i64 @LLVMIsNull(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare void @LLVMDisposeBuilder(i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, ptr)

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

declare void @LLVMInitializeARMTargetInfo()

declare void @LLVMInitializeARMTarget()

declare void @LLVMInitializeARMTargetMC()

declare void @LLVMInitializeARMAsmPrinter()

declare void @LLVMDisposeTargetData(i64)

declare i64 @LLVMGetDefaultTargetTriple()

declare i64 @LLVMGetTargetFromTriple(ptr, i64, i64)

declare i64 @LLVMCreateTargetMachine(i64, ptr, ptr, ptr, i64, i64, i64)

declare void @LLVMDisposeTargetMachine(i64)

declare i64 @LLVMTargetMachineEmitToFile(i64, i64, ptr, i64, i64)

declare i64 @LLVMCreateTargetDataLayout(i64)

declare i64 @LLVMCopyStringRepOfTargetData(i64)

declare void @LLVMSetModuleDataLayout(i64, i64)

define i64 @IrContext.__field_get_handle(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %handle = load i64, ptr %f.ptr, align 8
  ret i64 %handle
}

define i64 @IrContext.__field_set_handle(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @IrContext.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @LLVMContextCreate(), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define void @IrContext.dispose(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !5
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %handle = load i64, ptr %field, align 8, !dbg !5
  call void @LLVMContextDispose(i64 %handle), !dbg !5
  ret void, !dbg !5
}

define i64 @IrContext.void_type(ptr %0) !dbg !7 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !8
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !8
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !8
  %handle = load i64, ptr %field, align 8, !dbg !8
  %call = call i64 @LLVMVoidTypeInContext(i64 %handle), !dbg !8
  ret i64 %call, !dbg !8
}

define i64 @IrContext.i1_type(ptr %0) !dbg !9 {
entry:
  %self = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %self, align 8, !dbg !8
  %self1 = load ptr, ptr %self, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !10
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !10
  %handle = load i64, ptr %field, align 8, !dbg !10
  %call = call i64 @LLVMInt1TypeInContext(i64 %handle), !dbg !10
  ret i64 %call, !dbg !10
}

define i64 @IrContext.i8_type(ptr %0) !dbg !11 {
entry:
  %self = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %self, align 8, !dbg !10
  %self1 = load ptr, ptr %self, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !12
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !12
  %handle = load i64, ptr %field, align 8, !dbg !12
  %call = call i64 @LLVMInt8TypeInContext(i64 %handle), !dbg !12
  ret i64 %call, !dbg !12
}

define i64 @IrContext.i16_type(ptr %0) !dbg !13 {
entry:
  %self = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %self, align 8, !dbg !12
  %self1 = load ptr, ptr %self, align 8, !dbg !14
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !14
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %handle = load i64, ptr %field, align 8, !dbg !14
  %call = call i64 @LLVMInt16TypeInContext(i64 %handle), !dbg !14
  ret i64 %call, !dbg !14
}

define i64 @IrContext.i32_type(ptr %0) !dbg !15 {
entry:
  %self = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %self, align 8, !dbg !14
  %self1 = load ptr, ptr %self, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !16
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %handle = load i64, ptr %field, align 8, !dbg !16
  %call = call i64 @LLVMInt32TypeInContext(i64 %handle), !dbg !16
  ret i64 %call, !dbg !16
}

define i64 @IrContext.i64_type(ptr %0) !dbg !17 {
entry:
  %self = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %self, align 8, !dbg !16
  %self1 = load ptr, ptr %self, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !18
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  %handle = load i64, ptr %field, align 8, !dbg !18
  %call = call i64 @LLVMInt64TypeInContext(i64 %handle), !dbg !18
  ret i64 %call, !dbg !18
}

define i64 @IrContext.int_type(ptr %0, i64 %1) !dbg !19 {
entry:
  %self = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %self, align 8, !dbg !18
  %bits = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %bits, align 8, !dbg !18
  %self1 = load ptr, ptr %self, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !20
  %handle = load i64, ptr %field, align 8, !dbg !20
  %bits2 = load i64, ptr %bits, align 8, !dbg !20
  %call = call i64 @LLVMIntTypeInContext(i64 %handle, i64 %bits2), !dbg !20
  ret i64 %call, !dbg !20
}

define i64 @IrContext.float_type(ptr %0) !dbg !21 {
entry:
  %self = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %self, align 8, !dbg !20
  %self1 = load ptr, ptr %self, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %handle = load i64, ptr %field, align 8, !dbg !22
  %call = call i64 @LLVMFloatTypeInContext(i64 %handle), !dbg !22
  ret i64 %call, !dbg !22
}

define i64 @IrContext.double_type(ptr %0) !dbg !23 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %self1 = load ptr, ptr %self, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %handle = load i64, ptr %field, align 8, !dbg !24
  %call = call i64 @LLVMDoubleTypeInContext(i64 %handle), !dbg !24
  ret i64 %call, !dbg !24
}

define i64 @IrContext.ptr_type(ptr %0, i64 %1) !dbg !25 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %addr_space = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %addr_space, align 8, !dbg !24
  %self1 = load ptr, ptr %self, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !26
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %handle = load i64, ptr %field, align 8, !dbg !26
  %addr_space2 = load i64, ptr %addr_space, align 8, !dbg !26
  %call = call i64 @LLVMPointerTypeInContext(i64 %handle, i64 %addr_space2), !dbg !26
  ret i64 %call, !dbg !26
}

define i64 @IrContext.fn_type(ptr %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !27 {
entry:
  %self = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %self, align 8, !dbg !26
  %ret = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %ret, align 8, !dbg !26
  %params_ptr = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %params_ptr, align 8, !dbg !26
  %num_params = alloca i64, align 8, !dbg !26
  store i64 %3, ptr %num_params, align 8, !dbg !26
  %is_vararg = alloca i64, align 8, !dbg !26
  store i64 %4, ptr %is_vararg, align 8, !dbg !26
  %ret1 = load i64, ptr %ret, align 8, !dbg !28
  %params_ptr2 = load i64, ptr %params_ptr, align 8, !dbg !28
  %num_params3 = load i64, ptr %num_params, align 8, !dbg !28
  %is_vararg4 = load i64, ptr %is_vararg, align 8, !dbg !28
  %call = call i64 @LLVMFunctionType(i64 %ret1, i64 %params_ptr2, i64 %num_params3, i64 %is_vararg4), !dbg !28
  ret i64 %call, !dbg !28
}

define i64 @IrContext.fn_type_0(ptr %0, i64 %1) !dbg !29 {
entry:
  %self = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %self, align 8, !dbg !28
  %ret = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %ret, align 8, !dbg !28
  %ret1 = load i64, ptr %ret, align 8, !dbg !30
  %call = call i64 @LLVMFunctionType(i64 %ret1, i64 0, i64 0, i64 0), !dbg !30
  ret i64 %call, !dbg !30
}

define i64 @IrContext.struct_type(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !31 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %fields_ptr = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %fields_ptr, align 8, !dbg !30
  %count = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %count, align 8, !dbg !30
  %packed = alloca i64, align 8, !dbg !30
  store i64 %3, ptr %packed, align 8, !dbg !30
  %self1 = load ptr, ptr %self, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !32
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !32
  %handle = load i64, ptr %field, align 8, !dbg !32
  %fields_ptr2 = load i64, ptr %fields_ptr, align 8, !dbg !32
  %count3 = load i64, ptr %count, align 8, !dbg !32
  %packed4 = load i64, ptr %packed, align 8, !dbg !32
  %call = call i64 @LLVMStructTypeInContext(i64 %handle, i64 %fields_ptr2, i64 %count3, i64 %packed4), !dbg !32
  ret i64 %call, !dbg !32
}

define i64 @IrContext.array_type(ptr %0, i64 %1, i64 %2) !dbg !33 {
entry:
  %self = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %self, align 8, !dbg !32
  %elem = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %elem, align 8, !dbg !32
  %count = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %count, align 8, !dbg !32
  %elem1 = load i64, ptr %elem, align 8, !dbg !34
  %count2 = load i64, ptr %count, align 8, !dbg !34
  %call = call i64 @LLVMArrayType2(i64 %elem1, i64 %count2), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @IrContext.create_module(ptr %0, ptr %1) !dbg !35 {
entry:
  %self = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %self, align 8, !dbg !34
  %name = alloca ptr, align 8, !dbg !34
  store ptr %1, ptr %name, align 8, !dbg !34
  %name1 = load ptr, ptr %name, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !39
  %self2 = load ptr, ptr %self, align 8, !dbg !39
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %handle = load i64, ptr %field, align 8, !dbg !39
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %call = call i64 @LLVMModuleCreateWithNameInContext(ptr %a.ptr, i64 %handle), !dbg !39
  %h = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %h, align 8, !dbg !39
    #dbg_declare(ptr %h, !37, !DIExpression(), !40)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %call, ptr %field4, align 8, !dbg !41
  %self5 = load ptr, ptr %self, align 8, !dbg !41
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !41
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !41
  %field8 = getelementptr inbounds nuw { i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !41
  %handle9 = load i64, ptr %field8, align 8, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %handle9, ptr %field10, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41
}

define i64 @IrContext.create_builder_handle(ptr %0) !dbg !42 {
entry:
  %self = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %self, align 8, !dbg !41
  %self1 = load ptr, ptr %self, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !43
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %handle = load i64, ptr %field, align 8, !dbg !43
  %call = call i64 @LLVMCreateBuilderInContext(i64 %handle), !dbg !43
  ret i64 %call, !dbg !43
}

define i64 @IrContext.append_block(ptr %0, i64 %1, ptr %2) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %func = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %func, align 8, !dbg !43
  %name = alloca ptr, align 8, !dbg !43
  store ptr %2, ptr %name, align 8, !dbg !43
  %self1 = load ptr, ptr %self, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %handle = load i64, ptr %field, align 8, !dbg !45
  %func2 = load i64, ptr %func, align 8, !dbg !45
  %name3 = load ptr, ptr %name, align 8, !dbg !45
  %v.i644 = ptrtoint ptr %name3 to i64, !dbg !45
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !45
  %call = call i64 @LLVMAppendBasicBlockInContext(i64 %handle, i64 %func2, ptr %a.ptr), !dbg !45
  ret i64 %call, !dbg !45
}

define i64 @IrContext.const_string(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !46 {
entry:
  %self = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %self, align 8, !dbg !45
  %text = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %text, align 8, !dbg !45
  %len = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %len, align 8, !dbg !45
  %no_null = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %no_null, align 8, !dbg !45
  %self1 = load ptr, ptr %self, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %handle = load i64, ptr %field, align 8, !dbg !47
  %text2 = load ptr, ptr %text, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %text2 to i64, !dbg !47
  %len4 = load i64, ptr %len, align 8, !dbg !47
  %no_null5 = load i64, ptr %no_null, align 8, !dbg !47
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !47
  %call = call i64 @LLVMConstStringInContext(i64 %handle, ptr %a.ptr, i64 %len4, i64 %no_null5), !dbg !47
  ret i64 %call, !dbg !47
}

define i64 @IrModule.__field_get_handle(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !47
  %handle = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %handle, !dbg !47
}

define i64 @IrModule.__field_set_handle(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @IrModule.__field_get_ctx(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !47
  %ctx = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %ctx, !dbg !47
}

define i64 @IrModule.__field_set_ctx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define void @IrModule.set_target(ptr %0, ptr %1) !dbg !48 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %triple = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %triple, align 8, !dbg !47
  %self1 = load ptr, ptr %self, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %handle = load i64, ptr %field, align 8, !dbg !47
  %triple2 = load ptr, ptr %triple, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %triple2 to i64, !dbg !47
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !47
  call void @LLVMSetTarget(i64 %handle, ptr %a.ptr), !dbg !47
  ret void, !dbg !47
}

define void @IrModule.set_data_layout(ptr %0, ptr %1) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %layout = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %layout, align 8, !dbg !47
  %self1 = load ptr, ptr %self, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %handle = load i64, ptr %field, align 8, !dbg !47
  %layout2 = load ptr, ptr %layout, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %layout2 to i64, !dbg !47
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !47
  call void @LLVMSetDataLayout(i64 %handle, ptr %a.ptr), !dbg !47
  ret void, !dbg !47
}

define i64 @IrModule.add_function(ptr %0, ptr %1, i64 %2) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %name = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %name, align 8, !dbg !47
  %fn_ty = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %fn_ty, align 8, !dbg !47
  %self1 = load ptr, ptr %self, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %handle = load i64, ptr %field, align 8, !dbg !51
  %name2 = load ptr, ptr %name, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !51
  %fn_ty4 = load i64, ptr %fn_ty, align 8, !dbg !51
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !51
  %call = call i64 @LLVMAddFunction(i64 %handle, ptr %a.ptr, i64 %fn_ty4), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @IrModule.get_function(ptr %0, ptr %1) !dbg !52 {
entry:
  %self = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %self, align 8, !dbg !51
  %name = alloca ptr, align 8, !dbg !51
  store ptr %1, ptr %name, align 8, !dbg !51
  %self1 = load ptr, ptr %self, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %handle = load i64, ptr %field, align 8, !dbg !53
  %name2 = load ptr, ptr %name, align 8, !dbg !53
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !53
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !53
  %call = call i64 @LLVMGetNamedFunction(i64 %handle, ptr %a.ptr), !dbg !53
  ret i64 %call, !dbg !53
}

define i64 @IrModule.add_global(ptr %0, i64 %1, ptr %2) !dbg !54 {
entry:
  %self = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %self, align 8, !dbg !53
  %ty = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %ty, align 8, !dbg !53
  %name = alloca ptr, align 8, !dbg !53
  store ptr %2, ptr %name, align 8, !dbg !53
  %self1 = load ptr, ptr %self, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %handle = load i64, ptr %field, align 8, !dbg !55
  %ty2 = load i64, ptr %ty, align 8, !dbg !55
  %name3 = load ptr, ptr %name, align 8, !dbg !55
  %v.i644 = ptrtoint ptr %name3 to i64, !dbg !55
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !55
  %call = call i64 @LLVMAddGlobal(i64 %handle, i64 %ty2, ptr %a.ptr), !dbg !55
  ret i64 %call, !dbg !55
}

define i64 @IrModule.verify(ptr %0) !dbg !56 {
entry:
  %self = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %self, align 8, !dbg !55
  %self1 = load ptr, ptr %self, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %handle = load i64, ptr %field, align 8, !dbg !57
  %call = call i64 @LLVMVerifyModule(i64 %handle, i64 2, i64 0), !dbg !57
  ret i64 %call, !dbg !57
}

define i64 @IrModule.print_ir(ptr %0) !dbg !58 {
entry:
  %self = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %self, align 8, !dbg !57
  %self1 = load ptr, ptr %self, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %handle = load i64, ptr %field, align 8, !dbg !59
  %call = call i64 @LLVMPrintModuleToString(i64 %handle), !dbg !59
  ret i64 %call, !dbg !59
}

define i64 @IrModule.print_to_file(ptr %0, ptr %1) !dbg !60 {
entry:
  %self = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %self, align 8, !dbg !59
  %path = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %path, align 8, !dbg !59
  %self1 = load ptr, ptr %self, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %handle = load i64, ptr %field, align 8, !dbg !61
  %path2 = load ptr, ptr %path, align 8, !dbg !61
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !61
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !61
  %call = call i64 @LLVMPrintModuleToFile(i64 %handle, ptr %a.ptr, i64 0), !dbg !61
  ret i64 %call, !dbg !61
}

define void @IrModule.dispose(ptr %0) !dbg !62 {
entry:
  %self = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %self, align 8, !dbg !61
  %self1 = load ptr, ptr %self, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %handle = load i64, ptr %field, align 8, !dbg !61
  call void @LLVMDisposeModule(i64 %handle), !dbg !61
  ret void, !dbg !61
}

define void @init_target_aarch64() !dbg !63 {
entry:
  call void @LLVMInitializeAArch64TargetInfo(), !dbg !61
  call void @LLVMInitializeAArch64Target(), !dbg !61
  call void @LLVMInitializeAArch64TargetMC(), !dbg !61
  call void @LLVMInitializeAArch64AsmPrinter(), !dbg !61
  ret void, !dbg !61
}

define void @init_target_x86() !dbg !64 {
entry:
  call void @LLVMInitializeX86TargetInfo(), !dbg !61
  call void @LLVMInitializeX86Target(), !dbg !61
  call void @LLVMInitializeX86TargetMC(), !dbg !61
  call void @LLVMInitializeX86AsmPrinter(), !dbg !61
  ret void, !dbg !61
}

define void @init_target_wasm() !dbg !65 {
entry:
  call void @LLVMInitializeWebAssemblyTargetInfo(), !dbg !61
  call void @LLVMInitializeWebAssemblyTarget(), !dbg !61
  call void @LLVMInitializeWebAssemblyTargetMC(), !dbg !61
  call void @LLVMInitializeWebAssemblyAsmPrinter(), !dbg !61
  ret void, !dbg !61
}

define void @init_target_avr() !dbg !66 {
entry:
  call void @LLVMInitializeAVRTargetInfo(), !dbg !61
  call void @LLVMInitializeAVRTarget(), !dbg !61
  call void @LLVMInitializeAVRTargetMC(), !dbg !61
  call void @LLVMInitializeAVRAsmPrinter(), !dbg !61
  ret void, !dbg !61
}

define void @init_target_riscv() !dbg !67 {
entry:
  call void @LLVMInitializeRISCVTargetInfo(), !dbg !61
  call void @LLVMInitializeRISCVTarget(), !dbg !61
  call void @LLVMInitializeRISCVTargetMC(), !dbg !61
  call void @LLVMInitializeRISCVAsmPrinter(), !dbg !61
  ret void, !dbg !61
}

define void @init_target_arm() !dbg !68 {
entry:
  call void @LLVMInitializeARMTargetInfo(), !dbg !61
  call void @LLVMInitializeARMTarget(), !dbg !61
  call void @LLVMInitializeARMTargetMC(), !dbg !61
  call void @LLVMInitializeARMAsmPrinter(), !dbg !61
  ret void, !dbg !61
}

define void @init_all_targets() !dbg !69 {
entry:
  call void @init_target_aarch64(), !dbg !61
  call void @init_target_x86(), !dbg !61
  call void @init_target_wasm(), !dbg !61
  call void @init_target_avr(), !dbg !61
  call void @init_target_riscv(), !dbg !61
  call void @init_target_arm(), !dbg !61
  ret void, !dbg !61
}

define i64 @create_target_machine(i64 %0, ptr %1, ptr %2, ptr %3, i64 %4, i64 %5, i64 %6) !dbg !70 {
entry:
  %target = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %target, align 8, !dbg !61
  %triple = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %triple, align 8, !dbg !61
  %cpu = alloca ptr, align 8, !dbg !61
  store ptr %2, ptr %cpu, align 8, !dbg !61
  %features = alloca ptr, align 8, !dbg !61
  store ptr %3, ptr %features, align 8, !dbg !61
  %opt = alloca i64, align 8, !dbg !61
  store i64 %4, ptr %opt, align 8, !dbg !61
  %reloc = alloca i64, align 8, !dbg !61
  store i64 %5, ptr %reloc, align 8, !dbg !61
  %model = alloca i64, align 8, !dbg !61
  store i64 %6, ptr %model, align 8, !dbg !61
  %target1 = load i64, ptr %target, align 8, !dbg !71
  %triple2 = load ptr, ptr %triple, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !71
  %cpu3 = load ptr, ptr %cpu, align 8, !dbg !71
  %v.i644 = ptrtoint ptr %cpu3 to i64, !dbg !71
  %features5 = load ptr, ptr %features, align 8, !dbg !71
  %v.i646 = ptrtoint ptr %features5 to i64, !dbg !71
  %opt7 = load i64, ptr %opt, align 8, !dbg !71
  %reloc8 = load i64, ptr %reloc, align 8, !dbg !71
  %model9 = load i64, ptr %model, align 8, !dbg !71
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %a.ptr10 = inttoptr i64 %v.i644 to ptr, !dbg !71
  %a.ptr11 = inttoptr i64 %v.i646 to ptr, !dbg !71
  %call = call i64 @LLVMCreateTargetMachine(i64 %target1, ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, i64 %opt7, i64 %reloc8, i64 %model9), !dbg !71
  ret i64 %call, !dbg !71
}

define void @dispose_target_machine(i64 %0) !dbg !72 {
entry:
  %tm = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %tm, align 8, !dbg !71
  %tm1 = load i64, ptr %tm, align 8, !dbg !71
  call void @LLVMDisposeTargetMachine(i64 %tm1), !dbg !71
  ret void, !dbg !71
}

define i64 @emit_to_file(i64 %0, i64 %1, ptr %2, i64 %3) !dbg !73 {
entry:
  %tm = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %tm, align 8, !dbg !71
  %mod_handle = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %mod_handle, align 8, !dbg !71
  %path = alloca ptr, align 8, !dbg !71
  store ptr %2, ptr %path, align 8, !dbg !71
  %file_type = alloca i64, align 8, !dbg !71
  store i64 %3, ptr %file_type, align 8, !dbg !71
  %tm1 = load i64, ptr %tm, align 8, !dbg !74
  %mod_handle2 = load i64, ptr %mod_handle, align 8, !dbg !74
  %path3 = load ptr, ptr %path, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %path3 to i64, !dbg !74
  %file_type4 = load i64, ptr %file_type, align 8, !dbg !74
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %call = call i64 @LLVMTargetMachineEmitToFile(i64 %tm1, i64 %mod_handle2, ptr %a.ptr, i64 %file_type4, i64 0), !dbg !74
  ret i64 %call, !dbg !74
}

define void @apply_data_layout(i64 %0, i64 %1) !dbg !75 {
entry:
  %tm = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %tm, align 8, !dbg !74
  %mod_handle = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %mod_handle, align 8, !dbg !74
  %tm1 = load i64, ptr %tm, align 8, !dbg !78
  %call = call i64 @LLVMCreateTargetDataLayout(i64 %tm1), !dbg !78
  %dl = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %dl, align 8, !dbg !78
    #dbg_declare(ptr %dl, !77, !DIExpression(), !79)
  %mod_handle2 = load i64, ptr %mod_handle, align 8, !dbg !78
  call void @LLVMSetModuleDataLayout(i64 %mod_handle2, i64 %call), !dbg !78
  call void @LLVMDisposeTargetData(i64 %call), !dbg !78
  ret void, !dbg !78
}

define i64 @get_data_layout_string(i64 %0) !dbg !80 {
entry:
  %tm = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %tm, align 8, !dbg !78
  %tm1 = load i64, ptr %tm, align 8, !dbg !84
  %call = call i64 @LLVMCreateTargetDataLayout(i64 %tm1), !dbg !84
  %dl = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %dl, align 8, !dbg !84
    #dbg_declare(ptr %dl, !82, !DIExpression(), !85)
  %call2 = call i64 @LLVMCopyStringRepOfTargetData(i64 %call), !dbg !86
  %s = alloca i64, align 8, !dbg !86
  store i64 %call2, ptr %s, align 8, !dbg !86
    #dbg_declare(ptr %s, !83, !DIExpression(), !87)
  call void @LLVMDisposeTargetData(i64 %call), !dbg !86
  ret i64 %call2, !dbg !88
}

define i64 @get_default_triple() !dbg !89 {
entry:
  %call = call i64 @LLVMGetDefaultTargetTriple(), !dbg !90
  ret i64 %call, !dbg !90
}

define i64 @const_int(i64 %0, i64 %1, i64 %2) !dbg !91 {
entry:
  %ty = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %ty, align 8, !dbg !90
  %val = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %val, align 8, !dbg !90
  %sign_extend = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %sign_extend, align 8, !dbg !90
  %ty1 = load i64, ptr %ty, align 8, !dbg !92
  %val2 = load i64, ptr %val, align 8, !dbg !92
  %sign_extend3 = load i64, ptr %sign_extend, align 8, !dbg !92
  %call = call i64 @LLVMConstInt(i64 %ty1, i64 %val2, i64 %sign_extend3), !dbg !92
  ret i64 %call, !dbg !92
}

define i64 @const_real(i64 %0, i64 %1) !dbg !93 {
entry:
  %ty = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %ty, align 8, !dbg !92
  %val_bits = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %val_bits, align 8, !dbg !92
  %ty1 = load i64, ptr %ty, align 8, !dbg !94
  %val_bits2 = load i64, ptr %val_bits, align 8, !dbg !94
  %call = call i64 @LLVMConstReal(i64 %ty1, i64 %val_bits2), !dbg !94
  ret i64 %call, !dbg !94
}

define i64 @const_null(i64 %0) !dbg !95 {
entry:
  %ty = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %ty, align 8, !dbg !94
  %ty1 = load i64, ptr %ty, align 8, !dbg !96
  %call = call i64 @LLVMConstNull(i64 %ty1), !dbg !96
  ret i64 %call, !dbg !96
}

define i64 @const_ptr_null(i64 %0) !dbg !97 {
entry:
  %ty = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %ty, align 8, !dbg !96
  %ty1 = load i64, ptr %ty, align 8, !dbg !98
  %call = call i64 @LLVMConstPointerNull(i64 %ty1), !dbg !98
  ret i64 %call, !dbg !98
}

define i64 @get_undef(i64 %0) !dbg !99 {
entry:
  %ty = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %ty, align 8, !dbg !98
  %ty1 = load i64, ptr %ty, align 8, !dbg !100
  %call = call i64 @LLVMGetUndef(i64 %ty1), !dbg !100
  ret i64 %call, !dbg !100
}

define i64 @size_of(i64 %0) !dbg !101 {
entry:
  %ty = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %ty, align 8, !dbg !100
  %ty1 = load i64, ptr %ty, align 8, !dbg !102
  %call = call i64 @LLVMSizeOf(i64 %ty1), !dbg !102
  ret i64 %call, !dbg !102
}

define i64 @get_param(i64 %0, i64 %1) !dbg !103 {
entry:
  %func = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %func, align 8, !dbg !102
  %index = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %index, align 8, !dbg !102
  %func1 = load i64, ptr %func, align 8, !dbg !104
  %index2 = load i64, ptr %index, align 8, !dbg !104
  %call = call i64 @LLVMGetParam(i64 %func1, i64 %index2), !dbg !104
  ret i64 %call, !dbg !104
}

define i64 @count_params(i64 %0) !dbg !105 {
entry:
  %func = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %func, align 8, !dbg !104
  %func1 = load i64, ptr %func, align 8, !dbg !106
  %call = call i64 @LLVMCountParams(i64 %func1), !dbg !106
  ret i64 %call, !dbg !106
}

define i64 @get_entry_block(i64 %0) !dbg !107 {
entry:
  %func = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %func, align 8, !dbg !106
  %func1 = load i64, ptr %func, align 8, !dbg !108
  %call = call i64 @LLVMGetEntryBasicBlock(i64 %func1), !dbg !108
  ret i64 %call, !dbg !108
}

define void @set_linkage(i64 %0, i64 %1) !dbg !109 {
entry:
  %val = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %val, align 8, !dbg !108
  %linkage = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %linkage, align 8, !dbg !108
  %val1 = load i64, ptr %val, align 8, !dbg !108
  %linkage2 = load i64, ptr %linkage, align 8, !dbg !108
  call void @LLVMSetLinkage(i64 %val1, i64 %linkage2), !dbg !108
  ret void, !dbg !108
}

define void @set_global_init(i64 %0, i64 %1) !dbg !110 {
entry:
  %global = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %global, align 8, !dbg !108
  %init_val = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %init_val, align 8, !dbg !108
  %global1 = load i64, ptr %global, align 8, !dbg !108
  %init_val2 = load i64, ptr %init_val, align 8, !dbg !108
  call void @LLVMSetInitializer(i64 %global1, i64 %init_val2), !dbg !108
  ret void, !dbg !108
}

define void @set_global_const(i64 %0, i64 %1) !dbg !111 {
entry:
  %global = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %global, align 8, !dbg !108
  %is_const = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %is_const, align 8, !dbg !108
  %global1 = load i64, ptr %global, align 8, !dbg !108
  %is_const2 = load i64, ptr %is_const, align 8, !dbg !108
  call void @LLVMSetGlobalConstant(i64 %global1, i64 %is_const2), !dbg !108
  ret void, !dbg !108
}

define void @set_unnamed_addr(i64 %0, i64 %1) !dbg !112 {
entry:
  %global = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %global, align 8, !dbg !108
  %kind = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %kind, align 8, !dbg !108
  %global1 = load i64, ptr %global, align 8, !dbg !108
  %kind2 = load i64, ptr %kind, align 8, !dbg !108
  call void @LLVMSetUnnamedAddress(i64 %global1, i64 %kind2), !dbg !108
  ret void, !dbg !108
}

define i64 @type_of(i64 %0) !dbg !113 {
entry:
  %val = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %val, align 8, !dbg !108
  %val1 = load i64, ptr %val, align 8, !dbg !114
  %call = call i64 @LLVMTypeOf(i64 %val1), !dbg !114
  ret i64 %call, !dbg !114
}

define void @set_value_name(i64 %0, ptr %1, i64 %2) !dbg !115 {
entry:
  %val = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %val, align 8, !dbg !114
  %name = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %name, align 8, !dbg !114
  %len = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %len, align 8, !dbg !114
  %val1 = load i64, ptr %val, align 8, !dbg !114
  %name2 = load ptr, ptr %name, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !114
  %len3 = load i64, ptr %len, align 8, !dbg !114
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !114
  call void @LLVMSetValueName2(i64 %val1, ptr %a.ptr, i64 %len3), !dbg !114
  ret void, !dbg !114
}

define i64 @is_constant(i64 %0) !dbg !116 {
entry:
  %val = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %val, align 8, !dbg !114
  %val1 = load i64, ptr %val, align 8, !dbg !117
  %call = call i64 @LLVMIsConstant(i64 %val1), !dbg !117
  ret i64 %call, !dbg !117
}

define i64 @is_null_val(i64 %0) !dbg !118 {
entry:
  %val = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %val, align 8, !dbg !117
  %val1 = load i64, ptr %val, align 8, !dbg !119
  %call = call i64 @LLVMIsNull(i64 %val1), !dbg !119
  ret i64 %call, !dbg !119
}

define i64 @verify_function(i64 %0) !dbg !120 {
entry:
  %func = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %func, align 8, !dbg !119
  %func1 = load i64, ptr %func, align 8, !dbg !121
  %call = call i64 @LLVMVerifyFunction(i64 %func1, i64 2), !dbg !121
  ret i64 %call, !dbg !121
}

define void @dispose_message(i64 %0) !dbg !122 {
entry:
  %msg = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %msg, align 8, !dbg !121
  %msg1 = load i64, ptr %msg, align 8, !dbg !121
  call void @LLVMDisposeMessage(i64 %msg1), !dbg !121
  ret void, !dbg !121
}

define void @dispose_builder(i64 %0) !dbg !123 {
entry:
  %b = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %b, align 8, !dbg !121
  %b1 = load i64, ptr %b, align 8, !dbg !121
  call void @LLVMDisposeBuilder(i64 %b1), !dbg !121
  ret void, !dbg !121
}

declare i64 @vela_di_create_builder(i64)

declare i64 @vela_di_finalize(i64)

declare i64 @vela_di_dispose(i64)

declare i64 @vela_di_create_file(i64, ptr, ptr)

declare i64 @vela_di_create_compile_unit(i64, i64)

declare i64 @vela_di_create_function(i64, i64, ptr, i64, i64)

declare i64 @vela_di_set_subprogram(i64, i64)

declare i64 @vela_di_create_basic_type(i64, ptr, i64, i64)

declare i64 @vela_di_create_pointer_type(i64, i64, i64)

declare i64 @vela_di_create_debug_location(i64, i64, i64, i64)

declare i64 @vela_di_set_location(i64, i64)

declare i64 @vela_di_clear_location(i64)

declare i64 @vela_di_set_file(i64)

declare i64 @vela_di_set_module(i64)

declare i64 @vela_di_create_auto_variable(i64, i64, ptr, i64, i64)

declare i64 @vela_di_empty_expression(i64)

declare i64 @vela_di_insert_declare(i64, i64, i64, i64, i64)

define i64 @di_create_builder(i64 %0) !dbg !124 {
entry:
  %module = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %module, align 8, !dbg !121
  %module1 = load i64, ptr %module, align 8, !dbg !125
  %call = call i64 @vela_di_create_builder(i64 %module1), !dbg !125
  ret i64 %call, !dbg !125
}

define void @di_finalize(i64 %0) !dbg !126 {
entry:
  %builder = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %builder, align 8, !dbg !125
  %builder1 = load i64, ptr %builder, align 8, !dbg !125
  %call = call i64 @vela_di_finalize(i64 %builder1), !dbg !125
  ret void, !dbg !125
}

define void @di_dispose(i64 %0) !dbg !127 {
entry:
  %builder = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %builder, align 8, !dbg !125
  %builder1 = load i64, ptr %builder, align 8, !dbg !125
  %call = call i64 @vela_di_dispose(i64 %builder1), !dbg !125
  ret void, !dbg !125
}

define i64 @di_create_file(i64 %0, ptr %1, ptr %2) !dbg !128 {
entry:
  %builder = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %builder, align 8, !dbg !125
  %name = alloca ptr, align 8, !dbg !125
  store ptr %1, ptr %name, align 8, !dbg !125
  %dir = alloca ptr, align 8, !dbg !125
  store ptr %2, ptr %dir, align 8, !dbg !125
  %builder1 = load i64, ptr %builder, align 8, !dbg !129
  %name2 = load ptr, ptr %name, align 8, !dbg !129
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !129
  %dir3 = load ptr, ptr %dir, align 8, !dbg !129
  %v.i644 = ptrtoint ptr %dir3 to i64, !dbg !129
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !129
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !129
  %call = call i64 @vela_di_create_file(i64 %builder1, ptr %a.ptr, ptr %a.ptr5), !dbg !129
  ret i64 %call, !dbg !129
}

define i64 @di_create_compile_unit(i64 %0, i64 %1) !dbg !130 {
entry:
  %builder = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %builder, align 8, !dbg !129
  %file = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %file, align 8, !dbg !129
  %builder1 = load i64, ptr %builder, align 8, !dbg !131
  %file2 = load i64, ptr %file, align 8, !dbg !131
  %call = call i64 @vela_di_create_compile_unit(i64 %builder1, i64 %file2), !dbg !131
  ret i64 %call, !dbg !131
}

define i64 @di_create_function(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !132 {
entry:
  %builder = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %builder, align 8, !dbg !131
  %scope = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %scope, align 8, !dbg !131
  %name = alloca ptr, align 8, !dbg !131
  store ptr %2, ptr %name, align 8, !dbg !131
  %file = alloca i64, align 8, !dbg !131
  store i64 %3, ptr %file, align 8, !dbg !131
  %line = alloca i64, align 8, !dbg !131
  store i64 %4, ptr %line, align 8, !dbg !131
  %builder1 = load i64, ptr %builder, align 8, !dbg !133
  %scope2 = load i64, ptr %scope, align 8, !dbg !133
  %name3 = load ptr, ptr %name, align 8, !dbg !133
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !133
  %file4 = load i64, ptr %file, align 8, !dbg !133
  %line5 = load i64, ptr %line, align 8, !dbg !133
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !133
  %call = call i64 @vela_di_create_function(i64 %builder1, i64 %scope2, ptr %a.ptr, i64 %file4, i64 %line5), !dbg !133
  ret i64 %call, !dbg !133
}

define void @di_set_subprogram(i64 %0, i64 %1) !dbg !134 {
entry:
  %func = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %func, align 8, !dbg !133
  %sp = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %sp, align 8, !dbg !133
  %func1 = load i64, ptr %func, align 8, !dbg !133
  %sp2 = load i64, ptr %sp, align 8, !dbg !133
  %call = call i64 @vela_di_set_subprogram(i64 %func1, i64 %sp2), !dbg !133
  ret void, !dbg !133
}

define i64 @di_create_basic_type(i64 %0, ptr %1, i64 %2, i64 %3) !dbg !135 {
entry:
  %builder = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %builder, align 8, !dbg !133
  %name = alloca ptr, align 8, !dbg !133
  store ptr %1, ptr %name, align 8, !dbg !133
  %size = alloca i64, align 8, !dbg !133
  store i64 %2, ptr %size, align 8, !dbg !133
  %enc = alloca i64, align 8, !dbg !133
  store i64 %3, ptr %enc, align 8, !dbg !133
  %builder1 = load i64, ptr %builder, align 8, !dbg !136
  %name2 = load ptr, ptr %name, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !136
  %size3 = load i64, ptr %size, align 8, !dbg !136
  %enc4 = load i64, ptr %enc, align 8, !dbg !136
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %call = call i64 @vela_di_create_basic_type(i64 %builder1, ptr %a.ptr, i64 %size3, i64 %enc4), !dbg !136
  ret i64 %call, !dbg !136
}

define i64 @di_create_pointer_type(i64 %0, i64 %1, i64 %2) !dbg !137 {
entry:
  %builder = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %builder, align 8, !dbg !136
  %pointee = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %pointee, align 8, !dbg !136
  %size = alloca i64, align 8, !dbg !136
  store i64 %2, ptr %size, align 8, !dbg !136
  %builder1 = load i64, ptr %builder, align 8, !dbg !138
  %pointee2 = load i64, ptr %pointee, align 8, !dbg !138
  %size3 = load i64, ptr %size, align 8, !dbg !138
  %call = call i64 @vela_di_create_pointer_type(i64 %builder1, i64 %pointee2, i64 %size3), !dbg !138
  ret i64 %call, !dbg !138
}

define i64 @di_create_debug_location(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !139 {
entry:
  %ctx = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %ctx, align 8, !dbg !138
  %line = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %line, align 8, !dbg !138
  %col = alloca i64, align 8, !dbg !138
  store i64 %2, ptr %col, align 8, !dbg !138
  %scope = alloca i64, align 8, !dbg !138
  store i64 %3, ptr %scope, align 8, !dbg !138
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !140
  %line2 = load i64, ptr %line, align 8, !dbg !140
  %col3 = load i64, ptr %col, align 8, !dbg !140
  %scope4 = load i64, ptr %scope, align 8, !dbg !140
  %call = call i64 @vela_di_create_debug_location(i64 %ctx1, i64 %line2, i64 %col3, i64 %scope4), !dbg !140
  ret i64 %call, !dbg !140
}

define void @di_set_location(i64 %0, i64 %1) !dbg !141 {
entry:
  %irbuilder = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %irbuilder, align 8, !dbg !140
  %loc = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %loc, align 8, !dbg !140
  %irbuilder1 = load i64, ptr %irbuilder, align 8, !dbg !140
  %loc2 = load i64, ptr %loc, align 8, !dbg !140
  %call = call i64 @vela_di_set_location(i64 %irbuilder1, i64 %loc2), !dbg !140
  ret void, !dbg !140
}

define void @di_clear_location(i64 %0) !dbg !142 {
entry:
  %irbuilder = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %irbuilder, align 8, !dbg !140
  %irbuilder1 = load i64, ptr %irbuilder, align 8, !dbg !140
  %call = call i64 @vela_di_clear_location(i64 %irbuilder1), !dbg !140
  ret void, !dbg !140
}

define void @di_set_file(i64 %0) !dbg !143 {
entry:
  %file = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %file, align 8, !dbg !140
  %file1 = load i64, ptr %file, align 8, !dbg !140
  %call = call i64 @vela_di_set_file(i64 %file1), !dbg !140
  ret void, !dbg !140
}

define void @di_set_module(i64 %0) !dbg !144 {
entry:
  %module = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %module, align 8, !dbg !140
  %module1 = load i64, ptr %module, align 8, !dbg !140
  %call = call i64 @vela_di_set_module(i64 %module1), !dbg !140
  ret void, !dbg !140
}

define i64 @di_create_auto_variable(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !145 {
entry:
  %builder = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %builder, align 8, !dbg !140
  %scope = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %scope, align 8, !dbg !140
  %name = alloca ptr, align 8, !dbg !140
  store ptr %2, ptr %name, align 8, !dbg !140
  %type_ref = alloca i64, align 8, !dbg !140
  store i64 %3, ptr %type_ref, align 8, !dbg !140
  %line = alloca i64, align 8, !dbg !140
  store i64 %4, ptr %line, align 8, !dbg !140
  %builder1 = load i64, ptr %builder, align 8, !dbg !146
  %scope2 = load i64, ptr %scope, align 8, !dbg !146
  %name3 = load ptr, ptr %name, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !146
  %type_ref4 = load i64, ptr %type_ref, align 8, !dbg !146
  %line5 = load i64, ptr %line, align 8, !dbg !146
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %call = call i64 @vela_di_create_auto_variable(i64 %builder1, i64 %scope2, ptr %a.ptr, i64 %type_ref4, i64 %line5), !dbg !146
  ret i64 %call, !dbg !146
}

define i64 @di_empty_expression(i64 %0) !dbg !147 {
entry:
  %builder = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %builder, align 8, !dbg !146
  %builder1 = load i64, ptr %builder, align 8, !dbg !148
  %call = call i64 @vela_di_empty_expression(i64 %builder1), !dbg !148
  ret i64 %call, !dbg !148
}

define i64 @di_insert_declare(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !149 {
entry:
  %builder = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %builder, align 8, !dbg !148
  %alloca = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %alloca, align 8, !dbg !148
  %var_info = alloca i64, align 8, !dbg !148
  store i64 %2, ptr %var_info, align 8, !dbg !148
  %loc = alloca i64, align 8, !dbg !148
  store i64 %3, ptr %loc, align 8, !dbg !148
  %bb = alloca i64, align 8, !dbg !148
  store i64 %4, ptr %bb, align 8, !dbg !148
  %builder1 = load i64, ptr %builder, align 8, !dbg !150
  %alloca2 = load i64, ptr %alloca, align 8, !dbg !150
  %var_info3 = load i64, ptr %var_info, align 8, !dbg !150
  %loc4 = load i64, ptr %loc, align 8, !dbg !150
  %bb5 = load i64, ptr %bb, align 8, !dbg !150
  %call = call i64 @vela_di_insert_declare(i64 %builder1, i64 %alloca2, i64 %var_info3, i64 %loc4, i64 %bb5), !dbg !150
  ret i64 %call, !dbg !150
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/llvm_api.vl", directory: ".")
!2 = distinct !DISubprogram(name: "IrContext.new", linkageName: "IrContext.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 163, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "IrContext.dispose", linkageName: "IrContext.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = distinct !DISubprogram(name: "IrContext.void_type", linkageName: "IrContext.void_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 173, column: 9, scope: !7)
!9 = distinct !DISubprogram(name: "IrContext.i1_type", linkageName: "IrContext.i1_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 177, column: 9, scope: !9)
!11 = distinct !DISubprogram(name: "IrContext.i8_type", linkageName: "IrContext.i8_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 181, column: 9, scope: !11)
!13 = distinct !DISubprogram(name: "IrContext.i16_type", linkageName: "IrContext.i16_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 185, column: 9, scope: !13)
!15 = distinct !DISubprogram(name: "IrContext.i32_type", linkageName: "IrContext.i32_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 189, column: 9, scope: !15)
!17 = distinct !DISubprogram(name: "IrContext.i64_type", linkageName: "IrContext.i64_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 193, column: 9, scope: !17)
!19 = distinct !DISubprogram(name: "IrContext.int_type", linkageName: "IrContext.int_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 197, column: 9, scope: !19)
!21 = distinct !DISubprogram(name: "IrContext.float_type", linkageName: "IrContext.float_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 201, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "IrContext.double_type", linkageName: "IrContext.double_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 205, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "IrContext.ptr_type", linkageName: "IrContext.ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 209, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "IrContext.fn_type", linkageName: "IrContext.fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 217, column: 9, scope: !27)
!29 = distinct !DISubprogram(name: "IrContext.fn_type_0", linkageName: "IrContext.fn_type_0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 221, column: 9, scope: !29)
!31 = distinct !DISubprogram(name: "IrContext.struct_type", linkageName: "IrContext.struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 225, column: 9, scope: !31)
!33 = distinct !DISubprogram(name: "IrContext.array_type", linkageName: "IrContext.array_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 229, column: 9, scope: !33)
!35 = distinct !DISubprogram(name: "IrContext.create_module", linkageName: "IrContext.create_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "h", scope: !35, file: !1, line: 235, type: !38)
!38 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!39 = !DILocation(line: 235, column: 9, scope: !35)
!40 = !DILocation(line: 235, scope: !35)
!41 = !DILocation(line: 236, column: 9, scope: !35)
!42 = distinct !DISubprogram(name: "IrContext.create_builder_handle", linkageName: "IrContext.create_builder_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 240, column: 9, scope: !42)
!44 = distinct !DISubprogram(name: "IrContext.append_block", linkageName: "IrContext.append_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 244, column: 9, scope: !44)
!46 = distinct !DISubprogram(name: "IrContext.const_string", linkageName: "IrContext.const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 250, column: 9, scope: !46)
!48 = distinct !DISubprogram(name: "IrModule.set_target", linkageName: "IrModule.set_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = distinct !DISubprogram(name: "IrModule.set_data_layout", linkageName: "IrModule.set_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = distinct !DISubprogram(name: "IrModule.add_function", linkageName: "IrModule.add_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 271, column: 9, scope: !50)
!52 = distinct !DISubprogram(name: "IrModule.get_function", linkageName: "IrModule.get_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 275, column: 9, scope: !52)
!54 = distinct !DISubprogram(name: "IrModule.add_global", linkageName: "IrModule.add_global", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 279, column: 9, scope: !54)
!56 = distinct !DISubprogram(name: "IrModule.verify", linkageName: "IrModule.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 284, column: 9, scope: !56)
!58 = distinct !DISubprogram(name: "IrModule.print_ir", linkageName: "IrModule.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 288, column: 9, scope: !58)
!60 = distinct !DISubprogram(name: "IrModule.print_to_file", linkageName: "IrModule.print_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 292, column: 9, scope: !60)
!62 = distinct !DISubprogram(name: "IrModule.dispose", linkageName: "IrModule.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = distinct !DISubprogram(name: "init_target_aarch64", linkageName: "init_target_aarch64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = distinct !DISubprogram(name: "init_target_x86", linkageName: "init_target_x86", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = distinct !DISubprogram(name: "init_target_wasm", linkageName: "init_target_wasm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = distinct !DISubprogram(name: "init_target_avr", linkageName: "init_target_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = distinct !DISubprogram(name: "init_target_riscv", linkageName: "init_target_riscv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = distinct !DISubprogram(name: "init_target_arm", linkageName: "init_target_arm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = distinct !DISubprogram(name: "init_all_targets", linkageName: "init_all_targets", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = distinct !DISubprogram(name: "create_target_machine", linkageName: "create_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 362, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "dispose_target_machine", linkageName: "dispose_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = distinct !DISubprogram(name: "emit_to_file", linkageName: "emit_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 371, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "apply_data_layout", linkageName: "apply_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "dl", scope: !75, file: !1, line: 375, type: !38)
!78 = !DILocation(line: 375, column: 5, scope: !75)
!79 = !DILocation(line: 375, scope: !75)
!80 = distinct !DISubprogram(name: "get_data_layout_string", linkageName: "get_data_layout_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "dl", scope: !80, file: !1, line: 381, type: !38)
!83 = !DILocalVariable(name: "s", scope: !80, file: !1, line: 382, type: !38)
!84 = !DILocation(line: 381, column: 5, scope: !80)
!85 = !DILocation(line: 381, scope: !80)
!86 = !DILocation(line: 382, column: 5, scope: !80)
!87 = !DILocation(line: 382, scope: !80)
!88 = !DILocation(line: 384, column: 5, scope: !80)
!89 = distinct !DISubprogram(name: "get_default_triple", linkageName: "get_default_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 388, column: 5, scope: !89)
!91 = distinct !DISubprogram(name: "const_int", linkageName: "const_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 396, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "const_real", linkageName: "const_real", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 402, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "const_null", linkageName: "const_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 406, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "const_ptr_null", linkageName: "const_ptr_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 410, column: 5, scope: !97)
!99 = distinct !DISubprogram(name: "get_undef", linkageName: "get_undef", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 414, column: 5, scope: !99)
!101 = distinct !DISubprogram(name: "size_of", linkageName: "size_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 418, column: 5, scope: !101)
!103 = distinct !DISubprogram(name: "get_param", linkageName: "get_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 422, column: 5, scope: !103)
!105 = distinct !DISubprogram(name: "count_params", linkageName: "count_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = !DILocation(line: 426, column: 5, scope: !105)
!107 = distinct !DISubprogram(name: "get_entry_block", linkageName: "get_entry_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = !DILocation(line: 430, column: 5, scope: !107)
!109 = distinct !DISubprogram(name: "set_linkage", linkageName: "set_linkage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = distinct !DISubprogram(name: "set_global_init", linkageName: "set_global_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = distinct !DISubprogram(name: "set_global_const", linkageName: "set_global_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = distinct !DISubprogram(name: "set_unnamed_addr", linkageName: "set_unnamed_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = distinct !DISubprogram(name: "type_of", linkageName: "type_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 450, column: 5, scope: !113)
!115 = distinct !DISubprogram(name: "set_value_name", linkageName: "set_value_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = distinct !DISubprogram(name: "is_constant", linkageName: "is_constant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 458, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "is_null_val", linkageName: "is_null_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 462, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "verify_function", linkageName: "verify_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 466, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "dispose_message", linkageName: "dispose_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "dispose_builder", linkageName: "dispose_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = distinct !DISubprogram(name: "di_create_builder", linkageName: "di_create_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 504, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "di_finalize", linkageName: "di_finalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = distinct !DISubprogram(name: "di_dispose", linkageName: "di_dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = distinct !DISubprogram(name: "di_create_file", linkageName: "di_create_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 516, column: 5, scope: !128)
!130 = distinct !DISubprogram(name: "di_create_compile_unit", linkageName: "di_create_compile_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 520, column: 5, scope: !130)
!132 = distinct !DISubprogram(name: "di_create_function", linkageName: "di_create_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 524, column: 5, scope: !132)
!134 = distinct !DISubprogram(name: "di_set_subprogram", linkageName: "di_set_subprogram", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = distinct !DISubprogram(name: "di_create_basic_type", linkageName: "di_create_basic_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!136 = !DILocation(line: 532, column: 5, scope: !135)
!137 = distinct !DISubprogram(name: "di_create_pointer_type", linkageName: "di_create_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 536, column: 5, scope: !137)
!139 = distinct !DISubprogram(name: "di_create_debug_location", linkageName: "di_create_debug_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 540, column: 5, scope: !139)
!141 = distinct !DISubprogram(name: "di_set_location", linkageName: "di_set_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = distinct !DISubprogram(name: "di_clear_location", linkageName: "di_clear_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = distinct !DISubprogram(name: "di_set_file", linkageName: "di_set_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = distinct !DISubprogram(name: "di_set_module", linkageName: "di_set_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = distinct !DISubprogram(name: "di_create_auto_variable", linkageName: "di_create_auto_variable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = !DILocation(line: 560, column: 5, scope: !145)
!147 = distinct !DISubprogram(name: "di_empty_expression", linkageName: "di_empty_expression", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 564, column: 5, scope: !147)
!149 = distinct !DISubprogram(name: "di_insert_declare", linkageName: "di_insert_declare", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 568, column: 5, scope: !149)

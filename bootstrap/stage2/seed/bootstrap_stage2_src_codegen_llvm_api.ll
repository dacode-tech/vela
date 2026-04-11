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

define void @init_all_targets() !dbg !68 {
entry:
  call void @init_target_aarch64(), !dbg !61
  call void @init_target_x86(), !dbg !61
  call void @init_target_wasm(), !dbg !61
  call void @init_target_avr(), !dbg !61
  call void @init_target_riscv(), !dbg !61
  ret void, !dbg !61
}

define i64 @create_target_machine(i64 %0, ptr %1, ptr %2, ptr %3, i64 %4, i64 %5, i64 %6) !dbg !69 {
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
  %target1 = load i64, ptr %target, align 8, !dbg !70
  %triple2 = load ptr, ptr %triple, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !70
  %cpu3 = load ptr, ptr %cpu, align 8, !dbg !70
  %v.i644 = ptrtoint ptr %cpu3 to i64, !dbg !70
  %features5 = load ptr, ptr %features, align 8, !dbg !70
  %v.i646 = ptrtoint ptr %features5 to i64, !dbg !70
  %opt7 = load i64, ptr %opt, align 8, !dbg !70
  %reloc8 = load i64, ptr %reloc, align 8, !dbg !70
  %model9 = load i64, ptr %model, align 8, !dbg !70
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %a.ptr10 = inttoptr i64 %v.i644 to ptr, !dbg !70
  %a.ptr11 = inttoptr i64 %v.i646 to ptr, !dbg !70
  %call = call i64 @LLVMCreateTargetMachine(i64 %target1, ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, i64 %opt7, i64 %reloc8, i64 %model9), !dbg !70
  ret i64 %call, !dbg !70
}

define void @dispose_target_machine(i64 %0) !dbg !71 {
entry:
  %tm = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %tm, align 8, !dbg !70
  %tm1 = load i64, ptr %tm, align 8, !dbg !70
  call void @LLVMDisposeTargetMachine(i64 %tm1), !dbg !70
  ret void, !dbg !70
}

define i64 @emit_to_file(i64 %0, i64 %1, ptr %2, i64 %3) !dbg !72 {
entry:
  %tm = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %tm, align 8, !dbg !70
  %mod_handle = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %mod_handle, align 8, !dbg !70
  %path = alloca ptr, align 8, !dbg !70
  store ptr %2, ptr %path, align 8, !dbg !70
  %file_type = alloca i64, align 8, !dbg !70
  store i64 %3, ptr %file_type, align 8, !dbg !70
  %tm1 = load i64, ptr %tm, align 8, !dbg !73
  %mod_handle2 = load i64, ptr %mod_handle, align 8, !dbg !73
  %path3 = load ptr, ptr %path, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %path3 to i64, !dbg !73
  %file_type4 = load i64, ptr %file_type, align 8, !dbg !73
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %call = call i64 @LLVMTargetMachineEmitToFile(i64 %tm1, i64 %mod_handle2, ptr %a.ptr, i64 %file_type4, i64 0), !dbg !73
  ret i64 %call, !dbg !73
}

define void @apply_data_layout(i64 %0, i64 %1) !dbg !74 {
entry:
  %tm = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %tm, align 8, !dbg !73
  %mod_handle = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %mod_handle, align 8, !dbg !73
  %tm1 = load i64, ptr %tm, align 8, !dbg !77
  %call = call i64 @LLVMCreateTargetDataLayout(i64 %tm1), !dbg !77
  %dl = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %dl, align 8, !dbg !77
    #dbg_declare(ptr %dl, !76, !DIExpression(), !78)
  %mod_handle2 = load i64, ptr %mod_handle, align 8, !dbg !77
  call void @LLVMSetModuleDataLayout(i64 %mod_handle2, i64 %call), !dbg !77
  call void @LLVMDisposeTargetData(i64 %call), !dbg !77
  ret void, !dbg !77
}

define i64 @get_data_layout_string(i64 %0) !dbg !79 {
entry:
  %tm = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %tm, align 8, !dbg !77
  %tm1 = load i64, ptr %tm, align 8, !dbg !83
  %call = call i64 @LLVMCreateTargetDataLayout(i64 %tm1), !dbg !83
  %dl = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %dl, align 8, !dbg !83
    #dbg_declare(ptr %dl, !81, !DIExpression(), !84)
  %call2 = call i64 @LLVMCopyStringRepOfTargetData(i64 %call), !dbg !85
  %s = alloca i64, align 8, !dbg !85
  store i64 %call2, ptr %s, align 8, !dbg !85
    #dbg_declare(ptr %s, !82, !DIExpression(), !86)
  call void @LLVMDisposeTargetData(i64 %call), !dbg !85
  ret i64 %call2, !dbg !87
}

define i64 @get_default_triple() !dbg !88 {
entry:
  %call = call i64 @LLVMGetDefaultTargetTriple(), !dbg !89
  ret i64 %call, !dbg !89
}

define i64 @const_int(i64 %0, i64 %1, i64 %2) !dbg !90 {
entry:
  %ty = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %ty, align 8, !dbg !89
  %val = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %val, align 8, !dbg !89
  %sign_extend = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %sign_extend, align 8, !dbg !89
  %ty1 = load i64, ptr %ty, align 8, !dbg !91
  %val2 = load i64, ptr %val, align 8, !dbg !91
  %sign_extend3 = load i64, ptr %sign_extend, align 8, !dbg !91
  %call = call i64 @LLVMConstInt(i64 %ty1, i64 %val2, i64 %sign_extend3), !dbg !91
  ret i64 %call, !dbg !91
}

define i64 @const_real(i64 %0, i64 %1) !dbg !92 {
entry:
  %ty = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %ty, align 8, !dbg !91
  %val_bits = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %val_bits, align 8, !dbg !91
  %ty1 = load i64, ptr %ty, align 8, !dbg !93
  %val_bits2 = load i64, ptr %val_bits, align 8, !dbg !93
  %call = call i64 @LLVMConstReal(i64 %ty1, i64 %val_bits2), !dbg !93
  ret i64 %call, !dbg !93
}

define i64 @const_null(i64 %0) !dbg !94 {
entry:
  %ty = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %ty, align 8, !dbg !93
  %ty1 = load i64, ptr %ty, align 8, !dbg !95
  %call = call i64 @LLVMConstNull(i64 %ty1), !dbg !95
  ret i64 %call, !dbg !95
}

define i64 @const_ptr_null(i64 %0) !dbg !96 {
entry:
  %ty = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %ty, align 8, !dbg !95
  %ty1 = load i64, ptr %ty, align 8, !dbg !97
  %call = call i64 @LLVMConstPointerNull(i64 %ty1), !dbg !97
  ret i64 %call, !dbg !97
}

define i64 @get_undef(i64 %0) !dbg !98 {
entry:
  %ty = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %ty, align 8, !dbg !97
  %ty1 = load i64, ptr %ty, align 8, !dbg !99
  %call = call i64 @LLVMGetUndef(i64 %ty1), !dbg !99
  ret i64 %call, !dbg !99
}

define i64 @size_of(i64 %0) !dbg !100 {
entry:
  %ty = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %ty, align 8, !dbg !99
  %ty1 = load i64, ptr %ty, align 8, !dbg !101
  %call = call i64 @LLVMSizeOf(i64 %ty1), !dbg !101
  ret i64 %call, !dbg !101
}

define i64 @get_param(i64 %0, i64 %1) !dbg !102 {
entry:
  %func = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %func, align 8, !dbg !101
  %index = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %index, align 8, !dbg !101
  %func1 = load i64, ptr %func, align 8, !dbg !103
  %index2 = load i64, ptr %index, align 8, !dbg !103
  %call = call i64 @LLVMGetParam(i64 %func1, i64 %index2), !dbg !103
  ret i64 %call, !dbg !103
}

define i64 @count_params(i64 %0) !dbg !104 {
entry:
  %func = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %func, align 8, !dbg !103
  %func1 = load i64, ptr %func, align 8, !dbg !105
  %call = call i64 @LLVMCountParams(i64 %func1), !dbg !105
  ret i64 %call, !dbg !105
}

define i64 @get_entry_block(i64 %0) !dbg !106 {
entry:
  %func = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %func, align 8, !dbg !105
  %func1 = load i64, ptr %func, align 8, !dbg !107
  %call = call i64 @LLVMGetEntryBasicBlock(i64 %func1), !dbg !107
  ret i64 %call, !dbg !107
}

define void @set_linkage(i64 %0, i64 %1) !dbg !108 {
entry:
  %val = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %val, align 8, !dbg !107
  %linkage = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %linkage, align 8, !dbg !107
  %val1 = load i64, ptr %val, align 8, !dbg !107
  %linkage2 = load i64, ptr %linkage, align 8, !dbg !107
  call void @LLVMSetLinkage(i64 %val1, i64 %linkage2), !dbg !107
  ret void, !dbg !107
}

define void @set_global_init(i64 %0, i64 %1) !dbg !109 {
entry:
  %global = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %global, align 8, !dbg !107
  %init_val = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %init_val, align 8, !dbg !107
  %global1 = load i64, ptr %global, align 8, !dbg !107
  %init_val2 = load i64, ptr %init_val, align 8, !dbg !107
  call void @LLVMSetInitializer(i64 %global1, i64 %init_val2), !dbg !107
  ret void, !dbg !107
}

define void @set_global_const(i64 %0, i64 %1) !dbg !110 {
entry:
  %global = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %global, align 8, !dbg !107
  %is_const = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %is_const, align 8, !dbg !107
  %global1 = load i64, ptr %global, align 8, !dbg !107
  %is_const2 = load i64, ptr %is_const, align 8, !dbg !107
  call void @LLVMSetGlobalConstant(i64 %global1, i64 %is_const2), !dbg !107
  ret void, !dbg !107
}

define void @set_unnamed_addr(i64 %0, i64 %1) !dbg !111 {
entry:
  %global = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %global, align 8, !dbg !107
  %kind = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %kind, align 8, !dbg !107
  %global1 = load i64, ptr %global, align 8, !dbg !107
  %kind2 = load i64, ptr %kind, align 8, !dbg !107
  call void @LLVMSetUnnamedAddress(i64 %global1, i64 %kind2), !dbg !107
  ret void, !dbg !107
}

define i64 @type_of(i64 %0) !dbg !112 {
entry:
  %val = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %val, align 8, !dbg !107
  %val1 = load i64, ptr %val, align 8, !dbg !113
  %call = call i64 @LLVMTypeOf(i64 %val1), !dbg !113
  ret i64 %call, !dbg !113
}

define void @set_value_name(i64 %0, ptr %1, i64 %2) !dbg !114 {
entry:
  %val = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %val, align 8, !dbg !113
  %name = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %name, align 8, !dbg !113
  %len = alloca i64, align 8, !dbg !113
  store i64 %2, ptr %len, align 8, !dbg !113
  %val1 = load i64, ptr %val, align 8, !dbg !113
  %name2 = load ptr, ptr %name, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !113
  %len3 = load i64, ptr %len, align 8, !dbg !113
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  call void @LLVMSetValueName2(i64 %val1, ptr %a.ptr, i64 %len3), !dbg !113
  ret void, !dbg !113
}

define i64 @is_constant(i64 %0) !dbg !115 {
entry:
  %val = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %val, align 8, !dbg !113
  %val1 = load i64, ptr %val, align 8, !dbg !116
  %call = call i64 @LLVMIsConstant(i64 %val1), !dbg !116
  ret i64 %call, !dbg !116
}

define i64 @is_null_val(i64 %0) !dbg !117 {
entry:
  %val = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %val, align 8, !dbg !116
  %val1 = load i64, ptr %val, align 8, !dbg !118
  %call = call i64 @LLVMIsNull(i64 %val1), !dbg !118
  ret i64 %call, !dbg !118
}

define i64 @verify_function(i64 %0) !dbg !119 {
entry:
  %func = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %func, align 8, !dbg !118
  %func1 = load i64, ptr %func, align 8, !dbg !120
  %call = call i64 @LLVMVerifyFunction(i64 %func1, i64 2), !dbg !120
  ret i64 %call, !dbg !120
}

define void @dispose_message(i64 %0) !dbg !121 {
entry:
  %msg = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %msg, align 8, !dbg !120
  %msg1 = load i64, ptr %msg, align 8, !dbg !120
  call void @LLVMDisposeMessage(i64 %msg1), !dbg !120
  ret void, !dbg !120
}

define void @dispose_builder(i64 %0) !dbg !122 {
entry:
  %b = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %b, align 8, !dbg !120
  %b1 = load i64, ptr %b, align 8, !dbg !120
  call void @LLVMDisposeBuilder(i64 %b1), !dbg !120
  ret void, !dbg !120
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

define i64 @di_create_builder(i64 %0) !dbg !123 {
entry:
  %module = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %module, align 8, !dbg !120
  %module1 = load i64, ptr %module, align 8, !dbg !124
  %call = call i64 @vela_di_create_builder(i64 %module1), !dbg !124
  ret i64 %call, !dbg !124
}

define void @di_finalize(i64 %0) !dbg !125 {
entry:
  %builder = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %builder, align 8, !dbg !124
  %builder1 = load i64, ptr %builder, align 8, !dbg !124
  %call = call i64 @vela_di_finalize(i64 %builder1), !dbg !124
  ret void, !dbg !124
}

define void @di_dispose(i64 %0) !dbg !126 {
entry:
  %builder = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %builder, align 8, !dbg !124
  %builder1 = load i64, ptr %builder, align 8, !dbg !124
  %call = call i64 @vela_di_dispose(i64 %builder1), !dbg !124
  ret void, !dbg !124
}

define i64 @di_create_file(i64 %0, ptr %1, ptr %2) !dbg !127 {
entry:
  %builder = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %builder, align 8, !dbg !124
  %name = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %name, align 8, !dbg !124
  %dir = alloca ptr, align 8, !dbg !124
  store ptr %2, ptr %dir, align 8, !dbg !124
  %builder1 = load i64, ptr %builder, align 8, !dbg !128
  %name2 = load ptr, ptr %name, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !128
  %dir3 = load ptr, ptr %dir, align 8, !dbg !128
  %v.i644 = ptrtoint ptr %dir3 to i64, !dbg !128
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !128
  %call = call i64 @vela_di_create_file(i64 %builder1, ptr %a.ptr, ptr %a.ptr5), !dbg !128
  ret i64 %call, !dbg !128
}

define i64 @di_create_compile_unit(i64 %0, i64 %1) !dbg !129 {
entry:
  %builder = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %builder, align 8, !dbg !128
  %file = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %file, align 8, !dbg !128
  %builder1 = load i64, ptr %builder, align 8, !dbg !130
  %file2 = load i64, ptr %file, align 8, !dbg !130
  %call = call i64 @vela_di_create_compile_unit(i64 %builder1, i64 %file2), !dbg !130
  ret i64 %call, !dbg !130
}

define i64 @di_create_function(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !131 {
entry:
  %builder = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %builder, align 8, !dbg !130
  %scope = alloca i64, align 8, !dbg !130
  store i64 %1, ptr %scope, align 8, !dbg !130
  %name = alloca ptr, align 8, !dbg !130
  store ptr %2, ptr %name, align 8, !dbg !130
  %file = alloca i64, align 8, !dbg !130
  store i64 %3, ptr %file, align 8, !dbg !130
  %line = alloca i64, align 8, !dbg !130
  store i64 %4, ptr %line, align 8, !dbg !130
  %builder1 = load i64, ptr %builder, align 8, !dbg !132
  %scope2 = load i64, ptr %scope, align 8, !dbg !132
  %name3 = load ptr, ptr %name, align 8, !dbg !132
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !132
  %file4 = load i64, ptr %file, align 8, !dbg !132
  %line5 = load i64, ptr %line, align 8, !dbg !132
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !132
  %call = call i64 @vela_di_create_function(i64 %builder1, i64 %scope2, ptr %a.ptr, i64 %file4, i64 %line5), !dbg !132
  ret i64 %call, !dbg !132
}

define void @di_set_subprogram(i64 %0, i64 %1) !dbg !133 {
entry:
  %func = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %func, align 8, !dbg !132
  %sp = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %sp, align 8, !dbg !132
  %func1 = load i64, ptr %func, align 8, !dbg !132
  %sp2 = load i64, ptr %sp, align 8, !dbg !132
  %call = call i64 @vela_di_set_subprogram(i64 %func1, i64 %sp2), !dbg !132
  ret void, !dbg !132
}

define i64 @di_create_basic_type(i64 %0, ptr %1, i64 %2, i64 %3) !dbg !134 {
entry:
  %builder = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %builder, align 8, !dbg !132
  %name = alloca ptr, align 8, !dbg !132
  store ptr %1, ptr %name, align 8, !dbg !132
  %size = alloca i64, align 8, !dbg !132
  store i64 %2, ptr %size, align 8, !dbg !132
  %enc = alloca i64, align 8, !dbg !132
  store i64 %3, ptr %enc, align 8, !dbg !132
  %builder1 = load i64, ptr %builder, align 8, !dbg !135
  %name2 = load ptr, ptr %name, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !135
  %size3 = load i64, ptr %size, align 8, !dbg !135
  %enc4 = load i64, ptr %enc, align 8, !dbg !135
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %call = call i64 @vela_di_create_basic_type(i64 %builder1, ptr %a.ptr, i64 %size3, i64 %enc4), !dbg !135
  ret i64 %call, !dbg !135
}

define i64 @di_create_pointer_type(i64 %0, i64 %1, i64 %2) !dbg !136 {
entry:
  %builder = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %builder, align 8, !dbg !135
  %pointee = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %pointee, align 8, !dbg !135
  %size = alloca i64, align 8, !dbg !135
  store i64 %2, ptr %size, align 8, !dbg !135
  %builder1 = load i64, ptr %builder, align 8, !dbg !137
  %pointee2 = load i64, ptr %pointee, align 8, !dbg !137
  %size3 = load i64, ptr %size, align 8, !dbg !137
  %call = call i64 @vela_di_create_pointer_type(i64 %builder1, i64 %pointee2, i64 %size3), !dbg !137
  ret i64 %call, !dbg !137
}

define i64 @di_create_debug_location(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !138 {
entry:
  %ctx = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %ctx, align 8, !dbg !137
  %line = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %line, align 8, !dbg !137
  %col = alloca i64, align 8, !dbg !137
  store i64 %2, ptr %col, align 8, !dbg !137
  %scope = alloca i64, align 8, !dbg !137
  store i64 %3, ptr %scope, align 8, !dbg !137
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !139
  %line2 = load i64, ptr %line, align 8, !dbg !139
  %col3 = load i64, ptr %col, align 8, !dbg !139
  %scope4 = load i64, ptr %scope, align 8, !dbg !139
  %call = call i64 @vela_di_create_debug_location(i64 %ctx1, i64 %line2, i64 %col3, i64 %scope4), !dbg !139
  ret i64 %call, !dbg !139
}

define void @di_set_location(i64 %0, i64 %1) !dbg !140 {
entry:
  %irbuilder = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %irbuilder, align 8, !dbg !139
  %loc = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %loc, align 8, !dbg !139
  %irbuilder1 = load i64, ptr %irbuilder, align 8, !dbg !139
  %loc2 = load i64, ptr %loc, align 8, !dbg !139
  %call = call i64 @vela_di_set_location(i64 %irbuilder1, i64 %loc2), !dbg !139
  ret void, !dbg !139
}

define void @di_clear_location(i64 %0) !dbg !141 {
entry:
  %irbuilder = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %irbuilder, align 8, !dbg !139
  %irbuilder1 = load i64, ptr %irbuilder, align 8, !dbg !139
  %call = call i64 @vela_di_clear_location(i64 %irbuilder1), !dbg !139
  ret void, !dbg !139
}

define void @di_set_file(i64 %0) !dbg !142 {
entry:
  %file = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %file, align 8, !dbg !139
  %file1 = load i64, ptr %file, align 8, !dbg !139
  %call = call i64 @vela_di_set_file(i64 %file1), !dbg !139
  ret void, !dbg !139
}

define void @di_set_module(i64 %0) !dbg !143 {
entry:
  %module = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %module, align 8, !dbg !139
  %module1 = load i64, ptr %module, align 8, !dbg !139
  %call = call i64 @vela_di_set_module(i64 %module1), !dbg !139
  ret void, !dbg !139
}

define i64 @di_create_auto_variable(i64 %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !144 {
entry:
  %builder = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %builder, align 8, !dbg !139
  %scope = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %scope, align 8, !dbg !139
  %name = alloca ptr, align 8, !dbg !139
  store ptr %2, ptr %name, align 8, !dbg !139
  %type_ref = alloca i64, align 8, !dbg !139
  store i64 %3, ptr %type_ref, align 8, !dbg !139
  %line = alloca i64, align 8, !dbg !139
  store i64 %4, ptr %line, align 8, !dbg !139
  %builder1 = load i64, ptr %builder, align 8, !dbg !145
  %scope2 = load i64, ptr %scope, align 8, !dbg !145
  %name3 = load ptr, ptr %name, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !145
  %type_ref4 = load i64, ptr %type_ref, align 8, !dbg !145
  %line5 = load i64, ptr %line, align 8, !dbg !145
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !145
  %call = call i64 @vela_di_create_auto_variable(i64 %builder1, i64 %scope2, ptr %a.ptr, i64 %type_ref4, i64 %line5), !dbg !145
  ret i64 %call, !dbg !145
}

define i64 @di_empty_expression(i64 %0) !dbg !146 {
entry:
  %builder = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %builder, align 8, !dbg !145
  %builder1 = load i64, ptr %builder, align 8, !dbg !147
  %call = call i64 @vela_di_empty_expression(i64 %builder1), !dbg !147
  ret i64 %call, !dbg !147
}

define i64 @di_insert_declare(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !148 {
entry:
  %builder = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %builder, align 8, !dbg !147
  %alloca = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %alloca, align 8, !dbg !147
  %var_info = alloca i64, align 8, !dbg !147
  store i64 %2, ptr %var_info, align 8, !dbg !147
  %loc = alloca i64, align 8, !dbg !147
  store i64 %3, ptr %loc, align 8, !dbg !147
  %bb = alloca i64, align 8, !dbg !147
  store i64 %4, ptr %bb, align 8, !dbg !147
  %builder1 = load i64, ptr %builder, align 8, !dbg !149
  %alloca2 = load i64, ptr %alloca, align 8, !dbg !149
  %var_info3 = load i64, ptr %var_info, align 8, !dbg !149
  %loc4 = load i64, ptr %loc, align 8, !dbg !149
  %bb5 = load i64, ptr %bb, align 8, !dbg !149
  %call = call i64 @vela_di_insert_declare(i64 %builder1, i64 %alloca2, i64 %var_info3, i64 %loc4, i64 %bb5), !dbg !149
  ret i64 %call, !dbg !149
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/llvm_api.vl", directory: ".")
!2 = distinct !DISubprogram(name: "IrContext.new", linkageName: "IrContext.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 159, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "IrContext.dispose", linkageName: "IrContext.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = distinct !DISubprogram(name: "IrContext.void_type", linkageName: "IrContext.void_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 169, column: 9, scope: !7)
!9 = distinct !DISubprogram(name: "IrContext.i1_type", linkageName: "IrContext.i1_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 173, column: 9, scope: !9)
!11 = distinct !DISubprogram(name: "IrContext.i8_type", linkageName: "IrContext.i8_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 177, column: 9, scope: !11)
!13 = distinct !DISubprogram(name: "IrContext.i16_type", linkageName: "IrContext.i16_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 181, column: 9, scope: !13)
!15 = distinct !DISubprogram(name: "IrContext.i32_type", linkageName: "IrContext.i32_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 185, column: 9, scope: !15)
!17 = distinct !DISubprogram(name: "IrContext.i64_type", linkageName: "IrContext.i64_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 189, column: 9, scope: !17)
!19 = distinct !DISubprogram(name: "IrContext.int_type", linkageName: "IrContext.int_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 193, column: 9, scope: !19)
!21 = distinct !DISubprogram(name: "IrContext.float_type", linkageName: "IrContext.float_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 197, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "IrContext.double_type", linkageName: "IrContext.double_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 201, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "IrContext.ptr_type", linkageName: "IrContext.ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 205, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "IrContext.fn_type", linkageName: "IrContext.fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 213, column: 9, scope: !27)
!29 = distinct !DISubprogram(name: "IrContext.fn_type_0", linkageName: "IrContext.fn_type_0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 217, column: 9, scope: !29)
!31 = distinct !DISubprogram(name: "IrContext.struct_type", linkageName: "IrContext.struct_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 221, column: 9, scope: !31)
!33 = distinct !DISubprogram(name: "IrContext.array_type", linkageName: "IrContext.array_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 225, column: 9, scope: !33)
!35 = distinct !DISubprogram(name: "IrContext.create_module", linkageName: "IrContext.create_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "h", scope: !35, file: !1, line: 231, type: !38)
!38 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!39 = !DILocation(line: 231, column: 9, scope: !35)
!40 = !DILocation(line: 231, scope: !35)
!41 = !DILocation(line: 232, column: 9, scope: !35)
!42 = distinct !DISubprogram(name: "IrContext.create_builder_handle", linkageName: "IrContext.create_builder_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 236, column: 9, scope: !42)
!44 = distinct !DISubprogram(name: "IrContext.append_block", linkageName: "IrContext.append_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 240, column: 9, scope: !44)
!46 = distinct !DISubprogram(name: "IrContext.const_string", linkageName: "IrContext.const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 246, column: 9, scope: !46)
!48 = distinct !DISubprogram(name: "IrModule.set_target", linkageName: "IrModule.set_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = distinct !DISubprogram(name: "IrModule.set_data_layout", linkageName: "IrModule.set_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = distinct !DISubprogram(name: "IrModule.add_function", linkageName: "IrModule.add_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 267, column: 9, scope: !50)
!52 = distinct !DISubprogram(name: "IrModule.get_function", linkageName: "IrModule.get_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 271, column: 9, scope: !52)
!54 = distinct !DISubprogram(name: "IrModule.add_global", linkageName: "IrModule.add_global", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 275, column: 9, scope: !54)
!56 = distinct !DISubprogram(name: "IrModule.verify", linkageName: "IrModule.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 280, column: 9, scope: !56)
!58 = distinct !DISubprogram(name: "IrModule.print_ir", linkageName: "IrModule.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 284, column: 9, scope: !58)
!60 = distinct !DISubprogram(name: "IrModule.print_to_file", linkageName: "IrModule.print_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 288, column: 9, scope: !60)
!62 = distinct !DISubprogram(name: "IrModule.dispose", linkageName: "IrModule.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = distinct !DISubprogram(name: "init_target_aarch64", linkageName: "init_target_aarch64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = distinct !DISubprogram(name: "init_target_x86", linkageName: "init_target_x86", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = distinct !DISubprogram(name: "init_target_wasm", linkageName: "init_target_wasm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = distinct !DISubprogram(name: "init_target_avr", linkageName: "init_target_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = distinct !DISubprogram(name: "init_target_riscv", linkageName: "init_target_riscv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = distinct !DISubprogram(name: "init_all_targets", linkageName: "init_all_targets", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = distinct !DISubprogram(name: "create_target_machine", linkageName: "create_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 350, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "dispose_target_machine", linkageName: "dispose_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = distinct !DISubprogram(name: "emit_to_file", linkageName: "emit_to_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 359, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "apply_data_layout", linkageName: "apply_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "dl", scope: !74, file: !1, line: 363, type: !38)
!77 = !DILocation(line: 363, column: 5, scope: !74)
!78 = !DILocation(line: 363, scope: !74)
!79 = distinct !DISubprogram(name: "get_data_layout_string", linkageName: "get_data_layout_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "dl", scope: !79, file: !1, line: 369, type: !38)
!82 = !DILocalVariable(name: "s", scope: !79, file: !1, line: 370, type: !38)
!83 = !DILocation(line: 369, column: 5, scope: !79)
!84 = !DILocation(line: 369, scope: !79)
!85 = !DILocation(line: 370, column: 5, scope: !79)
!86 = !DILocation(line: 370, scope: !79)
!87 = !DILocation(line: 372, column: 5, scope: !79)
!88 = distinct !DISubprogram(name: "get_default_triple", linkageName: "get_default_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 376, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "const_int", linkageName: "const_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 384, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "const_real", linkageName: "const_real", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 390, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "const_null", linkageName: "const_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 394, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "const_ptr_null", linkageName: "const_ptr_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 398, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "get_undef", linkageName: "get_undef", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 402, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "size_of", linkageName: "size_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 406, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "get_param", linkageName: "get_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 410, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "count_params", linkageName: "count_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 414, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "get_entry_block", linkageName: "get_entry_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 418, column: 5, scope: !106)
!108 = distinct !DISubprogram(name: "set_linkage", linkageName: "set_linkage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = distinct !DISubprogram(name: "set_global_init", linkageName: "set_global_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = distinct !DISubprogram(name: "set_global_const", linkageName: "set_global_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = distinct !DISubprogram(name: "set_unnamed_addr", linkageName: "set_unnamed_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = distinct !DISubprogram(name: "type_of", linkageName: "type_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 438, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "set_value_name", linkageName: "set_value_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = distinct !DISubprogram(name: "is_constant", linkageName: "is_constant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 446, column: 5, scope: !115)
!117 = distinct !DISubprogram(name: "is_null_val", linkageName: "is_null_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 450, column: 5, scope: !117)
!119 = distinct !DISubprogram(name: "verify_function", linkageName: "verify_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 454, column: 5, scope: !119)
!121 = distinct !DISubprogram(name: "dispose_message", linkageName: "dispose_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = distinct !DISubprogram(name: "dispose_builder", linkageName: "dispose_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "di_create_builder", linkageName: "di_create_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = !DILocation(line: 492, column: 5, scope: !123)
!125 = distinct !DISubprogram(name: "di_finalize", linkageName: "di_finalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = distinct !DISubprogram(name: "di_dispose", linkageName: "di_dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = distinct !DISubprogram(name: "di_create_file", linkageName: "di_create_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 504, column: 5, scope: !127)
!129 = distinct !DISubprogram(name: "di_create_compile_unit", linkageName: "di_create_compile_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 508, column: 5, scope: !129)
!131 = distinct !DISubprogram(name: "di_create_function", linkageName: "di_create_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 512, column: 5, scope: !131)
!133 = distinct !DISubprogram(name: "di_set_subprogram", linkageName: "di_set_subprogram", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = distinct !DISubprogram(name: "di_create_basic_type", linkageName: "di_create_basic_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 520, column: 5, scope: !134)
!136 = distinct !DISubprogram(name: "di_create_pointer_type", linkageName: "di_create_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 524, column: 5, scope: !136)
!138 = distinct !DISubprogram(name: "di_create_debug_location", linkageName: "di_create_debug_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 528, column: 5, scope: !138)
!140 = distinct !DISubprogram(name: "di_set_location", linkageName: "di_set_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = distinct !DISubprogram(name: "di_clear_location", linkageName: "di_clear_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = distinct !DISubprogram(name: "di_set_file", linkageName: "di_set_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = distinct !DISubprogram(name: "di_set_module", linkageName: "di_set_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = distinct !DISubprogram(name: "di_create_auto_variable", linkageName: "di_create_auto_variable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 548, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "di_empty_expression", linkageName: "di_empty_expression", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 552, column: 5, scope: !146)
!148 = distinct !DISubprogram(name: "di_insert_declare", linkageName: "di_insert_declare", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 556, column: 5, scope: !148)

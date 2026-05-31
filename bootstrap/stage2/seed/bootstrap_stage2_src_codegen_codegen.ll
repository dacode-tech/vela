; ModuleID = 'bootstrap/stage2/src/codegen/codegen.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"armv\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arm-\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"thumb\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-none\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"-elf\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"codegen: \00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.39 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @codegen_test_harness(i64)

declare i64 @emit_isolated_worker_mains(i64)

declare i64 @pre_register_capabilities_foreign_blocks(i64, i64)

declare i64 @reset_capabilities_registry()

declare i64 @target_setup(i64, i64)

declare i64 @target_apply_to_module(i64, i64, i64)

declare i64 @abi_is_typed()

declare i64 @dispose_target_machine(i64)

declare i64 @tbaa_init(i64)

declare i64 @LLVMContextCreate()

declare i64 @LLVMContextDispose(i64)

declare i64 @LLVMModuleCreateWithNameInContext(i64, i64)

declare i64 @LLVMDisposeModule(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare i64 @LLVMDisposeBuilder(i64)

declare i64 @LLVMVoidTypeInContext(i64)

declare i64 @LLVMInt1TypeInContext(i64)

declare i64 @LLVMInt8TypeInContext(i64)

declare i64 @LLVMInt16TypeInContext(i64)

declare i64 @LLVMInt32TypeInContext(i64)

declare i64 @LLVMInt64TypeInContext(i64)

declare i64 @LLVMFloatTypeInContext(i64)

declare i64 @LLVMDoubleTypeInContext(i64)

declare i64 @LLVMPointerTypeInContext(i64, i64)

declare i64 @LLVMPrintModuleToString(i64)

declare i64 @LLVMVerifyModule(i64, i64, i64)

declare i64 @LLVMDisposeMessage(i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_di_create_builder(i64)

declare i64 @vela_di_finalize(i64)

declare i64 @vela_di_dispose(i64)

declare i64 @vela_di_create_file(i64, i64, i64)

declare i64 @vela_di_create_compile_unit(i64, i64)

declare i64 @vela_di_set_file(i64)

declare i64 @vela_di_set_module(i64)

declare i64 @vela_di_create_debug_location(i64, i64, i64, i64)

declare i64 @vela_di_set_location(i64, i64)

declare i64 @vela_di_clear_location(i64)

declare i64 @vela_di_create_basic_type(i64, i64, i64, i64)

declare i64 @vela_di_create_pointer_type(i64, i64, i64)

declare i64 @vela_di_create_auto_variable(i64, i64, i64, i64, i64)

declare i64 @vela_di_insert_declare(i64, i64, i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

define i64 @target_starts_with_prefix(i64 %0, i64 %1) !dbg !2 {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 8
  %prefix = alloca i64, align 8
  store i64 %1, ptr %prefix, align 8
  %s1 = load i64, ptr %s, align 8, !dbg !10, !tbaa !11
  %call = call i64 @strlen(i64 %s1), !dbg !10
  %slen = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %slen, align 8, !dbg !10
    #dbg_declare(ptr %slen, !6, !DIExpression(), !15)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !16, !tbaa !11
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !16
  %plen = alloca i64, align 8, !dbg !16
  store i64 %call3, ptr %plen, align 8, !dbg !16
    #dbg_declare(ptr %plen, !8, !DIExpression(), !17)
  %gt = icmp sgt i64 %call3, %call, !dbg !16
  %gt.i64 = zext i1 %gt to i64, !dbg !16
  %cond = trunc i64 %gt.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 0, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19, !tbaa !11
    #dbg_declare(ptr %i, !9, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt = icmp slt i64 %i4, %call3, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond5, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !21, !tbaa !11
  %i7 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %call8 = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !21
  %prefix9 = load i64, ptr %prefix, align 8, !dbg !21, !tbaa !11
  %i10 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %call11 = call i64 @byte_at(i64 %prefix9, i64 %i10), !dbg !21
  %ne = icmp ne i64 %call8, %call11, !dbg !21
  %ne.i64 = zext i1 %ne to i64, !dbg !21
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !21
  br i1 %cond12, label %then13, label %else14, !dbg !21

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !22

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !23

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !23

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !24, !tbaa !11
  %add = add i64 %i16, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24, !tbaa !11
  br label %while.cond, !dbg !24
}

define internal i64 @codegen_str_contains(i64 %0, i64 %1) !dbg !25 {
entry:
  %s = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %s, align 8, !dbg !22
  %sub = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %sub, align 8, !dbg !22
  %s1 = load i64, ptr %s, align 8, !dbg !33, !tbaa !11
  %call = call i64 @strlen(i64 %s1), !dbg !33
  %slen = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %slen, align 8, !dbg !33
    #dbg_declare(ptr %slen, !27, !DIExpression(), !34)
  %sub2 = load i64, ptr %sub, align 8, !dbg !35, !tbaa !11
  %call3 = call i64 @strlen(i64 %sub2), !dbg !35
  %sublen = alloca i64, align 8, !dbg !35
  store i64 %call3, ptr %sublen, align 8, !dbg !35
    #dbg_declare(ptr %sublen, !28, !DIExpression(), !36)
  %gt = icmp sgt i64 %call3, %call, !dbg !35
  %gt.i64 = zext i1 %gt to i64, !dbg !35
  %cond = trunc i64 %gt.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  ret i64 0, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !38
  store i64 0, ptr %i, align 8, !dbg !38, !tbaa !11
    #dbg_declare(ptr %i, !29, !DIExpression(), !39)
  %sub4 = sub i64 %call, %call3, !dbg !40
  %add = add i64 %sub4, 1, !dbg !40
  %limit = alloca i64, align 8, !dbg !40
  store i64 %add, ptr %limit, align 8, !dbg !40
    #dbg_declare(ptr %limit, !30, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge32, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !42, !tbaa !11
  %lt = icmp slt i64 %i5, %add, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond6, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !43
  store i64 1, ptr %matched, align 8, !dbg !43, !tbaa !11
    #dbg_declare(ptr %matched, !31, !DIExpression(), !44)
  %j = alloca i64, align 8, !dbg !45
  store i64 0, ptr %j, align 8, !dbg !45, !tbaa !11
    #dbg_declare(ptr %j, !32, !DIExpression(), !46)
  br label %while.cond7, !dbg !47

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !48

while.cond7:                                      ; preds = %merge25, %while.body
  %j10 = load i64, ptr %j, align 8, !dbg !47, !tbaa !11
  %lt11 = icmp slt i64 %j10, %call3, !dbg !47
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !47
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !47
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !47

while.body8:                                      ; preds = %while.cond7
  %s14 = load i64, ptr %s, align 8, !dbg !47, !tbaa !11
  %i15 = load i64, ptr %i, align 8, !dbg !47, !tbaa !11
  %j16 = load i64, ptr %j, align 8, !dbg !47, !tbaa !11
  %add17 = add i64 %i15, %j16, !dbg !47
  %call18 = call i64 @byte_at(i64 %s14, i64 %add17), !dbg !47
  %sub19 = load i64, ptr %sub, align 8, !dbg !47, !tbaa !11
  %j20 = load i64, ptr %j, align 8, !dbg !47, !tbaa !11
  %call21 = call i64 @byte_at(i64 %sub19, i64 %j20), !dbg !47
  %ne = icmp ne i64 %call18, %call21, !dbg !47
  %ne.i64 = zext i1 %ne to i64, !dbg !47
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !47
  br i1 %cond22, label %then23, label %else24, !dbg !47

while.end9:                                       ; preds = %while.cond7
  %matched28 = load i64, ptr %matched, align 8, !dbg !49, !tbaa !11
  %cond29 = trunc i64 %matched28 to i1, !dbg !49
  br i1 %cond29, label %then30, label %else31, !dbg !49

then23:                                           ; preds = %while.body8
  store i64 0, ptr %matched, align 8, !dbg !50, !tbaa !11
  store i64 %call3, ptr %j, align 8, !dbg !51, !tbaa !11
  br label %merge25, !dbg !51

else24:                                           ; preds = %while.body8
  %j26 = load i64, ptr %j, align 8, !dbg !49, !tbaa !11
  %add27 = add i64 %j26, 1, !dbg !49
  store i64 %add27, ptr %j, align 8, !dbg !49, !tbaa !11
  br label %merge25, !dbg !49

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call3, %then23 ], [ %add27, %else24 ], !dbg !49
  br label %while.cond7, !dbg !49

then30:                                           ; preds = %while.end9
  ret i64 1, !dbg !52

else31:                                           ; preds = %while.end9
  br label %merge32, !dbg !52

merge32:                                          ; preds = %else31
  %i33 = load i64, ptr %i, align 8, !dbg !53, !tbaa !11
  %add34 = add i64 %i33, 1, !dbg !53
  store i64 %add34, ptr %i, align 8, !dbg !53, !tbaa !11
  br label %while.cond, !dbg !53
}

define internal i64 @codegen_str_ends_with(i64 %0, i64 %1) !dbg !54 {
entry:
  %s = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %s, align 8, !dbg !48
  %suffix = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %suffix, align 8, !dbg !48
  %s1 = load i64, ptr %s, align 8, !dbg !60, !tbaa !11
  %call = call i64 @strlen(i64 %s1), !dbg !60
  %slen = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %slen, align 8, !dbg !60
    #dbg_declare(ptr %slen, !56, !DIExpression(), !61)
  %suffix2 = load i64, ptr %suffix, align 8, !dbg !62, !tbaa !11
  %call3 = call i64 @strlen(i64 %suffix2), !dbg !62
  %suflen = alloca i64, align 8, !dbg !62
  store i64 %call3, ptr %suflen, align 8, !dbg !62
    #dbg_declare(ptr %suflen, !57, !DIExpression(), !63)
  %gt = icmp sgt i64 %call3, %call, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 0, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65, !tbaa !11
    #dbg_declare(ptr %i, !58, !DIExpression(), !66)
  %sub = sub i64 %call, %call3, !dbg !67
  %start = alloca i64, align 8, !dbg !67
  store i64 %sub, ptr %start, align 8, !dbg !67
    #dbg_declare(ptr %start, !59, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !69, !tbaa !11
  %lt = icmp slt i64 %i4, %call3, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond5, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !69, !tbaa !11
  %i7 = load i64, ptr %i, align 8, !dbg !69, !tbaa !11
  %add = add i64 %sub, %i7, !dbg !69
  %call8 = call i64 @byte_at(i64 %s6, i64 %add), !dbg !69
  %suffix9 = load i64, ptr %suffix, align 8, !dbg !69, !tbaa !11
  %i10 = load i64, ptr %i, align 8, !dbg !69, !tbaa !11
  %call11 = call i64 @byte_at(i64 %suffix9, i64 %i10), !dbg !69
  %ne = icmp ne i64 %call8, %call11, !dbg !69
  %ne.i64 = zext i1 %ne to i64, !dbg !69
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !69
  br i1 %cond12, label %then13, label %else14, !dbg !69

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !70

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !71

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !71

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !72, !tbaa !11
  %add17 = add i64 %i16, 1, !dbg !72
  store i64 %add17, ptr %i, align 8, !dbg !72, !tbaa !11
  br label %while.cond, !dbg !72
}

define i64 @CodegenCtx.__field_get_llvm_ctx(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %llvm_ctx = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %llvm_ctx, !dbg !70
}

define i64 @CodegenCtx.__field_set_llvm_ctx(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_module(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !70
  %module = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %module, !dbg !70
}

define i64 @CodegenCtx.__field_set_module(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_builder(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !70
  %builder = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %builder, !dbg !70
}

define i64 @CodegenCtx.__field_set_builder(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_target_triple(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !70
  %target_triple = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %target_triple, !dbg !70
}

define i64 @CodegenCtx.__field_set_target_triple(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_target_machine(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  %target_machine = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %target_machine, !dbg !70
}

define i64 @CodegenCtx.__field_set_target_machine(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_void(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !70
  %ty_void = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_void, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_void(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_i1(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !70
  %ty_i1 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_i1, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_i1(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_i8(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !70
  %ty_i8 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_i8, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_i8(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_i16(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !70
  %ty_i16 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_i16, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_i16(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_i32(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !70
  %ty_i32 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_i32, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_i32(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_i64(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !70
  %ty_i64 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_i64, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_i64(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_f32(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !70
  %ty_f32 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_f32, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_f32(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_f64(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !70
  %ty_f64 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_f64, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_f64(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_ty_ptr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !70
  %ty_ptr = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %ty_ptr, !dbg !70
}

define i64 @CodegenCtx.__field_set_ty_ptr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !70
  %sym_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !70
  %sym_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_is_alloca(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !70
  %sym_is_alloca = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_is_alloca, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_is_alloca(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !70
  %sym_depth = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_depth, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 18, !dbg !70
  %sym_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 18, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_list_elem_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !70
  %sym_list_elem_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_list_elem_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_list_elem_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_sym_map_val_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20, !dbg !70
  %sym_map_val_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %sym_map_val_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_sym_map_val_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_scope_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !70
  %scope_depth = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %scope_depth, !dbg !70
}

define i64 @CodegenCtx.__field_set_scope_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_current_fn(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !70
  %current_fn = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %current_fn, !dbg !70
}

define i64 @CodegenCtx.__field_set_current_fn(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enum_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !70
  %enum_type_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enum_type_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_enum_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enum_variant_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !70
  %enum_variant_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enum_variant_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_enum_variant_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enum_tag_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !70
  %enum_tag_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enum_tag_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_enum_tag_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enum_payload_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !70
  %enum_payload_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enum_payload_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_enum_payload_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !70
  %struct_type_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_type_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_field_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !70
  %struct_field_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_field_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_field_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_field_indices(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !70
  %struct_field_indices = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_field_indices, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_field_indices(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_field_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30, !dbg !70
  %struct_field_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_field_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_field_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_field_list_elem_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31, !dbg !70
  %struct_field_list_elem_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_field_list_elem_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_field_list_elem_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_count_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !70
  %struct_count_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_count_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_count_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_count_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !70
  %struct_count_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_count_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_count_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_llvm_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !70
  %struct_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_llvm_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_llvm_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_llvm_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 35, !dbg !70
  %struct_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_llvm_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_llvm_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 35, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_endian_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !70
  %struct_endian_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_endian_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_endian_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_endian_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !70
  %struct_endian_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_endian_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_endian_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_align_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !70
  %struct_align_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_align_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_align_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_align_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !70
  %struct_align_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_align_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_align_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_size_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 40, !dbg !70
  %struct_size_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_size_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_size_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 40, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_struct_size_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !70
  %struct_size_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %struct_size_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_struct_size_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enum_llvm_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 42, !dbg !70
  %enum_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enum_llvm_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_enum_llvm_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 42, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enum_llvm_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !70
  %enum_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enum_llvm_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_enum_llvm_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_current_impl_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 44, !dbg !70
  %current_impl_type = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %current_impl_type, !dbg !70
}

define i64 @CodegenCtx.__field_set_current_impl_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 44, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 45, !dbg !70
  %errors = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %errors, !dbg !70
}

define i64 @CodegenCtx.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 45, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_loop_break_bbs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !70
  %loop_break_bbs = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %loop_break_bbs, !dbg !70
}

define i64 @CodegenCtx.__field_set_loop_break_bbs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_loop_cont_bbs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 47, !dbg !70
  %loop_cont_bbs = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %loop_cont_bbs, !dbg !70
}

define i64 @CodegenCtx.__field_set_loop_cont_bbs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 47, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_fn_ret_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 48, !dbg !70
  %fn_ret_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %fn_ret_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_fn_ret_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 48, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_fn_ret_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 49, !dbg !70
  %fn_ret_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %fn_ret_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_fn_ret_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 49, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_fn_ret_list_elem_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 50, !dbg !70
  %fn_ret_list_elem_types = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %fn_ret_list_elem_types, !dbg !70
}

define i64 @CodegenCtx.__field_set_fn_ret_list_elem_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 50, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_fn_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 51, !dbg !70
  %fn_type_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %fn_type_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_fn_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 51, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_fn_type_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 52, !dbg !70
  %fn_type_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %fn_type_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_fn_type_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 52, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_trait_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 53, !dbg !70
  %trait_type_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %trait_type_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_trait_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 53, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_trait_method_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !70
  %trait_method_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %trait_method_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_trait_method_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_trait_method_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 55, !dbg !70
  %trait_method_counts = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %trait_method_counts, !dbg !70
}

define i64 @CodegenCtx.__field_set_trait_method_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 55, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_defer_fn_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 56, !dbg !70
  %defer_fn_values = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %defer_fn_values, !dbg !70
}

define i64 @CodegenCtx.__field_set_defer_fn_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 56, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_defer_arg_allocas(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !70
  %defer_arg_allocas = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %defer_arg_allocas, !dbg !70
}

define i64 @CodegenCtx.__field_set_defer_arg_allocas(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_defer_arg_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 58, !dbg !70
  %defer_arg_counts = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %defer_arg_counts, !dbg !70
}

define i64 @CodegenCtx.__field_set_defer_arg_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 58, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_defer_is_errdefer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 59, !dbg !70
  %defer_is_errdefer = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %defer_is_errdefer, !dbg !70
}

define i64 @CodegenCtx.__field_set_defer_is_errdefer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 59, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_builder(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 60, !dbg !70
  %di_builder = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_builder, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_builder(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 60, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 61, !dbg !70
  %di_file = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_file, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 61, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_compile_unit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 62, !dbg !70
  %di_compile_unit = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_compile_unit, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_compile_unit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 62, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_scope(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 63, !dbg !70
  %di_scope = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_scope, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_scope(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 63, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_enable_debug(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !70
  %enable_debug = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %enable_debug, !dbg !70
}

define i64 @CodegenCtx.__field_set_enable_debug(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_finalized(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 65, !dbg !70
  %di_finalized = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_finalized, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_finalized(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 65, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_type_i64(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 66, !dbg !70
  %di_type_i64 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_type_i64, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_type_i64(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 66, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_type_f64(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !70
  %di_type_f64 = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_type_f64, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_type_f64(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_type_bool(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 68, !dbg !70
  %di_type_bool = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_type_bool, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_type_bool(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 68, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_di_type_ptr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 69, !dbg !70
  %di_type_ptr = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %di_type_ptr, !dbg !70
}

define i64 @CodegenCtx.__field_set_di_type_ptr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 69, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_test_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 70, !dbg !70
  %test_mode = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %test_mode, !dbg !70
}

define i64 @CodegenCtx.__field_set_test_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 70, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_test_filter(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 71, !dbg !70
  %test_filter = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %test_filter, !dbg !70
}

define i64 @CodegenCtx.__field_set_test_filter(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 71, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_test_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 72, !dbg !70
  %test_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %test_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_test_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 72, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_test_fn_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 73, !dbg !70
  %test_fn_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %test_fn_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_test_fn_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 73, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_target_flags(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !70
  %target_flags = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %target_flags, !dbg !70
}

define i64 @CodegenCtx.__field_set_target_flags(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_foreign_fn_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 75, !dbg !70
  %foreign_fn_names = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %foreign_fn_names, !dbg !70
}

define i64 @CodegenCtx.__field_set_foreign_fn_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 75, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.__field_get_foreign_fn_vt(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 76, !dbg !70
  %foreign_fn_vt = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %foreign_fn_vt, !dbg !70
}

define i64 @CodegenCtx.__field_set_foreign_fn_vt(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 76, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @CodegenCtx.new(i64 %0, i64 %1) !dbg !73 {
entry:
  %name = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %name, align 8, !dbg !70
  %triple = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %triple, align 8, !dbg !70
  %call = call i64 @LLVMContextCreate(), !dbg !87
  %ctx = alloca i64, align 8, !dbg !87
  store i64 %call, ptr %ctx, align 8, !dbg !87
    #dbg_declare(ptr %ctx, !75, !DIExpression(), !88)
  %name1 = load i64, ptr %name, align 8, !dbg !89, !tbaa !11
  %call2 = call i64 @LLVMModuleCreateWithNameInContext(i64 %name1, i64 %call), !dbg !89
  %m = alloca i64, align 8, !dbg !89
  store i64 %call2, ptr %m, align 8, !dbg !89
    #dbg_declare(ptr %m, !76, !DIExpression(), !90)
  %triple3 = load i64, ptr %triple, align 8, !dbg !91, !tbaa !11
  %call4 = call i64 @target_setup(i64 %triple3, i64 2), !dbg !91
  %tm = alloca i64, align 8, !dbg !91
  store i64 %call4, ptr %tm, align 8, !dbg !91
    #dbg_declare(ptr %tm, !77, !DIExpression(), !92)
  %triple5 = load i64, ptr %triple, align 8, !dbg !91, !tbaa !11
  %call6 = call i64 @target_apply_to_module(i64 %call2, i64 %triple5, i64 %call4), !dbg !91
  %call7 = call i64 @LLVMCreateBuilderInContext(i64 %call), !dbg !93
  %b = alloca i64, align 8, !dbg !93
  store i64 %call7, ptr %b, align 8, !dbg !93
    #dbg_declare(ptr %b, !78, !DIExpression(), !94)
  %tflags = alloca i64, align 8, !dbg !95
  store i64 64, ptr %tflags, align 8, !dbg !95, !tbaa !11
    #dbg_declare(ptr %tflags, !79, !DIExpression(), !96)
  %triple8 = load i64, ptr %triple, align 8, !dbg !95, !tbaa !11
  %call9 = call i64 @target_starts_with_prefix(i64 %triple8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !95
  %cond = trunc i64 %call9 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  store i64 16, ptr %tflags, align 8, !dbg !97, !tbaa !11
  br label %merge, !dbg !97

else:                                             ; preds = %entry
  %triple10 = load i64, ptr %triple, align 8, !dbg !97, !tbaa !11
  %call11 = call i64 @target_starts_with_prefix(i64 %triple10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !97
  %cond12 = trunc i64 %call11 to i1, !dbg !97
  br i1 %cond12, label %then13, label %else14, !dbg !97

merge:                                            ; preds = %merge15, %then
  %ifval44 = phi i64 [ 16, %then ], [ %ifval43, %merge15 ], !dbg !98
  %triple45 = load i64, ptr %triple, align 8, !dbg !98, !tbaa !11
  %call46 = call i64 @target_starts_with_prefix(i64 %triple45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !98
  %cond47 = trunc i64 %call46 to i1, !dbg !98
  br i1 %cond47, label %then48, label %else49, !dbg !98

then13:                                           ; preds = %else
  store i64 32, ptr %tflags, align 8, !dbg !99, !tbaa !11
  br label %merge15, !dbg !99

else14:                                           ; preds = %else
  %triple16 = load i64, ptr %triple, align 8, !dbg !99, !tbaa !11
  %call17 = call i64 @target_starts_with_prefix(i64 %triple16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !99
  %cond18 = trunc i64 %call17 to i1, !dbg !99
  br i1 %cond18, label %then19, label %else20, !dbg !99

merge15:                                          ; preds = %merge21, %then13
  %ifval43 = phi i64 [ 32, %then13 ], [ %ifval42, %merge21 ], !dbg !98
  br label %merge, !dbg !98

then19:                                           ; preds = %else14
  store i64 32, ptr %tflags, align 8, !dbg !100, !tbaa !11
  br label %merge21, !dbg !100

else20:                                           ; preds = %else14
  %triple22 = load i64, ptr %triple, align 8, !dbg !100, !tbaa !11
  %call23 = call i64 @target_starts_with_prefix(i64 %triple22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !100
  %cond24 = trunc i64 %call23 to i1, !dbg !100
  br i1 %cond24, label %then25, label %else26, !dbg !100

merge21:                                          ; preds = %merge27, %then19
  %ifval42 = phi i64 [ 32, %then19 ], [ %ifval41, %merge27 ], !dbg !98
  br label %merge15, !dbg !98

then25:                                           ; preds = %else20
  store i64 32, ptr %tflags, align 8, !dbg !101, !tbaa !11
  br label %merge27, !dbg !101

else26:                                           ; preds = %else20
  %triple28 = load i64, ptr %triple, align 8, !dbg !101, !tbaa !11
  %call29 = call i64 @target_starts_with_prefix(i64 %triple28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !101
  %cond30 = trunc i64 %call29 to i1, !dbg !101
  br i1 %cond30, label %then31, label %else32, !dbg !101

merge27:                                          ; preds = %merge33, %then25
  %ifval41 = phi i64 [ 32, %then25 ], [ %ifval40, %merge33 ], !dbg !98
  br label %merge21, !dbg !98

then31:                                           ; preds = %else26
  store i64 32, ptr %tflags, align 8, !dbg !102, !tbaa !11
  br label %merge33, !dbg !102

else32:                                           ; preds = %else26
  %triple34 = load i64, ptr %triple, align 8, !dbg !102, !tbaa !11
  %call35 = call i64 @target_starts_with_prefix(i64 %triple34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !102
  %cond36 = trunc i64 %call35 to i1, !dbg !102
  br i1 %cond36, label %then37, label %else38, !dbg !102

merge33:                                          ; preds = %merge39, %then31
  %ifval40 = phi i64 [ 32, %then31 ], [ %ifval, %merge39 ], !dbg !98
  br label %merge27, !dbg !98

then37:                                           ; preds = %else32
  store i64 32, ptr %tflags, align 8, !dbg !98, !tbaa !11
  br label %merge39, !dbg !98

else38:                                           ; preds = %else32
  br label %merge39, !dbg !98

merge39:                                          ; preds = %else38, %then37
  %ifval = phi i64 [ 32, %then37 ], [ 0, %else38 ], !dbg !98
  br label %merge33, !dbg !98

then48:                                           ; preds = %merge
  %tflags51 = load i64, ptr %tflags, align 8, !dbg !103, !tbaa !11
  %add = add i64 %tflags51, 256, !dbg !103
  store i64 %add, ptr %tflags, align 8, !dbg !103, !tbaa !11
  br label %merge50, !dbg !103

else49:                                           ; preds = %merge
  %triple52 = load i64, ptr %triple, align 8, !dbg !103, !tbaa !11
  %call53 = call i64 @codegen_str_contains(i64 %triple52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !103
  %cond54 = trunc i64 %call53 to i1, !dbg !103
  br i1 %cond54, label %then55, label %else56, !dbg !103

merge50:                                          ; preds = %merge57, %then48
  %ifval70 = phi i64 [ %add, %then48 ], [ %ifval69, %merge57 ], !dbg !104
  %call71 = call i64 @vela_di_create_builder(i64 %call2), !dbg !105
  %dib = alloca i64, align 8, !dbg !105
  store i64 %call71, ptr %dib, align 8, !dbg !105
    #dbg_declare(ptr %dib, !80, !DIExpression(), !106)
  %name72 = load i64, ptr %name, align 8, !dbg !107, !tbaa !11
  %call73 = call i64 @vela_di_create_file(i64 %call71, i64 %name72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !107
  %dif = alloca i64, align 8, !dbg !107
  store i64 %call73, ptr %dif, align 8, !dbg !107
    #dbg_declare(ptr %dif, !81, !DIExpression(), !108)
  %call74 = call i64 @vela_di_create_compile_unit(i64 %call71, i64 %call73), !dbg !109
  %dicu = alloca i64, align 8, !dbg !109
  store i64 %call74, ptr %dicu, align 8, !dbg !109
    #dbg_declare(ptr %dicu, !82, !DIExpression(), !110)
  %call75 = call i64 @vela_di_set_file(i64 %call73), !dbg !109
  %call76 = call i64 @vela_di_set_module(i64 %call2), !dbg !109
  %call77 = call i64 @tbaa_init(i64 %call), !dbg !109
  %call78 = call i64 @vela_di_create_basic_type(i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 64, i64 5), !dbg !111
  %dt_i64 = alloca i64, align 8, !dbg !111
  store i64 %call78, ptr %dt_i64, align 8, !dbg !111
    #dbg_declare(ptr %dt_i64, !83, !DIExpression(), !112)
  %call79 = call i64 @vela_di_create_basic_type(i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 64, i64 4), !dbg !113
  %dt_f64 = alloca i64, align 8, !dbg !113
  store i64 %call79, ptr %dt_f64, align 8, !dbg !113
    #dbg_declare(ptr %dt_f64, !84, !DIExpression(), !114)
  %call80 = call i64 @vela_di_create_basic_type(i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 8, i64 2), !dbg !115
  %dt_bool = alloca i64, align 8, !dbg !115
  store i64 %call80, ptr %dt_bool, align 8, !dbg !115
    #dbg_declare(ptr %dt_bool, !85, !DIExpression(), !116)
  %call81 = call i64 @vela_di_create_pointer_type(i64 %call71, i64 %call78, i64 64), !dbg !117
  %dt_ptr = alloca i64, align 8, !dbg !117
  store i64 %call81, ptr %dt_ptr, align 8, !dbg !117
    #dbg_declare(ptr %dt_ptr, !86, !DIExpression(), !118)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !119
  store i64 %call, ptr %field, align 8, !dbg !119
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !119
  store i64 %call2, ptr %field82, align 8, !dbg !119
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !119
  store i64 %call7, ptr %field83, align 8, !dbg !119
  %triple84 = load i64, ptr %triple, align 8, !dbg !119, !tbaa !11
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !119
  store i64 %triple84, ptr %field85, align 8, !dbg !119
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !119
  store i64 %call4, ptr %field86, align 8, !dbg !119
  %call87 = call i64 @LLVMVoidTypeInContext(i64 %call), !dbg !119
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !119
  store i64 %call87, ptr %field88, align 8, !dbg !119
  %call89 = call i64 @LLVMInt1TypeInContext(i64 %call), !dbg !119
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !119
  store i64 %call89, ptr %field90, align 8, !dbg !119
  %call91 = call i64 @LLVMInt8TypeInContext(i64 %call), !dbg !119
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !119
  store i64 %call91, ptr %field92, align 8, !dbg !119
  %call93 = call i64 @LLVMInt16TypeInContext(i64 %call), !dbg !119
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !119
  store i64 %call93, ptr %field94, align 8, !dbg !119
  %call95 = call i64 @LLVMInt32TypeInContext(i64 %call), !dbg !119
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !119
  store i64 %call95, ptr %field96, align 8, !dbg !119
  %call97 = call i64 @LLVMInt64TypeInContext(i64 %call), !dbg !119
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !119
  store i64 %call97, ptr %field98, align 8, !dbg !119
  %call99 = call i64 @LLVMFloatTypeInContext(i64 %call), !dbg !119
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !119
  store i64 %call99, ptr %field100, align 8, !dbg !119
  %call101 = call i64 @LLVMDoubleTypeInContext(i64 %call), !dbg !119
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !119
  store i64 %call101, ptr %field102, align 8, !dbg !119
  %call103 = call i64 @LLVMPointerTypeInContext(i64 %call, i64 0), !dbg !119
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !119
  store i64 %call103, ptr %field104, align 8, !dbg !119
  %call105 = call i64 @List.new(), !dbg !119
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !119
  store i64 %call105, ptr %field106, align 8, !dbg !119
  %call107 = call i64 @List.new(), !dbg !119
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !119
  store i64 %call107, ptr %field108, align 8, !dbg !119
  %call109 = call i64 @List.new(), !dbg !119
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !119
  store i64 %call109, ptr %field110, align 8, !dbg !119
  %call111 = call i64 @List.new(), !dbg !119
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !119
  store i64 %call111, ptr %field112, align 8, !dbg !119
  %call113 = call i64 @List.new(), !dbg !119
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !119
  store i64 %call113, ptr %field114, align 8, !dbg !119
  %call115 = call i64 @List.new(), !dbg !119
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !119
  store i64 %call115, ptr %field116, align 8, !dbg !119
  %call117 = call i64 @List.new(), !dbg !119
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !119
  store i64 %call117, ptr %field118, align 8, !dbg !119
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !119
  store i64 0, ptr %field119, align 8, !dbg !119
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !119
  store i64 0, ptr %field120, align 8, !dbg !119
  %call121 = call i64 @List.new(), !dbg !119
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !119
  store i64 %call121, ptr %field122, align 8, !dbg !119
  %call123 = call i64 @List.new(), !dbg !119
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !119
  store i64 %call123, ptr %field124, align 8, !dbg !119
  %call125 = call i64 @List.new(), !dbg !119
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !119
  store i64 %call125, ptr %field126, align 8, !dbg !119
  %call127 = call i64 @List.new(), !dbg !119
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !119
  store i64 %call127, ptr %field128, align 8, !dbg !119
  %call129 = call i64 @List.new(), !dbg !119
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !119
  store i64 %call129, ptr %field130, align 8, !dbg !119
  %call131 = call i64 @List.new(), !dbg !119
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !119
  store i64 %call131, ptr %field132, align 8, !dbg !119
  %call133 = call i64 @List.new(), !dbg !119
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !119
  store i64 %call133, ptr %field134, align 8, !dbg !119
  %call135 = call i64 @List.new(), !dbg !119
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 30, !dbg !119
  store i64 %call135, ptr %field136, align 8, !dbg !119
  %call137 = call i64 @List.new(), !dbg !119
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 31, !dbg !119
  store i64 %call137, ptr %field138, align 8, !dbg !119
  %call139 = call i64 @List.new(), !dbg !119
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 32, !dbg !119
  store i64 %call139, ptr %field140, align 8, !dbg !119
  %call141 = call i64 @List.new(), !dbg !119
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 33, !dbg !119
  store i64 %call141, ptr %field142, align 8, !dbg !119
  %call143 = call i64 @List.new(), !dbg !119
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 34, !dbg !119
  store i64 %call143, ptr %field144, align 8, !dbg !119
  %call145 = call i64 @List.new(), !dbg !119
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 35, !dbg !119
  store i64 %call145, ptr %field146, align 8, !dbg !119
  %call147 = call i64 @List.new(), !dbg !119
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 36, !dbg !119
  store i64 %call147, ptr %field148, align 8, !dbg !119
  %call149 = call i64 @List.new(), !dbg !119
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 37, !dbg !119
  store i64 %call149, ptr %field150, align 8, !dbg !119
  %call151 = call i64 @List.new(), !dbg !119
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 38, !dbg !119
  store i64 %call151, ptr %field152, align 8, !dbg !119
  %call153 = call i64 @List.new(), !dbg !119
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 39, !dbg !119
  store i64 %call153, ptr %field154, align 8, !dbg !119
  %call155 = call i64 @List.new(), !dbg !119
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 40, !dbg !119
  store i64 %call155, ptr %field156, align 8, !dbg !119
  %call157 = call i64 @List.new(), !dbg !119
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 41, !dbg !119
  store i64 %call157, ptr %field158, align 8, !dbg !119
  %call159 = call i64 @List.new(), !dbg !119
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 42, !dbg !119
  store i64 %call159, ptr %field160, align 8, !dbg !119
  %call161 = call i64 @List.new(), !dbg !119
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 43, !dbg !119
  store i64 %call161, ptr %field162, align 8, !dbg !119
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 44, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field163, align 8, !dbg !119
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 45, !dbg !119
  store i64 0, ptr %field164, align 8, !dbg !119
  %call165 = call i64 @List.new(), !dbg !119
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 46, !dbg !119
  store i64 %call165, ptr %field166, align 8, !dbg !119
  %call167 = call i64 @List.new(), !dbg !119
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 47, !dbg !119
  store i64 %call167, ptr %field168, align 8, !dbg !119
  %call169 = call i64 @List.new(), !dbg !119
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 48, !dbg !119
  store i64 %call169, ptr %field170, align 8, !dbg !119
  %call171 = call i64 @List.new(), !dbg !119
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 49, !dbg !119
  store i64 %call171, ptr %field172, align 8, !dbg !119
  %call173 = call i64 @List.new(), !dbg !119
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 50, !dbg !119
  store i64 %call173, ptr %field174, align 8, !dbg !119
  %call175 = call i64 @List.new(), !dbg !119
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 51, !dbg !119
  store i64 %call175, ptr %field176, align 8, !dbg !119
  %call177 = call i64 @List.new(), !dbg !119
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 52, !dbg !119
  store i64 %call177, ptr %field178, align 8, !dbg !119
  %call179 = call i64 @List.new(), !dbg !119
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 53, !dbg !119
  store i64 %call179, ptr %field180, align 8, !dbg !119
  %call181 = call i64 @List.new(), !dbg !119
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 54, !dbg !119
  store i64 %call181, ptr %field182, align 8, !dbg !119
  %call183 = call i64 @List.new(), !dbg !119
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 55, !dbg !119
  store i64 %call183, ptr %field184, align 8, !dbg !119
  %call185 = call i64 @List.new(), !dbg !119
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 56, !dbg !119
  store i64 %call185, ptr %field186, align 8, !dbg !119
  %call187 = call i64 @List.new(), !dbg !119
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 57, !dbg !119
  store i64 %call187, ptr %field188, align 8, !dbg !119
  %call189 = call i64 @List.new(), !dbg !119
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 58, !dbg !119
  store i64 %call189, ptr %field190, align 8, !dbg !119
  %call191 = call i64 @List.new(), !dbg !119
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 59, !dbg !119
  store i64 %call191, ptr %field192, align 8, !dbg !119
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 60, !dbg !119
  store i64 %call71, ptr %field193, align 8, !dbg !119
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 61, !dbg !119
  store i64 %call73, ptr %field194, align 8, !dbg !119
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 62, !dbg !119
  store i64 %call74, ptr %field195, align 8, !dbg !119
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 63, !dbg !119
  store i64 0, ptr %field196, align 8, !dbg !119
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 64, !dbg !119
  store i64 1, ptr %field197, align 8, !dbg !119
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 65, !dbg !119
  store i64 0, ptr %field198, align 8, !dbg !119
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 66, !dbg !119
  store i64 %call78, ptr %field199, align 8, !dbg !119
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 67, !dbg !119
  store i64 %call79, ptr %field200, align 8, !dbg !119
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 68, !dbg !119
  store i64 %call80, ptr %field201, align 8, !dbg !119
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 69, !dbg !119
  store i64 %call81, ptr %field202, align 8, !dbg !119
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 70, !dbg !119
  store i64 0, ptr %field203, align 8, !dbg !119
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 71, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field204, align 8, !dbg !119
  %call205 = call i64 @List.new(), !dbg !119
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 72, !dbg !119
  store i64 %call205, ptr %field206, align 8, !dbg !119
  %call207 = call i64 @List.new(), !dbg !119
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 73, !dbg !119
  store i64 %call207, ptr %field208, align 8, !dbg !119
  %tflags209 = load i64, ptr %tflags, align 8, !dbg !119, !tbaa !11
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 74, !dbg !119
  store i64 %tflags209, ptr %field210, align 8, !dbg !119
  %call211 = call i64 @List.new(), !dbg !119
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 75, !dbg !119
  store i64 %call211, ptr %field212, align 8, !dbg !119
  %call213 = call i64 @List.new(), !dbg !119
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 76, !dbg !119
  store i64 %call213, ptr %field214, align 8, !dbg !119
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !119
  ret i64 %struct.i64, !dbg !119

then55:                                           ; preds = %else49
  %tflags58 = load i64, ptr %tflags, align 8, !dbg !120, !tbaa !11
  %add59 = add i64 %tflags58, 256, !dbg !120
  store i64 %add59, ptr %tflags, align 8, !dbg !120, !tbaa !11
  br label %merge57, !dbg !120

else56:                                           ; preds = %else49
  %triple60 = load i64, ptr %triple, align 8, !dbg !120, !tbaa !11
  %call61 = call i64 @codegen_str_ends_with(i64 %triple60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !120
  %cond62 = trunc i64 %call61 to i1, !dbg !120
  br i1 %cond62, label %then63, label %else64, !dbg !120

merge57:                                          ; preds = %merge65, %then55
  %ifval69 = phi i64 [ %add59, %then55 ], [ %ifval68, %merge65 ], !dbg !104
  br label %merge50, !dbg !104

then63:                                           ; preds = %else56
  %tflags66 = load i64, ptr %tflags, align 8, !dbg !104, !tbaa !11
  %add67 = add i64 %tflags66, 256, !dbg !104
  store i64 %add67, ptr %tflags, align 8, !dbg !104, !tbaa !11
  br label %merge65, !dbg !104

else64:                                           ; preds = %else56
  br label %merge65, !dbg !104

merge65:                                          ; preds = %else64, %then63
  %ifval68 = phi i64 [ %add67, %then63 ], [ 0, %else64 ], !dbg !104
  br label %merge57, !dbg !104
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @CodegenCtx.dispose(i64 %0) !dbg !121 {
entry:
  %self = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %self, align 8, !dbg !119
  %self1 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !119
  %enable_debug = load i64, ptr %field, align 8, !dbg !119
  %cond = trunc i64 %enable_debug to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !119
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 65, !dbg !119
  %di_finalized = load i64, ptr %field4, align 8, !dbg !119
  %not.cmp = icmp eq i64 %di_finalized, 0, !dbg !119
  %not = zext i1 %not.cmp to i64, !dbg !119
  %cond5 = trunc i64 %not to i1, !dbg !119
  br i1 %cond5, label %then6, label %else7, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else, %merge8
  %ifval17 = phi i64 [ %call16, %merge8 ], [ 0, %else ], !dbg !119
  %self18 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr19 = inttoptr i64 %self18 to ptr, !dbg !119
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !119
  %builder = load i64, ptr %field20, align 8, !dbg !119
  %call21 = call i64 @LLVMDisposeBuilder(i64 %builder), !dbg !119
  %self22 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr23 = inttoptr i64 %self22 to ptr, !dbg !119
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !119
  %module = load i64, ptr %field24, align 8, !dbg !119
  %call25 = call i64 @LLVMDisposeModule(i64 %module), !dbg !119
  %self26 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr27 = inttoptr i64 %self26 to ptr, !dbg !119
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !119
  %target_machine = load i64, ptr %field28, align 8, !dbg !119
  %ne = icmp ne i64 %target_machine, 0, !dbg !119
  %ne.i64 = zext i1 %ne to i64, !dbg !119
  %cond29 = trunc i64 %ne.i64 to i1, !dbg !119
  br i1 %cond29, label %then30, label %else31, !dbg !119

then6:                                            ; preds = %then
  %self9 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !119
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 60, !dbg !119
  %di_builder = load i64, ptr %field11, align 8, !dbg !119
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !119
  br label %merge8, !dbg !119

else7:                                            ; preds = %then
  br label %merge8, !dbg !119

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ %call, %then6 ], [ 0, %else7 ], !dbg !119
  %self12 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr13 = inttoptr i64 %self12 to ptr, !dbg !119
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 60, !dbg !119
  %di_builder15 = load i64, ptr %field14, align 8, !dbg !119
  %call16 = call i64 @vela_di_dispose(i64 %di_builder15), !dbg !119
  br label %merge, !dbg !119

then30:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !119
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !119
  %target_machine36 = load i64, ptr %field35, align 8, !dbg !119
  %call37 = call i64 @dispose_target_machine(i64 %target_machine36), !dbg !119
  br label %merge32, !dbg !119

else31:                                           ; preds = %merge
  br label %merge32, !dbg !119

merge32:                                          ; preds = %else31, %then30
  %ifval38 = phi i64 [ %call37, %then30 ], [ 0, %else31 ], !dbg !119
  %self39 = load i64, ptr %self, align 8, !dbg !119, !tbaa !11
  %s.ptr40 = inttoptr i64 %self39 to ptr, !dbg !119
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !119
  %llvm_ctx = load i64, ptr %field41, align 8, !dbg !119
  %call42 = call i64 @LLVMContextDispose(i64 %llvm_ctx), !dbg !119
  ret i64 %call42, !dbg !119
}

define i64 @CodegenCtx.get_module(i64 %0) !dbg !122 {
entry:
  %self = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %self, align 8, !dbg !119
  %self1 = load i64, ptr %self, align 8, !dbg !123, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !123
  %module = load i64, ptr %field, align 8, !dbg !123
  ret i64 %module, !dbg !123
}

define i64 @CodegenCtx.get_target_machine(i64 %0) !dbg !124 {
entry:
  %self = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %self, align 8, !dbg !123
  %self1 = load i64, ptr %self, align 8, !dbg !125, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !125
  %target_machine = load i64, ptr %field, align 8, !dbg !125
  ret i64 %target_machine, !dbg !125
}

define i64 @CodegenCtx.get_context(i64 %0) !dbg !126 {
entry:
  %self = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %self, align 8, !dbg !125
  %self1 = load i64, ptr %self, align 8, !dbg !127, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %llvm_ctx = load i64, ptr %field, align 8, !dbg !127
  ret i64 %llvm_ctx, !dbg !127
}

define i64 @CodegenCtx.get_builder(i64 %0) !dbg !128 {
entry:
  %self = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %self, align 8, !dbg !127
  %self1 = load i64, ptr %self, align 8, !dbg !129, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !129
  %builder = load i64, ptr %field, align 8, !dbg !129
  ret i64 %builder, !dbg !129
}

define i64 @CodegenCtx.get_ptr_bits(i64 %0) !dbg !130 {
entry:
  %self = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %self, align 8, !dbg !129
  %self1 = load i64, ptr %self, align 8, !dbg !131, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !131
  %target_flags = load i64, ptr %field, align 8, !dbg !131
  %rem = srem i64 %target_flags, 256, !dbg !131
  ret i64 %rem, !dbg !131
}

define i64 @CodegenCtx.get_ty_size(i64 %0) !dbg !132 {
entry:
  %self = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %self, align 8, !dbg !131
  %self1 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !135
  %target_flags = load i64, ptr %field, align 8, !dbg !135
  %rem = srem i64 %target_flags, 256, !dbg !135
  %bits = alloca i64, align 8, !dbg !135
  store i64 %rem, ptr %bits, align 8, !dbg !135
    #dbg_declare(ptr %bits, !134, !DIExpression(), !136)
  %eq = icmp eq i64 %rem, 16, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !137, !tbaa !11
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !137
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 8, !dbg !137
  %ty_i16 = load i64, ptr %field4, align 8, !dbg !137
  ret i64 %ty_i16, !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %eq5 = icmp eq i64 %rem, 32, !dbg !137
  %eq.i646 = zext i1 %eq5 to i64, !dbg !137
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !137
  br i1 %cond7, label %then8, label %else9, !dbg !137

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !138, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !138
  %ty_i32 = load i64, ptr %field13, align 8, !dbg !138
  ret i64 %ty_i32, !dbg !138

else9:                                            ; preds = %merge
  br label %merge10, !dbg !138

merge10:                                          ; preds = %else9
  %self14 = load i64, ptr %self, align 8, !dbg !139, !tbaa !11
  %s.ptr15 = inttoptr i64 %self14 to ptr, !dbg !139
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 10, !dbg !139
  %ty_i64 = load i64, ptr %field16, align 8, !dbg !139
  ret i64 %ty_i64, !dbg !139
}

define i64 @CodegenCtx.get_is_bare_metal(i64 %0) !dbg !140 {
entry:
  %self = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %self, align 8, !dbg !139
  %self1 = load i64, ptr %self, align 8, !dbg !141, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !141
  %target_flags = load i64, ptr %field, align 8, !dbg !141
  %gt = icmp sgt i64 %target_flags, 255, !dbg !141
  %gt.i64 = zext i1 %gt to i64, !dbg !141
  ret i64 %gt.i64, !dbg !141
}

define i64 @CodegenCtx.get_is_avr(i64 %0) !dbg !142 {
entry:
  %self = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %self, align 8, !dbg !141
  %self1 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !143
  %target_triple = load i64, ptr %field, align 8, !dbg !143
  %call = call i64 @target_starts_with_prefix(i64 %target_triple, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !143
  ret i64 %call, !dbg !143
}

define i64 @CodegenCtx.print_ir(i64 %0) !dbg !144 {
entry:
  %self = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %self, align 8, !dbg !143
  %self1 = load i64, ptr %self, align 8, !dbg !145, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !145
  %module = load i64, ptr %field, align 8, !dbg !145
  %call = call i64 @LLVMPrintModuleToString(i64 %module), !dbg !145
  ret i64 %call, !dbg !145
}

define i64 @CodegenCtx.verify(i64 %0) !dbg !146 {
entry:
  %self = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %self, align 8, !dbg !145
  %self1 = load i64, ptr %self, align 8, !dbg !149, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !149
  %module = load i64, ptr %field, align 8, !dbg !149
  %call = call i64 @LLVMVerifyModule(i64 %module, i64 2, i64 0), !dbg !149
  %result = alloca i64, align 8, !dbg !149
  store i64 %call, ptr %result, align 8, !dbg !149
    #dbg_declare(ptr %result, !148, !DIExpression(), !150)
  %eq = icmp eq i64 %call, 0, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  ret i64 %eq.i64, !dbg !151
}

define i64 @CodegenCtx.register_fn_ret_type(i64 %0, i64 %1, i64 %2) !dbg !152 {
entry:
  %self = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %self, align 8, !dbg !151
  %name = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %name, align 8, !dbg !151
  %ret_type = alloca i64, align 8, !dbg !151
  store i64 %2, ptr %ret_type, align 8, !dbg !151
  %self1 = load i64, ptr %self, align 8, !dbg !151, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 48, !dbg !151
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !151
  %name2 = load i64, ptr %name, align 8, !dbg !151, !tbaa !11
  %call = call i64 @List.push(i64 %fn_ret_names, i64 %name2), !dbg !151
  %self3 = load i64, ptr %self, align 8, !dbg !151, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !151
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 49, !dbg !151
  %fn_ret_types = load i64, ptr %field5, align 8, !dbg !151
  %ret_type6 = load i64, ptr %ret_type, align 8, !dbg !151, !tbaa !11
  %call7 = call i64 @List.push(i64 %fn_ret_types, i64 %ret_type6), !dbg !151
  %self8 = load i64, ptr %self, align 8, !dbg !151, !tbaa !11
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !151
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 50, !dbg !151
  %fn_ret_list_elem_types = load i64, ptr %field10, align 8, !dbg !151
  %call11 = call i64 @List.push(i64 %fn_ret_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !151
  ret i64 %call11, !dbg !151
}

declare i64 @List.push(i64, i64)

define i64 @CodegenCtx.lookup_fn_ret_type(i64 %0, i64 %1) !dbg !153 {
entry:
  %self = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %self, align 8, !dbg !151
  %name = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %name, align 8, !dbg !151
  %i = alloca i64, align 8, !dbg !156
  %self1 = load i64, ptr %self, align 8, !dbg !156, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 48, !dbg !156
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !156
  %call = call i64 @List.len(i64 %fn_ret_names), !dbg !156
  store i64 %call, ptr %i, align 8, !dbg !156, !tbaa !11
    #dbg_declare(ptr %i, !155, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !158, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !158
  %gt.i64 = zext i1 %gt to i64, !dbg !158
  %cond = trunc i64 %gt.i64 to i1, !dbg !158
  br i1 %cond, label %while.body, label %while.end, !dbg !158

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !159, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !159
  store i64 %sub, ptr %i, align 8, !dbg !159, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !159, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !159
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 48, !dbg !159
  %fn_ret_names7 = load i64, ptr %field6, align 8, !dbg !159
  %i8 = load i64, ptr %i, align 8, !dbg !159, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %fn_ret_names7, i64 %i8), !dbg !159
  %name9 = load i64, ptr %name, align 8, !dbg !159, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !159
  %cond10 = trunc i64 %streq to i1, !dbg !159
  br i1 %cond10, label %then, label %else, !dbg !159

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !160

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !161, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !161
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 49, !dbg !161
  %fn_ret_types = load i64, ptr %field13, align 8, !dbg !161
  %i14 = load i64, ptr %i, align 8, !dbg !161, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %fn_ret_types, i64 %i14), !dbg !161
  ret i64 %tget15, !dbg !161

else:                                             ; preds = %while.body
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  br label %while.cond, !dbg !161
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @CodegenCtx.register_trait_method(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !162 {
entry:
  %self = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %self, align 8, !dbg !160
  %trait_name = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %trait_name, align 8, !dbg !160
  %method_name = alloca i64, align 8, !dbg !160
  store i64 %2, ptr %method_name, align 8, !dbg !160
  %param_count = alloca i64, align 8, !dbg !160
  store i64 %3, ptr %param_count, align 8, !dbg !160
  %self1 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 53, !dbg !160
  %trait_type_names = load i64, ptr %field, align 8, !dbg !160
  %trait_name2 = load i64, ptr %trait_name, align 8, !dbg !160, !tbaa !11
  %call = call i64 @List.push(i64 %trait_type_names, i64 %trait_name2), !dbg !160
  %self3 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !160
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 54, !dbg !160
  %trait_method_names = load i64, ptr %field5, align 8, !dbg !160
  %method_name6 = load i64, ptr %method_name, align 8, !dbg !160, !tbaa !11
  %call7 = call i64 @List.push(i64 %trait_method_names, i64 %method_name6), !dbg !160
  %self8 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !160
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 55, !dbg !160
  %trait_method_counts = load i64, ptr %field10, align 8, !dbg !160
  %param_count11 = load i64, ptr %param_count, align 8, !dbg !160, !tbaa !11
  %call12 = call i64 @List.push(i64 %trait_method_counts, i64 %param_count11), !dbg !160
  ret i64 %call12, !dbg !160
}

define i64 @CodegenCtx.lookup_trait_method_count(i64 %0, i64 %1) !dbg !163 {
entry:
  %self = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %self, align 8, !dbg !160
  %trait_name = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %trait_name, align 8, !dbg !160
  %count = alloca i64, align 8, !dbg !167
  store i64 0, ptr %count, align 8, !dbg !167, !tbaa !11
    #dbg_declare(ptr %count, !165, !DIExpression(), !168)
  %i = alloca i64, align 8, !dbg !169
  %self1 = load i64, ptr %self, align 8, !dbg !169, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !169
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 53, !dbg !169
  %trait_type_names = load i64, ptr %field, align 8, !dbg !169
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !169
  store i64 %call, ptr %i, align 8, !dbg !169, !tbaa !11
    #dbg_declare(ptr %i, !166, !DIExpression(), !170)
  br label %while.cond, !dbg !171

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !171, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !171
  %gt.i64 = zext i1 %gt to i64, !dbg !171
  %cond = trunc i64 %gt.i64 to i1, !dbg !171
  br i1 %cond, label %while.body, label %while.end, !dbg !171

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !172, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !172
  store i64 %sub, ptr %i, align 8, !dbg !172, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !172, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !172
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 53, !dbg !172
  %trait_type_names7 = load i64, ptr %field6, align 8, !dbg !172
  %i8 = load i64, ptr %i, align 8, !dbg !172, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %trait_type_names7, i64 %i8), !dbg !172
  %trait_name9 = load i64, ptr %trait_name, align 8, !dbg !172, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %trait_name9), !dbg !172
  %cond10 = trunc i64 %streq to i1, !dbg !172
  br i1 %cond10, label %then, label %else, !dbg !172

while.end:                                        ; preds = %while.cond
  %count12 = load i64, ptr %count, align 8, !dbg !173, !tbaa !11
  ret i64 %count12, !dbg !173

then:                                             ; preds = %while.body
  %count11 = load i64, ptr %count, align 8, !dbg !174, !tbaa !11
  %add = add i64 %count11, 1, !dbg !174
  store i64 %add, ptr %count, align 8, !dbg !174, !tbaa !11
  br label %merge, !dbg !174

else:                                             ; preds = %while.body
  br label %merge, !dbg !174

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !174
  br label %while.cond, !dbg !174
}

define i64 @CodegenCtx.has_trait_method(i64 %0, i64 %1, i64 %2) !dbg !175 {
entry:
  %self = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %self, align 8, !dbg !173
  %trait_name = alloca i64, align 8, !dbg !173
  store i64 %1, ptr %trait_name, align 8, !dbg !173
  %method_name = alloca i64, align 8, !dbg !173
  store i64 %2, ptr %method_name, align 8, !dbg !173
  %i = alloca i64, align 8, !dbg !178
  %self1 = load i64, ptr %self, align 8, !dbg !178, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 53, !dbg !178
  %trait_type_names = load i64, ptr %field, align 8, !dbg !178
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !178
  store i64 %call, ptr %i, align 8, !dbg !178, !tbaa !11
    #dbg_declare(ptr %i, !177, !DIExpression(), !179)
  br label %while.cond, !dbg !180

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !180, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !180
  %gt.i64 = zext i1 %gt to i64, !dbg !180
  %cond = trunc i64 %gt.i64 to i1, !dbg !180
  br i1 %cond, label %while.body, label %while.end, !dbg !180

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !181, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !181
  store i64 %sub, ptr %i, align 8, !dbg !181, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !181, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !181
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 53, !dbg !181
  %trait_type_names7 = load i64, ptr %field6, align 8, !dbg !181
  %i8 = load i64, ptr %i, align 8, !dbg !181, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %trait_type_names7, i64 %i8), !dbg !181
  %trait_name9 = load i64, ptr %trait_name, align 8, !dbg !181, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %trait_name9), !dbg !181
  %and.l = trunc i64 %streq to i1, !dbg !181
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !181

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !182

and.rhs:                                          ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !181, !tbaa !11
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !181
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 54, !dbg !181
  %trait_method_names = load i64, ptr %field12, align 8, !dbg !181
  %i13 = load i64, ptr %i, align 8, !dbg !181, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %trait_method_names, i64 %i13), !dbg !181
  %method_name15 = load i64, ptr %method_name, align 8, !dbg !181, !tbaa !11
  %streq16 = call i64 @str_eq(i64 %tget14, i64 %method_name15), !dbg !181
  %and.r = trunc i64 %streq16 to i1, !dbg !181
  br label %and.merge, !dbg !181

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq16, %and.rhs ], !dbg !181
  %cond17 = trunc i64 %and to i1, !dbg !181
  br i1 %cond17, label %then, label %else, !dbg !181

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !183

else:                                             ; preds = %and.merge
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  br label %while.cond, !dbg !183
}

define i64 @CodegenCtx.resolve_type_name(i64 %0, i64 %1) !dbg !184 {
entry:
  %self = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %self, align 8, !dbg !182
  %name = alloca i64, align 8, !dbg !182
  store i64 %1, ptr %name, align 8, !dbg !182
  %name1 = load i64, ptr %name, align 8, !dbg !182, !tbaa !11
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !182
  %cond = trunc i64 %streq to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !185, !tbaa !11
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !185
  %ty_void = load i64, ptr %field, align 8, !dbg !185
  ret i64 %ty_void, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %name3 = load i64, ptr %name, align 8, !dbg !185, !tbaa !11
  %streq4 = call i64 @str_eq(i64 %name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !185
  %cond5 = trunc i64 %streq4 to i1, !dbg !185
  br i1 %cond5, label %then6, label %else7, !dbg !185

then6:                                            ; preds = %merge
  %self9 = load i64, ptr %self, align 8, !dbg !186, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !186
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !186
  %ty_i1 = load i64, ptr %field11, align 8, !dbg !186
  ret i64 %ty_i1, !dbg !186

else7:                                            ; preds = %merge
  br label %merge8, !dbg !186

merge8:                                           ; preds = %else7
  %name12 = load i64, ptr %name, align 8, !dbg !186, !tbaa !11
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !186
  %cond14 = trunc i64 %streq13 to i1, !dbg !186
  br i1 %cond14, label %then15, label %else16, !dbg !186

then15:                                           ; preds = %merge8
  %self18 = load i64, ptr %self, align 8, !dbg !187, !tbaa !11
  %s.ptr19 = inttoptr i64 %self18 to ptr, !dbg !187
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !187
  %ty_i8 = load i64, ptr %field20, align 8, !dbg !187
  ret i64 %ty_i8, !dbg !187

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !187

merge17:                                          ; preds = %else16
  %name21 = load i64, ptr %name, align 8, !dbg !187, !tbaa !11
  %streq22 = call i64 @str_eq(i64 %name21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !187
  %cond23 = trunc i64 %streq22 to i1, !dbg !187
  br i1 %cond23, label %then24, label %else25, !dbg !187

then24:                                           ; preds = %merge17
  %self27 = load i64, ptr %self, align 8, !dbg !188, !tbaa !11
  %s.ptr28 = inttoptr i64 %self27 to ptr, !dbg !188
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 7, !dbg !188
  %ty_i830 = load i64, ptr %field29, align 8, !dbg !188
  ret i64 %ty_i830, !dbg !188

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !188

merge26:                                          ; preds = %else25
  %name31 = load i64, ptr %name, align 8, !dbg !188, !tbaa !11
  %streq32 = call i64 @str_eq(i64 %name31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !188
  %cond33 = trunc i64 %streq32 to i1, !dbg !188
  br i1 %cond33, label %then34, label %else35, !dbg !188

then34:                                           ; preds = %merge26
  %self37 = load i64, ptr %self, align 8, !dbg !189, !tbaa !11
  %s.ptr38 = inttoptr i64 %self37 to ptr, !dbg !189
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 8, !dbg !189
  %ty_i16 = load i64, ptr %field39, align 8, !dbg !189
  ret i64 %ty_i16, !dbg !189

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !189

merge36:                                          ; preds = %else35
  %name40 = load i64, ptr %name, align 8, !dbg !189, !tbaa !11
  %streq41 = call i64 @str_eq(i64 %name40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !189
  %cond42 = trunc i64 %streq41 to i1, !dbg !189
  br i1 %cond42, label %then43, label %else44, !dbg !189

then43:                                           ; preds = %merge36
  %self46 = load i64, ptr %self, align 8, !dbg !190, !tbaa !11
  %s.ptr47 = inttoptr i64 %self46 to ptr, !dbg !190
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 8, !dbg !190
  %ty_i1649 = load i64, ptr %field48, align 8, !dbg !190
  ret i64 %ty_i1649, !dbg !190

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !190

merge45:                                          ; preds = %else44
  %name50 = load i64, ptr %name, align 8, !dbg !190, !tbaa !11
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !190
  %cond52 = trunc i64 %streq51 to i1, !dbg !190
  br i1 %cond52, label %then53, label %else54, !dbg !190

then53:                                           ; preds = %merge45
  %self56 = load i64, ptr %self, align 8, !dbg !191, !tbaa !11
  %s.ptr57 = inttoptr i64 %self56 to ptr, !dbg !191
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 9, !dbg !191
  %ty_i32 = load i64, ptr %field58, align 8, !dbg !191
  ret i64 %ty_i32, !dbg !191

else54:                                           ; preds = %merge45
  br label %merge55, !dbg !191

merge55:                                          ; preds = %else54
  %name59 = load i64, ptr %name, align 8, !dbg !191, !tbaa !11
  %streq60 = call i64 @str_eq(i64 %name59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !191
  %cond61 = trunc i64 %streq60 to i1, !dbg !191
  br i1 %cond61, label %then62, label %else63, !dbg !191

then62:                                           ; preds = %merge55
  %self65 = load i64, ptr %self, align 8, !dbg !192, !tbaa !11
  %s.ptr66 = inttoptr i64 %self65 to ptr, !dbg !192
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 9, !dbg !192
  %ty_i3268 = load i64, ptr %field67, align 8, !dbg !192
  ret i64 %ty_i3268, !dbg !192

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !192

merge64:                                          ; preds = %else63
  %name69 = load i64, ptr %name, align 8, !dbg !192, !tbaa !11
  %streq70 = call i64 @str_eq(i64 %name69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !192
  %cond71 = trunc i64 %streq70 to i1, !dbg !192
  br i1 %cond71, label %then72, label %else73, !dbg !192

then72:                                           ; preds = %merge64
  %self75 = load i64, ptr %self, align 8, !dbg !193, !tbaa !11
  %s.ptr76 = inttoptr i64 %self75 to ptr, !dbg !193
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 10, !dbg !193
  %ty_i64 = load i64, ptr %field77, align 8, !dbg !193
  ret i64 %ty_i64, !dbg !193

else73:                                           ; preds = %merge64
  br label %merge74, !dbg !193

merge74:                                          ; preds = %else73
  %name78 = load i64, ptr %name, align 8, !dbg !193, !tbaa !11
  %streq79 = call i64 @str_eq(i64 %name78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !193
  %cond80 = trunc i64 %streq79 to i1, !dbg !193
  br i1 %cond80, label %then81, label %else82, !dbg !193

then81:                                           ; preds = %merge74
  %self84 = load i64, ptr %self, align 8, !dbg !194, !tbaa !11
  %s.ptr85 = inttoptr i64 %self84 to ptr, !dbg !194
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 10, !dbg !194
  %ty_i6487 = load i64, ptr %field86, align 8, !dbg !194
  ret i64 %ty_i6487, !dbg !194

else82:                                           ; preds = %merge74
  br label %merge83, !dbg !194

merge83:                                          ; preds = %else82
  %name88 = load i64, ptr %name, align 8, !dbg !194, !tbaa !11
  %streq89 = call i64 @str_eq(i64 %name88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !194
  %cond90 = trunc i64 %streq89 to i1, !dbg !194
  br i1 %cond90, label %then91, label %else92, !dbg !194

then91:                                           ; preds = %merge83
  %self94 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call = call i64 @CodegenCtx.get_ty_size(i64 %self94), !dbg !195
  ret i64 %call, !dbg !195

else92:                                           ; preds = %merge83
  br label %merge93, !dbg !195

merge93:                                          ; preds = %else92
  %name95 = load i64, ptr %name, align 8, !dbg !195, !tbaa !11
  %streq96 = call i64 @str_eq(i64 %name95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !195
  %cond97 = trunc i64 %streq96 to i1, !dbg !195
  br i1 %cond97, label %then98, label %else99, !dbg !195

then98:                                           ; preds = %merge93
  %self101 = load i64, ptr %self, align 8, !dbg !196, !tbaa !11
  %call102 = call i64 @CodegenCtx.get_ty_size(i64 %self101), !dbg !196
  ret i64 %call102, !dbg !196

else99:                                           ; preds = %merge93
  br label %merge100, !dbg !196

merge100:                                         ; preds = %else99
  %name103 = load i64, ptr %name, align 8, !dbg !196, !tbaa !11
  %streq104 = call i64 @str_eq(i64 %name103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !196
  %cond105 = trunc i64 %streq104 to i1, !dbg !196
  br i1 %cond105, label %then106, label %else107, !dbg !196

then106:                                          ; preds = %merge100
  %self109 = load i64, ptr %self, align 8, !dbg !197, !tbaa !11
  %s.ptr110 = inttoptr i64 %self109 to ptr, !dbg !197
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 11, !dbg !197
  %ty_f32 = load i64, ptr %field111, align 8, !dbg !197
  ret i64 %ty_f32, !dbg !197

else107:                                          ; preds = %merge100
  br label %merge108, !dbg !197

merge108:                                         ; preds = %else107
  %name112 = load i64, ptr %name, align 8, !dbg !197, !tbaa !11
  %streq113 = call i64 @str_eq(i64 %name112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !197
  %cond114 = trunc i64 %streq113 to i1, !dbg !197
  br i1 %cond114, label %then115, label %else116, !dbg !197

then115:                                          ; preds = %merge108
  %self118 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %s.ptr119 = inttoptr i64 %self118 to ptr, !dbg !198
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 12, !dbg !198
  %ty_f64 = load i64, ptr %field120, align 8, !dbg !198
  ret i64 %ty_f64, !dbg !198

else116:                                          ; preds = %merge108
  br label %merge117, !dbg !198

merge117:                                         ; preds = %else116
  %name121 = load i64, ptr %name, align 8, !dbg !198, !tbaa !11
  %streq122 = call i64 @str_eq(i64 %name121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !198
  %cond123 = trunc i64 %streq122 to i1, !dbg !198
  br i1 %cond123, label %then124, label %else125, !dbg !198

then124:                                          ; preds = %merge117
  %self127 = load i64, ptr %self, align 8, !dbg !199, !tbaa !11
  %call128 = call i64 @CodegenCtx.get_ty_size(i64 %self127), !dbg !199
  ret i64 %call128, !dbg !199

else125:                                          ; preds = %merge117
  br label %merge126, !dbg !199

merge126:                                         ; preds = %else125
  %name129 = load i64, ptr %name, align 8, !dbg !199, !tbaa !11
  %streq130 = call i64 @str_eq(i64 %name129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !199
  %cond131 = trunc i64 %streq130 to i1, !dbg !199
  br i1 %cond131, label %then132, label %else133, !dbg !199

then132:                                          ; preds = %merge126
  %self135 = load i64, ptr %self, align 8, !dbg !200, !tbaa !11
  %s.ptr136 = inttoptr i64 %self135 to ptr, !dbg !200
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 7, !dbg !200
  %ty_i8138 = load i64, ptr %field137, align 8, !dbg !200
  ret i64 %ty_i8138, !dbg !200

else133:                                          ; preds = %merge126
  br label %merge134, !dbg !200

merge134:                                         ; preds = %else133
  %self139 = load i64, ptr %self, align 8, !dbg !201, !tbaa !11
  %call140 = call i64 @CodegenCtx.get_ty_size(i64 %self139), !dbg !201
  ret i64 %call140, !dbg !201
}

define i64 @CodegenCtx.resolve_type_expr(i64 %0, i64 %1) !dbg !202 {
entry:
  %self = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %self, align 8, !dbg !201
  %te = alloca i64, align 8, !dbg !201
  store i64 %1, ptr %te, align 8, !dbg !201
  %te1 = load i64, ptr %te, align 8, !dbg !201, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !201
  store i64 0, ptr %match.res, align 8, !dbg !201
  %tag = and i64 %te1, 255, !dbg !201
  %match.cmp = icmp eq i64 %tag, 0, !dbg !201
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !201

match.end:                                        ; preds = %match.next44
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  %self52 = load i64, ptr %self, align 8, !dbg !204, !tbaa !11
  %call53 = call i64 @CodegenCtx.get_ty_size(i64 %self52), !dbg !204
  ret i64 %call53, !dbg !204

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !201
  %self2 = load i64, ptr %self, align 8, !dbg !205, !tbaa !11
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !205
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !205
  %name = load i64, ptr %field, align 8, !dbg !205
  %call = call i64 @CodegenCtx.resolve_type_name(i64 %self2, i64 %name), !dbg !205
  ret i64 %call, !dbg !205

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 2, !dbg !205
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !205

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %te1, 8, !dbg !205
  %self7 = load i64, ptr %self, align 8, !dbg !206, !tbaa !11
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !206
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 13, !dbg !206
  %ty_ptr = load i64, ptr %field9, align 8, !dbg !206
  ret i64 %ty_ptr, !dbg !206

match.next5:                                      ; preds = %match.next
  %match.cmp11 = icmp eq i64 %tag, 3, !dbg !206
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !206

match.arm10:                                      ; preds = %match.next5
  %payload13 = ashr i64 %te1, 8, !dbg !206
  %self14 = load i64, ptr %self, align 8, !dbg !207, !tbaa !11
  %s.ptr15 = inttoptr i64 %self14 to ptr, !dbg !207
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 13, !dbg !207
  %ty_ptr17 = load i64, ptr %field16, align 8, !dbg !207
  ret i64 %ty_ptr17, !dbg !207

match.next12:                                     ; preds = %match.next5
  %match.cmp19 = icmp eq i64 %tag, 4, !dbg !207
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !207

match.arm18:                                      ; preds = %match.next12
  %payload21 = ashr i64 %te1, 8, !dbg !207
  %self22 = load i64, ptr %self, align 8, !dbg !208, !tbaa !11
  %s.ptr23 = inttoptr i64 %self22 to ptr, !dbg !208
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 13, !dbg !208
  %ty_ptr25 = load i64, ptr %field24, align 8, !dbg !208
  ret i64 %ty_ptr25, !dbg !208

match.next20:                                     ; preds = %match.next12
  %match.cmp27 = icmp eq i64 %tag, 5, !dbg !208
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !208

match.arm26:                                      ; preds = %match.next20
  %payload29 = ashr i64 %te1, 8, !dbg !208
  %self30 = load i64, ptr %self, align 8, !dbg !209, !tbaa !11
  %s.ptr31 = inttoptr i64 %self30 to ptr, !dbg !209
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 13, !dbg !209
  %ty_ptr33 = load i64, ptr %field32, align 8, !dbg !209
  ret i64 %ty_ptr33, !dbg !209

match.next28:                                     ; preds = %match.next20
  %match.cmp35 = icmp eq i64 %tag, 6, !dbg !209
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !209

match.arm34:                                      ; preds = %match.next28
  %payload37 = ashr i64 %te1, 8, !dbg !209
  %self38 = load i64, ptr %self, align 8, !dbg !210, !tbaa !11
  %s.ptr39 = inttoptr i64 %self38 to ptr, !dbg !210
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 13, !dbg !210
  %ty_ptr41 = load i64, ptr %field40, align 8, !dbg !210
  ret i64 %ty_ptr41, !dbg !210

match.next36:                                     ; preds = %match.next28
  %match.cmp43 = icmp eq i64 %tag, 1, !dbg !210
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !210

match.arm42:                                      ; preds = %match.next36
  %payload45 = ashr i64 %te1, 8, !dbg !210
  %self46 = load i64, ptr %self, align 8, !dbg !211, !tbaa !11
  %call47 = call i64 @CodegenCtx.get_ty_size(i64 %self46), !dbg !211
  ret i64 %call47, !dbg !211

match.next44:                                     ; preds = %match.next36
  %match.cmp49 = icmp eq i64 %tag, 7, !dbg !211
  br i1 %match.cmp49, label %match.arm48, label %match.end, !dbg !211

match.arm48:                                      ; preds = %match.next44
  %self50 = load i64, ptr %self, align 8, !dbg !203, !tbaa !11
  %call51 = call i64 @CodegenCtx.get_ty_size(i64 %self50), !dbg !203
  ret i64 %call51, !dbg !203
}

define i64 @CodegenCtx.error(i64 %0, i64 %1) !dbg !212 {
entry:
  %self = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %self, align 8, !dbg !204
  %msg = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %msg, align 8, !dbg !204
  %msg1 = load i64, ptr %msg, align 8, !dbg !204, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %msg1), !dbg !204
  %call = call i64 @eprintln(i64 %concat), !dbg !204
  %self2 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 45, !dbg !213
  %errors = load i64, ptr %field, align 8, !dbg !213
  %add = add i64 %errors, 1, !dbg !213
  %self3 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !213
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 45, !dbg !213
  store i64 %add, ptr %field5, align 8, !dbg !213
  ret i64 %add, !dbg !213
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @CodegenCtx.register_enum_tag(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !214 {
entry:
  %self = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %self, align 8, !dbg !213
  %type_name = alloca i64, align 8, !dbg !213
  store i64 %1, ptr %type_name, align 8, !dbg !213
  %variant_name = alloca i64, align 8, !dbg !213
  store i64 %2, ptr %variant_name, align 8, !dbg !213
  %tag = alloca i64, align 8, !dbg !213
  store i64 %3, ptr %tag, align 8, !dbg !213
  %payload_type = alloca i64, align 8, !dbg !213
  store i64 %4, ptr %payload_type, align 8, !dbg !213
  %self1 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !213
  %enum_type_names = load i64, ptr %field, align 8, !dbg !213
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !213, !tbaa !11
  %call = call i64 @List.push(i64 %enum_type_names, i64 %type_name2), !dbg !213
  %self3 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !213
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 24, !dbg !213
  %enum_variant_names = load i64, ptr %field5, align 8, !dbg !213
  %variant_name6 = load i64, ptr %variant_name, align 8, !dbg !213, !tbaa !11
  %call7 = call i64 @List.push(i64 %enum_variant_names, i64 %variant_name6), !dbg !213
  %self8 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !213
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 25, !dbg !213
  %enum_tag_values = load i64, ptr %field10, align 8, !dbg !213
  %tag11 = load i64, ptr %tag, align 8, !dbg !213, !tbaa !11
  %call12 = call i64 @List.push(i64 %enum_tag_values, i64 %tag11), !dbg !213
  %self13 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !213
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 26, !dbg !213
  %enum_payload_types = load i64, ptr %field15, align 8, !dbg !213
  %payload_type16 = load i64, ptr %payload_type, align 8, !dbg !213, !tbaa !11
  %call17 = call i64 @List.push(i64 %enum_payload_types, i64 %payload_type16), !dbg !213
  ret i64 %call17, !dbg !213
}

define i64 @CodegenCtx.register_enum_payload(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !215 {
entry:
  %self = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %self, align 8, !dbg !213
  %type_name = alloca i64, align 8, !dbg !213
  store i64 %1, ptr %type_name, align 8, !dbg !213
  %variant_name = alloca i64, align 8, !dbg !213
  store i64 %2, ptr %variant_name, align 8, !dbg !213
  %payload_type = alloca i64, align 8, !dbg !213
  store i64 %3, ptr %payload_type, align 8, !dbg !213
  %self1 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !213
  %enum_type_names = load i64, ptr %field, align 8, !dbg !213
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !213, !tbaa !11
  %call = call i64 @List.push(i64 %enum_type_names, i64 %type_name2), !dbg !213
  %self3 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !213
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 24, !dbg !213
  %enum_variant_names = load i64, ptr %field5, align 8, !dbg !213
  %variant_name6 = load i64, ptr %variant_name, align 8, !dbg !213, !tbaa !11
  %call7 = call i64 @List.push(i64 %enum_variant_names, i64 %variant_name6), !dbg !213
  %self8 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !213
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 25, !dbg !213
  %enum_tag_values = load i64, ptr %field10, align 8, !dbg !213
  %call11 = call i64 @List.push(i64 %enum_tag_values, i64 -1), !dbg !213
  %self12 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr13 = inttoptr i64 %self12 to ptr, !dbg !213
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !213
  %enum_payload_types = load i64, ptr %field14, align 8, !dbg !213
  %payload_type15 = load i64, ptr %payload_type, align 8, !dbg !213, !tbaa !11
  %call16 = call i64 @List.push(i64 %enum_payload_types, i64 %payload_type15), !dbg !213
  ret i64 %call16, !dbg !213
}

define i64 @CodegenCtx.lookup_enum_tag(i64 %0, i64 %1, i64 %2) !dbg !216 {
entry:
  %self = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %self, align 8, !dbg !213
  %type_name = alloca i64, align 8, !dbg !213
  store i64 %1, ptr %type_name, align 8, !dbg !213
  %variant_name = alloca i64, align 8, !dbg !213
  store i64 %2, ptr %variant_name, align 8, !dbg !213
  %i = alloca i64, align 8, !dbg !219
  %self1 = load i64, ptr %self, align 8, !dbg !219, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !219
  %enum_tag_values = load i64, ptr %field, align 8, !dbg !219
  %call = call i64 @List.len(i64 %enum_tag_values), !dbg !219
  store i64 %call, ptr %i, align 8, !dbg !219, !tbaa !11
    #dbg_declare(ptr %i, !218, !DIExpression(), !220)
  br label %while.cond, !dbg !221

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !221, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !221
  %gt.i64 = zext i1 %gt to i64, !dbg !221
  %cond = trunc i64 %gt.i64 to i1, !dbg !221
  br i1 %cond, label %while.body, label %while.end, !dbg !221

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !222, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !222
  store i64 %sub, ptr %i, align 8, !dbg !222, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !222, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !222
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 23, !dbg !222
  %enum_type_names = load i64, ptr %field6, align 8, !dbg !222
  %i7 = load i64, ptr %i, align 8, !dbg !222, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %enum_type_names, i64 %i7), !dbg !222
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !222, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %type_name8), !dbg !222
  %and.l = trunc i64 %streq to i1, !dbg !222
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !222

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !223

and.rhs:                                          ; preds = %while.body
  %self9 = load i64, ptr %self, align 8, !dbg !222, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !222
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 24, !dbg !222
  %enum_variant_names = load i64, ptr %field11, align 8, !dbg !222
  %i12 = load i64, ptr %i, align 8, !dbg !222, !tbaa !11
  %tget13 = call i64 @__typed_list_get_8(i64 %enum_variant_names, i64 %i12), !dbg !222
  %variant_name14 = load i64, ptr %variant_name, align 8, !dbg !222, !tbaa !11
  %streq15 = call i64 @str_eq(i64 %tget13, i64 %variant_name14), !dbg !222
  %and.r = trunc i64 %streq15 to i1, !dbg !222
  br label %and.merge, !dbg !222

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq15, %and.rhs ], !dbg !222
  %cond16 = trunc i64 %and to i1, !dbg !222
  br i1 %cond16, label %then, label %else, !dbg !222

then:                                             ; preds = %and.merge
  %self17 = load i64, ptr %self, align 8, !dbg !224, !tbaa !11
  %s.ptr18 = inttoptr i64 %self17 to ptr, !dbg !224
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 25, !dbg !224
  %enum_tag_values20 = load i64, ptr %field19, align 8, !dbg !224
  %i21 = load i64, ptr %i, align 8, !dbg !224, !tbaa !11
  %tget22 = call i64 @__typed_list_get_8(i64 %enum_tag_values20, i64 %i21), !dbg !224
  ret i64 %tget22, !dbg !224

else:                                             ; preds = %and.merge
  br label %merge, !dbg !224

merge:                                            ; preds = %else
  br label %while.cond, !dbg !224
}

define i64 @CodegenCtx.lookup_enum_payload_type(i64 %0, i64 %1, i64 %2) !dbg !225 {
entry:
  %self = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %self, align 8, !dbg !223
  %type_name = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %type_name, align 8, !dbg !223
  %variant_name = alloca i64, align 8, !dbg !223
  store i64 %2, ptr %variant_name, align 8, !dbg !223
  %i = alloca i64, align 8, !dbg !228
  %self1 = load i64, ptr %self, align 8, !dbg !228, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !228
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !228
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !228
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !228
  store i64 %call, ptr %i, align 8, !dbg !228, !tbaa !11
    #dbg_declare(ptr %i, !227, !DIExpression(), !229)
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !230, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !230
  %gt.i64 = zext i1 %gt to i64, !dbg !230
  %cond = trunc i64 %gt.i64 to i1, !dbg !230
  br i1 %cond, label %while.body, label %while.end, !dbg !230

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !231, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !231
  store i64 %sub, ptr %i, align 8, !dbg !231, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !231, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !231
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 23, !dbg !231
  %enum_type_names = load i64, ptr %field6, align 8, !dbg !231
  %i7 = load i64, ptr %i, align 8, !dbg !231, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %enum_type_names, i64 %i7), !dbg !231
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !231, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %type_name8), !dbg !231
  %and.l = trunc i64 %streq to i1, !dbg !231
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !231

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !232

and.rhs:                                          ; preds = %while.body
  %self9 = load i64, ptr %self, align 8, !dbg !231, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !231
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 24, !dbg !231
  %enum_variant_names = load i64, ptr %field11, align 8, !dbg !231
  %i12 = load i64, ptr %i, align 8, !dbg !231, !tbaa !11
  %tget13 = call i64 @__typed_list_get_8(i64 %enum_variant_names, i64 %i12), !dbg !231
  %variant_name14 = load i64, ptr %variant_name, align 8, !dbg !231, !tbaa !11
  %streq15 = call i64 @str_eq(i64 %tget13, i64 %variant_name14), !dbg !231
  %and.r = trunc i64 %streq15 to i1, !dbg !231
  br label %and.merge, !dbg !231

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq15, %and.rhs ], !dbg !231
  %cond16 = trunc i64 %and to i1, !dbg !231
  br i1 %cond16, label %then, label %else, !dbg !231

then:                                             ; preds = %and.merge
  %self17 = load i64, ptr %self, align 8, !dbg !233, !tbaa !11
  %s.ptr18 = inttoptr i64 %self17 to ptr, !dbg !233
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 26, !dbg !233
  %enum_payload_types20 = load i64, ptr %field19, align 8, !dbg !233
  %i21 = load i64, ptr %i, align 8, !dbg !233, !tbaa !11
  %tget22 = call i64 @__typed_list_get_8(i64 %enum_payload_types20, i64 %i21), !dbg !233
  ret i64 %tget22, !dbg !233

else:                                             ; preds = %and.merge
  br label %merge, !dbg !233

merge:                                            ; preds = %else
  br label %while.cond, !dbg !233
}

define i64 @CodegenCtx.register_struct_field(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !234 {
entry:
  %self = alloca i64, align 8, !dbg !232
  store i64 %0, ptr %self, align 8, !dbg !232
  %type_name = alloca i64, align 8, !dbg !232
  store i64 %1, ptr %type_name, align 8, !dbg !232
  %field_name = alloca i64, align 8, !dbg !232
  store i64 %2, ptr %field_name, align 8, !dbg !232
  %index = alloca i64, align 8, !dbg !232
  store i64 %3, ptr %index, align 8, !dbg !232
  %field_type = alloca i64, align 8, !dbg !232
  store i64 %4, ptr %field_type, align 8, !dbg !232
  %self1 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !232
  %struct_type_names = load i64, ptr %field, align 8, !dbg !232
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !232, !tbaa !11
  %call = call i64 @List.push(i64 %struct_type_names, i64 %type_name2), !dbg !232
  %self3 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !232
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 28, !dbg !232
  %struct_field_names = load i64, ptr %field5, align 8, !dbg !232
  %field_name6 = load i64, ptr %field_name, align 8, !dbg !232, !tbaa !11
  %call7 = call i64 @List.push(i64 %struct_field_names, i64 %field_name6), !dbg !232
  %self8 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !232
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 29, !dbg !232
  %struct_field_indices = load i64, ptr %field10, align 8, !dbg !232
  %index11 = load i64, ptr %index, align 8, !dbg !232, !tbaa !11
  %call12 = call i64 @List.push(i64 %struct_field_indices, i64 %index11), !dbg !232
  %self13 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !232
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 30, !dbg !232
  %struct_field_types = load i64, ptr %field15, align 8, !dbg !232
  %field_type16 = load i64, ptr %field_type, align 8, !dbg !232, !tbaa !11
  %call17 = call i64 @List.push(i64 %struct_field_types, i64 %field_type16), !dbg !232
  %self18 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr19 = inttoptr i64 %self18 to ptr, !dbg !232
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 31, !dbg !232
  %struct_field_list_elem_types = load i64, ptr %field20, align 8, !dbg !232
  %call21 = call i64 @List.push(i64 %struct_field_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !232
  ret i64 %call21, !dbg !232
}

define i64 @CodegenCtx.register_struct_count(i64 %0, i64 %1, i64 %2) !dbg !235 {
entry:
  %self = alloca i64, align 8, !dbg !232
  store i64 %0, ptr %self, align 8, !dbg !232
  %type_name = alloca i64, align 8, !dbg !232
  store i64 %1, ptr %type_name, align 8, !dbg !232
  %count = alloca i64, align 8, !dbg !232
  store i64 %2, ptr %count, align 8, !dbg !232
  %self1 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !232
  %struct_count_names = load i64, ptr %field, align 8, !dbg !232
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !232, !tbaa !11
  %call = call i64 @List.push(i64 %struct_count_names, i64 %type_name2), !dbg !232
  %self3 = load i64, ptr %self, align 8, !dbg !232, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !232
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 33, !dbg !232
  %struct_count_values = load i64, ptr %field5, align 8, !dbg !232
  %count6 = load i64, ptr %count, align 8, !dbg !232, !tbaa !11
  %call7 = call i64 @List.push(i64 %struct_count_values, i64 %count6), !dbg !232
  ret i64 %call7, !dbg !232
}

define i64 @CodegenCtx.lookup_struct_field_index(i64 %0, i64 %1, i64 %2) !dbg !236 {
entry:
  %self = alloca i64, align 8, !dbg !232
  store i64 %0, ptr %self, align 8, !dbg !232
  %type_name = alloca i64, align 8, !dbg !232
  store i64 %1, ptr %type_name, align 8, !dbg !232
  %field_name = alloca i64, align 8, !dbg !232
  store i64 %2, ptr %field_name, align 8, !dbg !232
  %i = alloca i64, align 8, !dbg !239
  %self1 = load i64, ptr %self, align 8, !dbg !239, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !239
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !239
  %struct_field_indices = load i64, ptr %field, align 8, !dbg !239
  %call = call i64 @List.len(i64 %struct_field_indices), !dbg !239
  store i64 %call, ptr %i, align 8, !dbg !239, !tbaa !11
    #dbg_declare(ptr %i, !238, !DIExpression(), !240)
  br label %while.cond, !dbg !241

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !241, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !241
  %gt.i64 = zext i1 %gt to i64, !dbg !241
  %cond = trunc i64 %gt.i64 to i1, !dbg !241
  br i1 %cond, label %while.body, label %while.end, !dbg !241

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !242, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !242
  store i64 %sub, ptr %i, align 8, !dbg !242, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !242, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !242
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 27, !dbg !242
  %struct_type_names = load i64, ptr %field6, align 8, !dbg !242
  %i7 = load i64, ptr %i, align 8, !dbg !242, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_type_names, i64 %i7), !dbg !242
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !242, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %type_name8), !dbg !242
  %and.l = trunc i64 %streq to i1, !dbg !242
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !242

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !243

and.rhs:                                          ; preds = %while.body
  %self9 = load i64, ptr %self, align 8, !dbg !242, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !242
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 28, !dbg !242
  %struct_field_names = load i64, ptr %field11, align 8, !dbg !242
  %i12 = load i64, ptr %i, align 8, !dbg !242, !tbaa !11
  %tget13 = call i64 @__typed_list_get_8(i64 %struct_field_names, i64 %i12), !dbg !242
  %field_name14 = load i64, ptr %field_name, align 8, !dbg !242, !tbaa !11
  %streq15 = call i64 @str_eq(i64 %tget13, i64 %field_name14), !dbg !242
  %and.r = trunc i64 %streq15 to i1, !dbg !242
  br label %and.merge, !dbg !242

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq15, %and.rhs ], !dbg !242
  %cond16 = trunc i64 %and to i1, !dbg !242
  br i1 %cond16, label %then, label %else, !dbg !242

then:                                             ; preds = %and.merge
  %self17 = load i64, ptr %self, align 8, !dbg !244, !tbaa !11
  %s.ptr18 = inttoptr i64 %self17 to ptr, !dbg !244
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 29, !dbg !244
  %struct_field_indices20 = load i64, ptr %field19, align 8, !dbg !244
  %i21 = load i64, ptr %i, align 8, !dbg !244, !tbaa !11
  %tget22 = call i64 @__typed_list_get_8(i64 %struct_field_indices20, i64 %i21), !dbg !244
  ret i64 %tget22, !dbg !244

else:                                             ; preds = %and.merge
  br label %merge, !dbg !244

merge:                                            ; preds = %else
  br label %while.cond, !dbg !244
}

define i64 @CodegenCtx.lookup_struct_field_type(i64 %0, i64 %1, i64 %2) !dbg !245 {
entry:
  %self = alloca i64, align 8, !dbg !243
  store i64 %0, ptr %self, align 8, !dbg !243
  %type_name = alloca i64, align 8, !dbg !243
  store i64 %1, ptr %type_name, align 8, !dbg !243
  %field_name = alloca i64, align 8, !dbg !243
  store i64 %2, ptr %field_name, align 8, !dbg !243
  %i = alloca i64, align 8, !dbg !248
  %self1 = load i64, ptr %self, align 8, !dbg !248, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30, !dbg !248
  %struct_field_types = load i64, ptr %field, align 8, !dbg !248
  %call = call i64 @List.len(i64 %struct_field_types), !dbg !248
  store i64 %call, ptr %i, align 8, !dbg !248, !tbaa !11
    #dbg_declare(ptr %i, !247, !DIExpression(), !249)
  br label %while.cond, !dbg !250

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !250, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !250
  %gt.i64 = zext i1 %gt to i64, !dbg !250
  %cond = trunc i64 %gt.i64 to i1, !dbg !250
  br i1 %cond, label %while.body, label %while.end, !dbg !250

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !251, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !251
  store i64 %sub, ptr %i, align 8, !dbg !251, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !251, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !251
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 27, !dbg !251
  %struct_type_names = load i64, ptr %field6, align 8, !dbg !251
  %i7 = load i64, ptr %i, align 8, !dbg !251, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_type_names, i64 %i7), !dbg !251
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !251, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %type_name8), !dbg !251
  %and.l = trunc i64 %streq to i1, !dbg !251
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !251

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !252

and.rhs:                                          ; preds = %while.body
  %self9 = load i64, ptr %self, align 8, !dbg !251, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !251
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 28, !dbg !251
  %struct_field_names = load i64, ptr %field11, align 8, !dbg !251
  %i12 = load i64, ptr %i, align 8, !dbg !251, !tbaa !11
  %tget13 = call i64 @__typed_list_get_8(i64 %struct_field_names, i64 %i12), !dbg !251
  %field_name14 = load i64, ptr %field_name, align 8, !dbg !251, !tbaa !11
  %streq15 = call i64 @str_eq(i64 %tget13, i64 %field_name14), !dbg !251
  %and.r = trunc i64 %streq15 to i1, !dbg !251
  br label %and.merge, !dbg !251

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq15, %and.rhs ], !dbg !251
  %cond16 = trunc i64 %and to i1, !dbg !251
  br i1 %cond16, label %then, label %else, !dbg !251

then:                                             ; preds = %and.merge
  %self17 = load i64, ptr %self, align 8, !dbg !253, !tbaa !11
  %s.ptr18 = inttoptr i64 %self17 to ptr, !dbg !253
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 30, !dbg !253
  %struct_field_types20 = load i64, ptr %field19, align 8, !dbg !253
  %i21 = load i64, ptr %i, align 8, !dbg !253, !tbaa !11
  %tget22 = call i64 @__typed_list_get_8(i64 %struct_field_types20, i64 %i21), !dbg !253
  ret i64 %tget22, !dbg !253

else:                                             ; preds = %and.merge
  br label %merge, !dbg !253

merge:                                            ; preds = %else
  br label %while.cond, !dbg !253
}

define i64 @CodegenCtx.register_struct_endianness(i64 %0, i64 %1, i64 %2) !dbg !254 {
entry:
  %self = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %self, align 8, !dbg !252
  %name = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %name, align 8, !dbg !252
  %endian = alloca i64, align 8, !dbg !252
  store i64 %2, ptr %endian, align 8, !dbg !252
  %self1 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !252
  %struct_endian_names = load i64, ptr %field, align 8, !dbg !252
  %name2 = load i64, ptr %name, align 8, !dbg !252, !tbaa !11
  %call = call i64 @List.push(i64 %struct_endian_names, i64 %name2), !dbg !252
  %self3 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !252
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !252
  %struct_endian_values = load i64, ptr %field5, align 8, !dbg !252
  %endian6 = load i64, ptr %endian, align 8, !dbg !252, !tbaa !11
  %call7 = call i64 @List.push(i64 %struct_endian_values, i64 %endian6), !dbg !252
  ret i64 %call7, !dbg !252
}

define i64 @CodegenCtx.lookup_struct_endianness(i64 %0, i64 %1) !dbg !255 {
entry:
  %self = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %self, align 8, !dbg !252
  %name = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %name, align 8, !dbg !252
  %i = alloca i64, align 8, !dbg !258
  %self1 = load i64, ptr %self, align 8, !dbg !258, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !258
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !258
  %struct_endian_names = load i64, ptr %field, align 8, !dbg !258
  %call = call i64 @List.len(i64 %struct_endian_names), !dbg !258
  store i64 %call, ptr %i, align 8, !dbg !258, !tbaa !11
    #dbg_declare(ptr %i, !257, !DIExpression(), !259)
  br label %while.cond, !dbg !260

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !260, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !260
  %gt.i64 = zext i1 %gt to i64, !dbg !260
  %cond = trunc i64 %gt.i64 to i1, !dbg !260
  br i1 %cond, label %while.body, label %while.end, !dbg !260

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !261, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !261
  store i64 %sub, ptr %i, align 8, !dbg !261, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !261, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !261
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 36, !dbg !261
  %struct_endian_names7 = load i64, ptr %field6, align 8, !dbg !261
  %i8 = load i64, ptr %i, align 8, !dbg !261, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_endian_names7, i64 %i8), !dbg !261
  %name9 = load i64, ptr %name, align 8, !dbg !261, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !261
  %cond10 = trunc i64 %streq to i1, !dbg !261
  br i1 %cond10, label %then, label %else, !dbg !261

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !262

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !263, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !263
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 37, !dbg !263
  %struct_endian_values = load i64, ptr %field13, align 8, !dbg !263
  %i14 = load i64, ptr %i, align 8, !dbg !263, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %struct_endian_values, i64 %i14), !dbg !263
  ret i64 %tget15, !dbg !263

else:                                             ; preds = %while.body
  br label %merge, !dbg !263

merge:                                            ; preds = %else
  br label %while.cond, !dbg !263
}

define i64 @CodegenCtx.register_struct_alignment(i64 %0, i64 %1, i64 %2) !dbg !264 {
entry:
  %self = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %self, align 8, !dbg !262
  %name = alloca i64, align 8, !dbg !262
  store i64 %1, ptr %name, align 8, !dbg !262
  %align_val = alloca i64, align 8, !dbg !262
  store i64 %2, ptr %align_val, align 8, !dbg !262
  %self1 = load i64, ptr %self, align 8, !dbg !262, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !262
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !262
  %struct_align_names = load i64, ptr %field, align 8, !dbg !262
  %name2 = load i64, ptr %name, align 8, !dbg !262, !tbaa !11
  %call = call i64 @List.push(i64 %struct_align_names, i64 %name2), !dbg !262
  %self3 = load i64, ptr %self, align 8, !dbg !262, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !262
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 39, !dbg !262
  %struct_align_values = load i64, ptr %field5, align 8, !dbg !262
  %align_val6 = load i64, ptr %align_val, align 8, !dbg !262, !tbaa !11
  %call7 = call i64 @List.push(i64 %struct_align_values, i64 %align_val6), !dbg !262
  ret i64 %call7, !dbg !262
}

define i64 @CodegenCtx.lookup_struct_alignment(i64 %0, i64 %1) !dbg !265 {
entry:
  %self = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %self, align 8, !dbg !262
  %name = alloca i64, align 8, !dbg !262
  store i64 %1, ptr %name, align 8, !dbg !262
  %i = alloca i64, align 8, !dbg !268
  %self1 = load i64, ptr %self, align 8, !dbg !268, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !268
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !268
  %struct_align_names = load i64, ptr %field, align 8, !dbg !268
  %call = call i64 @List.len(i64 %struct_align_names), !dbg !268
  store i64 %call, ptr %i, align 8, !dbg !268, !tbaa !11
    #dbg_declare(ptr %i, !267, !DIExpression(), !269)
  br label %while.cond, !dbg !270

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !270, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !270
  %gt.i64 = zext i1 %gt to i64, !dbg !270
  %cond = trunc i64 %gt.i64 to i1, !dbg !270
  br i1 %cond, label %while.body, label %while.end, !dbg !270

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !271, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !271
  store i64 %sub, ptr %i, align 8, !dbg !271, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !271, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !271
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 38, !dbg !271
  %struct_align_names7 = load i64, ptr %field6, align 8, !dbg !271
  %i8 = load i64, ptr %i, align 8, !dbg !271, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_align_names7, i64 %i8), !dbg !271
  %name9 = load i64, ptr %name, align 8, !dbg !271, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !271
  %cond10 = trunc i64 %streq to i1, !dbg !271
  br i1 %cond10, label %then, label %else, !dbg !271

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !272

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !273, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !273
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 39, !dbg !273
  %struct_align_values = load i64, ptr %field13, align 8, !dbg !273
  %i14 = load i64, ptr %i, align 8, !dbg !273, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %struct_align_values, i64 %i14), !dbg !273
  ret i64 %tget15, !dbg !273

else:                                             ; preds = %while.body
  br label %merge, !dbg !273

merge:                                            ; preds = %else
  br label %while.cond, !dbg !273
}

define i64 @CodegenCtx.register_struct_size_assert(i64 %0, i64 %1, i64 %2) !dbg !274 {
entry:
  %self = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %self, align 8, !dbg !272
  %name = alloca i64, align 8, !dbg !272
  store i64 %1, ptr %name, align 8, !dbg !272
  %size_val = alloca i64, align 8, !dbg !272
  store i64 %2, ptr %size_val, align 8, !dbg !272
  %self1 = load i64, ptr %self, align 8, !dbg !272, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !272
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 40, !dbg !272
  %struct_size_names = load i64, ptr %field, align 8, !dbg !272
  %name2 = load i64, ptr %name, align 8, !dbg !272, !tbaa !11
  %call = call i64 @List.push(i64 %struct_size_names, i64 %name2), !dbg !272
  %self3 = load i64, ptr %self, align 8, !dbg !272, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !272
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 41, !dbg !272
  %struct_size_values = load i64, ptr %field5, align 8, !dbg !272
  %size_val6 = load i64, ptr %size_val, align 8, !dbg !272, !tbaa !11
  %call7 = call i64 @List.push(i64 %struct_size_values, i64 %size_val6), !dbg !272
  ret i64 %call7, !dbg !272
}

define i64 @CodegenCtx.lookup_struct_size_assert(i64 %0, i64 %1) !dbg !275 {
entry:
  %self = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %self, align 8, !dbg !272
  %name = alloca i64, align 8, !dbg !272
  store i64 %1, ptr %name, align 8, !dbg !272
  %i = alloca i64, align 8, !dbg !278
  %self1 = load i64, ptr %self, align 8, !dbg !278, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !278
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 40, !dbg !278
  %struct_size_names = load i64, ptr %field, align 8, !dbg !278
  %call = call i64 @List.len(i64 %struct_size_names), !dbg !278
  store i64 %call, ptr %i, align 8, !dbg !278, !tbaa !11
    #dbg_declare(ptr %i, !277, !DIExpression(), !279)
  br label %while.cond, !dbg !280

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !280, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !280
  %gt.i64 = zext i1 %gt to i64, !dbg !280
  %cond = trunc i64 %gt.i64 to i1, !dbg !280
  br i1 %cond, label %while.body, label %while.end, !dbg !280

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !281, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !281
  store i64 %sub, ptr %i, align 8, !dbg !281, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !281, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !281
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 40, !dbg !281
  %struct_size_names7 = load i64, ptr %field6, align 8, !dbg !281
  %i8 = load i64, ptr %i, align 8, !dbg !281, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_size_names7, i64 %i8), !dbg !281
  %name9 = load i64, ptr %name, align 8, !dbg !281, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !281
  %cond10 = trunc i64 %streq to i1, !dbg !281
  br i1 %cond10, label %then, label %else, !dbg !281

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !282

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !283, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !283
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 41, !dbg !283
  %struct_size_values = load i64, ptr %field13, align 8, !dbg !283
  %i14 = load i64, ptr %i, align 8, !dbg !283, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %struct_size_values, i64 %i14), !dbg !283
  ret i64 %tget15, !dbg !283

else:                                             ; preds = %while.body
  br label %merge, !dbg !283

merge:                                            ; preds = %else
  br label %while.cond, !dbg !283
}

define i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %0, i64 %1) !dbg !284 {
entry:
  %self = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %self, align 8, !dbg !282
  %name = alloca i64, align 8, !dbg !282
  store i64 %1, ptr %name, align 8, !dbg !282
  %name1 = load i64, ptr %name, align 8, !dbg !282, !tbaa !11
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !282
  %cond = trunc i64 %streq to i1, !dbg !282
  br i1 %cond, label %then, label %else, !dbg !282

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !285, !tbaa !11
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !285
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !285
  %ty_void = load i64, ptr %field, align 8, !dbg !285
  ret i64 %ty_void, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %name3 = load i64, ptr %name, align 8, !dbg !285, !tbaa !11
  %streq4 = call i64 @str_eq(i64 %name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !285
  %cond5 = trunc i64 %streq4 to i1, !dbg !285
  br i1 %cond5, label %then6, label %else7, !dbg !285

then6:                                            ; preds = %merge
  %self9 = load i64, ptr %self, align 8, !dbg !286, !tbaa !11
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !286
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !286
  %ty_i1 = load i64, ptr %field11, align 8, !dbg !286
  ret i64 %ty_i1, !dbg !286

else7:                                            ; preds = %merge
  br label %merge8, !dbg !286

merge8:                                           ; preds = %else7
  %name12 = load i64, ptr %name, align 8, !dbg !286, !tbaa !11
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !286
  %or.l = trunc i64 %streq13 to i1, !dbg !286
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !286

or.rhs:                                           ; preds = %merge8
  %name14 = load i64, ptr %name, align 8, !dbg !286, !tbaa !11
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !286
  br label %or.merge, !dbg !286

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %streq15, %or.rhs ], !dbg !286
  %or.l16 = trunc i64 %or to i1, !dbg !286
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !286

or.rhs17:                                         ; preds = %or.merge
  %name19 = load i64, ptr %name, align 8, !dbg !286, !tbaa !11
  %streq20 = call i64 @str_eq(i64 %name19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !286
  br label %or.merge18, !dbg !286

or.merge18:                                       ; preds = %or.rhs17, %or.merge
  %or21 = phi i64 [ 1, %or.merge ], [ %streq20, %or.rhs17 ], !dbg !286
  %cond22 = trunc i64 %or21 to i1, !dbg !286
  br i1 %cond22, label %then23, label %else24, !dbg !286

then23:                                           ; preds = %or.merge18
  %self26 = load i64, ptr %self, align 8, !dbg !287, !tbaa !11
  %s.ptr27 = inttoptr i64 %self26 to ptr, !dbg !287
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 7, !dbg !287
  %ty_i8 = load i64, ptr %field28, align 8, !dbg !287
  ret i64 %ty_i8, !dbg !287

else24:                                           ; preds = %or.merge18
  br label %merge25, !dbg !287

merge25:                                          ; preds = %else24
  %name29 = load i64, ptr %name, align 8, !dbg !287, !tbaa !11
  %streq30 = call i64 @str_eq(i64 %name29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !287
  %or.l31 = trunc i64 %streq30 to i1, !dbg !287
  br i1 %or.l31, label %or.merge33, label %or.rhs32, !dbg !287

or.rhs32:                                         ; preds = %merge25
  %name34 = load i64, ptr %name, align 8, !dbg !287, !tbaa !11
  %streq35 = call i64 @str_eq(i64 %name34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !287
  br label %or.merge33, !dbg !287

or.merge33:                                       ; preds = %or.rhs32, %merge25
  %or36 = phi i64 [ 1, %merge25 ], [ %streq35, %or.rhs32 ], !dbg !287
  %cond37 = trunc i64 %or36 to i1, !dbg !287
  br i1 %cond37, label %then38, label %else39, !dbg !287

then38:                                           ; preds = %or.merge33
  %self41 = load i64, ptr %self, align 8, !dbg !288, !tbaa !11
  %s.ptr42 = inttoptr i64 %self41 to ptr, !dbg !288
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 8, !dbg !288
  %ty_i16 = load i64, ptr %field43, align 8, !dbg !288
  ret i64 %ty_i16, !dbg !288

else39:                                           ; preds = %or.merge33
  br label %merge40, !dbg !288

merge40:                                          ; preds = %else39
  %name44 = load i64, ptr %name, align 8, !dbg !288, !tbaa !11
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !288
  %or.l46 = trunc i64 %streq45 to i1, !dbg !288
  br i1 %or.l46, label %or.merge48, label %or.rhs47, !dbg !288

or.rhs47:                                         ; preds = %merge40
  %name49 = load i64, ptr %name, align 8, !dbg !288, !tbaa !11
  %streq50 = call i64 @str_eq(i64 %name49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !288
  br label %or.merge48, !dbg !288

or.merge48:                                       ; preds = %or.rhs47, %merge40
  %or51 = phi i64 [ 1, %merge40 ], [ %streq50, %or.rhs47 ], !dbg !288
  %cond52 = trunc i64 %or51 to i1, !dbg !288
  br i1 %cond52, label %then53, label %else54, !dbg !288

then53:                                           ; preds = %or.merge48
  %self56 = load i64, ptr %self, align 8, !dbg !289, !tbaa !11
  %s.ptr57 = inttoptr i64 %self56 to ptr, !dbg !289
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 9, !dbg !289
  %ty_i32 = load i64, ptr %field58, align 8, !dbg !289
  ret i64 %ty_i32, !dbg !289

else54:                                           ; preds = %or.merge48
  br label %merge55, !dbg !289

merge55:                                          ; preds = %else54
  %name59 = load i64, ptr %name, align 8, !dbg !289, !tbaa !11
  %streq60 = call i64 @str_eq(i64 %name59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !289
  %or.l61 = trunc i64 %streq60 to i1, !dbg !289
  br i1 %or.l61, label %or.merge63, label %or.rhs62, !dbg !289

or.rhs62:                                         ; preds = %merge55
  %name64 = load i64, ptr %name, align 8, !dbg !289, !tbaa !11
  %streq65 = call i64 @str_eq(i64 %name64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !289
  br label %or.merge63, !dbg !289

or.merge63:                                       ; preds = %or.rhs62, %merge55
  %or66 = phi i64 [ 1, %merge55 ], [ %streq65, %or.rhs62 ], !dbg !289
  %cond67 = trunc i64 %or66 to i1, !dbg !289
  br i1 %cond67, label %then68, label %else69, !dbg !289

then68:                                           ; preds = %or.merge63
  %self71 = load i64, ptr %self, align 8, !dbg !290, !tbaa !11
  %s.ptr72 = inttoptr i64 %self71 to ptr, !dbg !290
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 10, !dbg !290
  %ty_i64 = load i64, ptr %field73, align 8, !dbg !290
  ret i64 %ty_i64, !dbg !290

else69:                                           ; preds = %or.merge63
  br label %merge70, !dbg !290

merge70:                                          ; preds = %else69
  %name74 = load i64, ptr %name, align 8, !dbg !290, !tbaa !11
  %streq75 = call i64 @str_eq(i64 %name74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !290
  %cond76 = trunc i64 %streq75 to i1, !dbg !290
  br i1 %cond76, label %then77, label %else78, !dbg !290

then77:                                           ; preds = %merge70
  %self80 = load i64, ptr %self, align 8, !dbg !291, !tbaa !11
  %s.ptr81 = inttoptr i64 %self80 to ptr, !dbg !291
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 11, !dbg !291
  %ty_f32 = load i64, ptr %field82, align 8, !dbg !291
  ret i64 %ty_f32, !dbg !291

else78:                                           ; preds = %merge70
  br label %merge79, !dbg !291

merge79:                                          ; preds = %else78
  %name83 = load i64, ptr %name, align 8, !dbg !291, !tbaa !11
  %streq84 = call i64 @str_eq(i64 %name83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !291
  %cond85 = trunc i64 %streq84 to i1, !dbg !291
  br i1 %cond85, label %then86, label %else87, !dbg !291

then86:                                           ; preds = %merge79
  %self89 = load i64, ptr %self, align 8, !dbg !292, !tbaa !11
  %s.ptr90 = inttoptr i64 %self89 to ptr, !dbg !292
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 12, !dbg !292
  %ty_f64 = load i64, ptr %field91, align 8, !dbg !292
  ret i64 %ty_f64, !dbg !292

else87:                                           ; preds = %merge79
  br label %merge88, !dbg !292

merge88:                                          ; preds = %else87
  %name92 = load i64, ptr %name, align 8, !dbg !292, !tbaa !11
  %streq93 = call i64 @str_eq(i64 %name92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !292
  %or.l94 = trunc i64 %streq93 to i1, !dbg !292
  br i1 %or.l94, label %or.merge96, label %or.rhs95, !dbg !292

or.rhs95:                                         ; preds = %merge88
  %name97 = load i64, ptr %name, align 8, !dbg !292, !tbaa !11
  %streq98 = call i64 @str_eq(i64 %name97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !292
  br label %or.merge96, !dbg !292

or.merge96:                                       ; preds = %or.rhs95, %merge88
  %or99 = phi i64 [ 1, %merge88 ], [ %streq98, %or.rhs95 ], !dbg !292
  %or.l100 = trunc i64 %or99 to i1, !dbg !292
  br i1 %or.l100, label %or.merge102, label %or.rhs101, !dbg !292

or.rhs101:                                        ; preds = %or.merge96
  %name103 = load i64, ptr %name, align 8, !dbg !292, !tbaa !11
  %streq104 = call i64 @str_eq(i64 %name103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !292
  br label %or.merge102, !dbg !292

or.merge102:                                      ; preds = %or.rhs101, %or.merge96
  %or105 = phi i64 [ 1, %or.merge96 ], [ %streq104, %or.rhs101 ], !dbg !292
  %cond106 = trunc i64 %or105 to i1, !dbg !292
  br i1 %cond106, label %then107, label %else108, !dbg !292

then107:                                          ; preds = %or.merge102
  %self110 = load i64, ptr %self, align 8, !dbg !293, !tbaa !11
  %s.ptr111 = inttoptr i64 %self110 to ptr, !dbg !293
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 13, !dbg !293
  %ty_ptr = load i64, ptr %field112, align 8, !dbg !293
  ret i64 %ty_ptr, !dbg !293

else108:                                          ; preds = %or.merge102
  br label %merge109, !dbg !293

merge109:                                         ; preds = %else108
  %name113 = load i64, ptr %name, align 8, !dbg !293, !tbaa !11
  %streq114 = call i64 @str_eq(i64 %name113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !293
  %or.l115 = trunc i64 %streq114 to i1, !dbg !293
  br i1 %or.l115, label %or.merge117, label %or.rhs116, !dbg !293

or.rhs116:                                        ; preds = %merge109
  %name118 = load i64, ptr %name, align 8, !dbg !293, !tbaa !11
  %streq119 = call i64 @str_eq(i64 %name118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !293
  br label %or.merge117, !dbg !293

or.merge117:                                      ; preds = %or.rhs116, %merge109
  %or120 = phi i64 [ 1, %merge109 ], [ %streq119, %or.rhs116 ], !dbg !293
  %cond121 = trunc i64 %or120 to i1, !dbg !293
  br i1 %cond121, label %then122, label %else123, !dbg !293

then122:                                          ; preds = %or.merge117
  %self125 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %s.ptr126 = inttoptr i64 %self125 to ptr, !dbg !294
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 13, !dbg !294
  %ty_ptr128 = load i64, ptr %field127, align 8, !dbg !294
  ret i64 %ty_ptr128, !dbg !294

else123:                                          ; preds = %or.merge117
  br label %merge124, !dbg !294

merge124:                                         ; preds = %else123
  %name129 = load i64, ptr %name, align 8, !dbg !294, !tbaa !11
  %call = call i64 @strlen(i64 %name129), !dbg !294
  %gt = icmp sgt i64 %call, 0, !dbg !294
  %gt.i64 = zext i1 %gt to i64, !dbg !294
  %cond130 = trunc i64 %gt.i64 to i1, !dbg !294
  br i1 %cond130, label %then131, label %else132, !dbg !294

then131:                                          ; preds = %merge124
  %name134 = load i64, ptr %name, align 8, !dbg !294, !tbaa !11
  %call135 = call i64 @byte_at(i64 %name134, i64 0), !dbg !294
  %eq = icmp eq i64 %call135, 38, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond136 = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond136, label %then137, label %else138, !dbg !294

else132:                                          ; preds = %merge124
  br label %merge133, !dbg !295

merge133:                                         ; preds = %else132, %merge139
  %ifval = phi i64 [ 0, %merge139 ], [ 0, %else132 ], !dbg !295
  %self144 = load i64, ptr %self, align 8, !dbg !295, !tbaa !11
  %name145 = load i64, ptr %name, align 8, !dbg !295, !tbaa !11
  %call146 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %self144, i64 %name145), !dbg !295
  %gt147 = icmp sgt i64 %call146, 0, !dbg !295
  %gt.i64148 = zext i1 %gt147 to i64, !dbg !295
  %cond149 = trunc i64 %gt.i64148 to i1, !dbg !295
  br i1 %cond149, label %then150, label %else151, !dbg !295

then137:                                          ; preds = %then131
  %self140 = load i64, ptr %self, align 8, !dbg !295, !tbaa !11
  %s.ptr141 = inttoptr i64 %self140 to ptr, !dbg !295
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 13, !dbg !295
  %ty_ptr143 = load i64, ptr %field142, align 8, !dbg !295
  ret i64 %ty_ptr143, !dbg !295

else138:                                          ; preds = %then131
  br label %merge139, !dbg !295

merge139:                                         ; preds = %else138
  br label %merge133, !dbg !295

then150:                                          ; preds = %merge133
  %self153 = load i64, ptr %self, align 8, !dbg !296, !tbaa !11
  %s.ptr154 = inttoptr i64 %self153 to ptr, !dbg !296
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 13, !dbg !296
  %ty_ptr156 = load i64, ptr %field155, align 8, !dbg !296
  ret i64 %ty_ptr156, !dbg !296

else151:                                          ; preds = %merge133
  br label %merge152, !dbg !296

merge152:                                         ; preds = %else151
  %self157 = load i64, ptr %self, align 8, !dbg !296, !tbaa !11
  %name158 = load i64, ptr %name, align 8, !dbg !296, !tbaa !11
  %call159 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %self157, i64 %name158), !dbg !296
  %ne = icmp ne i64 %call159, 0, !dbg !296
  %ne.i64 = zext i1 %ne to i64, !dbg !296
  %cond160 = trunc i64 %ne.i64 to i1, !dbg !296
  br i1 %cond160, label %then161, label %else162, !dbg !296

then161:                                          ; preds = %merge152
  %self164 = load i64, ptr %self, align 8, !dbg !297, !tbaa !11
  %s.ptr165 = inttoptr i64 %self164 to ptr, !dbg !297
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 13, !dbg !297
  %ty_ptr167 = load i64, ptr %field166, align 8, !dbg !297
  ret i64 %ty_ptr167, !dbg !297

else162:                                          ; preds = %merge152
  br label %merge163, !dbg !297

merge163:                                         ; preds = %else162
  %self168 = load i64, ptr %self, align 8, !dbg !298, !tbaa !11
  %call169 = call i64 @CodegenCtx.get_ty_size(i64 %self168), !dbg !298
  ret i64 %call169, !dbg !298
}

define i64 @CodegenCtx.lookup_struct_field_count(i64 %0, i64 %1) !dbg !299 {
entry:
  %self = alloca i64, align 8, !dbg !302
  store i64 %0, ptr %self, align 8, !dbg !302
  %type_name = alloca i64, align 8, !dbg !302
  store i64 %1, ptr %type_name, align 8, !dbg !302
  %i = alloca i64, align 8, !dbg !306
  %self1 = load i64, ptr %self, align 8, !dbg !306, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !306
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !306
  %struct_count_values = load i64, ptr %field, align 8, !dbg !306
  %call = call i64 @List.len(i64 %struct_count_values), !dbg !306
  store i64 %call, ptr %i, align 8, !dbg !306, !tbaa !11
    #dbg_declare(ptr %i, !301, !DIExpression(), !307)
  br label %while.cond, !dbg !308

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !308, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !308
  %gt.i64 = zext i1 %gt to i64, !dbg !308
  %cond = trunc i64 %gt.i64 to i1, !dbg !308
  br i1 %cond, label %while.body, label %while.end, !dbg !308

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !309, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !309
  store i64 %sub, ptr %i, align 8, !dbg !309, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !309, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !309
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 32, !dbg !309
  %struct_count_names = load i64, ptr %field6, align 8, !dbg !309
  %i7 = load i64, ptr %i, align 8, !dbg !309, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_count_names, i64 %i7), !dbg !309
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !309, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %type_name8), !dbg !309
  %cond9 = trunc i64 %streq to i1, !dbg !309
  br i1 %cond9, label %then, label %else, !dbg !309

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !310

then:                                             ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !311, !tbaa !11
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !311
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 33, !dbg !311
  %struct_count_values13 = load i64, ptr %field12, align 8, !dbg !311
  %i14 = load i64, ptr %i, align 8, !dbg !311, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %struct_count_values13, i64 %i14), !dbg !311
  ret i64 %tget15, !dbg !311

else:                                             ; preds = %while.body
  br label %merge, !dbg !311

merge:                                            ; preds = %else
  br label %while.cond, !dbg !311
}

define i64 @CodegenCtx.lookup_enum_llvm_type(i64 %0, i64 %1) !dbg !312 {
entry:
  %self = alloca i64, align 8, !dbg !315
  store i64 %0, ptr %self, align 8, !dbg !315
  %name = alloca i64, align 8, !dbg !315
  store i64 %1, ptr %name, align 8, !dbg !315
  %i = alloca i64, align 8, !dbg !319
  %self1 = load i64, ptr %self, align 8, !dbg !319, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !319
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !319
  %enum_llvm_types = load i64, ptr %field, align 8, !dbg !319
  %call = call i64 @List.len(i64 %enum_llvm_types), !dbg !319
  store i64 %call, ptr %i, align 8, !dbg !319, !tbaa !11
    #dbg_declare(ptr %i, !314, !DIExpression(), !320)
  br label %while.cond, !dbg !321

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !321, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !321
  %gt.i64 = zext i1 %gt to i64, !dbg !321
  %cond = trunc i64 %gt.i64 to i1, !dbg !321
  br i1 %cond, label %while.body, label %while.end, !dbg !321

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !322, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !322
  store i64 %sub, ptr %i, align 8, !dbg !322, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !322, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !322
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 42, !dbg !322
  %enum_llvm_names = load i64, ptr %field6, align 8, !dbg !322
  %i7 = load i64, ptr %i, align 8, !dbg !322, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %enum_llvm_names, i64 %i7), !dbg !322
  %name8 = load i64, ptr %name, align 8, !dbg !322, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !322
  %cond9 = trunc i64 %streq to i1, !dbg !322
  br i1 %cond9, label %then, label %else, !dbg !322

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !323

then:                                             ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !324, !tbaa !11
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !324
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 43, !dbg !324
  %enum_llvm_types13 = load i64, ptr %field12, align 8, !dbg !324
  %i14 = load i64, ptr %i, align 8, !dbg !324, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %enum_llvm_types13, i64 %i14), !dbg !324
  ret i64 %tget15, !dbg !324

else:                                             ; preds = %while.body
  br label %merge, !dbg !324

merge:                                            ; preds = %else
  br label %while.cond, !dbg !324
}

define i64 @CodegenCtx.resolve_fn_ret_llvm_type(i64 %0, i64 %1) !dbg !325 {
entry:
  %self = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %self, align 8, !dbg !298
  %fn_name = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %fn_name, align 8, !dbg !298
  %self1 = load i64, ptr %self, align 8, !dbg !328, !tbaa !11
  %fn_name2 = load i64, ptr %fn_name, align 8, !dbg !328, !tbaa !11
  %call = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %self1, i64 %fn_name2), !dbg !328
  %ret_type = alloca i64, align 8, !dbg !328
  store i64 %call, ptr %ret_type, align 8, !dbg !328
    #dbg_declare(ptr %ret_type, !327, !DIExpression(), !329)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !328
  %cond = trunc i64 %streq to i1, !dbg !328
  br i1 %cond, label %then, label %else, !dbg !328

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !330, !tbaa !11
  %call4 = call i64 @CodegenCtx.get_ty_size(i64 %self3), !dbg !330
  ret i64 %call4, !dbg !330

else:                                             ; preds = %entry
  br label %merge, !dbg !330

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !331, !tbaa !11
  %call6 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %self5, i64 %call), !dbg !331
  ret i64 %call6, !dbg !331
}

define i64 @CodegenCtx.register_fn_type(i64 %0, i64 %1, i64 %2) !dbg !332 {
entry:
  %self = alloca i64, align 8, !dbg !331
  store i64 %0, ptr %self, align 8, !dbg !331
  %name = alloca i64, align 8, !dbg !331
  store i64 %1, ptr %name, align 8, !dbg !331
  %ty = alloca i64, align 8, !dbg !331
  store i64 %2, ptr %ty, align 8, !dbg !331
  %self1 = load i64, ptr %self, align 8, !dbg !331, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !331
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 51, !dbg !331
  %fn_type_names = load i64, ptr %field, align 8, !dbg !331
  %name2 = load i64, ptr %name, align 8, !dbg !331, !tbaa !11
  %call = call i64 @List.push(i64 %fn_type_names, i64 %name2), !dbg !331
  %self3 = load i64, ptr %self, align 8, !dbg !331, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !331
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 52, !dbg !331
  %fn_type_values = load i64, ptr %field5, align 8, !dbg !331
  %ty6 = load i64, ptr %ty, align 8, !dbg !331, !tbaa !11
  %call7 = call i64 @List.push(i64 %fn_type_values, i64 %ty6), !dbg !331
  ret i64 %call7, !dbg !331
}

define i64 @CodegenCtx.lookup_fn_type(i64 %0, i64 %1) !dbg !303 {
entry:
  %self = alloca i64, align 8, !dbg !331
  store i64 %0, ptr %self, align 8, !dbg !331
  %name = alloca i64, align 8, !dbg !331
  store i64 %1, ptr %name, align 8, !dbg !331
  %i = alloca i64, align 8, !dbg !333
  %self1 = load i64, ptr %self, align 8, !dbg !333, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !333
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 51, !dbg !333
  %fn_type_names = load i64, ptr %field, align 8, !dbg !333
  %call = call i64 @List.len(i64 %fn_type_names), !dbg !333
  store i64 %call, ptr %i, align 8, !dbg !333, !tbaa !11
    #dbg_declare(ptr %i, !305, !DIExpression(), !334)
  br label %while.cond, !dbg !335

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !335, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !335
  %gt.i64 = zext i1 %gt to i64, !dbg !335
  %cond = trunc i64 %gt.i64 to i1, !dbg !335
  br i1 %cond, label %while.body, label %while.end, !dbg !335

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !336, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !336
  store i64 %sub, ptr %i, align 8, !dbg !336, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !336, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !336
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 51, !dbg !336
  %fn_type_names7 = load i64, ptr %field6, align 8, !dbg !336
  %i8 = load i64, ptr %i, align 8, !dbg !336, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %fn_type_names7, i64 %i8), !dbg !336
  %name9 = load i64, ptr %name, align 8, !dbg !336, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !336
  %cond10 = trunc i64 %streq to i1, !dbg !336
  br i1 %cond10, label %then, label %else, !dbg !336

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !302

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !337, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !337
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 52, !dbg !337
  %fn_type_values = load i64, ptr %field13, align 8, !dbg !337
  %i14 = load i64, ptr %i, align 8, !dbg !337, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %fn_type_values, i64 %i14), !dbg !337
  ret i64 %tget15, !dbg !337

else:                                             ; preds = %while.body
  br label %merge, !dbg !337

merge:                                            ; preds = %else
  br label %while.cond, !dbg !337
}

define i64 @CodegenCtx.register_struct_llvm_type(i64 %0, i64 %1, i64 %2) !dbg !338 {
entry:
  %self = alloca i64, align 8, !dbg !310
  store i64 %0, ptr %self, align 8, !dbg !310
  %name = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %name, align 8, !dbg !310
  %ty = alloca i64, align 8, !dbg !310
  store i64 %2, ptr %ty, align 8, !dbg !310
  %self1 = load i64, ptr %self, align 8, !dbg !310, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !310
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !310
  %struct_llvm_names = load i64, ptr %field, align 8, !dbg !310
  %name2 = load i64, ptr %name, align 8, !dbg !310, !tbaa !11
  %call = call i64 @List.push(i64 %struct_llvm_names, i64 %name2), !dbg !310
  %self3 = load i64, ptr %self, align 8, !dbg !310, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !310
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 35, !dbg !310
  %struct_llvm_types = load i64, ptr %field5, align 8, !dbg !310
  %ty6 = load i64, ptr %ty, align 8, !dbg !310, !tbaa !11
  %call7 = call i64 @List.push(i64 %struct_llvm_types, i64 %ty6), !dbg !310
  ret i64 %call7, !dbg !310
}

define i64 @CodegenCtx.lookup_struct_llvm_type(i64 %0, i64 %1) !dbg !316 {
entry:
  %self = alloca i64, align 8, !dbg !310
  store i64 %0, ptr %self, align 8, !dbg !310
  %name = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %name, align 8, !dbg !310
  %i = alloca i64, align 8, !dbg !339
  %self1 = load i64, ptr %self, align 8, !dbg !339, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !339
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 35, !dbg !339
  %struct_llvm_types = load i64, ptr %field, align 8, !dbg !339
  %call = call i64 @List.len(i64 %struct_llvm_types), !dbg !339
  store i64 %call, ptr %i, align 8, !dbg !339, !tbaa !11
    #dbg_declare(ptr %i, !318, !DIExpression(), !340)
  br label %while.cond, !dbg !341

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !341, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !341
  %gt.i64 = zext i1 %gt to i64, !dbg !341
  %cond = trunc i64 %gt.i64 to i1, !dbg !341
  br i1 %cond, label %while.body, label %while.end, !dbg !341

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !342, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !342
  store i64 %sub, ptr %i, align 8, !dbg !342, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !342, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !342
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 34, !dbg !342
  %struct_llvm_names = load i64, ptr %field6, align 8, !dbg !342
  %i7 = load i64, ptr %i, align 8, !dbg !342, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %struct_llvm_names, i64 %i7), !dbg !342
  %name8 = load i64, ptr %name, align 8, !dbg !342, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !342
  %cond9 = trunc i64 %streq to i1, !dbg !342
  br i1 %cond9, label %then, label %else, !dbg !342

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !315

then:                                             ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !343, !tbaa !11
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !343
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 35, !dbg !343
  %struct_llvm_types13 = load i64, ptr %field12, align 8, !dbg !343
  %i14 = load i64, ptr %i, align 8, !dbg !343, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %struct_llvm_types13, i64 %i14), !dbg !343
  ret i64 %tget15, !dbg !343

else:                                             ; preds = %while.body
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  br label %while.cond, !dbg !343
}

define i64 @CodegenCtx.register_enum_llvm_type(i64 %0, i64 %1, i64 %2) !dbg !344 {
entry:
  %self = alloca i64, align 8, !dbg !315
  store i64 %0, ptr %self, align 8, !dbg !315
  %name = alloca i64, align 8, !dbg !315
  store i64 %1, ptr %name, align 8, !dbg !315
  %ty = alloca i64, align 8, !dbg !315
  store i64 %2, ptr %ty, align 8, !dbg !315
  %self1 = load i64, ptr %self, align 8, !dbg !315, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !315
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 42, !dbg !315
  %enum_llvm_names = load i64, ptr %field, align 8, !dbg !315
  %name2 = load i64, ptr %name, align 8, !dbg !315, !tbaa !11
  %call = call i64 @List.push(i64 %enum_llvm_names, i64 %name2), !dbg !315
  %self3 = load i64, ptr %self, align 8, !dbg !315, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !315
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 43, !dbg !315
  %enum_llvm_types = load i64, ptr %field5, align 8, !dbg !315
  %ty6 = load i64, ptr %ty, align 8, !dbg !315, !tbaa !11
  %call7 = call i64 @List.push(i64 %enum_llvm_types, i64 %ty6), !dbg !315
  ret i64 %call7, !dbg !315
}

define i64 @CodegenCtx.enum_type_has_payload(i64 %0, i64 %1) !dbg !345 {
entry:
  %self = alloca i64, align 8, !dbg !323
  store i64 %0, ptr %self, align 8, !dbg !323
  %type_name = alloca i64, align 8, !dbg !323
  store i64 %1, ptr %type_name, align 8, !dbg !323
  %i = alloca i64, align 8, !dbg !348
  %self1 = load i64, ptr %self, align 8, !dbg !348, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !348
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !348
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !348
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !348
  store i64 %call, ptr %i, align 8, !dbg !348, !tbaa !11
    #dbg_declare(ptr %i, !347, !DIExpression(), !349)
  br label %while.cond, !dbg !350

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !350, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !350
  %gt.i64 = zext i1 %gt to i64, !dbg !350
  %cond = trunc i64 %gt.i64 to i1, !dbg !350
  br i1 %cond, label %while.body, label %while.end, !dbg !350

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !351, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !351
  store i64 %sub, ptr %i, align 8, !dbg !351, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !351, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !351
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 23, !dbg !351
  %enum_type_names = load i64, ptr %field6, align 8, !dbg !351
  %i7 = load i64, ptr %i, align 8, !dbg !351, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %enum_type_names, i64 %i7), !dbg !351
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !351, !tbaa !11
  %call9 = call i64 @str_eq(i64 %tget, i64 %type_name8), !dbg !351
  %and.l = trunc i64 %call9 to i1, !dbg !351
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !351

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !352

and.rhs:                                          ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !351, !tbaa !11
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !351
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 26, !dbg !351
  %enum_payload_types13 = load i64, ptr %field12, align 8, !dbg !351
  %i14 = load i64, ptr %i, align 8, !dbg !351, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %enum_payload_types13, i64 %i14), !dbg !351
  %call16 = call i64 @str_eq(i64 %tget15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !351
  %eq = icmp eq i64 %call16, 0, !dbg !351
  %eq.i64 = zext i1 %eq to i64, !dbg !351
  %and.r = trunc i64 %eq.i64 to i1, !dbg !351
  br label %and.merge, !dbg !351

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !351
  %cond17 = trunc i64 %and to i1, !dbg !351
  br i1 %cond17, label %then, label %else, !dbg !351

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !353

else:                                             ; preds = %and.merge
  br label %merge, !dbg !353

merge:                                            ; preds = %else
  br label %while.cond, !dbg !353
}

define i64 @CodegenCtx.register_foreign_fn(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !354 {
entry:
  %self = alloca i64, align 8, !dbg !352
  store i64 %0, ptr %self, align 8, !dbg !352
  %name = alloca i64, align 8, !dbg !352
  store i64 %1, ptr %name, align 8, !dbg !352
  %fn_val = alloca i64, align 8, !dbg !352
  store i64 %2, ptr %fn_val, align 8, !dbg !352
  %fn_ty = alloca i64, align 8, !dbg !352
  store i64 %3, ptr %fn_ty, align 8, !dbg !352
  %self1 = load i64, ptr %self, align 8, !dbg !352, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !352
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 75, !dbg !352
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !352
  %name2 = load i64, ptr %name, align 8, !dbg !352, !tbaa !11
  %call = call i64 @List.push(i64 %foreign_fn_names, i64 %name2), !dbg !352
  %self3 = load i64, ptr %self, align 8, !dbg !352, !tbaa !11
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !352
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 76, !dbg !352
  %foreign_fn_vt = load i64, ptr %field5, align 8, !dbg !352
  %fn_val6 = load i64, ptr %fn_val, align 8, !dbg !352, !tbaa !11
  %call7 = call i64 @List.push(i64 %foreign_fn_vt, i64 %fn_val6), !dbg !352
  %self8 = load i64, ptr %self, align 8, !dbg !352, !tbaa !11
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !352
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 76, !dbg !352
  %foreign_fn_vt11 = load i64, ptr %field10, align 8, !dbg !352
  %fn_ty12 = load i64, ptr %fn_ty, align 8, !dbg !352, !tbaa !11
  %call13 = call i64 @List.push(i64 %foreign_fn_vt11, i64 %fn_ty12), !dbg !352
  ret i64 %call13, !dbg !352
}

define i64 @CodegenCtx.lookup_foreign_fn_val(i64 %0, i64 %1) !dbg !355 {
entry:
  %self = alloca i64, align 8, !dbg !352
  store i64 %0, ptr %self, align 8, !dbg !352
  %name = alloca i64, align 8, !dbg !352
  store i64 %1, ptr %name, align 8, !dbg !352
  %i = alloca i64, align 8, !dbg !358
  %self1 = load i64, ptr %self, align 8, !dbg !358, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !358
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 75, !dbg !358
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !358
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !358
  store i64 %call, ptr %i, align 8, !dbg !358, !tbaa !11
    #dbg_declare(ptr %i, !357, !DIExpression(), !359)
  br label %while.cond, !dbg !360

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !360, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !360
  %gt.i64 = zext i1 %gt to i64, !dbg !360
  %cond = trunc i64 %gt.i64 to i1, !dbg !360
  br i1 %cond, label %while.body, label %while.end, !dbg !360

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !361, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !361
  store i64 %sub, ptr %i, align 8, !dbg !361, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !361, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !361
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 75, !dbg !361
  %foreign_fn_names7 = load i64, ptr %field6, align 8, !dbg !361
  %i8 = load i64, ptr %i, align 8, !dbg !361, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %foreign_fn_names7, i64 %i8), !dbg !361
  %name9 = load i64, ptr %name, align 8, !dbg !361, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !361
  %cond10 = trunc i64 %streq to i1, !dbg !361
  br i1 %cond10, label %then, label %else, !dbg !361

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !362

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !363, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !363
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 76, !dbg !363
  %foreign_fn_vt = load i64, ptr %field13, align 8, !dbg !363
  %i14 = load i64, ptr %i, align 8, !dbg !363, !tbaa !11
  %mul = mul i64 %i14, 2, !dbg !363
  %tget15 = call i64 @__typed_list_get_8(i64 %foreign_fn_vt, i64 %mul), !dbg !363
  ret i64 %tget15, !dbg !363

else:                                             ; preds = %while.body
  br label %merge, !dbg !363

merge:                                            ; preds = %else
  br label %while.cond, !dbg !363
}

define i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %0, i64 %1) !dbg !364 {
entry:
  %self = alloca i64, align 8, !dbg !362
  store i64 %0, ptr %self, align 8, !dbg !362
  %name = alloca i64, align 8, !dbg !362
  store i64 %1, ptr %name, align 8, !dbg !362
  %i = alloca i64, align 8, !dbg !367
  %self1 = load i64, ptr %self, align 8, !dbg !367, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !367
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 75, !dbg !367
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !367
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !367
  store i64 %call, ptr %i, align 8, !dbg !367, !tbaa !11
    #dbg_declare(ptr %i, !366, !DIExpression(), !368)
  br label %while.cond, !dbg !369

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !369, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !369
  %gt.i64 = zext i1 %gt to i64, !dbg !369
  %cond = trunc i64 %gt.i64 to i1, !dbg !369
  br i1 %cond, label %while.body, label %while.end, !dbg !369

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !370, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !370
  store i64 %sub, ptr %i, align 8, !dbg !370, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !370, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !370
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 75, !dbg !370
  %foreign_fn_names7 = load i64, ptr %field6, align 8, !dbg !370
  %i8 = load i64, ptr %i, align 8, !dbg !370, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %foreign_fn_names7, i64 %i8), !dbg !370
  %name9 = load i64, ptr %name, align 8, !dbg !370, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !370
  %cond10 = trunc i64 %streq to i1, !dbg !370
  br i1 %cond10, label %then, label %else, !dbg !370

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !371

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !372
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 76, !dbg !372
  %foreign_fn_vt = load i64, ptr %field13, align 8, !dbg !372
  %i14 = load i64, ptr %i, align 8, !dbg !372, !tbaa !11
  %mul = mul i64 %i14, 2, !dbg !372
  %add = add i64 %mul, 1, !dbg !372
  %tget15 = call i64 @__typed_list_get_8(i64 %foreign_fn_vt, i64 %add), !dbg !372
  ret i64 %tget15, !dbg !372

else:                                             ; preds = %while.body
  br label %merge, !dbg !372

merge:                                            ; preds = %else
  br label %while.cond, !dbg !372
}

define i64 @CodegenCtx.is_foreign_fn(i64 %0, i64 %1) !dbg !373 {
entry:
  %self = alloca i64, align 8, !dbg !371
  store i64 %0, ptr %self, align 8, !dbg !371
  %name = alloca i64, align 8, !dbg !371
  store i64 %1, ptr %name, align 8, !dbg !371
  %i = alloca i64, align 8, !dbg !376
  %self1 = load i64, ptr %self, align 8, !dbg !376, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !376
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 75, !dbg !376
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !376
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !376
  store i64 %call, ptr %i, align 8, !dbg !376, !tbaa !11
    #dbg_declare(ptr %i, !375, !DIExpression(), !377)
  br label %while.cond, !dbg !378

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !378, !tbaa !11
  %gt = icmp sgt i64 %i2, 0, !dbg !378
  %gt.i64 = zext i1 %gt to i64, !dbg !378
  %cond = trunc i64 %gt.i64 to i1, !dbg !378
  br i1 %cond, label %while.body, label %while.end, !dbg !378

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !379, !tbaa !11
  %sub = sub i64 %i3, 1, !dbg !379
  store i64 %sub, ptr %i, align 8, !dbg !379, !tbaa !11
  %self4 = load i64, ptr %self, align 8, !dbg !379, !tbaa !11
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !379
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 75, !dbg !379
  %foreign_fn_names7 = load i64, ptr %field6, align 8, !dbg !379
  %i8 = load i64, ptr %i, align 8, !dbg !379, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %foreign_fn_names7, i64 %i8), !dbg !379
  %name9 = load i64, ptr %name, align 8, !dbg !379, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name9), !dbg !379
  %cond10 = trunc i64 %streq to i1, !dbg !379
  br i1 %cond10, label %then, label %else, !dbg !379

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !380

then:                                             ; preds = %while.body
  ret i64 1, !dbg !381

else:                                             ; preds = %while.body
  br label %merge, !dbg !381

merge:                                            ; preds = %else
  br label %while.cond, !dbg !381
}

define i64 @CodegenCtx.pre_register_payload_enum_types(i64 %0) !dbg !382 {
entry:
  %self = alloca i64, align 8, !dbg !380
  store i64 %0, ptr %self, align 8, !dbg !380
  %call = call i64 @abi_is_typed(), !dbg !380
  %eq = icmp eq i64 %call, 0, !dbg !380
  %eq.i64 = zext i1 %eq to i64, !dbg !380
  %cond = trunc i64 %eq.i64 to i1, !dbg !380
  br i1 %cond, label %then, label %else, !dbg !380

then:                                             ; preds = %entry
  ret i64 0, !dbg !396

else:                                             ; preds = %entry
  br label %merge, !dbg !396

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !397
  store i64 0, ptr %i, align 8, !dbg !397, !tbaa !11
    #dbg_declare(ptr %i, !384, !DIExpression(), !398)
  %self1 = load i64, ptr %self, align 8, !dbg !399, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !399
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !399
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !399
  %call2 = call i64 @List.len(i64 %enum_payload_types), !dbg !399
  %n = alloca i64, align 8, !dbg !399
  store i64 %call2, ptr %n, align 8, !dbg !399
    #dbg_declare(ptr %n, !385, !DIExpression(), !400)
  %self3 = load i64, ptr %self, align 8, !dbg !401, !tbaa !11
  %call4 = call i64 @codegen_target_ty_size(i64 %self3), !dbg !401
  %word_ty = alloca i64, align 8, !dbg !401
  store i64 %call4, ptr %word_ty, align 8, !dbg !401
    #dbg_declare(ptr %word_ty, !386, !DIExpression(), !402)
  %etypes = alloca i64, align 8, !dbg !403
  %call5 = call i64 @List.new(), !dbg !403
  store i64 %call5, ptr %etypes, align 8, !dbg !403, !tbaa !11
    #dbg_declare(ptr %etypes, !387, !DIExpression(), !404)
  %etypes6 = load i64, ptr %etypes, align 8, !dbg !403, !tbaa !11
  %self7 = load i64, ptr %self, align 8, !dbg !403, !tbaa !11
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !403
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !403
  %ty_i8 = load i64, ptr %field9, align 8, !dbg !403
  %call10 = call i64 @List.push(i64 %etypes6, i64 %ty_i8), !dbg !403
  %etypes11 = load i64, ptr %etypes, align 8, !dbg !403, !tbaa !11
  %call12 = call i64 @List.push(i64 %etypes11, i64 %call4), !dbg !403
  %ctor_param_types = alloca i64, align 8, !dbg !405
  %call13 = call i64 @List.new(), !dbg !405
  store i64 %call13, ptr %ctor_param_types, align 8, !dbg !405, !tbaa !11
    #dbg_declare(ptr %ctor_param_types, !388, !DIExpression(), !406)
  %ctor_param_types14 = load i64, ptr %ctor_param_types, align 8, !dbg !405, !tbaa !11
  %call15 = call i64 @List.push(i64 %ctor_param_types14, i64 %call4), !dbg !405
  %self16 = load i64, ptr %self, align 8, !dbg !407, !tbaa !11
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !407
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 13, !dbg !407
  %ty_ptr = load i64, ptr %field18, align 8, !dbg !407
  %ctor_param_types19 = load i64, ptr %ctor_param_types, align 8, !dbg !407, !tbaa !11
  %call20 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr, i64 %ctor_param_types19, i64 0), !dbg !407
  %payload_ctor_fn_ty = alloca i64, align 8, !dbg !407
  store i64 %call20, ptr %payload_ctor_fn_ty, align 8, !dbg !407
    #dbg_declare(ptr %payload_ctor_fn_ty, !389, !DIExpression(), !408)
  %empty_param_types = alloca i64, align 8, !dbg !409
  %call21 = call i64 @List.new(), !dbg !409
  store i64 %call21, ptr %empty_param_types, align 8, !dbg !409, !tbaa !11
    #dbg_declare(ptr %empty_param_types, !390, !DIExpression(), !410)
  %self22 = load i64, ptr %self, align 8, !dbg !411, !tbaa !11
  %s.ptr23 = inttoptr i64 %self22 to ptr, !dbg !411
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 13, !dbg !411
  %ty_ptr25 = load i64, ptr %field24, align 8, !dbg !411
  %empty_param_types26 = load i64, ptr %empty_param_types, align 8, !dbg !411, !tbaa !11
  %call27 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr25, i64 %empty_param_types26, i64 0), !dbg !411
  %nullary_ctor_fn_ty = alloca i64, align 8, !dbg !411
  store i64 %call27, ptr %nullary_ctor_fn_ty, align 8, !dbg !411
    #dbg_declare(ptr %nullary_ctor_fn_ty, !391, !DIExpression(), !412)
  br label %while.cond, !dbg !413

while.cond:                                       ; preds = %merge46, %merge
  %i28 = load i64, ptr %i, align 8, !dbg !413, !tbaa !11
  %lt = icmp slt i64 %i28, %call2, !dbg !413
  %lt.i64 = zext i1 %lt to i64, !dbg !413
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !413
  br i1 %cond29, label %while.body, label %while.end, !dbg !413

while.body:                                       ; preds = %while.cond
  %self30 = load i64, ptr %self, align 8, !dbg !414, !tbaa !11
  %s.ptr31 = inttoptr i64 %self30 to ptr, !dbg !414
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 23, !dbg !414
  %enum_type_names = load i64, ptr %field32, align 8, !dbg !414
  %i33 = load i64, ptr %i, align 8, !dbg !414, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %enum_type_names, i64 %i33), !dbg !414
  %tn = alloca i64, align 8, !dbg !414
  store i64 %tget, ptr %tn, align 8, !dbg !414
    #dbg_declare(ptr %tn, !392, !DIExpression(), !415)
  %self34 = load i64, ptr %self, align 8, !dbg !414, !tbaa !11
  %s.ptr35 = inttoptr i64 %self34 to ptr, !dbg !414
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 26, !dbg !414
  %enum_payload_types37 = load i64, ptr %field36, align 8, !dbg !414
  %i38 = load i64, ptr %i, align 8, !dbg !414, !tbaa !11
  %tget39 = call i64 @__typed_list_get_8(i64 %enum_payload_types37, i64 %i38), !dbg !414
  %call40 = call i64 @str_eq(i64 %tget39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !414
  %eq41 = icmp eq i64 %call40, 0, !dbg !414
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !414
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !414
  br i1 %cond43, label %then44, label %else45, !dbg !414

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !416, !tbaa !11
  br label %while.cond64, !dbg !417

then44:                                           ; preds = %while.body
  %self47 = load i64, ptr %self, align 8, !dbg !414, !tbaa !11
  %call48 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %self47, i64 %tget), !dbg !414
  %eq49 = icmp eq i64 %call48, 0, !dbg !414
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !414
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !414
  br i1 %cond51, label %then52, label %else53, !dbg !414

else45:                                           ; preds = %while.body
  br label %merge46, !dbg !418

merge46:                                          ; preds = %else45, %merge54
  %ifval62 = phi i64 [ %ifval, %merge54 ], [ 0, %else45 ], !dbg !418
  %i63 = load i64, ptr %i, align 8, !dbg !419, !tbaa !11
  %add = add i64 %i63, 1, !dbg !419
  store i64 %add, ptr %i, align 8, !dbg !419, !tbaa !11
  br label %while.cond, !dbg !419

then52:                                           ; preds = %then44
  %self55 = load i64, ptr %self, align 8, !dbg !418, !tbaa !11
  %s.ptr56 = inttoptr i64 %self55 to ptr, !dbg !418
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !418
  %llvm_ctx = load i64, ptr %field57, align 8, !dbg !418
  %etypes58 = load i64, ptr %etypes, align 8, !dbg !418, !tbaa !11
  %call59 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, i64 %tget, i64 %etypes58, i64 0), !dbg !418
  %et = alloca i64, align 8, !dbg !418
  store i64 %call59, ptr %et, align 8, !dbg !418
    #dbg_declare(ptr %et, !393, !DIExpression(), !420)
  %self60 = load i64, ptr %self, align 8, !dbg !418, !tbaa !11
  %call61 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %self60, i64 %tget, i64 %call59), !dbg !418
  br label %merge54, !dbg !418

else53:                                           ; preds = %then44
  br label %merge54, !dbg !418

merge54:                                          ; preds = %else53, %then52
  %ifval = phi i64 [ %call61, %then52 ], [ 0, %else53 ], !dbg !418
  br label %merge46, !dbg !418

while.cond64:                                     ; preds = %merge83, %while.end
  %i67 = load i64, ptr %i, align 8, !dbg !417, !tbaa !11
  %lt68 = icmp slt i64 %i67, %call2, !dbg !417
  %lt.i6469 = zext i1 %lt68 to i64, !dbg !417
  %cond70 = trunc i64 %lt.i6469 to i1, !dbg !417
  br i1 %cond70, label %while.body65, label %while.end66, !dbg !417

while.body65:                                     ; preds = %while.cond64
  %self71 = load i64, ptr %self, align 8, !dbg !421, !tbaa !11
  %s.ptr72 = inttoptr i64 %self71 to ptr, !dbg !421
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 23, !dbg !421
  %enum_type_names74 = load i64, ptr %field73, align 8, !dbg !421
  %i75 = load i64, ptr %i, align 8, !dbg !421, !tbaa !11
  %tget76 = call i64 @__typed_list_get_8(i64 %enum_type_names74, i64 %i75), !dbg !421
  %tn77 = alloca i64, align 8, !dbg !421
  store i64 %tget76, ptr %tn77, align 8, !dbg !421
    #dbg_declare(ptr %tn77, !394, !DIExpression(), !422)
  %self78 = load i64, ptr %self, align 8, !dbg !421, !tbaa !11
  %call79 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %self78, i64 %tget76), !dbg !421
  %ne = icmp ne i64 %call79, 0, !dbg !421
  %ne.i64 = zext i1 %ne to i64, !dbg !421
  %cond80 = trunc i64 %ne.i64 to i1, !dbg !421
  br i1 %cond80, label %then81, label %else82, !dbg !421

while.end66:                                      ; preds = %while.cond64
  ret i64 0, !dbg !423

then81:                                           ; preds = %while.body65
  %self84 = load i64, ptr %self, align 8, !dbg !424, !tbaa !11
  %s.ptr85 = inttoptr i64 %self84 to ptr, !dbg !424
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 24, !dbg !424
  %enum_variant_names = load i64, ptr %field86, align 8, !dbg !424
  %i87 = load i64, ptr %i, align 8, !dbg !424, !tbaa !11
  %tget88 = call i64 @__typed_list_get_8(i64 %enum_variant_names, i64 %i87), !dbg !424
  %call89 = call i64 @vela_str_concat3(i64 %tget76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %tget88), !dbg !424
  %qualified = alloca i64, align 8, !dbg !424
  store i64 %call89, ptr %qualified, align 8, !dbg !424
    #dbg_declare(ptr %qualified, !395, !DIExpression(), !425)
  %self90 = load i64, ptr %self, align 8, !dbg !424, !tbaa !11
  %call91 = call i64 @CodegenCtx.lookup_fn_type(i64 %self90, i64 %call89), !dbg !424
  %eq92 = icmp eq i64 %call91, 0, !dbg !424
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !424
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !424
  br i1 %cond94, label %then95, label %else96, !dbg !424

else82:                                           ; preds = %while.body65
  br label %merge83, !dbg !424

merge83:                                          ; preds = %else82, %merge97
  %ifval117 = phi i64 [ %ifval116, %merge97 ], [ 0, %else82 ], !dbg !424
  %i118 = load i64, ptr %i, align 8, !dbg !423, !tbaa !11
  %add119 = add i64 %i118, 1, !dbg !423
  store i64 %add119, ptr %i, align 8, !dbg !423, !tbaa !11
  br label %while.cond64, !dbg !423

then95:                                           ; preds = %then81
  %self98 = load i64, ptr %self, align 8, !dbg !424, !tbaa !11
  %s.ptr99 = inttoptr i64 %self98 to ptr, !dbg !424
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 26, !dbg !424
  %enum_payload_types101 = load i64, ptr %field100, align 8, !dbg !424
  %i102 = load i64, ptr %i, align 8, !dbg !424, !tbaa !11
  %tget103 = call i64 @__typed_list_get_8(i64 %enum_payload_types101, i64 %i102), !dbg !424
  %call104 = call i64 @str_eq(i64 %tget103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !424
  %eq105 = icmp eq i64 %call104, 0, !dbg !424
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !424
  %cond107 = trunc i64 %eq.i64106 to i1, !dbg !424
  br i1 %cond107, label %then108, label %else109, !dbg !424

else96:                                           ; preds = %then81
  br label %merge97, !dbg !424

merge97:                                          ; preds = %else96, %merge110
  %ifval116 = phi i64 [ %ifval115, %merge110 ], [ 0, %else96 ], !dbg !424
  br label %merge83, !dbg !424

then108:                                          ; preds = %then95
  %self111 = load i64, ptr %self, align 8, !dbg !424, !tbaa !11
  %call112 = call i64 @CodegenCtx.register_fn_type(i64 %self111, i64 %call89, i64 %call20), !dbg !424
  br label %merge110, !dbg !424

else109:                                          ; preds = %then95
  %self113 = load i64, ptr %self, align 8, !dbg !424, !tbaa !11
  %call114 = call i64 @CodegenCtx.register_fn_type(i64 %self113, i64 %call89, i64 %call27), !dbg !424
  br label %merge110, !dbg !424

merge110:                                         ; preds = %else109, %then108
  %ifval115 = phi i64 [ %call112, %then108 ], [ %call114, %else109 ], !dbg !424
  br label %merge97, !dbg !424
}

declare i64 @codegen_target_ty_size(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_starts_with_prefix", linkageName: "target_starts_with_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 87, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "plen", scope: !2, file: !1, line: 88, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 90, type: !7)
!10 = !DILocation(line: 87, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 87, scope: !2)
!16 = !DILocation(line: 88, column: 5, scope: !2)
!17 = !DILocation(line: 88, scope: !2)
!18 = !DILocation(line: 89, column: 22, scope: !2)
!19 = !DILocation(line: 90, column: 5, scope: !2)
!20 = !DILocation(line: 90, scope: !2)
!21 = !DILocation(line: 91, column: 5, scope: !2)
!22 = !DILocation(line: 95, column: 5, scope: !2)
!23 = !DILocation(line: 92, column: 50, scope: !2)
!24 = !DILocation(line: 93, column: 11, scope: !2)
!25 = distinct !DISubprogram(name: "codegen_str_contains", linkageName: "codegen_str_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29, !30, !31, !32}
!27 = !DILocalVariable(name: "slen", scope: !25, file: !1, line: 99, type: !7)
!28 = !DILocalVariable(name: "sublen", scope: !25, file: !1, line: 100, type: !7)
!29 = !DILocalVariable(name: "i", scope: !25, file: !1, line: 102, type: !7)
!30 = !DILocalVariable(name: "limit", scope: !25, file: !1, line: 103, type: !7)
!31 = !DILocalVariable(name: "matched", scope: !25, file: !1, line: 105, type: !7)
!32 = !DILocalVariable(name: "j", scope: !25, file: !1, line: 106, type: !7)
!33 = !DILocation(line: 99, column: 5, scope: !25)
!34 = !DILocation(line: 99, scope: !25)
!35 = !DILocation(line: 100, column: 5, scope: !25)
!36 = !DILocation(line: 100, scope: !25)
!37 = !DILocation(line: 101, column: 24, scope: !25)
!38 = !DILocation(line: 102, column: 5, scope: !25)
!39 = !DILocation(line: 102, scope: !25)
!40 = !DILocation(line: 103, column: 5, scope: !25)
!41 = !DILocation(line: 103, scope: !25)
!42 = !DILocation(line: 104, column: 5, scope: !25)
!43 = !DILocation(line: 105, column: 9, scope: !25)
!44 = !DILocation(line: 105, scope: !25)
!45 = !DILocation(line: 106, column: 9, scope: !25)
!46 = !DILocation(line: 106, scope: !25)
!47 = !DILocation(line: 107, column: 9, scope: !25)
!48 = !DILocation(line: 118, column: 5, scope: !25)
!49 = !DILocation(line: 112, column: 19, scope: !25)
!50 = !DILocation(line: 109, column: 25, scope: !25)
!51 = !DILocation(line: 110, column: 19, scope: !25)
!52 = !DILocation(line: 115, column: 22, scope: !25)
!53 = !DILocation(line: 116, column: 11, scope: !25)
!54 = distinct !DISubprogram(name: "codegen_str_ends_with", linkageName: "codegen_str_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59}
!56 = !DILocalVariable(name: "slen", scope: !54, file: !1, line: 122, type: !7)
!57 = !DILocalVariable(name: "suflen", scope: !54, file: !1, line: 123, type: !7)
!58 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 125, type: !7)
!59 = !DILocalVariable(name: "start", scope: !54, file: !1, line: 126, type: !7)
!60 = !DILocation(line: 122, column: 5, scope: !54)
!61 = !DILocation(line: 122, scope: !54)
!62 = !DILocation(line: 123, column: 5, scope: !54)
!63 = !DILocation(line: 123, scope: !54)
!64 = !DILocation(line: 124, column: 24, scope: !54)
!65 = !DILocation(line: 125, column: 5, scope: !54)
!66 = !DILocation(line: 125, scope: !54)
!67 = !DILocation(line: 126, column: 5, scope: !54)
!68 = !DILocation(line: 126, scope: !54)
!69 = !DILocation(line: 127, column: 5, scope: !54)
!70 = !DILocation(line: 131, column: 5, scope: !54)
!71 = !DILocation(line: 128, column: 58, scope: !54)
!72 = !DILocation(line: 129, column: 11, scope: !54)
!73 = distinct !DISubprogram(name: "CodegenCtx.new", linkageName: "CodegenCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86}
!75 = !DILocalVariable(name: "ctx", scope: !73, file: !1, line: 276, type: !7)
!76 = !DILocalVariable(name: "m", scope: !73, file: !1, line: 277, type: !7)
!77 = !DILocalVariable(name: "tm", scope: !73, file: !1, line: 280, type: !7)
!78 = !DILocalVariable(name: "b", scope: !73, file: !1, line: 283, type: !7)
!79 = !DILocalVariable(name: "tflags", scope: !73, file: !1, line: 286, type: !7)
!80 = !DILocalVariable(name: "dib", scope: !73, file: !1, line: 299, type: !7)
!81 = !DILocalVariable(name: "dif", scope: !73, file: !1, line: 300, type: !7)
!82 = !DILocalVariable(name: "dicu", scope: !73, file: !1, line: 301, type: !7)
!83 = !DILocalVariable(name: "dt_i64", scope: !73, file: !1, line: 309, type: !7)
!84 = !DILocalVariable(name: "dt_f64", scope: !73, file: !1, line: 310, type: !7)
!85 = !DILocalVariable(name: "dt_bool", scope: !73, file: !1, line: 311, type: !7)
!86 = !DILocalVariable(name: "dt_ptr", scope: !73, file: !1, line: 312, type: !7)
!87 = !DILocation(line: 276, column: 9, scope: !73)
!88 = !DILocation(line: 276, scope: !73)
!89 = !DILocation(line: 277, column: 9, scope: !73)
!90 = !DILocation(line: 277, scope: !73)
!91 = !DILocation(line: 280, column: 9, scope: !73)
!92 = !DILocation(line: 280, scope: !73)
!93 = !DILocation(line: 283, column: 9, scope: !73)
!94 = !DILocation(line: 283, scope: !73)
!95 = !DILocation(line: 286, column: 9, scope: !73)
!96 = !DILocation(line: 286, scope: !73)
!97 = !DILocation(line: 287, column: 62, scope: !73)
!98 = !DILocation(line: 292, column: 69, scope: !73)
!99 = !DILocation(line: 288, column: 70, scope: !73)
!100 = !DILocation(line: 289, column: 71, scope: !73)
!101 = !DILocation(line: 290, column: 68, scope: !73)
!102 = !DILocation(line: 291, column: 68, scope: !73)
!103 = !DILocation(line: 294, column: 62, scope: !73)
!104 = !DILocation(line: 296, column: 64, scope: !73)
!105 = !DILocation(line: 299, column: 9, scope: !73)
!106 = !DILocation(line: 299, scope: !73)
!107 = !DILocation(line: 300, column: 9, scope: !73)
!108 = !DILocation(line: 300, scope: !73)
!109 = !DILocation(line: 301, column: 9, scope: !73)
!110 = !DILocation(line: 301, scope: !73)
!111 = !DILocation(line: 309, column: 9, scope: !73)
!112 = !DILocation(line: 309, scope: !73)
!113 = !DILocation(line: 310, column: 9, scope: !73)
!114 = !DILocation(line: 310, scope: !73)
!115 = !DILocation(line: 311, column: 9, scope: !73)
!116 = !DILocation(line: 311, scope: !73)
!117 = !DILocation(line: 312, column: 9, scope: !73)
!118 = !DILocation(line: 312, scope: !73)
!119 = !DILocation(line: 314, column: 9, scope: !73)
!120 = !DILocation(line: 295, column: 64, scope: !73)
!121 = distinct !DISubprogram(name: "CodegenCtx.dispose", linkageName: "CodegenCtx.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = distinct !DISubprogram(name: "CodegenCtx.get_module", linkageName: "CodegenCtx.get_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 418, column: 9, scope: !122)
!124 = distinct !DISubprogram(name: "CodegenCtx.get_target_machine", linkageName: "CodegenCtx.get_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 423, column: 9, scope: !124)
!126 = distinct !DISubprogram(name: "CodegenCtx.get_context", linkageName: "CodegenCtx.get_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 428, column: 9, scope: !126)
!128 = distinct !DISubprogram(name: "CodegenCtx.get_builder", linkageName: "CodegenCtx.get_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 433, column: 9, scope: !128)
!130 = distinct !DISubprogram(name: "CodegenCtx.get_ptr_bits", linkageName: "CodegenCtx.get_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 439, column: 9, scope: !130)
!132 = distinct !DISubprogram(name: "CodegenCtx.get_ty_size", linkageName: "CodegenCtx.get_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !133)
!133 = !{!134}
!134 = !DILocalVariable(name: "bits", scope: !132, file: !1, line: 444, type: !7)
!135 = !DILocation(line: 444, column: 9, scope: !132)
!136 = !DILocation(line: 444, scope: !132)
!137 = !DILocation(line: 445, column: 25, scope: !132)
!138 = !DILocation(line: 446, column: 25, scope: !132)
!139 = !DILocation(line: 447, column: 9, scope: !132)
!140 = distinct !DISubprogram(name: "CodegenCtx.get_is_bare_metal", linkageName: "CodegenCtx.get_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 453, column: 9, scope: !140)
!142 = distinct !DISubprogram(name: "CodegenCtx.get_is_avr", linkageName: "CodegenCtx.get_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 458, column: 9, scope: !142)
!144 = distinct !DISubprogram(name: "CodegenCtx.print_ir", linkageName: "CodegenCtx.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 463, column: 9, scope: !144)
!146 = distinct !DISubprogram(name: "CodegenCtx.verify", linkageName: "CodegenCtx.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148}
!148 = !DILocalVariable(name: "result", scope: !146, file: !1, line: 468, type: !7)
!149 = !DILocation(line: 468, column: 9, scope: !146)
!150 = !DILocation(line: 468, scope: !146)
!151 = !DILocation(line: 469, column: 9, scope: !146)
!152 = distinct !DISubprogram(name: "CodegenCtx.register_fn_ret_type", linkageName: "CodegenCtx.register_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_ret_type", linkageName: "CodegenCtx.lookup_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "i", scope: !153, file: !1, line: 492, type: !7)
!156 = !DILocation(line: 492, column: 9, scope: !153)
!157 = !DILocation(line: 492, scope: !153)
!158 = !DILocation(line: 493, column: 9, scope: !153)
!159 = !DILocation(line: 494, column: 15, scope: !153)
!160 = !DILocation(line: 499, column: 9, scope: !153)
!161 = !DILocation(line: 496, column: 17, scope: !153)
!162 = distinct !DISubprogram(name: "CodegenCtx.register_trait_method", linkageName: "CodegenCtx.register_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = distinct !DISubprogram(name: "CodegenCtx.lookup_trait_method_count", linkageName: "CodegenCtx.lookup_trait_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166}
!165 = !DILocalVariable(name: "count", scope: !163, file: !1, line: 515, type: !7)
!166 = !DILocalVariable(name: "i", scope: !163, file: !1, line: 516, type: !7)
!167 = !DILocation(line: 515, column: 9, scope: !163)
!168 = !DILocation(line: 515, scope: !163)
!169 = !DILocation(line: 516, column: 9, scope: !163)
!170 = !DILocation(line: 516, scope: !163)
!171 = !DILocation(line: 517, column: 9, scope: !163)
!172 = !DILocation(line: 518, column: 15, scope: !163)
!173 = !DILocation(line: 523, column: 9, scope: !163)
!174 = !DILocation(line: 520, column: 23, scope: !163)
!175 = distinct !DISubprogram(name: "CodegenCtx.has_trait_method", linkageName: "CodegenCtx.has_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177}
!177 = !DILocalVariable(name: "i", scope: !175, file: !1, line: 528, type: !7)
!178 = !DILocation(line: 528, column: 9, scope: !175)
!179 = !DILocation(line: 528, scope: !175)
!180 = !DILocation(line: 529, column: 9, scope: !175)
!181 = !DILocation(line: 530, column: 15, scope: !175)
!182 = !DILocation(line: 535, column: 9, scope: !175)
!183 = !DILocation(line: 532, column: 17, scope: !175)
!184 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_name", linkageName: "CodegenCtx.resolve_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!185 = !DILocation(line: 550, column: 29, scope: !184)
!186 = !DILocation(line: 551, column: 29, scope: !184)
!187 = !DILocation(line: 552, column: 27, scope: !184)
!188 = !DILocation(line: 553, column: 27, scope: !184)
!189 = !DILocation(line: 554, column: 28, scope: !184)
!190 = !DILocation(line: 555, column: 28, scope: !184)
!191 = !DILocation(line: 556, column: 28, scope: !184)
!192 = !DILocation(line: 557, column: 28, scope: !184)
!193 = !DILocation(line: 558, column: 28, scope: !184)
!194 = !DILocation(line: 559, column: 28, scope: !184)
!195 = !DILocation(line: 560, column: 30, scope: !184)
!196 = !DILocation(line: 561, column: 30, scope: !184)
!197 = !DILocation(line: 562, column: 28, scope: !184)
!198 = !DILocation(line: 563, column: 28, scope: !184)
!199 = !DILocation(line: 568, column: 31, scope: !184)
!200 = !DILocation(line: 569, column: 29, scope: !184)
!201 = !DILocation(line: 571, column: 9, scope: !184)
!202 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_expr", linkageName: "CodegenCtx.resolve_type_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 589, column: 33, scope: !202)
!204 = !DILocation(line: 591, column: 9, scope: !202)
!205 = !DILocation(line: 578, column: 17, scope: !202)
!206 = !DILocation(line: 580, column: 34, scope: !202)
!207 = !DILocation(line: 581, column: 37, scope: !202)
!208 = !DILocation(line: 582, column: 36, scope: !202)
!209 = !DILocation(line: 583, column: 36, scope: !202)
!210 = !DILocation(line: 584, column: 35, scope: !202)
!211 = !DILocation(line: 588, column: 38, scope: !202)
!212 = distinct !DISubprogram(name: "CodegenCtx.error", linkageName: "CodegenCtx.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = !DILocation(line: 597, column: 21, scope: !212)
!214 = distinct !DISubprogram(name: "CodegenCtx.register_enum_tag", linkageName: "CodegenCtx.register_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!215 = distinct !DISubprogram(name: "CodegenCtx.register_enum_payload", linkageName: "CodegenCtx.register_enum_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_tag", linkageName: "CodegenCtx.lookup_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218}
!218 = !DILocalVariable(name: "i", scope: !216, file: !1, line: 620, type: !7)
!219 = !DILocation(line: 620, column: 9, scope: !216)
!220 = !DILocation(line: 620, scope: !216)
!221 = !DILocation(line: 621, column: 9, scope: !216)
!222 = !DILocation(line: 622, column: 15, scope: !216)
!223 = !DILocation(line: 627, column: 9, scope: !216)
!224 = !DILocation(line: 624, column: 17, scope: !216)
!225 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_payload_type", linkageName: "CodegenCtx.lookup_enum_payload_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !226)
!226 = !{!227}
!227 = !DILocalVariable(name: "i", scope: !225, file: !1, line: 632, type: !7)
!228 = !DILocation(line: 632, column: 9, scope: !225)
!229 = !DILocation(line: 632, scope: !225)
!230 = !DILocation(line: 633, column: 9, scope: !225)
!231 = !DILocation(line: 634, column: 15, scope: !225)
!232 = !DILocation(line: 639, column: 9, scope: !225)
!233 = !DILocation(line: 636, column: 17, scope: !225)
!234 = distinct !DISubprogram(name: "CodegenCtx.register_struct_field", linkageName: "CodegenCtx.register_struct_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!235 = distinct !DISubprogram(name: "CodegenCtx.register_struct_count", linkageName: "CodegenCtx.register_struct_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!236 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_index", linkageName: "CodegenCtx.lookup_struct_field_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !237)
!237 = !{!238}
!238 = !DILocalVariable(name: "i", scope: !236, file: !1, line: 661, type: !7)
!239 = !DILocation(line: 661, column: 9, scope: !236)
!240 = !DILocation(line: 661, scope: !236)
!241 = !DILocation(line: 662, column: 9, scope: !236)
!242 = !DILocation(line: 663, column: 15, scope: !236)
!243 = !DILocation(line: 668, column: 9, scope: !236)
!244 = !DILocation(line: 665, column: 17, scope: !236)
!245 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_type", linkageName: "CodegenCtx.lookup_struct_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247}
!247 = !DILocalVariable(name: "i", scope: !245, file: !1, line: 672, type: !7)
!248 = !DILocation(line: 672, column: 9, scope: !245)
!249 = !DILocation(line: 672, scope: !245)
!250 = !DILocation(line: 673, column: 9, scope: !245)
!251 = !DILocation(line: 674, column: 15, scope: !245)
!252 = !DILocation(line: 679, column: 9, scope: !245)
!253 = !DILocation(line: 676, column: 17, scope: !245)
!254 = distinct !DISubprogram(name: "CodegenCtx.register_struct_endianness", linkageName: "CodegenCtx.register_struct_endianness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_endianness", linkageName: "CodegenCtx.lookup_struct_endianness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257}
!257 = !DILocalVariable(name: "i", scope: !255, file: !1, line: 689, type: !7)
!258 = !DILocation(line: 689, column: 9, scope: !255)
!259 = !DILocation(line: 689, scope: !255)
!260 = !DILocation(line: 690, column: 9, scope: !255)
!261 = !DILocation(line: 691, column: 15, scope: !255)
!262 = !DILocation(line: 696, column: 9, scope: !255)
!263 = !DILocation(line: 693, column: 17, scope: !255)
!264 = distinct !DISubprogram(name: "CodegenCtx.register_struct_alignment", linkageName: "CodegenCtx.register_struct_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_alignment", linkageName: "CodegenCtx.lookup_struct_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267}
!267 = !DILocalVariable(name: "i", scope: !265, file: !1, line: 706, type: !7)
!268 = !DILocation(line: 706, column: 9, scope: !265)
!269 = !DILocation(line: 706, scope: !265)
!270 = !DILocation(line: 707, column: 9, scope: !265)
!271 = !DILocation(line: 708, column: 15, scope: !265)
!272 = !DILocation(line: 713, column: 9, scope: !265)
!273 = !DILocation(line: 710, column: 17, scope: !265)
!274 = distinct !DISubprogram(name: "CodegenCtx.register_struct_size_assert", linkageName: "CodegenCtx.register_struct_size_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_size_assert", linkageName: "CodegenCtx.lookup_struct_size_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !276)
!276 = !{!277}
!277 = !DILocalVariable(name: "i", scope: !275, file: !1, line: 723, type: !7)
!278 = !DILocation(line: 723, column: 9, scope: !275)
!279 = !DILocation(line: 723, scope: !275)
!280 = !DILocation(line: 724, column: 9, scope: !275)
!281 = !DILocation(line: 725, column: 15, scope: !275)
!282 = !DILocation(line: 730, column: 9, scope: !275)
!283 = !DILocation(line: 727, column: 17, scope: !275)
!284 = distinct !DISubprogram(name: "CodegenCtx.resolve_vela_to_llvm_type", linkageName: "CodegenCtx.resolve_vela_to_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!285 = !DILocation(line: 739, column: 29, scope: !284)
!286 = !DILocation(line: 740, column: 29, scope: !284)
!287 = !DILocation(line: 741, column: 61, scope: !284)
!288 = !DILocation(line: 742, column: 45, scope: !284)
!289 = !DILocation(line: 743, column: 45, scope: !284)
!290 = !DILocation(line: 744, column: 45, scope: !284)
!291 = !DILocation(line: 745, column: 28, scope: !284)
!292 = !DILocation(line: 746, column: 28, scope: !284)
!293 = !DILocation(line: 747, column: 71, scope: !284)
!294 = !DILocation(line: 748, column: 46, scope: !284)
!295 = !DILocation(line: 751, column: 41, scope: !284)
!296 = !DILocation(line: 753, column: 55, scope: !284)
!297 = !DILocation(line: 754, column: 52, scope: !284)
!298 = !DILocation(line: 757, column: 9, scope: !284)
!299 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_count", linkageName: "CodegenCtx.lookup_struct_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !300)
!300 = !{!301}
!301 = !DILocalVariable(name: "i", scope: !299, file: !1, line: 785, type: !7)
!302 = !DILocation(line: 780, column: 9, scope: !303)
!303 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_type", linkageName: "CodegenCtx.lookup_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !304)
!304 = !{!305}
!305 = !DILocalVariable(name: "i", scope: !303, file: !1, line: 773, type: !7)
!306 = !DILocation(line: 785, column: 9, scope: !299)
!307 = !DILocation(line: 785, scope: !299)
!308 = !DILocation(line: 786, column: 9, scope: !299)
!309 = !DILocation(line: 787, column: 15, scope: !299)
!310 = !DILocation(line: 792, column: 9, scope: !299)
!311 = !DILocation(line: 789, column: 17, scope: !299)
!312 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_llvm_type", linkageName: "CodegenCtx.lookup_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !313)
!313 = !{!314}
!314 = !DILocalVariable(name: "i", scope: !312, file: !1, line: 817, type: !7)
!315 = !DILocation(line: 808, column: 9, scope: !316)
!316 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_llvm_type", linkageName: "CodegenCtx.lookup_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !317)
!317 = !{!318}
!318 = !DILocalVariable(name: "i", scope: !316, file: !1, line: 801, type: !7)
!319 = !DILocation(line: 817, column: 9, scope: !312)
!320 = !DILocation(line: 817, scope: !312)
!321 = !DILocation(line: 818, column: 9, scope: !312)
!322 = !DILocation(line: 819, column: 15, scope: !312)
!323 = !DILocation(line: 824, column: 9, scope: !312)
!324 = !DILocation(line: 821, column: 17, scope: !312)
!325 = distinct !DISubprogram(name: "CodegenCtx.resolve_fn_ret_llvm_type", linkageName: "CodegenCtx.resolve_fn_ret_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327}
!327 = !DILocalVariable(name: "ret_type", scope: !325, file: !1, line: 760, type: !7)
!328 = !DILocation(line: 760, column: 9, scope: !325)
!329 = !DILocation(line: 760, scope: !325)
!330 = !DILocation(line: 762, column: 29, scope: !325)
!331 = !DILocation(line: 763, column: 9, scope: !325)
!332 = distinct !DISubprogram(name: "CodegenCtx.register_fn_type", linkageName: "CodegenCtx.register_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!333 = !DILocation(line: 773, column: 9, scope: !303)
!334 = !DILocation(line: 773, scope: !303)
!335 = !DILocation(line: 774, column: 9, scope: !303)
!336 = !DILocation(line: 775, column: 15, scope: !303)
!337 = !DILocation(line: 777, column: 17, scope: !303)
!338 = distinct !DISubprogram(name: "CodegenCtx.register_struct_llvm_type", linkageName: "CodegenCtx.register_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!339 = !DILocation(line: 801, column: 9, scope: !316)
!340 = !DILocation(line: 801, scope: !316)
!341 = !DILocation(line: 802, column: 9, scope: !316)
!342 = !DILocation(line: 803, column: 15, scope: !316)
!343 = !DILocation(line: 805, column: 17, scope: !316)
!344 = distinct !DISubprogram(name: "CodegenCtx.register_enum_llvm_type", linkageName: "CodegenCtx.register_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!345 = distinct !DISubprogram(name: "CodegenCtx.enum_type_has_payload", linkageName: "CodegenCtx.enum_type_has_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !346)
!346 = !{!347}
!347 = !DILocalVariable(name: "i", scope: !345, file: !1, line: 828, type: !7)
!348 = !DILocation(line: 828, column: 9, scope: !345)
!349 = !DILocation(line: 828, scope: !345)
!350 = !DILocation(line: 829, column: 9, scope: !345)
!351 = !DILocation(line: 830, column: 15, scope: !345)
!352 = !DILocation(line: 835, column: 9, scope: !345)
!353 = !DILocation(line: 832, column: 17, scope: !345)
!354 = distinct !DISubprogram(name: "CodegenCtx.register_foreign_fn", linkageName: "CodegenCtx.register_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!355 = distinct !DISubprogram(name: "CodegenCtx.lookup_foreign_fn_val", linkageName: "CodegenCtx.lookup_foreign_fn_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !356)
!356 = !{!357}
!357 = !DILocalVariable(name: "i", scope: !355, file: !1, line: 852, type: !7)
!358 = !DILocation(line: 852, column: 9, scope: !355)
!359 = !DILocation(line: 852, scope: !355)
!360 = !DILocation(line: 853, column: 9, scope: !355)
!361 = !DILocation(line: 854, column: 15, scope: !355)
!362 = !DILocation(line: 859, column: 9, scope: !355)
!363 = !DILocation(line: 856, column: 17, scope: !355)
!364 = distinct !DISubprogram(name: "CodegenCtx.lookup_foreign_fn_ty", linkageName: "CodegenCtx.lookup_foreign_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !365)
!365 = !{!366}
!366 = !DILocalVariable(name: "i", scope: !364, file: !1, line: 864, type: !7)
!367 = !DILocation(line: 864, column: 9, scope: !364)
!368 = !DILocation(line: 864, scope: !364)
!369 = !DILocation(line: 865, column: 9, scope: !364)
!370 = !DILocation(line: 866, column: 15, scope: !364)
!371 = !DILocation(line: 871, column: 9, scope: !364)
!372 = !DILocation(line: 868, column: 17, scope: !364)
!373 = distinct !DISubprogram(name: "CodegenCtx.is_foreign_fn", linkageName: "CodegenCtx.is_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !374)
!374 = !{!375}
!375 = !DILocalVariable(name: "i", scope: !373, file: !1, line: 875, type: !7)
!376 = !DILocation(line: 875, column: 9, scope: !373)
!377 = !DILocation(line: 875, scope: !373)
!378 = !DILocation(line: 876, column: 9, scope: !373)
!379 = !DILocation(line: 877, column: 15, scope: !373)
!380 = !DILocation(line: 880, column: 9, scope: !373)
!381 = !DILocation(line: 878, column: 51, scope: !373)
!382 = distinct !DISubprogram(name: "CodegenCtx.pre_register_payload_enum_types", linkageName: "CodegenCtx.pre_register_payload_enum_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395}
!384 = !DILocalVariable(name: "i", scope: !382, file: !1, line: 887, type: !7)
!385 = !DILocalVariable(name: "n", scope: !382, file: !1, line: 888, type: !7)
!386 = !DILocalVariable(name: "word_ty", scope: !382, file: !1, line: 892, type: !7)
!387 = !DILocalVariable(name: "etypes", scope: !382, file: !1, line: 893, type: !7)
!388 = !DILocalVariable(name: "ctor_param_types", scope: !382, file: !1, line: 902, type: !7)
!389 = !DILocalVariable(name: "payload_ctor_fn_ty", scope: !382, file: !1, line: 904, type: !7)
!390 = !DILocalVariable(name: "empty_param_types", scope: !382, file: !1, line: 905, type: !7)
!391 = !DILocalVariable(name: "nullary_ctor_fn_ty", scope: !382, file: !1, line: 906, type: !7)
!392 = !DILocalVariable(name: "tn", scope: !382, file: !1, line: 910, type: !7)
!393 = !DILocalVariable(name: "et", scope: !382, file: !1, line: 913, type: !7)
!394 = !DILocalVariable(name: "tn", scope: !382, file: !1, line: 924, type: !7)
!395 = !DILocalVariable(name: "qualified", scope: !382, file: !1, line: 926, type: !7)
!396 = !DILocation(line: 886, column: 34, scope: !382)
!397 = !DILocation(line: 887, column: 9, scope: !382)
!398 = !DILocation(line: 887, scope: !382)
!399 = !DILocation(line: 888, column: 9, scope: !382)
!400 = !DILocation(line: 888, scope: !382)
!401 = !DILocation(line: 892, column: 9, scope: !382)
!402 = !DILocation(line: 892, scope: !382)
!403 = !DILocation(line: 893, column: 9, scope: !382)
!404 = !DILocation(line: 893, scope: !382)
!405 = !DILocation(line: 902, column: 9, scope: !382)
!406 = !DILocation(line: 902, scope: !382)
!407 = !DILocation(line: 904, column: 9, scope: !382)
!408 = !DILocation(line: 904, scope: !382)
!409 = !DILocation(line: 905, column: 9, scope: !382)
!410 = !DILocation(line: 905, scope: !382)
!411 = !DILocation(line: 906, column: 9, scope: !382)
!412 = !DILocation(line: 906, scope: !382)
!413 = !DILocation(line: 909, column: 9, scope: !382)
!414 = !DILocation(line: 910, column: 13, scope: !382)
!415 = !DILocation(line: 910, scope: !382)
!416 = !DILocation(line: 922, column: 11, scope: !382)
!417 = !DILocation(line: 923, column: 9, scope: !382)
!418 = !DILocation(line: 913, column: 21, scope: !382)
!419 = !DILocation(line: 917, column: 15, scope: !382)
!420 = !DILocation(line: 913, scope: !382)
!421 = !DILocation(line: 924, column: 13, scope: !382)
!422 = !DILocation(line: 924, scope: !382)
!423 = !DILocation(line: 935, column: 15, scope: !382)
!424 = !DILocation(line: 926, column: 17, scope: !382)
!425 = !DILocation(line: 926, scope: !382)

; ModuleID = 'bootstrap/stage2/src/codegen/codegen.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }
%Decl = type { i8, i64 }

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
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.33 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"codegen: \00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i1 @str_eq(ptr, ptr)

declare void @codegen_test_harness(ptr)

declare void @emit_isolated_worker_mains(ptr)

declare void @pre_register_capabilities_foreign_blocks(ptr, ptr)

declare void @reset_capabilities_registry()

declare i64 @target_setup(ptr, i64)

declare void @target_apply_to_module(i64, ptr, i64)

declare i64 @abi_is_typed()

declare void @dispose_target_machine(i64)

declare i64 @LLVMContextCreate()

declare void @LLVMContextDispose(i64)

declare i64 @LLVMModuleCreateWithNameInContext(ptr, i64)

declare void @LLVMDisposeModule(i64)

declare i64 @LLVMCreateBuilderInContext(i64)

declare void @LLVMDisposeBuilder(i64)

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

declare void @LLVMDisposeMessage(i64)

declare i64 @vela_make_named_struct_typed(i64, ptr, i64, i64)

declare i64 @vela_di_create_builder(i64)

declare i64 @vela_di_finalize(i64)

declare i64 @vela_di_dispose(i64)

declare i64 @vela_di_create_file(i64, ptr, ptr)

declare i64 @vela_di_create_compile_unit(i64, i64)

declare i64 @vela_di_set_file(i64)

declare i64 @vela_di_set_module(i64)

declare i64 @vela_di_create_debug_location(i64, i64, i64, i64)

declare i64 @vela_di_set_location(i64, i64)

declare i64 @vela_di_clear_location(i64)

declare i64 @vela_di_create_basic_type(i64, ptr, i64, i64)

declare i64 @vela_di_create_pointer_type(i64, i64, i64)

declare i64 @vela_di_create_auto_variable(i64, i64, ptr, i64, i64)

declare i64 @vela_di_insert_declare(i64, i64, i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

define internal i1 @target_starts_with_prefix(ptr %0, ptr %1) !dbg !2 {
entry:
  %s = alloca ptr, align 8
  store ptr %0, ptr %s, align 8
  %prefix = alloca ptr, align 8
  store ptr %1, ptr %prefix, align 8
  %s1 = load ptr, ptr %s, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !10
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %call = call i64 @strlen(ptr %a.ptr), !dbg !10
  %slen = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %slen, align 8, !dbg !10
    #dbg_declare(ptr %slen, !6, !DIExpression(), !11)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !12
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !12
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !12
  %plen = alloca i64, align 8, !dbg !12
  store i64 %call5, ptr %plen, align 8, !dbg !12
    #dbg_declare(ptr %plen, !8, !DIExpression(), !13)
  %gt = icmp sgt i64 %call5, %call, !dbg !12
  %gt.i64 = zext i1 %gt to i64, !dbg !12
  %cond = trunc i64 %gt.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i1 false, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
    #dbg_declare(ptr %i, !9, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge21, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !17
  %lt = icmp slt i64 %i6, %call5, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond7, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !17
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !17
  %i10 = load i64, ptr %i, align 8, !dbg !17
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !17
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %i10), !dbg !17
  %prefix13 = load ptr, ptr %prefix, align 8, !dbg !17
  %v.i6414 = ptrtoint ptr %prefix13 to i64, !dbg !17
  %i15 = load i64, ptr %i, align 8, !dbg !17
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !17
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !17
  %ne = icmp ne i64 %call12, %call17, !dbg !17
  %ne.i64 = zext i1 %ne to i64, !dbg !17
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !17
  br i1 %cond18, label %then19, label %else20, !dbg !17

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !18

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !19

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !19

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !20
  %add = add i64 %i22, 1, !dbg !20
  store i64 %add, ptr %i, align 8, !dbg !20
  br label %while.cond, !dbg !20
}

define internal i1 @codegen_str_contains(ptr %0, ptr %1) !dbg !21 {
entry:
  %s = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %s, align 8, !dbg !18
  %sub = alloca ptr, align 8, !dbg !18
  store ptr %1, ptr %sub, align 8, !dbg !18
  %s1 = load ptr, ptr %s, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !29
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !29
  %call = call i64 @strlen(ptr %a.ptr), !dbg !29
  %slen = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %slen, align 8, !dbg !29
    #dbg_declare(ptr %slen, !23, !DIExpression(), !30)
  %sub2 = load ptr, ptr %sub, align 8, !dbg !31
  %v.i643 = ptrtoint ptr %sub2 to i64, !dbg !31
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !31
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !31
  %sublen = alloca i64, align 8, !dbg !31
  store i64 %call5, ptr %sublen, align 8, !dbg !31
    #dbg_declare(ptr %sublen, !24, !DIExpression(), !32)
  %gt = icmp sgt i64 %call5, %call, !dbg !31
  %gt.i64 = zext i1 %gt to i64, !dbg !31
  %cond = trunc i64 %gt.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i1 false, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !34
  store i64 0, ptr %i, align 8, !dbg !34
    #dbg_declare(ptr %i, !25, !DIExpression(), !35)
  %sub6 = sub i64 %call, %call5, !dbg !36
  %add = add i64 %sub6, 1, !dbg !36
  %limit = alloca i64, align 8, !dbg !36
  store i64 %add, ptr %limit, align 8, !dbg !36
    #dbg_declare(ptr %limit, !26, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %merge38, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !38
  %lt = icmp slt i64 %i7, %add, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond8, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !39
  store i64 1, ptr %matched, align 8, !dbg !39
    #dbg_declare(ptr %matched, !27, !DIExpression(), !40)
  %j = alloca i64, align 8, !dbg !41
  store i64 0, ptr %j, align 8, !dbg !41
    #dbg_declare(ptr %j, !28, !DIExpression(), !42)
  br label %while.cond9, !dbg !43

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !44

while.cond9:                                      ; preds = %merge31, %while.body
  %j12 = load i64, ptr %j, align 8, !dbg !43
  %lt13 = icmp slt i64 %j12, %call5, !dbg !43
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !43
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !43
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !43

while.body10:                                     ; preds = %while.cond9
  %s16 = load ptr, ptr %s, align 8, !dbg !43
  %v.i6417 = ptrtoint ptr %s16 to i64, !dbg !43
  %i18 = load i64, ptr %i, align 8, !dbg !43
  %j19 = load i64, ptr %j, align 8, !dbg !43
  %add20 = add i64 %i18, %j19, !dbg !43
  %a.ptr21 = inttoptr i64 %v.i6417 to ptr, !dbg !43
  %call22 = call i64 @byte_at(ptr %a.ptr21, i64 %add20), !dbg !43
  %sub23 = load ptr, ptr %sub, align 8, !dbg !43
  %v.i6424 = ptrtoint ptr %sub23 to i64, !dbg !43
  %j25 = load i64, ptr %j, align 8, !dbg !43
  %a.ptr26 = inttoptr i64 %v.i6424 to ptr, !dbg !43
  %call27 = call i64 @byte_at(ptr %a.ptr26, i64 %j25), !dbg !43
  %ne = icmp ne i64 %call22, %call27, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %cond28 = trunc i64 %ne.i64 to i1, !dbg !43
  br i1 %cond28, label %then29, label %else30, !dbg !43

while.end11:                                      ; preds = %while.cond9
  %matched34 = load i64, ptr %matched, align 8, !dbg !45
  %cond35 = trunc i64 %matched34 to i1, !dbg !45
  br i1 %cond35, label %then36, label %else37, !dbg !45

then29:                                           ; preds = %while.body10
  store i64 0, ptr %matched, align 8, !dbg !46
  store i64 %call5, ptr %j, align 8, !dbg !47
  br label %merge31, !dbg !47

else30:                                           ; preds = %while.body10
  %j32 = load i64, ptr %j, align 8, !dbg !45
  %add33 = add i64 %j32, 1, !dbg !45
  store i64 %add33, ptr %j, align 8, !dbg !45
  br label %merge31, !dbg !45

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %call5, %then29 ], [ %add33, %else30 ], !dbg !45
  br label %while.cond9, !dbg !45

then36:                                           ; preds = %while.end11
  ret i1 true, !dbg !48

else37:                                           ; preds = %while.end11
  br label %merge38, !dbg !48

merge38:                                          ; preds = %else37
  %i39 = load i64, ptr %i, align 8, !dbg !49
  %add40 = add i64 %i39, 1, !dbg !49
  store i64 %add40, ptr %i, align 8, !dbg !49
  br label %while.cond, !dbg !49
}

define internal i1 @codegen_str_ends_with(ptr %0, ptr %1) !dbg !50 {
entry:
  %s = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %s, align 8, !dbg !44
  %suffix = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %suffix, align 8, !dbg !44
  %s1 = load ptr, ptr %s, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !56
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %call = call i64 @strlen(ptr %a.ptr), !dbg !56
  %slen = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %slen, align 8, !dbg !56
    #dbg_declare(ptr %slen, !52, !DIExpression(), !57)
  %suffix2 = load ptr, ptr %suffix, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %suffix2 to i64, !dbg !58
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !58
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !58
  %suflen = alloca i64, align 8, !dbg !58
  store i64 %call5, ptr %suflen, align 8, !dbg !58
    #dbg_declare(ptr %suflen, !53, !DIExpression(), !59)
  %gt = icmp sgt i64 %call5, %call, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i1 false, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
    #dbg_declare(ptr %i, !54, !DIExpression(), !62)
  %sub = sub i64 %call, %call5, !dbg !63
  %start = alloca i64, align 8, !dbg !63
  store i64 %sub, ptr %start, align 8, !dbg !63
    #dbg_declare(ptr %start, !55, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge21, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !65
  %lt = icmp slt i64 %i6, %call5, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond7, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !65
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !65
  %i10 = load i64, ptr %i, align 8, !dbg !65
  %add = add i64 %sub, %i10, !dbg !65
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !65
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %add), !dbg !65
  %suffix13 = load ptr, ptr %suffix, align 8, !dbg !65
  %v.i6414 = ptrtoint ptr %suffix13 to i64, !dbg !65
  %i15 = load i64, ptr %i, align 8, !dbg !65
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !65
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !65
  %ne = icmp ne i64 %call12, %call17, !dbg !65
  %ne.i64 = zext i1 %ne to i64, !dbg !65
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !65
  br i1 %cond18, label %then19, label %else20, !dbg !65

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !66

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !67

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !67

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !68
  %add23 = add i64 %i22, 1, !dbg !68
  store i64 %add23, ptr %i, align 8, !dbg !68
  br label %while.cond, !dbg !68
}

define i64 @CodegenCtx.__field_get_llvm_ctx(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  %llvm_ctx = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %llvm_ctx, !dbg !66
}

define i64 @CodegenCtx.__field_set_llvm_ctx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_module(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  %module = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %module, !dbg !66
}

define i64 @CodegenCtx.__field_set_module(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  %builder = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %builder, !dbg !66
}

define i64 @CodegenCtx.__field_set_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  %target_triple = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_triple, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_machine(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  %target_machine = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_machine, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_machine(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_void(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  %ty_void = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_void, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_void(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i1(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  %ty_i1 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i1, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i1(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i8(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  %ty_i8 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i8, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i8(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i16(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !66
  %ty_i16 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i16, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i16(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !66
  %ty_i32 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i32, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !66
  %ty_i64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i64, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_f32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !66
  %ty_f32 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_f32, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_f32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !66
  %ty_f64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_f64, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !66
  %ty_ptr = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_ptr, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !66
  %sym_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !66
  %sym_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_is_alloca(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !66
  %sym_is_alloca = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_is_alloca, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_is_alloca(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !66
  %sym_depth = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_depth, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !66
  %sym_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_scope_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !66
  %scope_depth = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %scope_depth, !dbg !66
}

define i64 @CodegenCtx.__field_set_scope_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_current_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !66
  %current_fn = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %current_fn, !dbg !66
}

define i64 @CodegenCtx.__field_set_current_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !66
  %enum_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_variant_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !66
  %enum_variant_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_variant_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_variant_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_tag_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !66
  %enum_tag_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_tag_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_tag_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_payload_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !66
  %enum_payload_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_payload_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_payload_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !66
  %struct_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !66
  %struct_field_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_indices(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27, !dbg !66
  %struct_field_indices = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_indices, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_indices(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28, !dbg !66
  %struct_field_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_count_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29, !dbg !66
  %struct_count_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_count_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_count_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_count_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30, !dbg !66
  %struct_count_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_count_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_count_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31, !dbg !66
  %struct_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_llvm_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32, !dbg !66
  %struct_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_llvm_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33, !dbg !66
  %enum_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_llvm_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34, !dbg !66
  %enum_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_llvm_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_current_impl_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35, !dbg !66
  %current_impl_type = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %current_impl_type, !dbg !66
}

define i64 @CodegenCtx.__field_set_current_impl_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36, !dbg !66
  %errors = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %errors, !dbg !66
}

define i64 @CodegenCtx.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_loop_break_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37, !dbg !66
  %loop_break_bbs = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %loop_break_bbs, !dbg !66
}

define i64 @CodegenCtx.__field_set_loop_break_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_loop_cont_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38, !dbg !66
  %loop_cont_bbs = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %loop_cont_bbs, !dbg !66
}

define i64 @CodegenCtx.__field_set_loop_cont_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39, !dbg !66
  %fn_ret_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40, !dbg !66
  %fn_ret_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41, !dbg !66
  %fn_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_type_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42, !dbg !66
  %fn_type_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_type_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_type_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43, !dbg !66
  %trait_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_method_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44, !dbg !66
  %trait_method_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_method_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_method_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_method_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45, !dbg !66
  %trait_method_counts = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_method_counts, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_method_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_fn_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46, !dbg !66
  %defer_fn_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_fn_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_fn_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_arg_allocas(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47, !dbg !66
  %defer_arg_allocas = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_arg_allocas, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_arg_allocas(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_arg_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48, !dbg !66
  %defer_arg_counts = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_arg_counts, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_arg_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_is_errdefer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49, !dbg !66
  %defer_is_errdefer = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_is_errdefer, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_is_errdefer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50, !dbg !66
  %di_builder = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_builder, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51, !dbg !66
  %di_file = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_file, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_compile_unit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52, !dbg !66
  %di_compile_unit = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_compile_unit, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_compile_unit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_scope(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53, !dbg !66
  %di_scope = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_scope, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_scope(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enable_debug(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54, !dbg !66
  %enable_debug = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enable_debug, !dbg !66
}

define i64 @CodegenCtx.__field_set_enable_debug(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_finalized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55, !dbg !66
  %di_finalized = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_finalized, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_finalized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56, !dbg !66
  %di_type_i64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_i64, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57, !dbg !66
  %di_type_f64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_f64, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_bool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58, !dbg !66
  %di_type_bool = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_bool, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_bool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59, !dbg !66
  %di_type_ptr = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_ptr, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60, !dbg !66
  %test_mode = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_mode, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61, !dbg !66
  %test_filter = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_filter, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62, !dbg !66
  %test_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_fn_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63, !dbg !66
  %test_fn_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_fn_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_fn_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_flags(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 64, !dbg !66
  %target_flags = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_flags, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_flags(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 64, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_foreign_fn_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 65, !dbg !66
  %foreign_fn_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %foreign_fn_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_foreign_fn_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 65, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_foreign_fn_vt(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 66, !dbg !66
  %foreign_fn_vt = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %foreign_fn_vt, !dbg !66
}

define i64 @CodegenCtx.__field_set_foreign_fn_vt(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 66, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define ptr @CodegenCtx.new(ptr %0, ptr %1) !dbg !69 {
entry:
  %name = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %name, align 8, !dbg !66
  %triple = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %triple, align 8, !dbg !66
  %call = call i64 @LLVMContextCreate(), !dbg !83
  %ctx = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %ctx, align 8, !dbg !83
    #dbg_declare(ptr %ctx, !71, !DIExpression(), !84)
  %name1 = load ptr, ptr %name, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !85
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %call2 = call i64 @LLVMModuleCreateWithNameInContext(ptr %a.ptr, i64 %call), !dbg !85
  %m = alloca i64, align 8, !dbg !85
  store i64 %call2, ptr %m, align 8, !dbg !85
    #dbg_declare(ptr %m, !72, !DIExpression(), !86)
  %triple3 = load ptr, ptr %triple, align 8, !dbg !87
  %v.i644 = ptrtoint ptr %triple3 to i64, !dbg !87
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !87
  %call6 = call i64 @target_setup(ptr %a.ptr5, i64 2), !dbg !87
  %tm = alloca i64, align 8, !dbg !87
  store i64 %call6, ptr %tm, align 8, !dbg !87
    #dbg_declare(ptr %tm, !73, !DIExpression(), !88)
  %triple7 = load ptr, ptr %triple, align 8, !dbg !87
  %v.i648 = ptrtoint ptr %triple7 to i64, !dbg !87
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !87
  call void @target_apply_to_module(i64 %call2, ptr %a.ptr9, i64 %call6), !dbg !87
  %call10 = call i64 @LLVMCreateBuilderInContext(i64 %call), !dbg !89
  %b = alloca i64, align 8, !dbg !89
  store i64 %call10, ptr %b, align 8, !dbg !89
    #dbg_declare(ptr %b, !74, !DIExpression(), !90)
  %tflags = alloca i64, align 8, !dbg !91
  store i64 64, ptr %tflags, align 8, !dbg !91
    #dbg_declare(ptr %tflags, !75, !DIExpression(), !92)
  %triple11 = load ptr, ptr %triple, align 8, !dbg !91
  %v.i6412 = ptrtoint ptr %triple11 to i64, !dbg !91
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !91
  %call14 = call i1 @target_starts_with_prefix(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %p.nat = zext i1 %call14 to i64, !dbg !91
  %cond = trunc i64 %p.nat to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  store i64 16, ptr %tflags, align 8, !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %entry
  %triple15 = load ptr, ptr %triple, align 8, !dbg !93
  %v.i6416 = ptrtoint ptr %triple15 to i64, !dbg !93
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !93
  %call18 = call i1 @target_starts_with_prefix(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !93
  %p.nat19 = zext i1 %call18 to i64, !dbg !93
  %cond20 = trunc i64 %p.nat19 to i1, !dbg !93
  br i1 %cond20, label %then21, label %else22, !dbg !93

merge:                                            ; preds = %merge23, %then
  %ifval64 = phi i64 [ 16, %then ], [ %ifval63, %merge23 ], !dbg !94
  %triple65 = load ptr, ptr %triple, align 8, !dbg !94
  %v.i6466 = ptrtoint ptr %triple65 to i64, !dbg !94
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !94
  %call68 = call i1 @target_starts_with_prefix(ptr %a.ptr67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !94
  %p.nat69 = zext i1 %call68 to i64, !dbg !94
  %cond70 = trunc i64 %p.nat69 to i1, !dbg !94
  br i1 %cond70, label %then71, label %else72, !dbg !94

then21:                                           ; preds = %else
  store i64 32, ptr %tflags, align 8, !dbg !95
  br label %merge23, !dbg !95

else22:                                           ; preds = %else
  %triple24 = load ptr, ptr %triple, align 8, !dbg !95
  %v.i6425 = ptrtoint ptr %triple24 to i64, !dbg !95
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !95
  %call27 = call i1 @target_starts_with_prefix(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %p.nat28 = zext i1 %call27 to i64, !dbg !95
  %cond29 = trunc i64 %p.nat28 to i1, !dbg !95
  br i1 %cond29, label %then30, label %else31, !dbg !95

merge23:                                          ; preds = %merge32, %then21
  %ifval63 = phi i64 [ 32, %then21 ], [ %ifval62, %merge32 ], !dbg !94
  br label %merge, !dbg !94

then30:                                           ; preds = %else22
  store i64 32, ptr %tflags, align 8, !dbg !96
  br label %merge32, !dbg !96

else31:                                           ; preds = %else22
  %triple33 = load ptr, ptr %triple, align 8, !dbg !96
  %v.i6434 = ptrtoint ptr %triple33 to i64, !dbg !96
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !96
  %call36 = call i1 @target_starts_with_prefix(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %p.nat37 = zext i1 %call36 to i64, !dbg !96
  %cond38 = trunc i64 %p.nat37 to i1, !dbg !96
  br i1 %cond38, label %then39, label %else40, !dbg !96

merge32:                                          ; preds = %merge41, %then30
  %ifval62 = phi i64 [ 32, %then30 ], [ %ifval61, %merge41 ], !dbg !94
  br label %merge23, !dbg !94

then39:                                           ; preds = %else31
  store i64 32, ptr %tflags, align 8, !dbg !97
  br label %merge41, !dbg !97

else40:                                           ; preds = %else31
  %triple42 = load ptr, ptr %triple, align 8, !dbg !97
  %v.i6443 = ptrtoint ptr %triple42 to i64, !dbg !97
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !97
  %call45 = call i1 @target_starts_with_prefix(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !97
  %p.nat46 = zext i1 %call45 to i64, !dbg !97
  %cond47 = trunc i64 %p.nat46 to i1, !dbg !97
  br i1 %cond47, label %then48, label %else49, !dbg !97

merge41:                                          ; preds = %merge50, %then39
  %ifval61 = phi i64 [ 32, %then39 ], [ %ifval60, %merge50 ], !dbg !94
  br label %merge32, !dbg !94

then48:                                           ; preds = %else40
  store i64 32, ptr %tflags, align 8, !dbg !98
  br label %merge50, !dbg !98

else49:                                           ; preds = %else40
  %triple51 = load ptr, ptr %triple, align 8, !dbg !98
  %v.i6452 = ptrtoint ptr %triple51 to i64, !dbg !98
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !98
  %call54 = call i1 @target_starts_with_prefix(ptr %a.ptr53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %p.nat55 = zext i1 %call54 to i64, !dbg !98
  %cond56 = trunc i64 %p.nat55 to i1, !dbg !98
  br i1 %cond56, label %then57, label %else58, !dbg !98

merge50:                                          ; preds = %merge59, %then48
  %ifval60 = phi i64 [ 32, %then48 ], [ %ifval, %merge59 ], !dbg !94
  br label %merge41, !dbg !94

then57:                                           ; preds = %else49
  store i64 32, ptr %tflags, align 8, !dbg !94
  br label %merge59, !dbg !94

else58:                                           ; preds = %else49
  br label %merge59, !dbg !94

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ 32, %then57 ], [ 0, %else58 ], !dbg !94
  br label %merge50, !dbg !94

then71:                                           ; preds = %merge
  %tflags74 = load i64, ptr %tflags, align 8, !dbg !99
  %add = add i64 %tflags74, 256, !dbg !99
  store i64 %add, ptr %tflags, align 8, !dbg !99
  br label %merge73, !dbg !99

else72:                                           ; preds = %merge
  %triple75 = load ptr, ptr %triple, align 8, !dbg !99
  %v.i6476 = ptrtoint ptr %triple75 to i64, !dbg !99
  %a.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !99
  %call78 = call i1 @codegen_str_contains(ptr %a.ptr77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %p.nat79 = zext i1 %call78 to i64, !dbg !99
  %cond80 = trunc i64 %p.nat79 to i1, !dbg !99
  br i1 %cond80, label %then81, label %else82, !dbg !99

merge73:                                          ; preds = %merge83, %then71
  %ifval99 = phi i64 [ %add, %then71 ], [ %ifval98, %merge83 ], !dbg !100
  %call100 = call i64 @vela_di_create_builder(i64 %call2), !dbg !101
  %dib = alloca i64, align 8, !dbg !101
  store i64 %call100, ptr %dib, align 8, !dbg !101
    #dbg_declare(ptr %dib, !76, !DIExpression(), !102)
  %name101 = load ptr, ptr %name, align 8, !dbg !103
  %v.i64102 = ptrtoint ptr %name101 to i64, !dbg !103
  %a.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !103
  %call104 = call i64 @vela_di_create_file(i64 %call100, ptr %a.ptr103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !103
  %dif = alloca i64, align 8, !dbg !103
  store i64 %call104, ptr %dif, align 8, !dbg !103
    #dbg_declare(ptr %dif, !77, !DIExpression(), !104)
  %call105 = call i64 @vela_di_create_compile_unit(i64 %call100, i64 %call104), !dbg !105
  %dicu = alloca i64, align 8, !dbg !105
  store i64 %call105, ptr %dicu, align 8, !dbg !105
    #dbg_declare(ptr %dicu, !78, !DIExpression(), !106)
  %call106 = call i64 @vela_di_set_file(i64 %call104), !dbg !105
  %call107 = call i64 @vela_di_set_module(i64 %call2), !dbg !105
  %call108 = call i64 @vela_di_create_basic_type(i64 %call100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), i64 64, i64 5), !dbg !107
  %dt_i64 = alloca i64, align 8, !dbg !107
  store i64 %call108, ptr %dt_i64, align 8, !dbg !107
    #dbg_declare(ptr %dt_i64, !79, !DIExpression(), !108)
  %call109 = call i64 @vela_di_create_basic_type(i64 %call100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), i64 64, i64 4), !dbg !109
  %dt_f64 = alloca i64, align 8, !dbg !109
  store i64 %call109, ptr %dt_f64, align 8, !dbg !109
    #dbg_declare(ptr %dt_f64, !80, !DIExpression(), !110)
  %call110 = call i64 @vela_di_create_basic_type(i64 %call100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), i64 8, i64 2), !dbg !111
  %dt_bool = alloca i64, align 8, !dbg !111
  store i64 %call110, ptr %dt_bool, align 8, !dbg !111
    #dbg_declare(ptr %dt_bool, !81, !DIExpression(), !112)
  %call111 = call i64 @vela_di_create_pointer_type(i64 %call100, i64 %call108, i64 64), !dbg !113
  %dt_ptr = alloca i64, align 8, !dbg !113
  store i64 %call111, ptr %dt_ptr, align 8, !dbg !113
    #dbg_declare(ptr %dt_ptr, !82, !DIExpression(), !114)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !115
  store i64 %call, ptr %field, align 8, !dbg !115
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !115
  store i64 %call2, ptr %field112, align 8, !dbg !115
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !115
  store i64 %call10, ptr %field113, align 8, !dbg !115
  %triple114 = load ptr, ptr %triple, align 8, !dbg !115
  %v.i64115 = ptrtoint ptr %triple114 to i64, !dbg !115
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !115
  store i64 %v.i64115, ptr %field116, align 8, !dbg !115
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !115
  store i64 %call6, ptr %field117, align 8, !dbg !115
  %call118 = call i64 @LLVMVoidTypeInContext(i64 %call), !dbg !115
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !115
  store i64 %call118, ptr %field119, align 8, !dbg !115
  %call120 = call i64 @LLVMInt1TypeInContext(i64 %call), !dbg !115
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !115
  store i64 %call120, ptr %field121, align 8, !dbg !115
  %call122 = call i64 @LLVMInt8TypeInContext(i64 %call), !dbg !115
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !115
  store i64 %call122, ptr %field123, align 8, !dbg !115
  %call124 = call i64 @LLVMInt16TypeInContext(i64 %call), !dbg !115
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !115
  store i64 %call124, ptr %field125, align 8, !dbg !115
  %call126 = call i64 @LLVMInt32TypeInContext(i64 %call), !dbg !115
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !115
  store i64 %call126, ptr %field127, align 8, !dbg !115
  %call128 = call i64 @LLVMInt64TypeInContext(i64 %call), !dbg !115
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !115
  store i64 %call128, ptr %field129, align 8, !dbg !115
  %call130 = call i64 @LLVMFloatTypeInContext(i64 %call), !dbg !115
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !115
  store i64 %call130, ptr %field131, align 8, !dbg !115
  %call132 = call i64 @LLVMDoubleTypeInContext(i64 %call), !dbg !115
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !115
  store i64 %call132, ptr %field133, align 8, !dbg !115
  %call134 = call i64 @LLVMPointerTypeInContext(i64 %call, i64 0), !dbg !115
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !115
  store i64 %call134, ptr %field135, align 8, !dbg !115
  %call136 = call i64 @List.new(), !dbg !115
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !115
  store i64 %call136, ptr %field137, align 8, !dbg !115
  %call138 = call i64 @List.new(), !dbg !115
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !115
  store i64 %call138, ptr %field139, align 8, !dbg !115
  %call140 = call i64 @List.new(), !dbg !115
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !115
  store i64 %call140, ptr %field141, align 8, !dbg !115
  %call142 = call i64 @List.new(), !dbg !115
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !115
  store i64 %call142, ptr %field143, align 8, !dbg !115
  %call144 = call i64 @List.new(), !dbg !115
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !115
  store i64 %call144, ptr %field145, align 8, !dbg !115
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !115
  store i64 0, ptr %field146, align 8, !dbg !115
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !115
  store i64 0, ptr %field147, align 8, !dbg !115
  %call148 = call i64 @List.new(), !dbg !115
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !115
  store i64 %call148, ptr %field149, align 8, !dbg !115
  %call150 = call i64 @List.new(), !dbg !115
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !115
  store i64 %call150, ptr %field151, align 8, !dbg !115
  %call152 = call i64 @List.new(), !dbg !115
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !115
  store i64 %call152, ptr %field153, align 8, !dbg !115
  %call154 = call i64 @List.new(), !dbg !115
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !115
  store i64 %call154, ptr %field155, align 8, !dbg !115
  %call156 = call i64 @List.new(), !dbg !115
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !115
  store i64 %call156, ptr %field157, align 8, !dbg !115
  %call158 = call i64 @List.new(), !dbg !115
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !115
  store i64 %call158, ptr %field159, align 8, !dbg !115
  %call160 = call i64 @List.new(), !dbg !115
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !115
  store i64 %call160, ptr %field161, align 8, !dbg !115
  %call162 = call i64 @List.new(), !dbg !115
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !115
  store i64 %call162, ptr %field163, align 8, !dbg !115
  %call164 = call i64 @List.new(), !dbg !115
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !115
  store i64 %call164, ptr %field165, align 8, !dbg !115
  %call166 = call i64 @List.new(), !dbg !115
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 30, !dbg !115
  store i64 %call166, ptr %field167, align 8, !dbg !115
  %call168 = call i64 @List.new(), !dbg !115
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 31, !dbg !115
  store i64 %call168, ptr %field169, align 8, !dbg !115
  %call170 = call i64 @List.new(), !dbg !115
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 32, !dbg !115
  store i64 %call170, ptr %field171, align 8, !dbg !115
  %call172 = call i64 @List.new(), !dbg !115
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 33, !dbg !115
  store i64 %call172, ptr %field173, align 8, !dbg !115
  %call174 = call i64 @List.new(), !dbg !115
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 34, !dbg !115
  store i64 %call174, ptr %field175, align 8, !dbg !115
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 35, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field176, align 8, !dbg !115
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 36, !dbg !115
  store i64 0, ptr %field177, align 8, !dbg !115
  %call178 = call i64 @List.new(), !dbg !115
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 37, !dbg !115
  store i64 %call178, ptr %field179, align 8, !dbg !115
  %call180 = call i64 @List.new(), !dbg !115
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 38, !dbg !115
  store i64 %call180, ptr %field181, align 8, !dbg !115
  %call182 = call i64 @List.new(), !dbg !115
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 39, !dbg !115
  store i64 %call182, ptr %field183, align 8, !dbg !115
  %call184 = call i64 @List.new(), !dbg !115
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 40, !dbg !115
  store i64 %call184, ptr %field185, align 8, !dbg !115
  %call186 = call i64 @List.new(), !dbg !115
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 41, !dbg !115
  store i64 %call186, ptr %field187, align 8, !dbg !115
  %call188 = call i64 @List.new(), !dbg !115
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 42, !dbg !115
  store i64 %call188, ptr %field189, align 8, !dbg !115
  %call190 = call i64 @List.new(), !dbg !115
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 43, !dbg !115
  store i64 %call190, ptr %field191, align 8, !dbg !115
  %call192 = call i64 @List.new(), !dbg !115
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 44, !dbg !115
  store i64 %call192, ptr %field193, align 8, !dbg !115
  %call194 = call i64 @List.new(), !dbg !115
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 45, !dbg !115
  store i64 %call194, ptr %field195, align 8, !dbg !115
  %call196 = call i64 @List.new(), !dbg !115
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 46, !dbg !115
  store i64 %call196, ptr %field197, align 8, !dbg !115
  %call198 = call i64 @List.new(), !dbg !115
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 47, !dbg !115
  store i64 %call198, ptr %field199, align 8, !dbg !115
  %call200 = call i64 @List.new(), !dbg !115
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 48, !dbg !115
  store i64 %call200, ptr %field201, align 8, !dbg !115
  %call202 = call i64 @List.new(), !dbg !115
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 49, !dbg !115
  store i64 %call202, ptr %field203, align 8, !dbg !115
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 50, !dbg !115
  store i64 %call100, ptr %field204, align 8, !dbg !115
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 51, !dbg !115
  store i64 %call104, ptr %field205, align 8, !dbg !115
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 52, !dbg !115
  store i64 %call105, ptr %field206, align 8, !dbg !115
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 53, !dbg !115
  store i64 0, ptr %field207, align 8, !dbg !115
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 54, !dbg !115
  store i64 1, ptr %field208, align 8, !dbg !115
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 55, !dbg !115
  store i64 0, ptr %field209, align 8, !dbg !115
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 56, !dbg !115
  store i64 %call108, ptr %field210, align 8, !dbg !115
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 57, !dbg !115
  store i64 %call109, ptr %field211, align 8, !dbg !115
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 58, !dbg !115
  store i64 %call110, ptr %field212, align 8, !dbg !115
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 59, !dbg !115
  store i64 %call111, ptr %field213, align 8, !dbg !115
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 60, !dbg !115
  store i64 0, ptr %field214, align 8, !dbg !115
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 61, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field215, align 8, !dbg !115
  %call216 = call i64 @List.new(), !dbg !115
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 62, !dbg !115
  store i64 %call216, ptr %field217, align 8, !dbg !115
  %call218 = call i64 @List.new(), !dbg !115
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 63, !dbg !115
  store i64 %call218, ptr %field219, align 8, !dbg !115
  %tflags220 = load i64, ptr %tflags, align 8, !dbg !115
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 64, !dbg !115
  store i64 %tflags220, ptr %field221, align 8, !dbg !115
  %call222 = call i64 @List.new(), !dbg !115
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 65, !dbg !115
  store i64 %call222, ptr %field223, align 8, !dbg !115
  %call224 = call i64 @List.new(), !dbg !115
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 66, !dbg !115
  store i64 %call224, ptr %field225, align 8, !dbg !115
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !115
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115

then81:                                           ; preds = %else72
  %tflags84 = load i64, ptr %tflags, align 8, !dbg !116
  %add85 = add i64 %tflags84, 256, !dbg !116
  store i64 %add85, ptr %tflags, align 8, !dbg !116
  br label %merge83, !dbg !116

else82:                                           ; preds = %else72
  %triple86 = load ptr, ptr %triple, align 8, !dbg !116
  %v.i6487 = ptrtoint ptr %triple86 to i64, !dbg !116
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !116
  %call89 = call i1 @codegen_str_ends_with(ptr %a.ptr88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %p.nat90 = zext i1 %call89 to i64, !dbg !116
  %cond91 = trunc i64 %p.nat90 to i1, !dbg !116
  br i1 %cond91, label %then92, label %else93, !dbg !116

merge83:                                          ; preds = %merge94, %then81
  %ifval98 = phi i64 [ %add85, %then81 ], [ %ifval97, %merge94 ], !dbg !100
  br label %merge73, !dbg !100

then92:                                           ; preds = %else82
  %tflags95 = load i64, ptr %tflags, align 8, !dbg !100
  %add96 = add i64 %tflags95, 256, !dbg !100
  store i64 %add96, ptr %tflags, align 8, !dbg !100
  br label %merge94, !dbg !100

else93:                                           ; preds = %else82
  br label %merge94, !dbg !100

merge94:                                          ; preds = %else93, %then92
  %ifval97 = phi i64 [ %add96, %then92 ], [ 0, %else93 ], !dbg !100
  br label %merge83, !dbg !100
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @CodegenCtx.set_debug_loc(ptr %0, i64 %1, i64 %2) !dbg !117 {
entry:
  %self = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %self, align 8, !dbg !115
  %line = alloca i64, align 8, !dbg !115
  store i64 %1, ptr %line, align 8, !dbg !115
  %col = alloca i64, align 8, !dbg !115
  store i64 %2, ptr %col, align 8, !dbg !115
  %self1 = load ptr, ptr %self, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !115
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !115
  %enable_debug = load i64, ptr %field, align 8, !dbg !115
  %and.l = trunc i64 %enable_debug to i1, !dbg !115
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !115

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !115
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !115
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 53, !dbg !115
  %di_scope = load i64, ptr %field5, align 8, !dbg !115
  %ne = icmp ne i64 %di_scope, 0, !dbg !115
  %ne.i64 = zext i1 %ne to i64, !dbg !115
  %and.r = trunc i64 %ne.i64 to i1, !dbg !115
  br label %and.merge, !dbg !115

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i64, %and.rhs ], !dbg !115
  %cond = trunc i64 %and to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %and.merge
  %self6 = load ptr, ptr %self, align 8, !dbg !120
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !120
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !120
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !120
  %llvm_ctx = load i64, ptr %field9, align 8, !dbg !120
  %line10 = load i64, ptr %line, align 8, !dbg !120
  %col11 = load i64, ptr %col, align 8, !dbg !120
  %self12 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !120
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !120
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 53, !dbg !120
  %di_scope16 = load i64, ptr %field15, align 8, !dbg !120
  %call = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line10, i64 %col11, i64 %di_scope16), !dbg !120
  %loc = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %loc, align 8, !dbg !120
    #dbg_declare(ptr %loc, !119, !DIExpression(), !121)
  %self17 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !120
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !120
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !120
  %builder = load i64, ptr %field20, align 8, !dbg !120
  %call21 = call i64 @vela_di_set_location(i64 %builder, i64 %call), !dbg !120
  br label %merge, !dbg !120

else:                                             ; preds = %and.merge
  br label %merge, !dbg !120

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call21, %then ], [ 0, %else ], !dbg !120
  ret void, !dbg !120
}

define void @CodegenCtx.clear_debug_loc(ptr %0) !dbg !122 {
entry:
  %self = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %self, align 8, !dbg !120
  %self1 = load ptr, ptr %self, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !120
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !120
  %enable_debug = load i64, ptr %field, align 8, !dbg !120
  %cond = trunc i64 %enable_debug to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !120
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !120
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !120
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !120
  %builder = load i64, ptr %field5, align 8, !dbg !120
  %call = call i64 @vela_di_clear_location(i64 %builder), !dbg !120
  br label %merge, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !120
  ret void, !dbg !120
}

define void @CodegenCtx.emit_var_debug(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !123 {
entry:
  %self = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %self, align 8, !dbg !120
  %name = alloca ptr, align 8, !dbg !120
  store ptr %1, ptr %name, align 8, !dbg !120
  %alloca = alloca i64, align 8, !dbg !120
  store i64 %2, ptr %alloca, align 8, !dbg !120
  %line = alloca i64, align 8, !dbg !120
  store i64 %3, ptr %line, align 8, !dbg !120
  %self1 = load ptr, ptr %self, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !120
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !120
  %enable_debug = load i64, ptr %field, align 8, !dbg !120
  %not.cmp = icmp eq i64 %enable_debug, 0, !dbg !120
  %not = zext i1 %not.cmp to i64, !dbg !120
  %cond = trunc i64 %not to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  ret void, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !128
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !128
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !128
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 53, !dbg !128
  %di_scope = load i64, ptr %field5, align 8, !dbg !128
  %eq = icmp eq i64 %di_scope, 0, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !128
  br i1 %cond6, label %then7, label %else8, !dbg !128

then7:                                            ; preds = %merge
  ret void, !dbg !129

else8:                                            ; preds = %merge
  br label %merge9, !dbg !129

merge9:                                           ; preds = %else8
  %self10 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !130
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !130
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !130
  %di_builder = load i64, ptr %field13, align 8, !dbg !130
  %self14 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !130
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !130
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 53, !dbg !130
  %di_scope18 = load i64, ptr %field17, align 8, !dbg !130
  %name19 = load ptr, ptr %name, align 8, !dbg !130
  %v.i6420 = ptrtoint ptr %name19 to i64, !dbg !130
  %self21 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !130
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !130
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 56, !dbg !130
  %di_type_i64 = load i64, ptr %field24, align 8, !dbg !130
  %line25 = load i64, ptr %line, align 8, !dbg !130
  %a.ptr = inttoptr i64 %v.i6420 to ptr, !dbg !130
  %call = call i64 @vela_di_create_auto_variable(i64 %di_builder, i64 %di_scope18, ptr %a.ptr, i64 %di_type_i64, i64 %line25), !dbg !130
  %di_var = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %di_var, align 8, !dbg !130
    #dbg_declare(ptr %di_var, !125, !DIExpression(), !131)
  %eq26 = icmp eq i64 %call, 0, !dbg !130
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !130
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !130
  br i1 %cond28, label %then29, label %else30, !dbg !130

then29:                                           ; preds = %merge9
  ret void, !dbg !132

else30:                                           ; preds = %merge9
  br label %merge31, !dbg !132

merge31:                                          ; preds = %else30
  %self32 = load ptr, ptr %self, align 8, !dbg !133
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !133
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !133
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !133
  %llvm_ctx = load i64, ptr %field35, align 8, !dbg !133
  %line36 = load i64, ptr %line, align 8, !dbg !133
  %self37 = load ptr, ptr %self, align 8, !dbg !133
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !133
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !133
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 53, !dbg !133
  %di_scope41 = load i64, ptr %field40, align 8, !dbg !133
  %call42 = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line36, i64 0, i64 %di_scope41), !dbg !133
  %loc = alloca i64, align 8, !dbg !133
  store i64 %call42, ptr %loc, align 8, !dbg !133
    #dbg_declare(ptr %loc, !126, !DIExpression(), !134)
  %self43 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !135
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !135
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !135
  %builder = load i64, ptr %field46, align 8, !dbg !135
  %call47 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !135
  %bb = alloca i64, align 8, !dbg !135
  store i64 %call47, ptr %bb, align 8, !dbg !135
    #dbg_declare(ptr %bb, !127, !DIExpression(), !136)
  %self48 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !135
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !135
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 50, !dbg !135
  %di_builder52 = load i64, ptr %field51, align 8, !dbg !135
  %alloca53 = load i64, ptr %alloca, align 8, !dbg !135
  %call54 = call i64 @vela_di_insert_declare(i64 %di_builder52, i64 %alloca53, i64 %call, i64 %call42, i64 %call47), !dbg !135
  ret void, !dbg !135
}

define void @CodegenCtx.finalize_debug(ptr %0) !dbg !137 {
entry:
  %self = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %self, align 8, !dbg !135
  %self1 = load ptr, ptr %self, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !135
  %enable_debug = load i64, ptr %field, align 8, !dbg !135
  %and.l = trunc i64 %enable_debug to i1, !dbg !135
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !135

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !135
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !135
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !135
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 55, !dbg !135
  %di_finalized = load i64, ptr %field5, align 8, !dbg !135
  %not.cmp = icmp eq i64 %di_finalized, 0, !dbg !135
  %not = zext i1 %not.cmp to i64, !dbg !135
  %and.r = trunc i64 %not to i1, !dbg !135
  br label %and.merge, !dbg !135

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not, %and.rhs ], !dbg !135
  %cond = trunc i64 %and to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %and.merge
  %self6 = load ptr, ptr %self, align 8, !dbg !135
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !135
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !135
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 50, !dbg !135
  %di_builder = load i64, ptr %field9, align 8, !dbg !135
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !135
  %self10 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !138
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 55, !dbg !138
  store i64 1, ptr %field13, align 8, !dbg !138
  br label %merge, !dbg !138

else:                                             ; preds = %and.merge
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !138
  ret void, !dbg !138
}

define void @CodegenCtx.dispose(ptr %0) !dbg !139 {
entry:
  %self = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %self, align 8, !dbg !138
  %self1 = load ptr, ptr %self, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !138
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !138
  %enable_debug = load i64, ptr %field, align 8, !dbg !138
  %cond = trunc i64 %enable_debug to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !138
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !138
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !138
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 55, !dbg !138
  %di_finalized = load i64, ptr %field5, align 8, !dbg !138
  %not.cmp = icmp eq i64 %di_finalized, 0, !dbg !138
  %not = zext i1 %not.cmp to i64, !dbg !138
  %cond6 = trunc i64 %not to i1, !dbg !138
  br i1 %cond6, label %then7, label %else8, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %merge9
  %ifval20 = phi i64 [ %call19, %merge9 ], [ 0, %else ], !dbg !138
  %self21 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !138
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !138
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !138
  %builder = load i64, ptr %field24, align 8, !dbg !138
  call void @LLVMDisposeBuilder(i64 %builder), !dbg !138
  %self25 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !138
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !138
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !138
  %module = load i64, ptr %field28, align 8, !dbg !138
  call void @LLVMDisposeModule(i64 %module), !dbg !138
  %self29 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !138
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !138
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !138
  %target_machine = load i64, ptr %field32, align 8, !dbg !138
  %ne = icmp ne i64 %target_machine, 0, !dbg !138
  %ne.i64 = zext i1 %ne to i64, !dbg !138
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !138
  br i1 %cond33, label %then34, label %else35, !dbg !138

then7:                                            ; preds = %then
  %self10 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !138
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !138
  %di_builder = load i64, ptr %field13, align 8, !dbg !138
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !138
  br label %merge9, !dbg !138

else8:                                            ; preds = %then
  br label %merge9, !dbg !138

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %call, %then7 ], [ 0, %else8 ], !dbg !138
  %self14 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !138
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !138
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 50, !dbg !138
  %di_builder18 = load i64, ptr %field17, align 8, !dbg !138
  %call19 = call i64 @vela_di_dispose(i64 %di_builder18), !dbg !138
  br label %merge, !dbg !138

then34:                                           ; preds = %merge
  %self37 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !138
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !138
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !138
  %target_machine41 = load i64, ptr %field40, align 8, !dbg !138
  call void @dispose_target_machine(i64 %target_machine41), !dbg !138
  br label %merge36, !dbg !138

else35:                                           ; preds = %merge
  br label %merge36, !dbg !138

merge36:                                          ; preds = %else35, %then34
  %ifval42 = phi i64 [ 0, %then34 ], [ 0, %else35 ], !dbg !138
  %self43 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !138
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !138
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !138
  %llvm_ctx = load i64, ptr %field46, align 8, !dbg !138
  call void @LLVMContextDispose(i64 %llvm_ctx), !dbg !138
  ret void, !dbg !138
}

define i64 @CodegenCtx.get_module(ptr %0) !dbg !140 {
entry:
  %self = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %self, align 8, !dbg !138
  %self1 = load ptr, ptr %self, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
  %module = load i64, ptr %field, align 8, !dbg !141
  ret i64 %module, !dbg !141
}

define i64 @CodegenCtx.get_target_machine(ptr %0) !dbg !142 {
entry:
  %self = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %self, align 8, !dbg !141
  %self1 = load ptr, ptr %self, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !143
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !143
  %target_machine = load i64, ptr %field, align 8, !dbg !143
  ret i64 %target_machine, !dbg !143
}

define i64 @CodegenCtx.get_context(ptr %0) !dbg !144 {
entry:
  %self = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %self, align 8, !dbg !143
  %self1 = load ptr, ptr %self, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !145
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
  %llvm_ctx = load i64, ptr %field, align 8, !dbg !145
  ret i64 %llvm_ctx, !dbg !145
}

define i64 @CodegenCtx.get_builder(ptr %0) !dbg !146 {
entry:
  %self = alloca ptr, align 8, !dbg !145
  store ptr %0, ptr %self, align 8, !dbg !145
  %self1 = load ptr, ptr %self, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !147
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
  %builder = load i64, ptr %field, align 8, !dbg !147
  ret i64 %builder, !dbg !147
}

define i64 @CodegenCtx.get_ptr_bits(ptr %0) !dbg !148 {
entry:
  %self = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %self, align 8, !dbg !147
  %self1 = load ptr, ptr %self, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !149
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !149
  %target_flags = load i64, ptr %field, align 8, !dbg !149
  %rem = srem i64 %target_flags, 256, !dbg !149
  ret i64 %rem, !dbg !149
}

define i64 @CodegenCtx.get_ty_size(ptr %0) !dbg !150 {
entry:
  %self = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %self, align 8, !dbg !149
  %self1 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !153
  %target_flags = load i64, ptr %field, align 8, !dbg !153
  %rem = srem i64 %target_flags, 256, !dbg !153
  %bits = alloca i64, align 8, !dbg !153
  store i64 %rem, ptr %bits, align 8, !dbg !153
    #dbg_declare(ptr %bits, !152, !DIExpression(), !154)
  %eq = icmp eq i64 %rem, 16, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !155
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !155
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !155
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !155
  %ty_i16 = load i64, ptr %field5, align 8, !dbg !155
  ret i64 %ty_i16, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %rem, 32, !dbg !155
  %eq.i647 = zext i1 %eq6 to i64, !dbg !155
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !155
  br i1 %cond8, label %then9, label %else10, !dbg !155

then9:                                            ; preds = %merge
  %self12 = load ptr, ptr %self, align 8, !dbg !156
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !156
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !156
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !156
  %ty_i32 = load i64, ptr %field15, align 8, !dbg !156
  ret i64 %ty_i32, !dbg !156

else10:                                           ; preds = %merge
  br label %merge11, !dbg !156

merge11:                                          ; preds = %else10
  %self16 = load ptr, ptr %self, align 8, !dbg !157
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !157
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !157
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !157
  %ty_i64 = load i64, ptr %field19, align 8, !dbg !157
  ret i64 %ty_i64, !dbg !157
}

define i1 @CodegenCtx.get_is_bare_metal(ptr %0) !dbg !158 {
entry:
  %self = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %self, align 8, !dbg !157
  %self1 = load ptr, ptr %self, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !159
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !159
  %target_flags = load i64, ptr %field, align 8, !dbg !159
  %gt = icmp sgt i64 %target_flags, 255, !dbg !159
  %gt.i64 = zext i1 %gt to i64, !dbg !159
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !159
  ret i1 %r.i1, !dbg !159
}

define i1 @CodegenCtx.get_is_avr(ptr %0) !dbg !160 {
entry:
  %self = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %self, align 8, !dbg !159
  %self1 = load ptr, ptr %self, align 8, !dbg !161
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !161
  %target_triple = load i64, ptr %field, align 8, !dbg !161
  %a.ptr = inttoptr i64 %target_triple to ptr, !dbg !161
  %call = call i1 @target_starts_with_prefix(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !161
  %p.nat = zext i1 %call to i64, !dbg !161
  %r.i1 = trunc i64 %p.nat to i1, !dbg !161
  ret i1 %r.i1, !dbg !161
}

define i64 @CodegenCtx.print_ir(ptr %0) !dbg !162 {
entry:
  %self = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %self, align 8, !dbg !161
  %self1 = load ptr, ptr %self, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !163
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
  %module = load i64, ptr %field, align 8, !dbg !163
  %call = call i64 @LLVMPrintModuleToString(i64 %module), !dbg !163
  ret i64 %call, !dbg !163
}

define i1 @CodegenCtx.verify(ptr %0) !dbg !164 {
entry:
  %self = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %self, align 8, !dbg !163
  %self1 = load ptr, ptr %self, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !167
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !167
  %module = load i64, ptr %field, align 8, !dbg !167
  %call = call i64 @LLVMVerifyModule(i64 %module, i64 2, i64 0), !dbg !167
  %result = alloca i64, align 8, !dbg !167
  store i64 %call, ptr %result, align 8, !dbg !167
    #dbg_declare(ptr %result, !166, !DIExpression(), !168)
  %eq = icmp eq i64 %call, 0, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !169
  ret i1 %r.i1, !dbg !169
}

define void @CodegenCtx.push_scope(ptr %0) !dbg !170 {
entry:
  %self = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %self, align 8, !dbg !169
  %self1 = load ptr, ptr %self, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !171
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !171
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !171
  %scope_depth = load i64, ptr %field, align 8, !dbg !171
  %add = add i64 %scope_depth, 1, !dbg !171
  %self2 = load ptr, ptr %self, align 8, !dbg !171
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !171
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !171
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 19, !dbg !171
  store i64 %add, ptr %field5, align 8, !dbg !171
  ret void, !dbg !171
}

define void @CodegenCtx.pop_scope(ptr %0) !dbg !172 {
entry:
  %self = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %self, align 8, !dbg !171
  %i = alloca i64, align 8, !dbg !175
  %self1 = load ptr, ptr %self, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !175
  %sym_names = load i64, ptr %field, align 8, !dbg !175
  %call = call i64 @List.len(i64 %sym_names), !dbg !175
  store i64 %call, ptr %i, align 8, !dbg !175
    #dbg_declare(ptr %i, !174, !DIExpression(), !176)
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !177
  %gt = icmp sgt i64 %i2, 0, !dbg !177
  %gt.i64 = zext i1 %gt to i64, !dbg !177
  %cond = trunc i64 %gt.i64 to i1, !dbg !177
  br i1 %cond, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !178
  %sub = sub i64 %i3, 1, !dbg !178
  store i64 %sub, ptr %i, align 8, !dbg !178
  %self4 = load ptr, ptr %self, align 8, !dbg !178
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !178
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !178
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 17, !dbg !178
  %sym_depth = load i64, ptr %field7, align 8, !dbg !178
  %i8 = load i64, ptr %i, align 8, !dbg !178
  %idx = call i64 @List.__index(i64 %sym_depth, i64 %i8), !dbg !178
  %self9 = load ptr, ptr %self, align 8, !dbg !178
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !178
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !178
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 19, !dbg !178
  %scope_depth = load i64, ptr %field12, align 8, !dbg !178
  %eq = icmp eq i64 %idx, %scope_depth, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond13, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  %self74 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !179
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !179
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 19, !dbg !179
  %scope_depth78 = load i64, ptr %field77, align 8, !dbg !179
  %sub79 = sub i64 %scope_depth78, 1, !dbg !179
  %self80 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !179
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !179
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 19, !dbg !179
  store i64 %sub79, ptr %field83, align 8, !dbg !179
  ret void, !dbg !179

then:                                             ; preds = %while.body
  %self14 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !180
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !180
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 14, !dbg !180
  %sym_names18 = load i64, ptr %field17, align 8, !dbg !180
  %i19 = load i64, ptr %i, align 8, !dbg !180
  %a.ptr = inttoptr i64 %sym_names18 to ptr, !dbg !180
  %call20 = call ptr @list_remove_at_str(ptr %a.ptr, i64 %i19), !dbg !180
  %r.nat = ptrtoint ptr %call20 to i64, !dbg !180
  %self21 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !180
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !180
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 14, !dbg !180
  store i64 %r.nat, ptr %field24, align 8, !dbg !180
  %self25 = load ptr, ptr %self, align 8, !dbg !181
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !181
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !181
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 15, !dbg !181
  %sym_values = load i64, ptr %field28, align 8, !dbg !181
  %i29 = load i64, ptr %i, align 8, !dbg !181
  %a.ptr30 = inttoptr i64 %sym_values to ptr, !dbg !181
  %call31 = call ptr @list_remove_at_u64(ptr %a.ptr30, i64 %i29), !dbg !181
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !181
  %self33 = load ptr, ptr %self, align 8, !dbg !181
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !181
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !181
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 15, !dbg !181
  store i64 %r.nat32, ptr %field36, align 8, !dbg !181
  %self37 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !182
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !182
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !182
  %sym_is_alloca = load i64, ptr %field40, align 8, !dbg !182
  %i41 = load i64, ptr %i, align 8, !dbg !182
  %a.ptr42 = inttoptr i64 %sym_is_alloca to ptr, !dbg !182
  %call43 = call ptr @list_remove_at_bool(ptr %a.ptr42, i64 %i41), !dbg !182
  %r.nat44 = ptrtoint ptr %call43 to i64, !dbg !182
  %self45 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !182
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !182
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 16, !dbg !182
  store i64 %r.nat44, ptr %field48, align 8, !dbg !182
  %self49 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !183
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !183
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 17, !dbg !183
  %sym_depth53 = load i64, ptr %field52, align 8, !dbg !183
  %i54 = load i64, ptr %i, align 8, !dbg !183
  %a.ptr55 = inttoptr i64 %sym_depth53 to ptr, !dbg !183
  %call56 = call ptr @list_remove_at_u64(ptr %a.ptr55, i64 %i54), !dbg !183
  %r.nat57 = ptrtoint ptr %call56 to i64, !dbg !183
  %self58 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !183
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !183
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 17, !dbg !183
  store i64 %r.nat57, ptr %field61, align 8, !dbg !183
  %self62 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !184
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !184
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 18, !dbg !184
  %sym_types = load i64, ptr %field65, align 8, !dbg !184
  %i66 = load i64, ptr %i, align 8, !dbg !184
  %a.ptr67 = inttoptr i64 %sym_types to ptr, !dbg !184
  %call68 = call ptr @list_remove_at_str(ptr %a.ptr67, i64 %i66), !dbg !184
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !184
  %self70 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6471 = ptrtoint ptr %self70 to i64, !dbg !184
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !184
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 18, !dbg !184
  store i64 %r.nat69, ptr %field73, align 8, !dbg !184
  br label %merge, !dbg !184

else:                                             ; preds = %while.body
  br label %merge, !dbg !184

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat69, %then ], [ 0, %else ], !dbg !184
  br label %while.cond, !dbg !184
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @list_remove_at_str(ptr, i64)

declare ptr @list_remove_at_u64(ptr, i64)

declare ptr @list_remove_at_bool(ptr, i64)

define void @CodegenCtx.push_loop(ptr %0, i64 %1, i64 %2) !dbg !185 {
entry:
  %self = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %self, align 8, !dbg !179
  %break_bb = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %break_bb, align 8, !dbg !179
  %cont_bb = alloca i64, align 8, !dbg !179
  store i64 %2, ptr %cont_bb, align 8, !dbg !179
  %self1 = load ptr, ptr %self, align 8, !dbg !179
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !179
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !179
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !179
  %break_bb2 = load i64, ptr %break_bb, align 8, !dbg !179
  %call = call i64 @List.push(i64 %loop_break_bbs, i64 %break_bb2), !dbg !179
  %self3 = load ptr, ptr %self, align 8, !dbg !179
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !179
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !179
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 38, !dbg !179
  %loop_cont_bbs = load i64, ptr %field6, align 8, !dbg !179
  %cont_bb7 = load i64, ptr %cont_bb, align 8, !dbg !179
  %call8 = call i64 @List.push(i64 %loop_cont_bbs, i64 %cont_bb7), !dbg !179
  ret void, !dbg !179
}

declare i64 @List.push(i64, i64)

define void @CodegenCtx.pop_loop(ptr %0) !dbg !186 {
entry:
  %self = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %self, align 8, !dbg !179
  %self1 = load ptr, ptr %self, align 8, !dbg !189
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !189
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !189
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !189
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !189
  %n = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %n, align 8, !dbg !189
    #dbg_declare(ptr %n, !188, !DIExpression(), !190)
  %gt = icmp sgt i64 %call, 0, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !191
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !191
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !191
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !191
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !191
  %sub = sub i64 %call, 1, !dbg !191
  %a.ptr = inttoptr i64 %loop_break_bbs6 to ptr, !dbg !191
  %call7 = call ptr @list_remove_at_u64(ptr %a.ptr, i64 %sub), !dbg !191
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !191
  %self8 = load ptr, ptr %self, align 8, !dbg !191
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !191
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !191
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 37, !dbg !191
  store i64 %r.nat, ptr %field11, align 8, !dbg !191
  %self12 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !192
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !192
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 38, !dbg !192
  %loop_cont_bbs = load i64, ptr %field15, align 8, !dbg !192
  %sub16 = sub i64 %call, 1, !dbg !192
  %a.ptr17 = inttoptr i64 %loop_cont_bbs to ptr, !dbg !192
  %call18 = call ptr @list_remove_at_u64(ptr %a.ptr17, i64 %sub16), !dbg !192
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !192
  %self20 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !192
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !192
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 38, !dbg !192
  store i64 %r.nat19, ptr %field23, align 8, !dbg !192
  br label %merge, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat19, %then ], [ 0, %else ], !dbg !192
  ret void, !dbg !192
}

define i64 @CodegenCtx.loop_break_bb(ptr %0) !dbg !193 {
entry:
  %self = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %self, align 8, !dbg !192
  %self1 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !196
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !196
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !196
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !196
  %n = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %n, align 8, !dbg !196
    #dbg_declare(ptr %n, !195, !DIExpression(), !197)
  %eq = icmp eq i64 %call, 0, !dbg !196
  %eq.i64 = zext i1 %eq to i64, !dbg !196
  %cond = trunc i64 %eq.i64 to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  ret i64 0, !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !199
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !199
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !199
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !199
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !199
  %sub = sub i64 %call, 1, !dbg !199
  %idx = call i64 @List.__index(i64 %loop_break_bbs6, i64 %sub), !dbg !199
  ret i64 %idx, !dbg !199
}

define i64 @CodegenCtx.loop_cont_bb(ptr %0) !dbg !200 {
entry:
  %self = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %self, align 8, !dbg !199
  %self1 = load ptr, ptr %self, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !203
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !203
  %loop_cont_bbs = load i64, ptr %field, align 8, !dbg !203
  %call = call i64 @List.len(i64 %loop_cont_bbs), !dbg !203
  %n = alloca i64, align 8, !dbg !203
  store i64 %call, ptr %n, align 8, !dbg !203
    #dbg_declare(ptr %n, !202, !DIExpression(), !204)
  %eq = icmp eq i64 %call, 0, !dbg !203
  %eq.i64 = zext i1 %eq to i64, !dbg !203
  %cond = trunc i64 %eq.i64 to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  ret i64 0, !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !205

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !206
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !206
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 38, !dbg !206
  %loop_cont_bbs6 = load i64, ptr %field5, align 8, !dbg !206
  %sub = sub i64 %call, 1, !dbg !206
  %idx = call i64 @List.__index(i64 %loop_cont_bbs6, i64 %sub), !dbg !206
  ret i64 %idx, !dbg !206
}

define void @CodegenCtx.define_sym(ptr %0, ptr %1, i64 %2, i1 %3) !dbg !207 {
entry:
  %self = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %self, align 8, !dbg !206
  %name = alloca ptr, align 8, !dbg !206
  store ptr %1, ptr %name, align 8, !dbg !206
  %val = alloca i64, align 8, !dbg !206
  store i64 %2, ptr %val, align 8, !dbg !206
  %is_alloca = alloca i64, align 8, !dbg !206
  %p.nat = zext i1 %3 to i64, !dbg !206
  store i64 %p.nat, ptr %is_alloca, align 8, !dbg !206
  %self1 = load ptr, ptr %self, align 8, !dbg !206
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !206
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !206
  %sym_names = load i64, ptr %field, align 8, !dbg !206
  %name2 = load ptr, ptr %name, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !206
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !206
  %self4 = load ptr, ptr %self, align 8, !dbg !206
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !206
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !206
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !206
  %sym_values = load i64, ptr %field7, align 8, !dbg !206
  %val8 = load i64, ptr %val, align 8, !dbg !206
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !206
  %self10 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !206
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !206
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !206
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !206
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !206
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !206
  %self16 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !206
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !206
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !206
  %sym_depth = load i64, ptr %field19, align 8, !dbg !206
  %self20 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !206
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !206
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 19, !dbg !206
  %scope_depth = load i64, ptr %field23, align 8, !dbg !206
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !206
  %self25 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !206
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !206
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !206
  %sym_types = load i64, ptr %field28, align 8, !dbg !206
  %call29 = call i64 @List.push(i64 %sym_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !206
  ret void, !dbg !206
}

define void @CodegenCtx.define_sym_typed(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) !dbg !208 {
entry:
  %self = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %self, align 8, !dbg !206
  %name = alloca ptr, align 8, !dbg !206
  store ptr %1, ptr %name, align 8, !dbg !206
  %val = alloca i64, align 8, !dbg !206
  store i64 %2, ptr %val, align 8, !dbg !206
  %is_alloca = alloca i64, align 8, !dbg !206
  %p.nat = zext i1 %3 to i64, !dbg !206
  store i64 %p.nat, ptr %is_alloca, align 8, !dbg !206
  %type_name = alloca ptr, align 8, !dbg !206
  store ptr %4, ptr %type_name, align 8, !dbg !206
  %self1 = load ptr, ptr %self, align 8, !dbg !206
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !206
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !206
  %sym_names = load i64, ptr %field, align 8, !dbg !206
  %name2 = load ptr, ptr %name, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !206
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !206
  %self4 = load ptr, ptr %self, align 8, !dbg !206
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !206
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !206
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !206
  %sym_values = load i64, ptr %field7, align 8, !dbg !206
  %val8 = load i64, ptr %val, align 8, !dbg !206
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !206
  %self10 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !206
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !206
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !206
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !206
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !206
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !206
  %self16 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !206
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !206
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !206
  %sym_depth = load i64, ptr %field19, align 8, !dbg !206
  %self20 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !206
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !206
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 19, !dbg !206
  %scope_depth = load i64, ptr %field23, align 8, !dbg !206
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !206
  %self25 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !206
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !206
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !206
  %sym_types = load i64, ptr %field28, align 8, !dbg !206
  %type_name29 = load ptr, ptr %type_name, align 8, !dbg !206
  %v.i6430 = ptrtoint ptr %type_name29 to i64, !dbg !206
  %call31 = call i64 @List.push(i64 %sym_types, i64 %v.i6430), !dbg !206
  ret void, !dbg !206
}

define i64 @CodegenCtx.lookup_sym(ptr %0, ptr %1) !dbg !209 {
entry:
  %self = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %self, align 8, !dbg !206
  %name = alloca ptr, align 8, !dbg !206
  store ptr %1, ptr %name, align 8, !dbg !206
  %i = alloca i64, align 8, !dbg !212
  %self1 = load ptr, ptr %self, align 8, !dbg !212
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !212
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !212
  %sym_names = load i64, ptr %field, align 8, !dbg !212
  %call = call i64 @List.len(i64 %sym_names), !dbg !212
  store i64 %call, ptr %i, align 8, !dbg !212
    #dbg_declare(ptr %i, !211, !DIExpression(), !213)
  br label %while.cond, !dbg !214

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !214
  %gt = icmp sgt i64 %i2, 0, !dbg !214
  %gt.i64 = zext i1 %gt to i64, !dbg !214
  %cond = trunc i64 %gt.i64 to i1, !dbg !214
  br i1 %cond, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !215
  %sub = sub i64 %i3, 1, !dbg !215
  store i64 %sub, ptr %i, align 8, !dbg !215
  %self4 = load ptr, ptr %self, align 8, !dbg !215
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !215
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !215
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !215
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !215
  %i9 = load i64, ptr %i, align 8, !dbg !215
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !215
  %name10 = load ptr, ptr %name, align 8, !dbg !215
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !215
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !215
  %cond12 = trunc i64 %streq to i1, !dbg !215
  br i1 %cond12, label %then, label %else, !dbg !215

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !216

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !217
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !217
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !217
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 15, !dbg !217
  %sym_values = load i64, ptr %field16, align 8, !dbg !217
  %i17 = load i64, ptr %i, align 8, !dbg !217
  %idx18 = call i64 @List.__index(i64 %sym_values, i64 %i17), !dbg !217
  ret i64 %idx18, !dbg !217

else:                                             ; preds = %while.body
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  br label %while.cond, !dbg !217
}

define i1 @CodegenCtx.sym_needs_load(ptr %0, ptr %1) !dbg !218 {
entry:
  %self = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %self, align 8, !dbg !216
  %name = alloca ptr, align 8, !dbg !216
  store ptr %1, ptr %name, align 8, !dbg !216
  %i = alloca i64, align 8, !dbg !221
  %self1 = load ptr, ptr %self, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !221
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !221
  %sym_names = load i64, ptr %field, align 8, !dbg !221
  %call = call i64 @List.len(i64 %sym_names), !dbg !221
  store i64 %call, ptr %i, align 8, !dbg !221
    #dbg_declare(ptr %i, !220, !DIExpression(), !222)
  br label %while.cond, !dbg !223

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !223
  %gt = icmp sgt i64 %i2, 0, !dbg !223
  %gt.i64 = zext i1 %gt to i64, !dbg !223
  %cond = trunc i64 %gt.i64 to i1, !dbg !223
  br i1 %cond, label %while.body, label %while.end, !dbg !223

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !224
  %sub = sub i64 %i3, 1, !dbg !224
  store i64 %sub, ptr %i, align 8, !dbg !224
  %self4 = load ptr, ptr %self, align 8, !dbg !224
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !224
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !224
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !224
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !224
  %i9 = load i64, ptr %i, align 8, !dbg !224
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !224
  %name10 = load ptr, ptr %name, align 8, !dbg !224
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !224
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !224
  %cond12 = trunc i64 %streq to i1, !dbg !224
  br i1 %cond12, label %then, label %else, !dbg !224

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !225

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !226
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !226
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !226
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 16, !dbg !226
  %sym_is_alloca = load i64, ptr %field16, align 8, !dbg !226
  %i17 = load i64, ptr %i, align 8, !dbg !226
  %idx18 = call i64 @List.__index(i64 %sym_is_alloca, i64 %i17), !dbg !226
  %r.i1 = trunc i64 %idx18 to i1, !dbg !226
  ret i1 %r.i1, !dbg !226

else:                                             ; preds = %while.body
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  br label %while.cond, !dbg !226
}

define ptr @CodegenCtx.lookup_sym_type(ptr %0, ptr %1) !dbg !227 {
entry:
  %self = alloca ptr, align 8, !dbg !225
  store ptr %0, ptr %self, align 8, !dbg !225
  %name = alloca ptr, align 8, !dbg !225
  store ptr %1, ptr %name, align 8, !dbg !225
  %i = alloca i64, align 8, !dbg !230
  %self1 = load ptr, ptr %self, align 8, !dbg !230
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !230
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !230
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !230
  %sym_names = load i64, ptr %field, align 8, !dbg !230
  %call = call i64 @List.len(i64 %sym_names), !dbg !230
  store i64 %call, ptr %i, align 8, !dbg !230
    #dbg_declare(ptr %i, !229, !DIExpression(), !231)
  br label %while.cond, !dbg !232

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !232
  %gt = icmp sgt i64 %i2, 0, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %cond = trunc i64 %gt.i64 to i1, !dbg !232
  br i1 %cond, label %while.body, label %while.end, !dbg !232

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !233
  %sub = sub i64 %i3, 1, !dbg !233
  store i64 %sub, ptr %i, align 8, !dbg !233
  %self4 = load ptr, ptr %self, align 8, !dbg !233
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !233
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !233
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !233
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !233
  %i9 = load i64, ptr %i, align 8, !dbg !233
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !233
  %name10 = load ptr, ptr %name, align 8, !dbg !233
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !233
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !233
  %cond12 = trunc i64 %streq to i1, !dbg !233
  br i1 %cond12, label %then, label %else, !dbg !233

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !234

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !235
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !235
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !235
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 18, !dbg !235
  %sym_types = load i64, ptr %field16, align 8, !dbg !235
  %i17 = load i64, ptr %i, align 8, !dbg !235
  %idx18 = call i64 @List.__index(i64 %sym_types, i64 %i17), !dbg !235
  %ret.ptr = inttoptr i64 %idx18 to ptr, !dbg !235
  ret ptr %ret.ptr, !dbg !235

else:                                             ; preds = %while.body
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  br label %while.cond, !dbg !235
}

define void @CodegenCtx.register_fn_ret_type(ptr %0, ptr %1, ptr %2) !dbg !236 {
entry:
  %self = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %self, align 8, !dbg !234
  %name = alloca ptr, align 8, !dbg !234
  store ptr %1, ptr %name, align 8, !dbg !234
  %ret_type = alloca ptr, align 8, !dbg !234
  store ptr %2, ptr %ret_type, align 8, !dbg !234
  %self1 = load ptr, ptr %self, align 8, !dbg !234
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !234
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !234
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !234
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !234
  %name2 = load ptr, ptr %name, align 8, !dbg !234
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !234
  %call = call i64 @List.push(i64 %fn_ret_names, i64 %v.i643), !dbg !234
  %self4 = load ptr, ptr %self, align 8, !dbg !234
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !234
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !234
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 40, !dbg !234
  %fn_ret_types = load i64, ptr %field7, align 8, !dbg !234
  %ret_type8 = load ptr, ptr %ret_type, align 8, !dbg !234
  %v.i649 = ptrtoint ptr %ret_type8 to i64, !dbg !234
  %call10 = call i64 @List.push(i64 %fn_ret_types, i64 %v.i649), !dbg !234
  ret void, !dbg !234
}

define ptr @CodegenCtx.lookup_fn_ret_type(ptr %0, ptr %1) !dbg !237 {
entry:
  %self = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %self, align 8, !dbg !234
  %name = alloca ptr, align 8, !dbg !234
  store ptr %1, ptr %name, align 8, !dbg !234
  %i = alloca i64, align 8, !dbg !240
  %self1 = load ptr, ptr %self, align 8, !dbg !240
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !240
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !240
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !240
  %call = call i64 @List.len(i64 %fn_ret_names), !dbg !240
  store i64 %call, ptr %i, align 8, !dbg !240
    #dbg_declare(ptr %i, !239, !DIExpression(), !241)
  br label %while.cond, !dbg !242

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !242
  %gt = icmp sgt i64 %i2, 0, !dbg !242
  %gt.i64 = zext i1 %gt to i64, !dbg !242
  %cond = trunc i64 %gt.i64 to i1, !dbg !242
  br i1 %cond, label %while.body, label %while.end, !dbg !242

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !243
  %sub = sub i64 %i3, 1, !dbg !243
  store i64 %sub, ptr %i, align 8, !dbg !243
  %self4 = load ptr, ptr %self, align 8, !dbg !243
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !243
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !243
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 39, !dbg !243
  %fn_ret_names8 = load i64, ptr %field7, align 8, !dbg !243
  %i9 = load i64, ptr %i, align 8, !dbg !243
  %idx = call i64 @List.__index(i64 %fn_ret_names8, i64 %i9), !dbg !243
  %name10 = load ptr, ptr %name, align 8, !dbg !243
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !243
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !243
  %cond12 = trunc i64 %streq to i1, !dbg !243
  br i1 %cond12, label %then, label %else, !dbg !243

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !244

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !245
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !245
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !245
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 40, !dbg !245
  %fn_ret_types = load i64, ptr %field16, align 8, !dbg !245
  %i17 = load i64, ptr %i, align 8, !dbg !245
  %idx18 = call i64 @List.__index(i64 %fn_ret_types, i64 %i17), !dbg !245
  %ret.ptr = inttoptr i64 %idx18 to ptr, !dbg !245
  ret ptr %ret.ptr, !dbg !245

else:                                             ; preds = %while.body
  br label %merge, !dbg !245

merge:                                            ; preds = %else
  br label %while.cond, !dbg !245
}

define void @CodegenCtx.register_trait_method(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !246 {
entry:
  %self = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %self, align 8, !dbg !244
  %trait_name = alloca ptr, align 8, !dbg !244
  store ptr %1, ptr %trait_name, align 8, !dbg !244
  %method_name = alloca ptr, align 8, !dbg !244
  store ptr %2, ptr %method_name, align 8, !dbg !244
  %param_count = alloca i64, align 8, !dbg !244
  store i64 %3, ptr %param_count, align 8, !dbg !244
  %self1 = load ptr, ptr %self, align 8, !dbg !244
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !244
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !244
  %trait_type_names = load i64, ptr %field, align 8, !dbg !244
  %trait_name2 = load ptr, ptr %trait_name, align 8, !dbg !244
  %v.i643 = ptrtoint ptr %trait_name2 to i64, !dbg !244
  %call = call i64 @List.push(i64 %trait_type_names, i64 %v.i643), !dbg !244
  %self4 = load ptr, ptr %self, align 8, !dbg !244
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !244
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !244
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 44, !dbg !244
  %trait_method_names = load i64, ptr %field7, align 8, !dbg !244
  %method_name8 = load ptr, ptr %method_name, align 8, !dbg !244
  %v.i649 = ptrtoint ptr %method_name8 to i64, !dbg !244
  %call10 = call i64 @List.push(i64 %trait_method_names, i64 %v.i649), !dbg !244
  %self11 = load ptr, ptr %self, align 8, !dbg !244
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !244
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !244
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 45, !dbg !244
  %trait_method_counts = load i64, ptr %field14, align 8, !dbg !244
  %param_count15 = load i64, ptr %param_count, align 8, !dbg !244
  %call16 = call i64 @List.push(i64 %trait_method_counts, i64 %param_count15), !dbg !244
  ret void, !dbg !244
}

define i64 @CodegenCtx.lookup_trait_method_count(ptr %0, ptr %1) !dbg !247 {
entry:
  %self = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %self, align 8, !dbg !244
  %trait_name = alloca ptr, align 8, !dbg !244
  store ptr %1, ptr %trait_name, align 8, !dbg !244
  %count = alloca i64, align 8, !dbg !251
  store i64 0, ptr %count, align 8, !dbg !251
    #dbg_declare(ptr %count, !249, !DIExpression(), !252)
  %i = alloca i64, align 8, !dbg !253
  %self1 = load ptr, ptr %self, align 8, !dbg !253
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !253
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !253
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !253
  %trait_type_names = load i64, ptr %field, align 8, !dbg !253
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !253
  store i64 %call, ptr %i, align 8, !dbg !253
    #dbg_declare(ptr %i, !250, !DIExpression(), !254)
  br label %while.cond, !dbg !255

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !255
  %gt = icmp sgt i64 %i2, 0, !dbg !255
  %gt.i64 = zext i1 %gt to i64, !dbg !255
  %cond = trunc i64 %gt.i64 to i1, !dbg !255
  br i1 %cond, label %while.body, label %while.end, !dbg !255

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !256
  %sub = sub i64 %i3, 1, !dbg !256
  store i64 %sub, ptr %i, align 8, !dbg !256
  %self4 = load ptr, ptr %self, align 8, !dbg !256
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !256
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !256
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 43, !dbg !256
  %trait_type_names8 = load i64, ptr %field7, align 8, !dbg !256
  %i9 = load i64, ptr %i, align 8, !dbg !256
  %idx = call i64 @List.__index(i64 %trait_type_names8, i64 %i9), !dbg !256
  %trait_name10 = load ptr, ptr %trait_name, align 8, !dbg !256
  %v.i6411 = ptrtoint ptr %trait_name10 to i64, !dbg !256
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !256
  %cond12 = trunc i64 %streq to i1, !dbg !256
  br i1 %cond12, label %then, label %else, !dbg !256

while.end:                                        ; preds = %while.cond
  %count14 = load i64, ptr %count, align 8, !dbg !257
  ret i64 %count14, !dbg !257

then:                                             ; preds = %while.body
  %count13 = load i64, ptr %count, align 8, !dbg !258
  %add = add i64 %count13, 1, !dbg !258
  store i64 %add, ptr %count, align 8, !dbg !258
  br label %merge, !dbg !258

else:                                             ; preds = %while.body
  br label %merge, !dbg !258

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !258
  br label %while.cond, !dbg !258
}

define i1 @CodegenCtx.has_trait_method(ptr %0, ptr %1, ptr %2) !dbg !259 {
entry:
  %self = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %self, align 8, !dbg !257
  %trait_name = alloca ptr, align 8, !dbg !257
  store ptr %1, ptr %trait_name, align 8, !dbg !257
  %method_name = alloca ptr, align 8, !dbg !257
  store ptr %2, ptr %method_name, align 8, !dbg !257
  %i = alloca i64, align 8, !dbg !262
  %self1 = load ptr, ptr %self, align 8, !dbg !262
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !262
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !262
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !262
  %trait_type_names = load i64, ptr %field, align 8, !dbg !262
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !262
  store i64 %call, ptr %i, align 8, !dbg !262
    #dbg_declare(ptr %i, !261, !DIExpression(), !263)
  br label %while.cond, !dbg !264

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !264
  %gt = icmp sgt i64 %i2, 0, !dbg !264
  %gt.i64 = zext i1 %gt to i64, !dbg !264
  %cond = trunc i64 %gt.i64 to i1, !dbg !264
  br i1 %cond, label %while.body, label %while.end, !dbg !264

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !265
  %sub = sub i64 %i3, 1, !dbg !265
  store i64 %sub, ptr %i, align 8, !dbg !265
  %self4 = load ptr, ptr %self, align 8, !dbg !265
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !265
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !265
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 43, !dbg !265
  %trait_type_names8 = load i64, ptr %field7, align 8, !dbg !265
  %i9 = load i64, ptr %i, align 8, !dbg !265
  %idx = call i64 @List.__index(i64 %trait_type_names8, i64 %i9), !dbg !265
  %trait_name10 = load ptr, ptr %trait_name, align 8, !dbg !265
  %v.i6411 = ptrtoint ptr %trait_name10 to i64, !dbg !265
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !265
  %and.l = trunc i64 %streq to i1, !dbg !265
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !265

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !266

and.rhs:                                          ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !265
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !265
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !265
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 44, !dbg !265
  %trait_method_names = load i64, ptr %field15, align 8, !dbg !265
  %i16 = load i64, ptr %i, align 8, !dbg !265
  %idx17 = call i64 @List.__index(i64 %trait_method_names, i64 %i16), !dbg !265
  %method_name18 = load ptr, ptr %method_name, align 8, !dbg !265
  %v.i6419 = ptrtoint ptr %method_name18 to i64, !dbg !265
  %streq20 = call i64 @str_eq(i64 %idx17, i64 %v.i6419), !dbg !265
  %and.r = trunc i64 %streq20 to i1, !dbg !265
  br label %and.merge, !dbg !265

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq20, %and.rhs ], !dbg !265
  %cond21 = trunc i64 %and to i1, !dbg !265
  br i1 %cond21, label %then, label %else, !dbg !265

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !267

else:                                             ; preds = %and.merge
  br label %merge, !dbg !267

merge:                                            ; preds = %else
  br label %while.cond, !dbg !267
}

define void @CodegenCtx.push_defer(ptr %0, i64 %1, i64 %2, i64 %3, i1 %4) !dbg !268 {
entry:
  %self = alloca ptr, align 8, !dbg !266
  store ptr %0, ptr %self, align 8, !dbg !266
  %fn_val = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %fn_val, align 8, !dbg !266
  %arg_alloca = alloca i64, align 8, !dbg !266
  store i64 %2, ptr %arg_alloca, align 8, !dbg !266
  %arg_count = alloca i64, align 8, !dbg !266
  store i64 %3, ptr %arg_count, align 8, !dbg !266
  %is_errdefer = alloca i64, align 8, !dbg !266
  %p.nat = zext i1 %4 to i64, !dbg !266
  store i64 %p.nat, ptr %is_errdefer, align 8, !dbg !266
  %self1 = load ptr, ptr %self, align 8, !dbg !266
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !266
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !266
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !266
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !266
  %call = call i64 @List.push(i64 %defer_fn_values, i64 %fn_val2), !dbg !266
  %self3 = load ptr, ptr %self, align 8, !dbg !266
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !266
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !266
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 47, !dbg !266
  %defer_arg_allocas = load i64, ptr %field6, align 8, !dbg !266
  %arg_alloca7 = load i64, ptr %arg_alloca, align 8, !dbg !266
  %call8 = call i64 @List.push(i64 %defer_arg_allocas, i64 %arg_alloca7), !dbg !266
  %self9 = load ptr, ptr %self, align 8, !dbg !266
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !266
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !266
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 48, !dbg !266
  %defer_arg_counts = load i64, ptr %field12, align 8, !dbg !266
  %arg_count13 = load i64, ptr %arg_count, align 8, !dbg !266
  %call14 = call i64 @List.push(i64 %defer_arg_counts, i64 %arg_count13), !dbg !266
  %self15 = load ptr, ptr %self, align 8, !dbg !266
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !266
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !266
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 49, !dbg !266
  %defer_is_errdefer = load i64, ptr %field18, align 8, !dbg !266
  %is_errdefer19 = load i64, ptr %is_errdefer, align 8, !dbg !266
  %call20 = call i64 @List.push(i64 %defer_is_errdefer, i64 %is_errdefer19), !dbg !266
  ret void, !dbg !266
}

define void @CodegenCtx.clear_defers(ptr %0) !dbg !269 {
entry:
  %self = alloca ptr, align 8, !dbg !266
  store ptr %0, ptr %self, align 8, !dbg !266
  %call = call i64 @List.new(), !dbg !270
  %self1 = load ptr, ptr %self, align 8, !dbg !270
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !270
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !270
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !270
  store i64 %call, ptr %field, align 8, !dbg !270
  %call2 = call i64 @List.new(), !dbg !271
  %self3 = load ptr, ptr %self, align 8, !dbg !271
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !271
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !271
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 47, !dbg !271
  store i64 %call2, ptr %field6, align 8, !dbg !271
  %call7 = call i64 @List.new(), !dbg !272
  %self8 = load ptr, ptr %self, align 8, !dbg !272
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !272
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !272
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 48, !dbg !272
  store i64 %call7, ptr %field11, align 8, !dbg !272
  %call12 = call i64 @List.new(), !dbg !273
  %self13 = load ptr, ptr %self, align 8, !dbg !273
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !273
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !273
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 49, !dbg !273
  store i64 %call12, ptr %field16, align 8, !dbg !273
  ret void, !dbg !273
}

define i64 @CodegenCtx.resolve_type_name(ptr %0, ptr %1) !dbg !274 {
entry:
  %self = alloca ptr, align 8, !dbg !273
  store ptr %0, ptr %self, align 8, !dbg !273
  %name = alloca ptr, align 8, !dbg !273
  store ptr %1, ptr %name, align 8, !dbg !273
  %name1 = load ptr, ptr %name, align 8, !dbg !273
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !273
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !273
  %cond = trunc i64 %streq to i1, !dbg !273
  br i1 %cond, label %then, label %else, !dbg !273

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !275
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !275
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !275
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !275
  %ty_void = load i64, ptr %field, align 8, !dbg !275
  ret i64 %ty_void, !dbg !275

else:                                             ; preds = %entry
  br label %merge, !dbg !275

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !275
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !275
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !275
  %cond7 = trunc i64 %streq6 to i1, !dbg !275
  br i1 %cond7, label %then8, label %else9, !dbg !275

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !276
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !276
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !276
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !276
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !276
  ret i64 %ty_i1, !dbg !276

else9:                                            ; preds = %merge
  br label %merge10, !dbg !276

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !276
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !276
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !276
  %cond18 = trunc i64 %streq17 to i1, !dbg !276
  br i1 %cond18, label %then19, label %else20, !dbg !276

then19:                                           ; preds = %merge10
  %self22 = load ptr, ptr %self, align 8, !dbg !277
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !277
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !277
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 7, !dbg !277
  %ty_i8 = load i64, ptr %field25, align 8, !dbg !277
  ret i64 %ty_i8, !dbg !277

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !277

merge21:                                          ; preds = %else20
  %name26 = load ptr, ptr %name, align 8, !dbg !277
  %v.i6427 = ptrtoint ptr %name26 to i64, !dbg !277
  %streq28 = call i64 @str_eq(i64 %v.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !277
  %cond29 = trunc i64 %streq28 to i1, !dbg !277
  br i1 %cond29, label %then30, label %else31, !dbg !277

then30:                                           ; preds = %merge21
  %self33 = load ptr, ptr %self, align 8, !dbg !278
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !278
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !278
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 7, !dbg !278
  %ty_i837 = load i64, ptr %field36, align 8, !dbg !278
  ret i64 %ty_i837, !dbg !278

else31:                                           ; preds = %merge21
  br label %merge32, !dbg !278

merge32:                                          ; preds = %else31
  %name38 = load ptr, ptr %name, align 8, !dbg !278
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !278
  %streq40 = call i64 @str_eq(i64 %v.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !278
  %cond41 = trunc i64 %streq40 to i1, !dbg !278
  br i1 %cond41, label %then42, label %else43, !dbg !278

then42:                                           ; preds = %merge32
  %self45 = load ptr, ptr %self, align 8, !dbg !279
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !279
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !279
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 8, !dbg !279
  %ty_i16 = load i64, ptr %field48, align 8, !dbg !279
  ret i64 %ty_i16, !dbg !279

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !279

merge44:                                          ; preds = %else43
  %name49 = load ptr, ptr %name, align 8, !dbg !279
  %v.i6450 = ptrtoint ptr %name49 to i64, !dbg !279
  %streq51 = call i64 @str_eq(i64 %v.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !279
  %cond52 = trunc i64 %streq51 to i1, !dbg !279
  br i1 %cond52, label %then53, label %else54, !dbg !279

then53:                                           ; preds = %merge44
  %self56 = load ptr, ptr %self, align 8, !dbg !280
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !280
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !280
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 8, !dbg !280
  %ty_i1660 = load i64, ptr %field59, align 8, !dbg !280
  ret i64 %ty_i1660, !dbg !280

else54:                                           ; preds = %merge44
  br label %merge55, !dbg !280

merge55:                                          ; preds = %else54
  %name61 = load ptr, ptr %name, align 8, !dbg !280
  %v.i6462 = ptrtoint ptr %name61 to i64, !dbg !280
  %streq63 = call i64 @str_eq(i64 %v.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !280
  %cond64 = trunc i64 %streq63 to i1, !dbg !280
  br i1 %cond64, label %then65, label %else66, !dbg !280

then65:                                           ; preds = %merge55
  %self68 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !281
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !281
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !281
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !281
  ret i64 %ty_i32, !dbg !281

else66:                                           ; preds = %merge55
  br label %merge67, !dbg !281

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !281
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !281
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !281
  %cond75 = trunc i64 %streq74 to i1, !dbg !281
  br i1 %cond75, label %then76, label %else77, !dbg !281

then76:                                           ; preds = %merge67
  %self79 = load ptr, ptr %self, align 8, !dbg !282
  %v.i6480 = ptrtoint ptr %self79 to i64, !dbg !282
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !282
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 9, !dbg !282
  %ty_i3283 = load i64, ptr %field82, align 8, !dbg !282
  ret i64 %ty_i3283, !dbg !282

else77:                                           ; preds = %merge67
  br label %merge78, !dbg !282

merge78:                                          ; preds = %else77
  %name84 = load ptr, ptr %name, align 8, !dbg !282
  %v.i6485 = ptrtoint ptr %name84 to i64, !dbg !282
  %streq86 = call i64 @str_eq(i64 %v.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !282
  %cond87 = trunc i64 %streq86 to i1, !dbg !282
  br i1 %cond87, label %then88, label %else89, !dbg !282

then88:                                           ; preds = %merge78
  %self91 = load ptr, ptr %self, align 8, !dbg !283
  %v.i6492 = ptrtoint ptr %self91 to i64, !dbg !283
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !283
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 10, !dbg !283
  %ty_i64 = load i64, ptr %field94, align 8, !dbg !283
  ret i64 %ty_i64, !dbg !283

else89:                                           ; preds = %merge78
  br label %merge90, !dbg !283

merge90:                                          ; preds = %else89
  %name95 = load ptr, ptr %name, align 8, !dbg !283
  %v.i6496 = ptrtoint ptr %name95 to i64, !dbg !283
  %streq97 = call i64 @str_eq(i64 %v.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !283
  %cond98 = trunc i64 %streq97 to i1, !dbg !283
  br i1 %cond98, label %then99, label %else100, !dbg !283

then99:                                           ; preds = %merge90
  %self102 = load ptr, ptr %self, align 8, !dbg !284
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !284
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !284
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 10, !dbg !284
  %ty_i64106 = load i64, ptr %field105, align 8, !dbg !284
  ret i64 %ty_i64106, !dbg !284

else100:                                          ; preds = %merge90
  br label %merge101, !dbg !284

merge101:                                         ; preds = %else100
  %name107 = load ptr, ptr %name, align 8, !dbg !284
  %v.i64108 = ptrtoint ptr %name107 to i64, !dbg !284
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !284
  %cond110 = trunc i64 %streq109 to i1, !dbg !284
  br i1 %cond110, label %then111, label %else112, !dbg !284

then111:                                          ; preds = %merge101
  %self114 = load ptr, ptr %self, align 8, !dbg !285
  %v.i64115 = ptrtoint ptr %self114 to i64, !dbg !285
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !285
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 11, !dbg !285
  %ty_f32 = load i64, ptr %field117, align 8, !dbg !285
  ret i64 %ty_f32, !dbg !285

else112:                                          ; preds = %merge101
  br label %merge113, !dbg !285

merge113:                                         ; preds = %else112
  %name118 = load ptr, ptr %name, align 8, !dbg !285
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !285
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !285
  %cond121 = trunc i64 %streq120 to i1, !dbg !285
  br i1 %cond121, label %then122, label %else123, !dbg !285

then122:                                          ; preds = %merge113
  %self125 = load ptr, ptr %self, align 8, !dbg !286
  %v.i64126 = ptrtoint ptr %self125 to i64, !dbg !286
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !286
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 12, !dbg !286
  %ty_f64 = load i64, ptr %field128, align 8, !dbg !286
  ret i64 %ty_f64, !dbg !286

else123:                                          ; preds = %merge113
  br label %merge124, !dbg !286

merge124:                                         ; preds = %else123
  %name129 = load ptr, ptr %name, align 8, !dbg !286
  %v.i64130 = ptrtoint ptr %name129 to i64, !dbg !286
  %streq131 = call i64 @str_eq(i64 %v.i64130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !286
  %cond132 = trunc i64 %streq131 to i1, !dbg !286
  br i1 %cond132, label %then133, label %else134, !dbg !286

then133:                                          ; preds = %merge124
  %self136 = load ptr, ptr %self, align 8, !dbg !287
  %v.i64137 = ptrtoint ptr %self136 to i64, !dbg !287
  %s.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !287
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 10, !dbg !287
  %ty_i64140 = load i64, ptr %field139, align 8, !dbg !287
  ret i64 %ty_i64140, !dbg !287

else134:                                          ; preds = %merge124
  br label %merge135, !dbg !287

merge135:                                         ; preds = %else134
  %name141 = load ptr, ptr %name, align 8, !dbg !287
  %v.i64142 = ptrtoint ptr %name141 to i64, !dbg !287
  %streq143 = call i64 @str_eq(i64 %v.i64142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !287
  %cond144 = trunc i64 %streq143 to i1, !dbg !287
  br i1 %cond144, label %then145, label %else146, !dbg !287

then145:                                          ; preds = %merge135
  %self148 = load ptr, ptr %self, align 8, !dbg !288
  %v.i64149 = ptrtoint ptr %self148 to i64, !dbg !288
  %s.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !288
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 7, !dbg !288
  %ty_i8152 = load i64, ptr %field151, align 8, !dbg !288
  ret i64 %ty_i8152, !dbg !288

else146:                                          ; preds = %merge135
  br label %merge147, !dbg !288

merge147:                                         ; preds = %else146
  %self153 = load ptr, ptr %self, align 8, !dbg !289
  %v.i64154 = ptrtoint ptr %self153 to i64, !dbg !289
  %s.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !289
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 10, !dbg !289
  %ty_i64157 = load i64, ptr %field156, align 8, !dbg !289
  ret i64 %ty_i64157, !dbg !289
}

define i64 @CodegenCtx.resolve_type_expr(ptr %0, ptr %1) !dbg !290 {
entry:
  %self = alloca ptr, align 8, !dbg !289
  store ptr %0, ptr %self, align 8, !dbg !289
  %te = alloca ptr, align 8, !dbg !289
  store ptr %1, ptr %te, align 8, !dbg !289
  %te1 = load ptr, ptr %te, align 8, !dbg !289
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !289
  %match.res = alloca i64, align 8, !dbg !289
  store i64 0, ptr %match.res, align 8, !dbg !289
  %is.null = icmp eq i64 %v.i64, 0, !dbg !289
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !289

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !289
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !289
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !289
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !289
  br label %tag.done, !dbg !289

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !289
  br label %tag.done, !dbg !289

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !289
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !289
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !289
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !289
  %ctag = zext i8 %ctag.i8 to i64, !dbg !289
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !289
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !289

match.end:                                        ; preds = %match.next83
  %match.val = load i64, ptr %match.res, align 8, !dbg !291
  %self102 = load ptr, ptr %self, align 8, !dbg !292
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !292
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !292
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 10, !dbg !292
  %ty_i64106 = load i64, ptr %field105, align 8, !dbg !292
  ret i64 %ty_i64106, !dbg !292

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !289
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !289
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !289
  %self2 = load ptr, ptr %self, align 8, !dbg !293
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !293
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !293
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !293
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !293
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !293
  %call = call i64 @CodegenCtx.resolve_type_name(ptr %a.ptr, ptr %a.ptr4), !dbg !293
  ret i64 %call, !dbg !293

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @TypeExpr.Ref(), !dbg !293
  %ctag.ptr7 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !293
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !293
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !293
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !293
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !293

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !293
  %pay.ptr13 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr212, i32 0, i32 1, !dbg !293
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !293
  %self15 = load ptr, ptr %self, align 8, !dbg !294
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !294
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !294
  %ty_ptr = load i64, ptr %field, align 8, !dbg !294
  ret i64 %ty_ptr, !dbg !294

match.next11:                                     ; preds = %match.next
  %ctor.ptr18 = call ptr @TypeExpr.RawPtr(), !dbg !294
  %ctag.ptr19 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr18, i32 0, i32 0, !dbg !294
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !294
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !294
  %match.cmp22 = icmp eq i64 %tag, %ctag21, !dbg !294
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !294

match.arm17:                                      ; preds = %match.next11
  %subj.ptr224 = inttoptr i64 %v.i64 to ptr, !dbg !294
  %pay.ptr25 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr224, i32 0, i32 1, !dbg !294
  %payload26 = load i64, ptr %pay.ptr25, align 8, !dbg !294
  %self27 = load ptr, ptr %self, align 8, !dbg !295
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !295
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !295
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !295
  %ty_ptr31 = load i64, ptr %field30, align 8, !dbg !295
  ret i64 %ty_ptr31, !dbg !295

match.next23:                                     ; preds = %match.next11
  %ctor.ptr33 = call ptr @TypeExpr.Slice(), !dbg !295
  %ctag.ptr34 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !295
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !295
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !295
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !295
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !295

match.arm32:                                      ; preds = %match.next23
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !295
  %pay.ptr40 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr239, i32 0, i32 1, !dbg !295
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !295
  %self42 = load ptr, ptr %self, align 8, !dbg !296
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !296
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !296
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 13, !dbg !296
  %ty_ptr46 = load i64, ptr %field45, align 8, !dbg !296
  ret i64 %ty_ptr46, !dbg !296

match.next38:                                     ; preds = %match.next23
  %ctor.ptr48 = call ptr @TypeExpr.Array(), !dbg !296
  %ctag.ptr49 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr48, i32 0, i32 0, !dbg !296
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !296
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !296
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !296
  br i1 %match.cmp52, label %match.arm47, label %match.next53, !dbg !296

match.arm47:                                      ; preds = %match.next38
  %subj.ptr254 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr55 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr254, i32 0, i32 1, !dbg !296
  %payload56 = load i64, ptr %pay.ptr55, align 8, !dbg !296
  %self57 = load ptr, ptr %self, align 8, !dbg !297
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !297
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !297
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 13, !dbg !297
  %ty_ptr61 = load i64, ptr %field60, align 8, !dbg !297
  ret i64 %ty_ptr61, !dbg !297

match.next53:                                     ; preds = %match.next38
  %ctor.ptr63 = call ptr @TypeExpr.Func(), !dbg !297
  %ctag.ptr64 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !297
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !297
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !297
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !297
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !297

match.arm62:                                      ; preds = %match.next53
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !297
  %pay.ptr70 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr269, i32 0, i32 1, !dbg !297
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !297
  %self72 = load ptr, ptr %self, align 8, !dbg !298
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !298
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !298
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 13, !dbg !298
  %ty_ptr76 = load i64, ptr %field75, align 8, !dbg !298
  ret i64 %ty_ptr76, !dbg !298

match.next68:                                     ; preds = %match.next53
  %ctor.ptr78 = call ptr @TypeExpr.Generic(), !dbg !298
  %ctag.ptr79 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr78, i32 0, i32 0, !dbg !298
  %ctag.i880 = load i8, ptr %ctag.ptr79, align 1, !dbg !298
  %ctag81 = zext i8 %ctag.i880 to i64, !dbg !298
  %match.cmp82 = icmp eq i64 %tag, %ctag81, !dbg !298
  br i1 %match.cmp82, label %match.arm77, label %match.next83, !dbg !298

match.arm77:                                      ; preds = %match.next68
  %subj.ptr284 = inttoptr i64 %v.i64 to ptr, !dbg !298
  %pay.ptr85 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr284, i32 0, i32 1, !dbg !298
  %payload86 = load i64, ptr %pay.ptr85, align 8, !dbg !298
  %self87 = load ptr, ptr %self, align 8, !dbg !299
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !299
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !299
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 10, !dbg !299
  %ty_i64 = load i64, ptr %field90, align 8, !dbg !299
  ret i64 %ty_i64, !dbg !299

match.next83:                                     ; preds = %match.next68
  %ctor.ptr92 = call ptr @TypeExpr.Infer(), !dbg !299
  %ctag.ptr93 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr92, i32 0, i32 0, !dbg !299
  %ctag.i894 = load i8, ptr %ctag.ptr93, align 1, !dbg !299
  %ctag95 = zext i8 %ctag.i894 to i64, !dbg !299
  %match.cmp96 = icmp eq i64 %tag, %ctag95, !dbg !299
  br i1 %match.cmp96, label %match.arm91, label %match.end, !dbg !299

match.arm91:                                      ; preds = %match.next83
  %self97 = load ptr, ptr %self, align 8, !dbg !291
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !291
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !291
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 10, !dbg !291
  %ty_i64101 = load i64, ptr %field100, align 8, !dbg !291
  ret i64 %ty_i64101, !dbg !291
}

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @TypeExpr.Ref()

declare i64 @TypeExpr.RawPtr()

declare i64 @TypeExpr.Slice()

declare i64 @TypeExpr.Array()

declare i64 @TypeExpr.Func()

declare i64 @TypeExpr.Generic()

declare i64 @TypeExpr.Infer()

define void @CodegenCtx.error(ptr %0, ptr %1) !dbg !300 {
entry:
  %self = alloca ptr, align 8, !dbg !292
  store ptr %0, ptr %self, align 8, !dbg !292
  %msg = alloca ptr, align 8, !dbg !292
  store ptr %1, ptr %msg, align 8, !dbg !292
  %msg1 = load ptr, ptr %msg, align 8, !dbg !292
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %msg1), !dbg !292
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !292
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !292
  call void @eprintln(ptr %a.ptr), !dbg !292
  %self2 = load ptr, ptr %self, align 8, !dbg !301
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !301
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !301
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !301
  %errors = load i64, ptr %field, align 8, !dbg !301
  %add = add i64 %errors, 1, !dbg !301
  %self3 = load ptr, ptr %self, align 8, !dbg !301
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !301
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !301
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 36, !dbg !301
  store i64 %add, ptr %field6, align 8, !dbg !301
  ret void, !dbg !301
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @CodegenCtx.register_enum_tag(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !302 {
entry:
  %self = alloca ptr, align 8, !dbg !301
  store ptr %0, ptr %self, align 8, !dbg !301
  %type_name = alloca ptr, align 8, !dbg !301
  store ptr %1, ptr %type_name, align 8, !dbg !301
  %variant_name = alloca ptr, align 8, !dbg !301
  store ptr %2, ptr %variant_name, align 8, !dbg !301
  %tag = alloca i64, align 8, !dbg !301
  store i64 %3, ptr %tag, align 8, !dbg !301
  %payload_type = alloca ptr, align 8, !dbg !301
  store ptr %4, ptr %payload_type, align 8, !dbg !301
  %self1 = load ptr, ptr %self, align 8, !dbg !301
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !301
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !301
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !301
  %enum_type_names = load i64, ptr %field, align 8, !dbg !301
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !301
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !301
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !301
  %self4 = load ptr, ptr %self, align 8, !dbg !301
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !301
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !301
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !301
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !301
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !301
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !301
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !301
  %self11 = load ptr, ptr %self, align 8, !dbg !301
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !301
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !301
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !301
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !301
  %tag15 = load i64, ptr %tag, align 8, !dbg !301
  %call16 = call i64 @List.push(i64 %enum_tag_values, i64 %tag15), !dbg !301
  %self17 = load ptr, ptr %self, align 8, !dbg !301
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !301
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !301
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 24, !dbg !301
  %enum_payload_types = load i64, ptr %field20, align 8, !dbg !301
  %payload_type21 = load ptr, ptr %payload_type, align 8, !dbg !301
  %v.i6422 = ptrtoint ptr %payload_type21 to i64, !dbg !301
  %call23 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6422), !dbg !301
  ret void, !dbg !301
}

define void @CodegenCtx.register_enum_payload(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !303 {
entry:
  %self = alloca ptr, align 8, !dbg !301
  store ptr %0, ptr %self, align 8, !dbg !301
  %type_name = alloca ptr, align 8, !dbg !301
  store ptr %1, ptr %type_name, align 8, !dbg !301
  %variant_name = alloca ptr, align 8, !dbg !301
  store ptr %2, ptr %variant_name, align 8, !dbg !301
  %payload_type = alloca ptr, align 8, !dbg !301
  store ptr %3, ptr %payload_type, align 8, !dbg !301
  %self1 = load ptr, ptr %self, align 8, !dbg !301
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !301
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !301
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !301
  %enum_type_names = load i64, ptr %field, align 8, !dbg !301
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !301
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !301
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !301
  %self4 = load ptr, ptr %self, align 8, !dbg !301
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !301
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !301
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !301
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !301
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !301
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !301
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !301
  %self11 = load ptr, ptr %self, align 8, !dbg !301
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !301
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !301
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !301
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !301
  %call15 = call i64 @List.push(i64 %enum_tag_values, i64 -1), !dbg !301
  %self16 = load ptr, ptr %self, align 8, !dbg !301
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !301
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !301
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 24, !dbg !301
  %enum_payload_types = load i64, ptr %field19, align 8, !dbg !301
  %payload_type20 = load ptr, ptr %payload_type, align 8, !dbg !301
  %v.i6421 = ptrtoint ptr %payload_type20 to i64, !dbg !301
  %call22 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6421), !dbg !301
  ret void, !dbg !301
}

define i64 @CodegenCtx.lookup_enum_tag(ptr %0, ptr %1, ptr %2) !dbg !304 {
entry:
  %self = alloca ptr, align 8, !dbg !301
  store ptr %0, ptr %self, align 8, !dbg !301
  %type_name = alloca ptr, align 8, !dbg !301
  store ptr %1, ptr %type_name, align 8, !dbg !301
  %variant_name = alloca ptr, align 8, !dbg !301
  store ptr %2, ptr %variant_name, align 8, !dbg !301
  %i = alloca i64, align 8, !dbg !307
  %self1 = load ptr, ptr %self, align 8, !dbg !307
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !307
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !307
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !307
  %enum_tag_values = load i64, ptr %field, align 8, !dbg !307
  %call = call i64 @List.len(i64 %enum_tag_values), !dbg !307
  store i64 %call, ptr %i, align 8, !dbg !307
    #dbg_declare(ptr %i, !306, !DIExpression(), !308)
  br label %while.cond, !dbg !309

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !309
  %gt = icmp sgt i64 %i2, 0, !dbg !309
  %gt.i64 = zext i1 %gt to i64, !dbg !309
  %cond = trunc i64 %gt.i64 to i1, !dbg !309
  br i1 %cond, label %while.body, label %while.end, !dbg !309

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !310
  %sub = sub i64 %i3, 1, !dbg !310
  store i64 %sub, ptr %i, align 8, !dbg !310
  %self4 = load ptr, ptr %self, align 8, !dbg !310
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !310
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !310
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !310
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !310
  %i8 = load i64, ptr %i, align 8, !dbg !310
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !310
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !310
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !310
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !310
  %and.l = trunc i64 %streq to i1, !dbg !310
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !310

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !311

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !310
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !310
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !310
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !310
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !310
  %i15 = load i64, ptr %i, align 8, !dbg !310
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !310
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !310
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !310
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !310
  %and.r = trunc i64 %streq19 to i1, !dbg !310
  br label %and.merge, !dbg !310

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !310
  %cond20 = trunc i64 %and to i1, !dbg !310
  br i1 %cond20, label %then, label %else, !dbg !310

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !312
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !312
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !312
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 23, !dbg !312
  %enum_tag_values25 = load i64, ptr %field24, align 8, !dbg !312
  %i26 = load i64, ptr %i, align 8, !dbg !312
  %idx27 = call i64 @List.__index(i64 %enum_tag_values25, i64 %i26), !dbg !312
  ret i64 %idx27, !dbg !312

else:                                             ; preds = %and.merge
  br label %merge, !dbg !312

merge:                                            ; preds = %else
  br label %while.cond, !dbg !312
}

define ptr @CodegenCtx.lookup_enum_payload_type(ptr %0, ptr %1, ptr %2) !dbg !313 {
entry:
  %self = alloca ptr, align 8, !dbg !311
  store ptr %0, ptr %self, align 8, !dbg !311
  %type_name = alloca ptr, align 8, !dbg !311
  store ptr %1, ptr %type_name, align 8, !dbg !311
  %variant_name = alloca ptr, align 8, !dbg !311
  store ptr %2, ptr %variant_name, align 8, !dbg !311
  %i = alloca i64, align 8, !dbg !316
  %self1 = load ptr, ptr %self, align 8, !dbg !316
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !316
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !316
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !316
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !316
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !316
  store i64 %call, ptr %i, align 8, !dbg !316
    #dbg_declare(ptr %i, !315, !DIExpression(), !317)
  br label %while.cond, !dbg !318

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !318
  %gt = icmp sgt i64 %i2, 0, !dbg !318
  %gt.i64 = zext i1 %gt to i64, !dbg !318
  %cond = trunc i64 %gt.i64 to i1, !dbg !318
  br i1 %cond, label %while.body, label %while.end, !dbg !318

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !319
  %sub = sub i64 %i3, 1, !dbg !319
  store i64 %sub, ptr %i, align 8, !dbg !319
  %self4 = load ptr, ptr %self, align 8, !dbg !319
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !319
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !319
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !319
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !319
  %i8 = load i64, ptr %i, align 8, !dbg !319
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !319
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !319
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !319
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !319
  %and.l = trunc i64 %streq to i1, !dbg !319
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !319

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !320

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !319
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !319
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !319
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !319
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !319
  %i15 = load i64, ptr %i, align 8, !dbg !319
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !319
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !319
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !319
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !319
  %and.r = trunc i64 %streq19 to i1, !dbg !319
  br label %and.merge, !dbg !319

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !319
  %cond20 = trunc i64 %and to i1, !dbg !319
  br i1 %cond20, label %then, label %else, !dbg !319

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !321
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !321
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !321
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 24, !dbg !321
  %enum_payload_types25 = load i64, ptr %field24, align 8, !dbg !321
  %i26 = load i64, ptr %i, align 8, !dbg !321
  %idx27 = call i64 @List.__index(i64 %enum_payload_types25, i64 %i26), !dbg !321
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !321
  ret ptr %ret.ptr, !dbg !321

else:                                             ; preds = %and.merge
  br label %merge, !dbg !321

merge:                                            ; preds = %else
  br label %while.cond, !dbg !321
}

define void @CodegenCtx.register_struct_field(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !322 {
entry:
  %self = alloca ptr, align 8, !dbg !320
  store ptr %0, ptr %self, align 8, !dbg !320
  %type_name = alloca ptr, align 8, !dbg !320
  store ptr %1, ptr %type_name, align 8, !dbg !320
  %field_name = alloca ptr, align 8, !dbg !320
  store ptr %2, ptr %field_name, align 8, !dbg !320
  %index = alloca i64, align 8, !dbg !320
  store i64 %3, ptr %index, align 8, !dbg !320
  %field_type = alloca ptr, align 8, !dbg !320
  store ptr %4, ptr %field_type, align 8, !dbg !320
  %self1 = load ptr, ptr %self, align 8, !dbg !320
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !320
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !320
  %struct_type_names = load i64, ptr %field, align 8, !dbg !320
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !320
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !320
  %call = call i64 @List.push(i64 %struct_type_names, i64 %v.i643), !dbg !320
  %self4 = load ptr, ptr %self, align 8, !dbg !320
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !320
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !320
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 26, !dbg !320
  %struct_field_names = load i64, ptr %field7, align 8, !dbg !320
  %field_name8 = load ptr, ptr %field_name, align 8, !dbg !320
  %v.i649 = ptrtoint ptr %field_name8 to i64, !dbg !320
  %call10 = call i64 @List.push(i64 %struct_field_names, i64 %v.i649), !dbg !320
  %self11 = load ptr, ptr %self, align 8, !dbg !320
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !320
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !320
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 27, !dbg !320
  %struct_field_indices = load i64, ptr %field14, align 8, !dbg !320
  %index15 = load i64, ptr %index, align 8, !dbg !320
  %call16 = call i64 @List.push(i64 %struct_field_indices, i64 %index15), !dbg !320
  %self17 = load ptr, ptr %self, align 8, !dbg !320
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !320
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !320
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 28, !dbg !320
  %struct_field_types = load i64, ptr %field20, align 8, !dbg !320
  %field_type21 = load ptr, ptr %field_type, align 8, !dbg !320
  %v.i6422 = ptrtoint ptr %field_type21 to i64, !dbg !320
  %call23 = call i64 @List.push(i64 %struct_field_types, i64 %v.i6422), !dbg !320
  ret void, !dbg !320
}

define void @CodegenCtx.register_struct_count(ptr %0, ptr %1, i64 %2) !dbg !323 {
entry:
  %self = alloca ptr, align 8, !dbg !320
  store ptr %0, ptr %self, align 8, !dbg !320
  %type_name = alloca ptr, align 8, !dbg !320
  store ptr %1, ptr %type_name, align 8, !dbg !320
  %count = alloca i64, align 8, !dbg !320
  store i64 %2, ptr %count, align 8, !dbg !320
  %self1 = load ptr, ptr %self, align 8, !dbg !320
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !320
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !320
  %struct_count_names = load i64, ptr %field, align 8, !dbg !320
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !320
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !320
  %call = call i64 @List.push(i64 %struct_count_names, i64 %v.i643), !dbg !320
  %self4 = load ptr, ptr %self, align 8, !dbg !320
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !320
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !320
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 30, !dbg !320
  %struct_count_values = load i64, ptr %field7, align 8, !dbg !320
  %count8 = load i64, ptr %count, align 8, !dbg !320
  %call9 = call i64 @List.push(i64 %struct_count_values, i64 %count8), !dbg !320
  ret void, !dbg !320
}

define i64 @CodegenCtx.lookup_struct_field_index(ptr %0, ptr %1, ptr %2) !dbg !324 {
entry:
  %self = alloca ptr, align 8, !dbg !320
  store ptr %0, ptr %self, align 8, !dbg !320
  %type_name = alloca ptr, align 8, !dbg !320
  store ptr %1, ptr %type_name, align 8, !dbg !320
  %field_name = alloca ptr, align 8, !dbg !320
  store ptr %2, ptr %field_name, align 8, !dbg !320
  %i = alloca i64, align 8, !dbg !327
  %self1 = load ptr, ptr %self, align 8, !dbg !327
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !327
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !327
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !327
  %struct_field_indices = load i64, ptr %field, align 8, !dbg !327
  %call = call i64 @List.len(i64 %struct_field_indices), !dbg !327
  store i64 %call, ptr %i, align 8, !dbg !327
    #dbg_declare(ptr %i, !326, !DIExpression(), !328)
  br label %while.cond, !dbg !329

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !329
  %gt = icmp sgt i64 %i2, 0, !dbg !329
  %gt.i64 = zext i1 %gt to i64, !dbg !329
  %cond = trunc i64 %gt.i64 to i1, !dbg !329
  br i1 %cond, label %while.body, label %while.end, !dbg !329

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !330
  %sub = sub i64 %i3, 1, !dbg !330
  store i64 %sub, ptr %i, align 8, !dbg !330
  %self4 = load ptr, ptr %self, align 8, !dbg !330
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !330
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !330
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 25, !dbg !330
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !330
  %i8 = load i64, ptr %i, align 8, !dbg !330
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !330
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !330
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !330
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !330
  %and.l = trunc i64 %streq to i1, !dbg !330
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !330

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !331

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !330
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !330
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !330
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !330
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !330
  %i15 = load i64, ptr %i, align 8, !dbg !330
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !330
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !330
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !330
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !330
  %and.r = trunc i64 %streq19 to i1, !dbg !330
  br label %and.merge, !dbg !330

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !330
  %cond20 = trunc i64 %and to i1, !dbg !330
  br i1 %cond20, label %then, label %else, !dbg !330

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !332
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !332
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !332
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 27, !dbg !332
  %struct_field_indices25 = load i64, ptr %field24, align 8, !dbg !332
  %i26 = load i64, ptr %i, align 8, !dbg !332
  %idx27 = call i64 @List.__index(i64 %struct_field_indices25, i64 %i26), !dbg !332
  ret i64 %idx27, !dbg !332

else:                                             ; preds = %and.merge
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  br label %while.cond, !dbg !332
}

define ptr @CodegenCtx.lookup_struct_field_type(ptr %0, ptr %1, ptr %2) !dbg !333 {
entry:
  %self = alloca ptr, align 8, !dbg !331
  store ptr %0, ptr %self, align 8, !dbg !331
  %type_name = alloca ptr, align 8, !dbg !331
  store ptr %1, ptr %type_name, align 8, !dbg !331
  %field_name = alloca ptr, align 8, !dbg !331
  store ptr %2, ptr %field_name, align 8, !dbg !331
  %i = alloca i64, align 8, !dbg !336
  %self1 = load ptr, ptr %self, align 8, !dbg !336
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !336
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !336
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !336
  %struct_field_types = load i64, ptr %field, align 8, !dbg !336
  %call = call i64 @List.len(i64 %struct_field_types), !dbg !336
  store i64 %call, ptr %i, align 8, !dbg !336
    #dbg_declare(ptr %i, !335, !DIExpression(), !337)
  br label %while.cond, !dbg !338

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !338
  %gt = icmp sgt i64 %i2, 0, !dbg !338
  %gt.i64 = zext i1 %gt to i64, !dbg !338
  %cond = trunc i64 %gt.i64 to i1, !dbg !338
  br i1 %cond, label %while.body, label %while.end, !dbg !338

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !339
  %sub = sub i64 %i3, 1, !dbg !339
  store i64 %sub, ptr %i, align 8, !dbg !339
  %self4 = load ptr, ptr %self, align 8, !dbg !339
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !339
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !339
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 25, !dbg !339
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !339
  %i8 = load i64, ptr %i, align 8, !dbg !339
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !339
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !339
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !339
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !339
  %and.l = trunc i64 %streq to i1, !dbg !339
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !339

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !340

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !339
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !339
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !339
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !339
  %i15 = load i64, ptr %i, align 8, !dbg !339
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !339
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !339
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !339
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !339
  %and.r = trunc i64 %streq19 to i1, !dbg !339
  br label %and.merge, !dbg !339

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !339
  %cond20 = trunc i64 %and to i1, !dbg !339
  br i1 %cond20, label %then, label %else, !dbg !339

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !341
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !341
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !341
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 28, !dbg !341
  %struct_field_types25 = load i64, ptr %field24, align 8, !dbg !341
  %i26 = load i64, ptr %i, align 8, !dbg !341
  %idx27 = call i64 @List.__index(i64 %struct_field_types25, i64 %i26), !dbg !341
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !341
  ret ptr %ret.ptr, !dbg !341

else:                                             ; preds = %and.merge
  br label %merge, !dbg !341

merge:                                            ; preds = %else
  br label %while.cond, !dbg !341
}

define i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %0, ptr %1) !dbg !342 {
entry:
  %self = alloca ptr, align 8, !dbg !340
  store ptr %0, ptr %self, align 8, !dbg !340
  %name = alloca ptr, align 8, !dbg !340
  store ptr %1, ptr %name, align 8, !dbg !340
  %name1 = load ptr, ptr %name, align 8, !dbg !340
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !340
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !340
  %cond = trunc i64 %streq to i1, !dbg !340
  br i1 %cond, label %then, label %else, !dbg !340

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !343
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !343
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !343
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !343
  %ty_void = load i64, ptr %field, align 8, !dbg !343
  ret i64 %ty_void, !dbg !343

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !343
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !343
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !343
  %cond7 = trunc i64 %streq6 to i1, !dbg !343
  br i1 %cond7, label %then8, label %else9, !dbg !343

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !344
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !344
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !344
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !344
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !344
  ret i64 %ty_i1, !dbg !344

else9:                                            ; preds = %merge
  br label %merge10, !dbg !344

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !344
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !344
  %or.l = trunc i64 %streq17 to i1, !dbg !344
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !344

or.rhs:                                           ; preds = %merge10
  %name18 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !344
  %streq20 = call i64 @str_eq(i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !344
  br label %or.merge, !dbg !344

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %streq20, %or.rhs ], !dbg !344
  %or.l21 = trunc i64 %or to i1, !dbg !344
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !344

or.rhs22:                                         ; preds = %or.merge
  %name24 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6425 = ptrtoint ptr %name24 to i64, !dbg !344
  %streq26 = call i64 @str_eq(i64 %v.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !344
  br label %or.merge23, !dbg !344

or.merge23:                                       ; preds = %or.rhs22, %or.merge
  %or27 = phi i64 [ 1, %or.merge ], [ %streq26, %or.rhs22 ], !dbg !344
  %cond28 = trunc i64 %or27 to i1, !dbg !344
  br i1 %cond28, label %then29, label %else30, !dbg !344

then29:                                           ; preds = %or.merge23
  %self32 = load ptr, ptr %self, align 8, !dbg !345
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !345
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !345
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 7, !dbg !345
  %ty_i8 = load i64, ptr %field35, align 8, !dbg !345
  ret i64 %ty_i8, !dbg !345

else30:                                           ; preds = %or.merge23
  br label %merge31, !dbg !345

merge31:                                          ; preds = %else30
  %name36 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !345
  %streq38 = call i64 @str_eq(i64 %v.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !345
  %or.l39 = trunc i64 %streq38 to i1, !dbg !345
  br i1 %or.l39, label %or.merge41, label %or.rhs40, !dbg !345

or.rhs40:                                         ; preds = %merge31
  %name42 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6443 = ptrtoint ptr %name42 to i64, !dbg !345
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !345
  br label %or.merge41, !dbg !345

or.merge41:                                       ; preds = %or.rhs40, %merge31
  %or45 = phi i64 [ 1, %merge31 ], [ %streq44, %or.rhs40 ], !dbg !345
  %cond46 = trunc i64 %or45 to i1, !dbg !345
  br i1 %cond46, label %then47, label %else48, !dbg !345

then47:                                           ; preds = %or.merge41
  %self50 = load ptr, ptr %self, align 8, !dbg !346
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !346
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !346
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 8, !dbg !346
  %ty_i16 = load i64, ptr %field53, align 8, !dbg !346
  ret i64 %ty_i16, !dbg !346

else48:                                           ; preds = %or.merge41
  br label %merge49, !dbg !346

merge49:                                          ; preds = %else48
  %name54 = load ptr, ptr %name, align 8, !dbg !346
  %v.i6455 = ptrtoint ptr %name54 to i64, !dbg !346
  %streq56 = call i64 @str_eq(i64 %v.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !346
  %or.l57 = trunc i64 %streq56 to i1, !dbg !346
  br i1 %or.l57, label %or.merge59, label %or.rhs58, !dbg !346

or.rhs58:                                         ; preds = %merge49
  %name60 = load ptr, ptr %name, align 8, !dbg !346
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !346
  %streq62 = call i64 @str_eq(i64 %v.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !346
  br label %or.merge59, !dbg !346

or.merge59:                                       ; preds = %or.rhs58, %merge49
  %or63 = phi i64 [ 1, %merge49 ], [ %streq62, %or.rhs58 ], !dbg !346
  %cond64 = trunc i64 %or63 to i1, !dbg !346
  br i1 %cond64, label %then65, label %else66, !dbg !346

then65:                                           ; preds = %or.merge59
  %self68 = load ptr, ptr %self, align 8, !dbg !347
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !347
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !347
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !347
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !347
  ret i64 %ty_i32, !dbg !347

else66:                                           ; preds = %or.merge59
  br label %merge67, !dbg !347

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !347
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !347
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !347
  %or.l75 = trunc i64 %streq74 to i1, !dbg !347
  br i1 %or.l75, label %or.merge77, label %or.rhs76, !dbg !347

or.rhs76:                                         ; preds = %merge67
  %name78 = load ptr, ptr %name, align 8, !dbg !347
  %v.i6479 = ptrtoint ptr %name78 to i64, !dbg !347
  %streq80 = call i64 @str_eq(i64 %v.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !347
  br label %or.merge77, !dbg !347

or.merge77:                                       ; preds = %or.rhs76, %merge67
  %or81 = phi i64 [ 1, %merge67 ], [ %streq80, %or.rhs76 ], !dbg !347
  %cond82 = trunc i64 %or81 to i1, !dbg !347
  br i1 %cond82, label %then83, label %else84, !dbg !347

then83:                                           ; preds = %or.merge77
  %self86 = load ptr, ptr %self, align 8, !dbg !348
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !348
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !348
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 10, !dbg !348
  %ty_i64 = load i64, ptr %field89, align 8, !dbg !348
  ret i64 %ty_i64, !dbg !348

else84:                                           ; preds = %or.merge77
  br label %merge85, !dbg !348

merge85:                                          ; preds = %else84
  %name90 = load ptr, ptr %name, align 8, !dbg !348
  %v.i6491 = ptrtoint ptr %name90 to i64, !dbg !348
  %streq92 = call i64 @str_eq(i64 %v.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !348
  %cond93 = trunc i64 %streq92 to i1, !dbg !348
  br i1 %cond93, label %then94, label %else95, !dbg !348

then94:                                           ; preds = %merge85
  %self97 = load ptr, ptr %self, align 8, !dbg !349
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !349
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !349
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 11, !dbg !349
  %ty_f32 = load i64, ptr %field100, align 8, !dbg !349
  ret i64 %ty_f32, !dbg !349

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !349

merge96:                                          ; preds = %else95
  %name101 = load ptr, ptr %name, align 8, !dbg !349
  %v.i64102 = ptrtoint ptr %name101 to i64, !dbg !349
  %streq103 = call i64 @str_eq(i64 %v.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !349
  %cond104 = trunc i64 %streq103 to i1, !dbg !349
  br i1 %cond104, label %then105, label %else106, !dbg !349

then105:                                          ; preds = %merge96
  %self108 = load ptr, ptr %self, align 8, !dbg !350
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !350
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !350
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 12, !dbg !350
  %ty_f64 = load i64, ptr %field111, align 8, !dbg !350
  ret i64 %ty_f64, !dbg !350

else106:                                          ; preds = %merge96
  br label %merge107, !dbg !350

merge107:                                         ; preds = %else106
  %name112 = load ptr, ptr %name, align 8, !dbg !350
  %v.i64113 = ptrtoint ptr %name112 to i64, !dbg !350
  %streq114 = call i64 @str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !350
  %or.l115 = trunc i64 %streq114 to i1, !dbg !350
  br i1 %or.l115, label %or.merge117, label %or.rhs116, !dbg !350

or.rhs116:                                        ; preds = %merge107
  %name118 = load ptr, ptr %name, align 8, !dbg !350
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !350
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !350
  br label %or.merge117, !dbg !350

or.merge117:                                      ; preds = %or.rhs116, %merge107
  %or121 = phi i64 [ 1, %merge107 ], [ %streq120, %or.rhs116 ], !dbg !350
  %or.l122 = trunc i64 %or121 to i1, !dbg !350
  br i1 %or.l122, label %or.merge124, label %or.rhs123, !dbg !350

or.rhs123:                                        ; preds = %or.merge117
  %name125 = load ptr, ptr %name, align 8, !dbg !350
  %v.i64126 = ptrtoint ptr %name125 to i64, !dbg !350
  %streq127 = call i64 @str_eq(i64 %v.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !350
  br label %or.merge124, !dbg !350

or.merge124:                                      ; preds = %or.rhs123, %or.merge117
  %or128 = phi i64 [ 1, %or.merge117 ], [ %streq127, %or.rhs123 ], !dbg !350
  %cond129 = trunc i64 %or128 to i1, !dbg !350
  br i1 %cond129, label %then130, label %else131, !dbg !350

then130:                                          ; preds = %or.merge124
  %self133 = load ptr, ptr %self, align 8, !dbg !351
  %v.i64134 = ptrtoint ptr %self133 to i64, !dbg !351
  %s.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !351
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 13, !dbg !351
  %ty_ptr = load i64, ptr %field136, align 8, !dbg !351
  ret i64 %ty_ptr, !dbg !351

else131:                                          ; preds = %or.merge124
  br label %merge132, !dbg !351

merge132:                                         ; preds = %else131
  %name137 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64138 = ptrtoint ptr %name137 to i64, !dbg !351
  %streq139 = call i64 @str_eq(i64 %v.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !351
  %or.l140 = trunc i64 %streq139 to i1, !dbg !351
  br i1 %or.l140, label %or.merge142, label %or.rhs141, !dbg !351

or.rhs141:                                        ; preds = %merge132
  %name143 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64144 = ptrtoint ptr %name143 to i64, !dbg !351
  %streq145 = call i64 @str_eq(i64 %v.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !351
  br label %or.merge142, !dbg !351

or.merge142:                                      ; preds = %or.rhs141, %merge132
  %or146 = phi i64 [ 1, %merge132 ], [ %streq145, %or.rhs141 ], !dbg !351
  %cond147 = trunc i64 %or146 to i1, !dbg !351
  br i1 %cond147, label %then148, label %else149, !dbg !351

then148:                                          ; preds = %or.merge142
  %self151 = load ptr, ptr %self, align 8, !dbg !352
  %v.i64152 = ptrtoint ptr %self151 to i64, !dbg !352
  %s.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !352
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 13, !dbg !352
  %ty_ptr155 = load i64, ptr %field154, align 8, !dbg !352
  ret i64 %ty_ptr155, !dbg !352

else149:                                          ; preds = %or.merge142
  br label %merge150, !dbg !352

merge150:                                         ; preds = %else149
  %name156 = load ptr, ptr %name, align 8, !dbg !352
  %v.i64157 = ptrtoint ptr %name156 to i64, !dbg !352
  %a.ptr = inttoptr i64 %v.i64157 to ptr, !dbg !352
  %call = call i64 @strlen(ptr %a.ptr), !dbg !352
  %gt = icmp sgt i64 %call, 0, !dbg !352
  %gt.i64 = zext i1 %gt to i64, !dbg !352
  %cond158 = trunc i64 %gt.i64 to i1, !dbg !352
  br i1 %cond158, label %then159, label %else160, !dbg !352

then159:                                          ; preds = %merge150
  %name162 = load ptr, ptr %name, align 8, !dbg !352
  %v.i64163 = ptrtoint ptr %name162 to i64, !dbg !352
  %a.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !352
  %call165 = call i64 @byte_at(ptr %a.ptr164, i64 0), !dbg !352
  %eq = icmp eq i64 %call165, 38, !dbg !352
  %eq.i64 = zext i1 %eq to i64, !dbg !352
  %cond166 = trunc i64 %eq.i64 to i1, !dbg !352
  br i1 %cond166, label %then167, label %else168, !dbg !352

else160:                                          ; preds = %merge150
  br label %merge161, !dbg !353

merge161:                                         ; preds = %else160, %merge169
  %ifval = phi i64 [ 0, %merge169 ], [ 0, %else160 ], !dbg !353
  %self175 = load ptr, ptr %self, align 8, !dbg !353
  %v.i64176 = ptrtoint ptr %self175 to i64, !dbg !353
  %name177 = load ptr, ptr %name, align 8, !dbg !353
  %v.i64178 = ptrtoint ptr %name177 to i64, !dbg !353
  %a.ptr179 = inttoptr i64 %v.i64176 to ptr, !dbg !353
  %a.ptr180 = inttoptr i64 %v.i64178 to ptr, !dbg !353
  %call181 = call i64 @CodegenCtx.lookup_struct_field_count(ptr %a.ptr179, ptr %a.ptr180), !dbg !353
  %gt182 = icmp sgt i64 %call181, 0, !dbg !353
  %gt.i64183 = zext i1 %gt182 to i64, !dbg !353
  %cond184 = trunc i64 %gt.i64183 to i1, !dbg !353
  br i1 %cond184, label %then185, label %else186, !dbg !353

then167:                                          ; preds = %then159
  %self170 = load ptr, ptr %self, align 8, !dbg !353
  %v.i64171 = ptrtoint ptr %self170 to i64, !dbg !353
  %s.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !353
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 13, !dbg !353
  %ty_ptr174 = load i64, ptr %field173, align 8, !dbg !353
  ret i64 %ty_ptr174, !dbg !353

else168:                                          ; preds = %then159
  br label %merge169, !dbg !353

merge169:                                         ; preds = %else168
  br label %merge161, !dbg !353

then185:                                          ; preds = %merge161
  %self188 = load ptr, ptr %self, align 8, !dbg !354
  %v.i64189 = ptrtoint ptr %self188 to i64, !dbg !354
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !354
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 13, !dbg !354
  %ty_ptr192 = load i64, ptr %field191, align 8, !dbg !354
  ret i64 %ty_ptr192, !dbg !354

else186:                                          ; preds = %merge161
  br label %merge187, !dbg !354

merge187:                                         ; preds = %else186
  %self193 = load ptr, ptr %self, align 8, !dbg !354
  %v.i64194 = ptrtoint ptr %self193 to i64, !dbg !354
  %name195 = load ptr, ptr %name, align 8, !dbg !354
  %v.i64196 = ptrtoint ptr %name195 to i64, !dbg !354
  %a.ptr197 = inttoptr i64 %v.i64194 to ptr, !dbg !354
  %a.ptr198 = inttoptr i64 %v.i64196 to ptr, !dbg !354
  %call199 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr197, ptr %a.ptr198), !dbg !354
  %ne = icmp ne i64 %call199, 0, !dbg !354
  %ne.i64 = zext i1 %ne to i64, !dbg !354
  %cond200 = trunc i64 %ne.i64 to i1, !dbg !354
  br i1 %cond200, label %then201, label %else202, !dbg !354

then201:                                          ; preds = %merge187
  %self204 = load ptr, ptr %self, align 8, !dbg !355
  %v.i64205 = ptrtoint ptr %self204 to i64, !dbg !355
  %s.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !355
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 13, !dbg !355
  %ty_ptr208 = load i64, ptr %field207, align 8, !dbg !355
  ret i64 %ty_ptr208, !dbg !355

else202:                                          ; preds = %merge187
  br label %merge203, !dbg !355

merge203:                                         ; preds = %else202
  %self209 = load ptr, ptr %self, align 8, !dbg !356
  %v.i64210 = ptrtoint ptr %self209 to i64, !dbg !356
  %s.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !356
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 10, !dbg !356
  %ty_i64213 = load i64, ptr %field212, align 8, !dbg !356
  ret i64 %ty_i64213, !dbg !356
}

define i64 @CodegenCtx.lookup_struct_field_count(ptr %0, ptr %1) !dbg !357 {
entry:
  %self = alloca ptr, align 8, !dbg !360
  store ptr %0, ptr %self, align 8, !dbg !360
  %type_name = alloca ptr, align 8, !dbg !360
  store ptr %1, ptr %type_name, align 8, !dbg !360
  %i = alloca i64, align 8, !dbg !364
  %self1 = load ptr, ptr %self, align 8, !dbg !364
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !364
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !364
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30, !dbg !364
  %struct_count_values = load i64, ptr %field, align 8, !dbg !364
  %call = call i64 @List.len(i64 %struct_count_values), !dbg !364
  store i64 %call, ptr %i, align 8, !dbg !364
    #dbg_declare(ptr %i, !359, !DIExpression(), !365)
  br label %while.cond, !dbg !366

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !366
  %gt = icmp sgt i64 %i2, 0, !dbg !366
  %gt.i64 = zext i1 %gt to i64, !dbg !366
  %cond = trunc i64 %gt.i64 to i1, !dbg !366
  br i1 %cond, label %while.body, label %while.end, !dbg !366

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !367
  %sub = sub i64 %i3, 1, !dbg !367
  store i64 %sub, ptr %i, align 8, !dbg !367
  %self4 = load ptr, ptr %self, align 8, !dbg !367
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !367
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !367
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 29, !dbg !367
  %struct_count_names = load i64, ptr %field7, align 8, !dbg !367
  %i8 = load i64, ptr %i, align 8, !dbg !367
  %idx = call i64 @List.__index(i64 %struct_count_names, i64 %i8), !dbg !367
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !367
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !367
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !367
  %cond11 = trunc i64 %streq to i1, !dbg !367
  br i1 %cond11, label %then, label %else, !dbg !367

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !368

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !369
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !369
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !369
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 30, !dbg !369
  %struct_count_values16 = load i64, ptr %field15, align 8, !dbg !369
  %i17 = load i64, ptr %i, align 8, !dbg !369
  %idx18 = call i64 @List.__index(i64 %struct_count_values16, i64 %i17), !dbg !369
  ret i64 %idx18, !dbg !369

else:                                             ; preds = %while.body
  br label %merge, !dbg !369

merge:                                            ; preds = %else
  br label %while.cond, !dbg !369
}

define i64 @CodegenCtx.lookup_enum_llvm_type(ptr %0, ptr %1) !dbg !370 {
entry:
  %self = alloca ptr, align 8, !dbg !373
  store ptr %0, ptr %self, align 8, !dbg !373
  %name = alloca ptr, align 8, !dbg !373
  store ptr %1, ptr %name, align 8, !dbg !373
  %i = alloca i64, align 8, !dbg !377
  %self1 = load ptr, ptr %self, align 8, !dbg !377
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !377
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !377
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !377
  %enum_llvm_types = load i64, ptr %field, align 8, !dbg !377
  %call = call i64 @List.len(i64 %enum_llvm_types), !dbg !377
  store i64 %call, ptr %i, align 8, !dbg !377
    #dbg_declare(ptr %i, !372, !DIExpression(), !378)
  br label %while.cond, !dbg !379

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !379
  %gt = icmp sgt i64 %i2, 0, !dbg !379
  %gt.i64 = zext i1 %gt to i64, !dbg !379
  %cond = trunc i64 %gt.i64 to i1, !dbg !379
  br i1 %cond, label %while.body, label %while.end, !dbg !379

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !380
  %sub = sub i64 %i3, 1, !dbg !380
  store i64 %sub, ptr %i, align 8, !dbg !380
  %self4 = load ptr, ptr %self, align 8, !dbg !380
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !380
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !380
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 33, !dbg !380
  %enum_llvm_names = load i64, ptr %field7, align 8, !dbg !380
  %i8 = load i64, ptr %i, align 8, !dbg !380
  %idx = call i64 @List.__index(i64 %enum_llvm_names, i64 %i8), !dbg !380
  %name9 = load ptr, ptr %name, align 8, !dbg !380
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !380
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !380
  %cond11 = trunc i64 %streq to i1, !dbg !380
  br i1 %cond11, label %then, label %else, !dbg !380

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !381

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !382
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !382
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !382
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 34, !dbg !382
  %enum_llvm_types16 = load i64, ptr %field15, align 8, !dbg !382
  %i17 = load i64, ptr %i, align 8, !dbg !382
  %idx18 = call i64 @List.__index(i64 %enum_llvm_types16, i64 %i17), !dbg !382
  ret i64 %idx18, !dbg !382

else:                                             ; preds = %while.body
  br label %merge, !dbg !382

merge:                                            ; preds = %else
  br label %while.cond, !dbg !382
}

define i64 @CodegenCtx.resolve_fn_ret_llvm_type(ptr %0, ptr %1) !dbg !383 {
entry:
  %self = alloca ptr, align 8, !dbg !356
  store ptr %0, ptr %self, align 8, !dbg !356
  %fn_name = alloca ptr, align 8, !dbg !356
  store ptr %1, ptr %fn_name, align 8, !dbg !356
  %self1 = load ptr, ptr %self, align 8, !dbg !386
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !386
  %fn_name2 = load ptr, ptr %fn_name, align 8, !dbg !386
  %v.i643 = ptrtoint ptr %fn_name2 to i64, !dbg !386
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !386
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !386
  %call = call ptr @CodegenCtx.lookup_fn_ret_type(ptr %a.ptr, ptr %a.ptr4), !dbg !386
  %r.nat = ptrtoint ptr %call to i64, !dbg !386
  %ret_type = alloca i64, align 8, !dbg !386
  store i64 %r.nat, ptr %ret_type, align 8, !dbg !386
    #dbg_declare(ptr %ret_type, !385, !DIExpression(), !387)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !386
  %cond = trunc i64 %streq to i1, !dbg !386
  br i1 %cond, label %then, label %else, !dbg !386

then:                                             ; preds = %entry
  %self5 = load ptr, ptr %self, align 8, !dbg !388
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !388
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !388
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !388
  %ty_i64 = load i64, ptr %field, align 8, !dbg !388
  ret i64 %ty_i64, !dbg !388

else:                                             ; preds = %entry
  br label %merge, !dbg !388

merge:                                            ; preds = %else
  %self7 = load ptr, ptr %self, align 8, !dbg !389
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !389
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !389
  %a.ptr10 = inttoptr i64 %r.nat to ptr, !dbg !389
  %call11 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %a.ptr9, ptr %a.ptr10), !dbg !389
  ret i64 %call11, !dbg !389
}

define void @CodegenCtx.register_fn_type(ptr %0, ptr %1, i64 %2) !dbg !390 {
entry:
  %self = alloca ptr, align 8, !dbg !389
  store ptr %0, ptr %self, align 8, !dbg !389
  %name = alloca ptr, align 8, !dbg !389
  store ptr %1, ptr %name, align 8, !dbg !389
  %ty = alloca i64, align 8, !dbg !389
  store i64 %2, ptr %ty, align 8, !dbg !389
  %self1 = load ptr, ptr %self, align 8, !dbg !389
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !389
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !389
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !389
  %fn_type_names = load i64, ptr %field, align 8, !dbg !389
  %name2 = load ptr, ptr %name, align 8, !dbg !389
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !389
  %call = call i64 @List.push(i64 %fn_type_names, i64 %v.i643), !dbg !389
  %self4 = load ptr, ptr %self, align 8, !dbg !389
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !389
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !389
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 42, !dbg !389
  %fn_type_values = load i64, ptr %field7, align 8, !dbg !389
  %ty8 = load i64, ptr %ty, align 8, !dbg !389
  %call9 = call i64 @List.push(i64 %fn_type_values, i64 %ty8), !dbg !389
  ret void, !dbg !389
}

define i64 @CodegenCtx.lookup_fn_type(ptr %0, ptr %1) !dbg !361 {
entry:
  %self = alloca ptr, align 8, !dbg !389
  store ptr %0, ptr %self, align 8, !dbg !389
  %name = alloca ptr, align 8, !dbg !389
  store ptr %1, ptr %name, align 8, !dbg !389
  %i = alloca i64, align 8, !dbg !391
  %self1 = load ptr, ptr %self, align 8, !dbg !391
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !391
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !391
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !391
  %fn_type_names = load i64, ptr %field, align 8, !dbg !391
  %call = call i64 @List.len(i64 %fn_type_names), !dbg !391
  store i64 %call, ptr %i, align 8, !dbg !391
    #dbg_declare(ptr %i, !363, !DIExpression(), !392)
  br label %while.cond, !dbg !393

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !393
  %gt = icmp sgt i64 %i2, 0, !dbg !393
  %gt.i64 = zext i1 %gt to i64, !dbg !393
  %cond = trunc i64 %gt.i64 to i1, !dbg !393
  br i1 %cond, label %while.body, label %while.end, !dbg !393

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !394
  %sub = sub i64 %i3, 1, !dbg !394
  store i64 %sub, ptr %i, align 8, !dbg !394
  %self4 = load ptr, ptr %self, align 8, !dbg !394
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !394
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !394
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 41, !dbg !394
  %fn_type_names8 = load i64, ptr %field7, align 8, !dbg !394
  %i9 = load i64, ptr %i, align 8, !dbg !394
  %idx = call i64 @List.__index(i64 %fn_type_names8, i64 %i9), !dbg !394
  %name10 = load ptr, ptr %name, align 8, !dbg !394
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !394
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !394
  %cond12 = trunc i64 %streq to i1, !dbg !394
  br i1 %cond12, label %then, label %else, !dbg !394

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !360

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !395
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !395
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !395
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 42, !dbg !395
  %fn_type_values = load i64, ptr %field16, align 8, !dbg !395
  %i17 = load i64, ptr %i, align 8, !dbg !395
  %idx18 = call i64 @List.__index(i64 %fn_type_values, i64 %i17), !dbg !395
  ret i64 %idx18, !dbg !395

else:                                             ; preds = %while.body
  br label %merge, !dbg !395

merge:                                            ; preds = %else
  br label %while.cond, !dbg !395
}

define void @CodegenCtx.register_struct_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !396 {
entry:
  %self = alloca ptr, align 8, !dbg !368
  store ptr %0, ptr %self, align 8, !dbg !368
  %name = alloca ptr, align 8, !dbg !368
  store ptr %1, ptr %name, align 8, !dbg !368
  %ty = alloca i64, align 8, !dbg !368
  store i64 %2, ptr %ty, align 8, !dbg !368
  %self1 = load ptr, ptr %self, align 8, !dbg !368
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !368
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !368
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31, !dbg !368
  %struct_llvm_names = load i64, ptr %field, align 8, !dbg !368
  %name2 = load ptr, ptr %name, align 8, !dbg !368
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !368
  %call = call i64 @List.push(i64 %struct_llvm_names, i64 %v.i643), !dbg !368
  %self4 = load ptr, ptr %self, align 8, !dbg !368
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !368
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !368
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 32, !dbg !368
  %struct_llvm_types = load i64, ptr %field7, align 8, !dbg !368
  %ty8 = load i64, ptr %ty, align 8, !dbg !368
  %call9 = call i64 @List.push(i64 %struct_llvm_types, i64 %ty8), !dbg !368
  ret void, !dbg !368
}

define i64 @CodegenCtx.lookup_struct_llvm_type(ptr %0, ptr %1) !dbg !374 {
entry:
  %self = alloca ptr, align 8, !dbg !368
  store ptr %0, ptr %self, align 8, !dbg !368
  %name = alloca ptr, align 8, !dbg !368
  store ptr %1, ptr %name, align 8, !dbg !368
  %i = alloca i64, align 8, !dbg !397
  %self1 = load ptr, ptr %self, align 8, !dbg !397
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !397
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !397
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !397
  %struct_llvm_types = load i64, ptr %field, align 8, !dbg !397
  %call = call i64 @List.len(i64 %struct_llvm_types), !dbg !397
  store i64 %call, ptr %i, align 8, !dbg !397
    #dbg_declare(ptr %i, !376, !DIExpression(), !398)
  br label %while.cond, !dbg !399

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !399
  %gt = icmp sgt i64 %i2, 0, !dbg !399
  %gt.i64 = zext i1 %gt to i64, !dbg !399
  %cond = trunc i64 %gt.i64 to i1, !dbg !399
  br i1 %cond, label %while.body, label %while.end, !dbg !399

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !400
  %sub = sub i64 %i3, 1, !dbg !400
  store i64 %sub, ptr %i, align 8, !dbg !400
  %self4 = load ptr, ptr %self, align 8, !dbg !400
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !400
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !400
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 31, !dbg !400
  %struct_llvm_names = load i64, ptr %field7, align 8, !dbg !400
  %i8 = load i64, ptr %i, align 8, !dbg !400
  %idx = call i64 @List.__index(i64 %struct_llvm_names, i64 %i8), !dbg !400
  %name9 = load ptr, ptr %name, align 8, !dbg !400
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !400
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !400
  %cond11 = trunc i64 %streq to i1, !dbg !400
  br i1 %cond11, label %then, label %else, !dbg !400

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !373

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !401
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !401
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !401
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 32, !dbg !401
  %struct_llvm_types16 = load i64, ptr %field15, align 8, !dbg !401
  %i17 = load i64, ptr %i, align 8, !dbg !401
  %idx18 = call i64 @List.__index(i64 %struct_llvm_types16, i64 %i17), !dbg !401
  ret i64 %idx18, !dbg !401

else:                                             ; preds = %while.body
  br label %merge, !dbg !401

merge:                                            ; preds = %else
  br label %while.cond, !dbg !401
}

define void @CodegenCtx.register_enum_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !402 {
entry:
  %self = alloca ptr, align 8, !dbg !373
  store ptr %0, ptr %self, align 8, !dbg !373
  %name = alloca ptr, align 8, !dbg !373
  store ptr %1, ptr %name, align 8, !dbg !373
  %ty = alloca i64, align 8, !dbg !373
  store i64 %2, ptr %ty, align 8, !dbg !373
  %self1 = load ptr, ptr %self, align 8, !dbg !373
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !373
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !373
  %enum_llvm_names = load i64, ptr %field, align 8, !dbg !373
  %name2 = load ptr, ptr %name, align 8, !dbg !373
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !373
  %call = call i64 @List.push(i64 %enum_llvm_names, i64 %v.i643), !dbg !373
  %self4 = load ptr, ptr %self, align 8, !dbg !373
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !373
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !373
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 34, !dbg !373
  %enum_llvm_types = load i64, ptr %field7, align 8, !dbg !373
  %ty8 = load i64, ptr %ty, align 8, !dbg !373
  %call9 = call i64 @List.push(i64 %enum_llvm_types, i64 %ty8), !dbg !373
  ret void, !dbg !373
}

define i1 @CodegenCtx.enum_type_has_payload(ptr %0, ptr %1) !dbg !403 {
entry:
  %self = alloca ptr, align 8, !dbg !381
  store ptr %0, ptr %self, align 8, !dbg !381
  %type_name = alloca ptr, align 8, !dbg !381
  store ptr %1, ptr %type_name, align 8, !dbg !381
  %i = alloca i64, align 8, !dbg !406
  %self1 = load ptr, ptr %self, align 8, !dbg !406
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !406
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !406
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !406
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !406
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !406
  store i64 %call, ptr %i, align 8, !dbg !406
    #dbg_declare(ptr %i, !405, !DIExpression(), !407)
  br label %while.cond, !dbg !408

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !408
  %gt = icmp sgt i64 %i2, 0, !dbg !408
  %gt.i64 = zext i1 %gt to i64, !dbg !408
  %cond = trunc i64 %gt.i64 to i1, !dbg !408
  br i1 %cond, label %while.body, label %while.end, !dbg !408

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !409
  %sub = sub i64 %i3, 1, !dbg !409
  store i64 %sub, ptr %i, align 8, !dbg !409
  %self4 = load ptr, ptr %self, align 8, !dbg !409
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !409
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !409
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !409
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !409
  %i8 = load i64, ptr %i, align 8, !dbg !409
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !409
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !409
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !409
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !409
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !409
  %call12 = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr11), !dbg !409
  %p.nat = zext i1 %call12 to i64, !dbg !409
  %and.l = trunc i64 %p.nat to i1, !dbg !409
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !409

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !410

and.rhs:                                          ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !409
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !409
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !409
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 24, !dbg !409
  %enum_payload_types17 = load i64, ptr %field16, align 8, !dbg !409
  %i18 = load i64, ptr %i, align 8, !dbg !409
  %idx19 = call i64 @List.__index(i64 %enum_payload_types17, i64 %i18), !dbg !409
  %a.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !409
  %call21 = call i1 @str_eq(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !409
  %p.nat22 = zext i1 %call21 to i64, !dbg !409
  %eq = icmp eq i64 %p.nat22, 0, !dbg !409
  %eq.i64 = zext i1 %eq to i64, !dbg !409
  %and.r = trunc i64 %eq.i64 to i1, !dbg !409
  br label %and.merge, !dbg !409

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !409
  %cond23 = trunc i64 %and to i1, !dbg !409
  br i1 %cond23, label %then, label %else, !dbg !409

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !411

else:                                             ; preds = %and.merge
  br label %merge, !dbg !411

merge:                                            ; preds = %else
  br label %while.cond, !dbg !411
}

define void @CodegenCtx.register_foreign_fn(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !412 {
entry:
  %self = alloca ptr, align 8, !dbg !410
  store ptr %0, ptr %self, align 8, !dbg !410
  %name = alloca ptr, align 8, !dbg !410
  store ptr %1, ptr %name, align 8, !dbg !410
  %fn_val = alloca i64, align 8, !dbg !410
  store i64 %2, ptr %fn_val, align 8, !dbg !410
  %fn_ty = alloca i64, align 8, !dbg !410
  store i64 %3, ptr %fn_ty, align 8, !dbg !410
  %self1 = load ptr, ptr %self, align 8, !dbg !410
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !410
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !410
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 65, !dbg !410
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !410
  %name2 = load ptr, ptr %name, align 8, !dbg !410
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !410
  %call = call i64 @List.push(i64 %foreign_fn_names, i64 %v.i643), !dbg !410
  %self4 = load ptr, ptr %self, align 8, !dbg !410
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !410
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !410
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 66, !dbg !410
  %foreign_fn_vt = load i64, ptr %field7, align 8, !dbg !410
  %fn_val8 = load i64, ptr %fn_val, align 8, !dbg !410
  %call9 = call i64 @List.push(i64 %foreign_fn_vt, i64 %fn_val8), !dbg !410
  %self10 = load ptr, ptr %self, align 8, !dbg !410
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !410
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !410
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 66, !dbg !410
  %foreign_fn_vt14 = load i64, ptr %field13, align 8, !dbg !410
  %fn_ty15 = load i64, ptr %fn_ty, align 8, !dbg !410
  %call16 = call i64 @List.push(i64 %foreign_fn_vt14, i64 %fn_ty15), !dbg !410
  ret void, !dbg !410
}

define i64 @CodegenCtx.lookup_foreign_fn_val(ptr %0, ptr %1) !dbg !413 {
entry:
  %self = alloca ptr, align 8, !dbg !410
  store ptr %0, ptr %self, align 8, !dbg !410
  %name = alloca ptr, align 8, !dbg !410
  store ptr %1, ptr %name, align 8, !dbg !410
  %i = alloca i64, align 8, !dbg !416
  %self1 = load ptr, ptr %self, align 8, !dbg !416
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !416
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !416
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 65, !dbg !416
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !416
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !416
  store i64 %call, ptr %i, align 8, !dbg !416
    #dbg_declare(ptr %i, !415, !DIExpression(), !417)
  br label %while.cond, !dbg !418

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !418
  %gt = icmp sgt i64 %i2, 0, !dbg !418
  %gt.i64 = zext i1 %gt to i64, !dbg !418
  %cond = trunc i64 %gt.i64 to i1, !dbg !418
  br i1 %cond, label %while.body, label %while.end, !dbg !418

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !419
  %sub = sub i64 %i3, 1, !dbg !419
  store i64 %sub, ptr %i, align 8, !dbg !419
  %self4 = load ptr, ptr %self, align 8, !dbg !419
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !419
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !419
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 65, !dbg !419
  %foreign_fn_names8 = load i64, ptr %field7, align 8, !dbg !419
  %i9 = load i64, ptr %i, align 8, !dbg !419
  %idx = call i64 @List.__index(i64 %foreign_fn_names8, i64 %i9), !dbg !419
  %name10 = load ptr, ptr %name, align 8, !dbg !419
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !419
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !419
  %cond12 = trunc i64 %streq to i1, !dbg !419
  br i1 %cond12, label %then, label %else, !dbg !419

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !420

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !421
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !421
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !421
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 66, !dbg !421
  %foreign_fn_vt = load i64, ptr %field16, align 8, !dbg !421
  %i17 = load i64, ptr %i, align 8, !dbg !421
  %mul = mul i64 %i17, 2, !dbg !421
  %idx18 = call i64 @List.__index(i64 %foreign_fn_vt, i64 %mul), !dbg !421
  ret i64 %idx18, !dbg !421

else:                                             ; preds = %while.body
  br label %merge, !dbg !421

merge:                                            ; preds = %else
  br label %while.cond, !dbg !421
}

define i64 @CodegenCtx.lookup_foreign_fn_ty(ptr %0, ptr %1) !dbg !422 {
entry:
  %self = alloca ptr, align 8, !dbg !420
  store ptr %0, ptr %self, align 8, !dbg !420
  %name = alloca ptr, align 8, !dbg !420
  store ptr %1, ptr %name, align 8, !dbg !420
  %i = alloca i64, align 8, !dbg !425
  %self1 = load ptr, ptr %self, align 8, !dbg !425
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !425
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !425
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 65, !dbg !425
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !425
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !425
  store i64 %call, ptr %i, align 8, !dbg !425
    #dbg_declare(ptr %i, !424, !DIExpression(), !426)
  br label %while.cond, !dbg !427

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !427
  %gt = icmp sgt i64 %i2, 0, !dbg !427
  %gt.i64 = zext i1 %gt to i64, !dbg !427
  %cond = trunc i64 %gt.i64 to i1, !dbg !427
  br i1 %cond, label %while.body, label %while.end, !dbg !427

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !428
  %sub = sub i64 %i3, 1, !dbg !428
  store i64 %sub, ptr %i, align 8, !dbg !428
  %self4 = load ptr, ptr %self, align 8, !dbg !428
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !428
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !428
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 65, !dbg !428
  %foreign_fn_names8 = load i64, ptr %field7, align 8, !dbg !428
  %i9 = load i64, ptr %i, align 8, !dbg !428
  %idx = call i64 @List.__index(i64 %foreign_fn_names8, i64 %i9), !dbg !428
  %name10 = load ptr, ptr %name, align 8, !dbg !428
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !428
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !428
  %cond12 = trunc i64 %streq to i1, !dbg !428
  br i1 %cond12, label %then, label %else, !dbg !428

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !429

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !430
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !430
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !430
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 66, !dbg !430
  %foreign_fn_vt = load i64, ptr %field16, align 8, !dbg !430
  %i17 = load i64, ptr %i, align 8, !dbg !430
  %mul = mul i64 %i17, 2, !dbg !430
  %add = add i64 %mul, 1, !dbg !430
  %idx18 = call i64 @List.__index(i64 %foreign_fn_vt, i64 %add), !dbg !430
  ret i64 %idx18, !dbg !430

else:                                             ; preds = %while.body
  br label %merge, !dbg !430

merge:                                            ; preds = %else
  br label %while.cond, !dbg !430
}

define i1 @CodegenCtx.is_foreign_fn(ptr %0, ptr %1) !dbg !431 {
entry:
  %self = alloca ptr, align 8, !dbg !429
  store ptr %0, ptr %self, align 8, !dbg !429
  %name = alloca ptr, align 8, !dbg !429
  store ptr %1, ptr %name, align 8, !dbg !429
  %i = alloca i64, align 8, !dbg !434
  %self1 = load ptr, ptr %self, align 8, !dbg !434
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !434
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !434
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 65, !dbg !434
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !434
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !434
  store i64 %call, ptr %i, align 8, !dbg !434
    #dbg_declare(ptr %i, !433, !DIExpression(), !435)
  br label %while.cond, !dbg !436

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !436
  %gt = icmp sgt i64 %i2, 0, !dbg !436
  %gt.i64 = zext i1 %gt to i64, !dbg !436
  %cond = trunc i64 %gt.i64 to i1, !dbg !436
  br i1 %cond, label %while.body, label %while.end, !dbg !436

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !437
  %sub = sub i64 %i3, 1, !dbg !437
  store i64 %sub, ptr %i, align 8, !dbg !437
  %self4 = load ptr, ptr %self, align 8, !dbg !437
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !437
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !437
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 65, !dbg !437
  %foreign_fn_names8 = load i64, ptr %field7, align 8, !dbg !437
  %i9 = load i64, ptr %i, align 8, !dbg !437
  %idx = call i64 @List.__index(i64 %foreign_fn_names8, i64 %i9), !dbg !437
  %name10 = load ptr, ptr %name, align 8, !dbg !437
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !437
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !437
  %cond12 = trunc i64 %streq to i1, !dbg !437
  br i1 %cond12, label %then, label %else, !dbg !437

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !438

then:                                             ; preds = %while.body
  ret i1 true, !dbg !439

else:                                             ; preds = %while.body
  br label %merge, !dbg !439

merge:                                            ; preds = %else
  br label %while.cond, !dbg !439
}

define void @CodegenCtx.pre_register_payload_enum_types(ptr %0) !dbg !440 {
entry:
  %self = alloca ptr, align 8, !dbg !438
  store ptr %0, ptr %self, align 8, !dbg !438
  %call = call i64 @abi_is_typed(), !dbg !438
  %eq = icmp eq i64 %call, 0, !dbg !438
  %eq.i64 = zext i1 %eq to i64, !dbg !438
  %cond = trunc i64 %eq.i64 to i1, !dbg !438
  br i1 %cond, label %then, label %else, !dbg !438

then:                                             ; preds = %entry
  ret void, !dbg !447

else:                                             ; preds = %entry
  br label %merge, !dbg !447

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !448
  store i64 0, ptr %i, align 8, !dbg !448
    #dbg_declare(ptr %i, !442, !DIExpression(), !449)
  %self1 = load ptr, ptr %self, align 8, !dbg !450
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !450
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !450
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !450
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !450
  %call2 = call i64 @List.len(i64 %enum_payload_types), !dbg !450
  %n = alloca i64, align 8, !dbg !450
  store i64 %call2, ptr %n, align 8, !dbg !450
    #dbg_declare(ptr %n, !443, !DIExpression(), !451)
  %etypes = alloca i64, align 8, !dbg !452
  %call3 = call i64 @List.new(), !dbg !452
  store i64 %call3, ptr %etypes, align 8, !dbg !452
    #dbg_declare(ptr %etypes, !444, !DIExpression(), !453)
  %etypes4 = load i64, ptr %etypes, align 8, !dbg !452
  %self5 = load ptr, ptr %self, align 8, !dbg !452
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !452
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !452
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 7, !dbg !452
  %ty_i8 = load i64, ptr %field8, align 8, !dbg !452
  %call9 = call i64 @List.push(i64 %etypes4, i64 %ty_i8), !dbg !452
  %etypes10 = load i64, ptr %etypes, align 8, !dbg !452
  %self11 = load ptr, ptr %self, align 8, !dbg !452
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !452
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !452
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 10, !dbg !452
  %ty_i64 = load i64, ptr %field14, align 8, !dbg !452
  %call15 = call i64 @List.push(i64 %etypes10, i64 %ty_i64), !dbg !452
  br label %while.cond, !dbg !454

while.cond:                                       ; preds = %merge43, %merge
  %i16 = load i64, ptr %i, align 8, !dbg !454
  %lt = icmp slt i64 %i16, %call2, !dbg !454
  %lt.i64 = zext i1 %lt to i64, !dbg !454
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !454
  br i1 %cond17, label %while.body, label %while.end, !dbg !454

while.body:                                       ; preds = %while.cond
  %self18 = load ptr, ptr %self, align 8, !dbg !455
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !455
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !455
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 21, !dbg !455
  %enum_type_names = load i64, ptr %field21, align 8, !dbg !455
  %i22 = load i64, ptr %i, align 8, !dbg !455
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i22), !dbg !455
  %tn = alloca i64, align 8, !dbg !455
  store i64 %idx, ptr %tn, align 8, !dbg !455
    #dbg_declare(ptr %tn, !445, !DIExpression(), !456)
  %self23 = load ptr, ptr %self, align 8, !dbg !455
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !455
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !455
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 24, !dbg !455
  %enum_payload_types27 = load i64, ptr %field26, align 8, !dbg !455
  %i28 = load i64, ptr %i, align 8, !dbg !455
  %idx29 = call i64 @List.__index(i64 %enum_payload_types27, i64 %i28), !dbg !455
  %a.ptr = inttoptr i64 %idx29 to ptr, !dbg !455
  %call30 = call i1 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !455
  %p.nat = zext i1 %call30 to i64, !dbg !455
  %eq31 = icmp eq i64 %p.nat, 0, !dbg !455
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !455
  %and.l = trunc i64 %eq.i6432 to i1, !dbg !455
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !455

while.end:                                        ; preds = %while.cond
  ret void, !dbg !457

and.rhs:                                          ; preds = %while.body
  %self33 = load ptr, ptr %self, align 8, !dbg !455
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !455
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !455
  %a.ptr36 = inttoptr i64 %idx to ptr, !dbg !455
  %call37 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr35, ptr %a.ptr36), !dbg !455
  %eq38 = icmp eq i64 %call37, 0, !dbg !455
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !455
  %and.r = trunc i64 %eq.i6439 to i1, !dbg !455
  br label %and.merge, !dbg !455

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6439, %and.rhs ], !dbg !455
  %cond40 = trunc i64 %and to i1, !dbg !455
  br i1 %cond40, label %then41, label %else42, !dbg !455

then41:                                           ; preds = %and.merge
  %self44 = load ptr, ptr %self, align 8, !dbg !458
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !458
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !458
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !458
  %llvm_ctx = load i64, ptr %field47, align 8, !dbg !458
  %etypes48 = load i64, ptr %etypes, align 8, !dbg !458
  %a.ptr49 = inttoptr i64 %idx to ptr, !dbg !458
  %call50 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, ptr %a.ptr49, i64 %etypes48, i64 0), !dbg !458
  %et = alloca i64, align 8, !dbg !458
  store i64 %call50, ptr %et, align 8, !dbg !458
    #dbg_declare(ptr %et, !446, !DIExpression(), !459)
  %self51 = load ptr, ptr %self, align 8, !dbg !458
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !458
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !458
  %a.ptr54 = inttoptr i64 %idx to ptr, !dbg !458
  call void @CodegenCtx.register_enum_llvm_type(ptr %a.ptr53, ptr %a.ptr54, i64 %call50), !dbg !458
  br label %merge43, !dbg !458

else42:                                           ; preds = %and.merge
  br label %merge43, !dbg !458

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ 0, %then41 ], [ 0, %else42 ], !dbg !458
  %i55 = load i64, ptr %i, align 8, !dbg !457
  %add = add i64 %i55, 1, !dbg !457
  store i64 %add, ptr %i, align 8, !dbg !457
  br label %while.cond, !dbg !457
}

define i1 @codegen_target_is_avr(ptr %0) !dbg !460 {
entry:
  %ctx = alloca ptr, align 8, !dbg !457
  store ptr %0, ptr %ctx, align 8, !dbg !457
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !461
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !461
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !461
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !461
  %target_triple = load i64, ptr %field, align 8, !dbg !461
  %a.ptr = inttoptr i64 %target_triple to ptr, !dbg !461
  %call = call i1 @target_starts_with_prefix(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !461
  %p.nat = zext i1 %call to i64, !dbg !461
  %r.i1 = trunc i64 %p.nat to i1, !dbg !461
  ret i1 %r.i1, !dbg !461
}

define i1 @codegen_target_is_bare_metal(ptr %0) !dbg !462 {
entry:
  %ctx = alloca ptr, align 8, !dbg !461
  store ptr %0, ptr %ctx, align 8, !dbg !461
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !463
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !463
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !463
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !463
  %target_flags = load i64, ptr %field, align 8, !dbg !463
  %gt = icmp sgt i64 %target_flags, 255, !dbg !463
  %gt.i64 = zext i1 %gt to i64, !dbg !463
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !463
  ret i1 %r.i1, !dbg !463
}

define i64 @codegen_target_ptr_bits(ptr %0) !dbg !464 {
entry:
  %ctx = alloca ptr, align 8, !dbg !463
  store ptr %0, ptr %ctx, align 8, !dbg !463
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !465
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !465
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !465
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !465
  %target_flags = load i64, ptr %field, align 8, !dbg !465
  %rem = srem i64 %target_flags, 256, !dbg !465
  ret i64 %rem, !dbg !465
}

define i64 @codegen_target_ty_size(ptr %0) !dbg !466 {
entry:
  %ctx = alloca ptr, align 8, !dbg !465
  store ptr %0, ptr %ctx, align 8, !dbg !465
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !469
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !469
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !469
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !469
  %target_flags = load i64, ptr %field, align 8, !dbg !469
  %rem = srem i64 %target_flags, 256, !dbg !469
  %bits = alloca i64, align 8, !dbg !469
  store i64 %rem, ptr %bits, align 8, !dbg !469
    #dbg_declare(ptr %bits, !468, !DIExpression(), !470)
  %eq = icmp eq i64 %rem, 16, !dbg !469
  %eq.i64 = zext i1 %eq to i64, !dbg !469
  %cond = trunc i64 %eq.i64 to i1, !dbg !469
  br i1 %cond, label %then, label %else, !dbg !469

then:                                             ; preds = %entry
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !471
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !471
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !471
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !471
  %ty_i16 = load i64, ptr %field5, align 8, !dbg !471
  ret i64 %ty_i16, !dbg !471

else:                                             ; preds = %entry
  br label %merge, !dbg !471

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %rem, 32, !dbg !471
  %eq.i647 = zext i1 %eq6 to i64, !dbg !471
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !471
  br i1 %cond8, label %then9, label %else10, !dbg !471

then9:                                            ; preds = %merge
  %ctx12 = load ptr, ptr %ctx, align 8, !dbg !472
  %v.i6413 = ptrtoint ptr %ctx12 to i64, !dbg !472
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !472
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !472
  %ty_i32 = load i64, ptr %field15, align 8, !dbg !472
  ret i64 %ty_i32, !dbg !472

else10:                                           ; preds = %merge
  br label %merge11, !dbg !472

merge11:                                          ; preds = %else10
  %ctx16 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i6417 = ptrtoint ptr %ctx16 to i64, !dbg !473
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !473
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !473
  %ty_i64 = load i64, ptr %field19, align 8, !dbg !473
  ret i64 %ty_i64, !dbg !473
}

define ptr @codegen_file(ptr %0, ptr %1) !dbg !474 {
entry:
  %file = alloca ptr, align 8, !dbg !473
  store ptr %0, ptr %file, align 8, !dbg !473
  %triple = alloca ptr, align 8, !dbg !473
  store ptr %1, ptr %triple, align 8, !dbg !473
  %ctx = alloca ptr, align 8, !dbg !481
  %file1 = load i64, ptr %file, align 8, !dbg !481
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !481
  %fget = call i64 @File.__field_get_filename(ptr %xm.ptr), !dbg !481
  %triple2 = load ptr, ptr %triple, align 8, !dbg !481
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !481
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !481
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !481
  %call = call ptr @CodegenCtx.new(ptr %a.ptr, ptr %a.ptr3), !dbg !481
  %r.nat = ptrtoint ptr %call to i64, !dbg !481
  store i64 %r.nat, ptr %ctx, align 8, !dbg !481
    #dbg_declare(ptr %ctx, !476, !DIExpression(), !482)
  %file4 = load i64, ptr %file, align 8, !dbg !483
  %xm.ptr5 = inttoptr i64 %file4 to ptr, !dbg !483
  %fget6 = call i64 @File.__field_get_decls(ptr %xm.ptr5), !dbg !483
  %decls = alloca i64, align 8, !dbg !483
  store i64 %fget6, ptr %decls, align 8, !dbg !483
    #dbg_declare(ptr %decls, !477, !DIExpression(), !484)
  %call7 = call i64 @List.len(i64 %fget6), !dbg !485
  %n = alloca i64, align 8, !dbg !485
  store i64 %call7, ptr %n, align 8, !dbg !485
    #dbg_declare(ptr %n, !478, !DIExpression(), !486)
  %i = alloca i64, align 8, !dbg !487
  store i64 0, ptr %i, align 8, !dbg !487
  br label %for.cond, !dbg !487

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !487
  %cmp = icmp slt i64 %i8, %call7, !dbg !487
  br i1 %cmp, label %for.body, label %for.end, !dbg !487

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !488
  %idx = call i64 @List.__index(i64 %fget6, i64 %i9), !dbg !488
  %decl = alloca i64, align 8, !dbg !488
  store i64 %idx, ptr %decl, align 8, !dbg !488
    #dbg_declare(ptr %decl, !479, !DIExpression(), !489)
  %match.res = alloca i64, align 8, !dbg !488
  store i64 0, ptr %match.res, align 8, !dbg !488
  %is.null = icmp eq i64 %idx, 0, !dbg !488
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !488

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !488
  %i.next = add i64 %i.cur, 1, !dbg !488
  store i64 %i.next, ptr %i, align 8, !dbg !488
  br label %for.cond, !dbg !488

for.end:                                          ; preds = %for.cond
  %ctx27 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6428 = ptrtoint ptr %ctx27 to i64, !dbg !488
  %call29 = call i64 @pre_register_fn_types(i64 %v.i6428, i64 %fget6), !dbg !488
  %ctx30 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6431 = ptrtoint ptr %ctx30 to i64, !dbg !488
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !488
  %call33 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr32), !dbg !488
  %p.nat = zext i1 %call33 to i64, !dbg !488
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !488
  %not = zext i1 %not.cmp to i64, !dbg !488
  %cond = trunc i64 %not to i1, !dbg !488
  br i1 %cond, label %then, label %else, !dbg !488

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !488
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !488
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !488
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !488
  br label %tag.done, !dbg !488

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !488
  br label %tag.done, !dbg !488

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !488
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !488
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !488
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !488
  %ctag = zext i8 %ctag.i8 to i64, !dbg !488
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !488
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !488

match.end:                                        ; preds = %match.arm26, %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !488
  br label %for.inc, !dbg !488

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !488
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !488
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !488
  %ctx10 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6411 = ptrtoint ptr %ctx10 to i64, !dbg !488
  %call12 = call i64 @pre_register_enum(i64 %v.i6411, i64 %payload), !dbg !488
  store i64 %call12, ptr %match.res, align 8, !dbg !488
  br label %match.end, !dbg !488

match.next:                                       ; preds = %tag.done
  %ctor.ptr14 = call ptr @Decl.Trait(), !dbg !488
  %ctag.ptr15 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr14, i32 0, i32 0, !dbg !488
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !488
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !488
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !488
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !488

match.arm13:                                      ; preds = %match.next
  %subj.ptr220 = inttoptr i64 %idx to ptr, !dbg !488
  %pay.ptr21 = getelementptr inbounds nuw %Decl, ptr %subj.ptr220, i32 0, i32 1, !dbg !488
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !488
  %ctx23 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6424 = ptrtoint ptr %ctx23 to i64, !dbg !488
  %call25 = call i64 @pre_register_trait(i64 %v.i6424, i64 %payload22), !dbg !488
  store i64 %call25, ptr %match.res, align 8, !dbg !488
  br label %match.end, !dbg !488

match.next19:                                     ; preds = %match.next
  br label %match.arm26, !dbg !488

match.arm26:                                      ; preds = %match.next19
  br label %match.end, !dbg !488

then:                                             ; preds = %for.end
  %ctx34 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6435 = ptrtoint ptr %ctx34 to i64, !dbg !488
  %call36 = call i64 @register_runtime_typed_fns(i64 %v.i6435), !dbg !488
  br label %merge, !dbg !488

else:                                             ; preds = %for.end
  br label %merge, !dbg !488

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call36, %then ], [ 0, %else ], !dbg !488
  %ctx37 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6438 = ptrtoint ptr %ctx37 to i64, !dbg !488
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !488
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr39), !dbg !488
  %ctx40 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6441 = ptrtoint ptr %ctx40 to i64, !dbg !488
  %call42 = call i64 @pre_register_isolated_foreign_blocks(i64 %v.i6441, i64 %fget6), !dbg !488
  %ctx43 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i6444 = ptrtoint ptr %ctx43 to i64, !dbg !488
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !488
  %a.ptr46 = inttoptr i64 %fget6 to ptr, !dbg !488
  call void @pre_register_capabilities_foreign_blocks(ptr %a.ptr45, ptr %a.ptr46), !dbg !488
  %i47 = alloca i64, align 8, !dbg !490
  store i64 0, ptr %i47, align 8, !dbg !490
  br label %for.cond48, !dbg !490

for.cond48:                                       ; preds = %for.inc50, %merge
  %i52 = load i64, ptr %i47, align 8, !dbg !490
  %cmp53 = icmp slt i64 %i52, %call7, !dbg !490
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !490

for.body49:                                       ; preds = %for.cond48
  %i54 = load i64, ptr %i47, align 8, !dbg !491
  %idx55 = call i64 @List.__index(i64 %fget6, i64 %i54), !dbg !491
  %decl56 = alloca i64, align 8, !dbg !491
  store i64 %idx55, ptr %decl56, align 8, !dbg !491
    #dbg_declare(ptr %decl56, !480, !DIExpression(), !492)
  %ctx57 = load ptr, ptr %ctx, align 8, !dbg !491
  %v.i6458 = ptrtoint ptr %ctx57 to i64, !dbg !491
  %call59 = call i64 @codegen_decl(i64 %v.i6458, i64 %idx55), !dbg !491
  br label %for.inc50, !dbg !491

for.inc50:                                        ; preds = %for.body49
  %i.cur60 = load i64, ptr %i47, align 8, !dbg !491
  %i.next61 = add i64 %i.cur60, 1, !dbg !491
  store i64 %i.next61, ptr %i47, align 8, !dbg !491
  br label %for.cond48, !dbg !491

for.end51:                                        ; preds = %for.cond48
  %ctx62 = load ptr, ptr %ctx, align 8, !dbg !491
  %v.i6463 = ptrtoint ptr %ctx62 to i64, !dbg !491
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !491
  call void @emit_isolated_worker_mains(ptr %a.ptr64), !dbg !491
  %ctx65 = load ptr, ptr %ctx, align 8, !dbg !493
  %v.i6466 = ptrtoint ptr %ctx65 to i64, !dbg !493
  %ret.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !493
  ret ptr %ret.ptr, !dbg !493
}

declare i64 @File.__field_get_filename(i64)

declare i64 @File.__field_get_decls(i64)

declare i64 @Decl.Enum()

declare i64 @pre_register_enum(i64, i64)

declare i64 @Decl.Trait()

declare i64 @pre_register_trait(i64, i64)

declare i64 @pre_register_fn_types(i64, i64)

declare i64 @register_runtime_typed_fns(i64)

declare i64 @pre_register_isolated_foreign_blocks(i64, i64)

declare i64 @codegen_decl(i64, i64)

define void @codegen_decls(ptr %0, ptr %1) !dbg !494 {
entry:
  %ctx = alloca ptr, align 8, !dbg !493
  store ptr %0, ptr %ctx, align 8, !dbg !493
  %decls = alloca ptr, align 8, !dbg !493
  store ptr %1, ptr %decls, align 8, !dbg !493
  %decls1 = load i64, ptr %decls, align 8, !dbg !499
  %call = call i64 @List.len(i64 %decls1), !dbg !499
  %n = alloca i64, align 8, !dbg !499
  store i64 %call, ptr %n, align 8, !dbg !499
    #dbg_declare(ptr %n, !496, !DIExpression(), !500)
  %i = alloca i64, align 8, !dbg !501
  store i64 0, ptr %i, align 8, !dbg !501
  br label %for.cond, !dbg !501

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !501
  %cmp = icmp slt i64 %i2, %call, !dbg !501
  br i1 %cmp, label %for.body, label %for.end, !dbg !501

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !502
  %i4 = load i64, ptr %i, align 8, !dbg !502
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !502
  %decl = alloca i64, align 8, !dbg !502
  store i64 %idx, ptr %decl, align 8, !dbg !502
    #dbg_declare(ptr %decl, !497, !DIExpression(), !503)
  %match.res = alloca i64, align 8, !dbg !502
  store i64 0, ptr %match.res, align 8, !dbg !502
  %is.null = icmp eq i64 %idx, 0, !dbg !502
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !502

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !502
  %i.next = add i64 %i.cur, 1, !dbg !502
  store i64 %i.next, ptr %i, align 8, !dbg !502
  br label %for.cond, !dbg !502

for.end:                                          ; preds = %for.cond
  %ctx21 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6422 = ptrtoint ptr %ctx21 to i64, !dbg !502
  %decls23 = load i64, ptr %decls, align 8, !dbg !502
  %call24 = call i64 @pre_register_fn_types(i64 %v.i6422, i64 %decls23), !dbg !502
  %ctx25 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6426 = ptrtoint ptr %ctx25 to i64, !dbg !502
  %a.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !502
  %call27 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr), !dbg !502
  %p.nat = zext i1 %call27 to i64, !dbg !502
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !502
  %not = zext i1 %not.cmp to i64, !dbg !502
  %cond = trunc i64 %not to i1, !dbg !502
  br i1 %cond, label %then, label %else, !dbg !502

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !502
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !502
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !502
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !502
  br label %tag.done, !dbg !502

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !502
  br label %tag.done, !dbg !502

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !502
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !502
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !502
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !502
  %ctag = zext i8 %ctag.i8 to i64, !dbg !502
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !502
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !502

match.end:                                        ; preds = %match.arm20, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !502
  br label %for.inc, !dbg !502

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !502
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !502
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !502
  %ctx5 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i64 = ptrtoint ptr %ctx5 to i64, !dbg !502
  %call6 = call i64 @pre_register_enum(i64 %v.i64, i64 %payload), !dbg !502
  store i64 %call6, ptr %match.res, align 8, !dbg !502
  br label %match.end, !dbg !502

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Trait(), !dbg !502
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !502
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !502
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !502
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !502
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !502

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %idx to ptr, !dbg !502
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !502
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !502
  %ctx17 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6418 = ptrtoint ptr %ctx17 to i64, !dbg !502
  %call19 = call i64 @pre_register_trait(i64 %v.i6418, i64 %payload16), !dbg !502
  store i64 %call19, ptr %match.res, align 8, !dbg !502
  br label %match.end, !dbg !502

match.next13:                                     ; preds = %match.next
  br label %match.arm20, !dbg !502

match.arm20:                                      ; preds = %match.next13
  br label %match.end, !dbg !502

then:                                             ; preds = %for.end
  %ctx28 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6429 = ptrtoint ptr %ctx28 to i64, !dbg !502
  %call30 = call i64 @register_runtime_typed_fns(i64 %v.i6429), !dbg !502
  br label %merge, !dbg !502

else:                                             ; preds = %for.end
  br label %merge, !dbg !502

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call30, %then ], [ 0, %else ], !dbg !502
  %ctx31 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6432 = ptrtoint ptr %ctx31 to i64, !dbg !502
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !502
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr33), !dbg !502
  %ctx34 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6435 = ptrtoint ptr %ctx34 to i64, !dbg !502
  %decls36 = load i64, ptr %decls, align 8, !dbg !502
  %call37 = call i64 @pre_register_isolated_foreign_blocks(i64 %v.i6435, i64 %decls36), !dbg !502
  %ctx38 = load ptr, ptr %ctx, align 8, !dbg !502
  %v.i6439 = ptrtoint ptr %ctx38 to i64, !dbg !502
  %decls40 = load i64, ptr %decls, align 8, !dbg !502
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !502
  %a.ptr42 = inttoptr i64 %decls40 to ptr, !dbg !502
  call void @pre_register_capabilities_foreign_blocks(ptr %a.ptr41, ptr %a.ptr42), !dbg !502
  %i43 = alloca i64, align 8, !dbg !504
  store i64 0, ptr %i43, align 8, !dbg !504
  br label %for.cond44, !dbg !504

for.cond44:                                       ; preds = %for.inc46, %merge
  %i48 = load i64, ptr %i43, align 8, !dbg !504
  %cmp49 = icmp slt i64 %i48, %call, !dbg !504
  br i1 %cmp49, label %for.body45, label %for.end47, !dbg !504

for.body45:                                       ; preds = %for.cond44
  %decls50 = load i64, ptr %decls, align 8, !dbg !505
  %i51 = load i64, ptr %i43, align 8, !dbg !505
  %idx52 = call i64 @List.__index(i64 %decls50, i64 %i51), !dbg !505
  %decl53 = alloca i64, align 8, !dbg !505
  store i64 %idx52, ptr %decl53, align 8, !dbg !505
    #dbg_declare(ptr %decl53, !498, !DIExpression(), !506)
  %ctx54 = load ptr, ptr %ctx, align 8, !dbg !505
  %v.i6455 = ptrtoint ptr %ctx54 to i64, !dbg !505
  %call56 = call i64 @codegen_decl(i64 %v.i6455, i64 %idx52), !dbg !505
  br label %for.inc46, !dbg !505

for.inc46:                                        ; preds = %for.body45
  %i.cur57 = load i64, ptr %i43, align 8, !dbg !505
  %i.next58 = add i64 %i.cur57, 1, !dbg !505
  store i64 %i.next58, ptr %i43, align 8, !dbg !505
  br label %for.cond44, !dbg !505

for.end47:                                        ; preds = %for.cond44
  %ctx59 = load ptr, ptr %ctx, align 8, !dbg !505
  %v.i6460 = ptrtoint ptr %ctx59 to i64, !dbg !505
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !505
  call void @emit_isolated_worker_mains(ptr %a.ptr61), !dbg !505
  %ctx62 = load ptr, ptr %ctx, align 8, !dbg !505
  %v.i6463 = ptrtoint ptr %ctx62 to i64, !dbg !505
  %s.ptr = inttoptr i64 %v.i6463 to ptr, !dbg !505
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 60, !dbg !505
  %test_mode = load i64, ptr %field, align 8, !dbg !505
  %cond64 = trunc i64 %test_mode to i1, !dbg !505
  br i1 %cond64, label %then65, label %else66, !dbg !505

then65:                                           ; preds = %for.end47
  %ctx68 = load ptr, ptr %ctx, align 8, !dbg !505
  %v.i6469 = ptrtoint ptr %ctx68 to i64, !dbg !505
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !505
  call void @codegen_test_harness(ptr %a.ptr70), !dbg !505
  br label %merge67, !dbg !505

else66:                                           ; preds = %for.end47
  br label %merge67, !dbg !505

merge67:                                          ; preds = %else66, %then65
  %ifval71 = phi i64 [ 0, %then65 ], [ 0, %else66 ], !dbg !505
  ret void, !dbg !505
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_starts_with_prefix", linkageName: "target_starts_with_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 80, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "plen", scope: !2, file: !1, line: 81, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 83, type: !7)
!10 = !DILocation(line: 80, column: 5, scope: !2)
!11 = !DILocation(line: 80, scope: !2)
!12 = !DILocation(line: 81, column: 5, scope: !2)
!13 = !DILocation(line: 81, scope: !2)
!14 = !DILocation(line: 82, column: 22, scope: !2)
!15 = !DILocation(line: 83, column: 5, scope: !2)
!16 = !DILocation(line: 83, scope: !2)
!17 = !DILocation(line: 84, column: 5, scope: !2)
!18 = !DILocation(line: 88, column: 5, scope: !2)
!19 = !DILocation(line: 85, column: 50, scope: !2)
!20 = !DILocation(line: 86, column: 11, scope: !2)
!21 = distinct !DISubprogram(name: "codegen_str_contains", linkageName: "codegen_str_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24, !25, !26, !27, !28}
!23 = !DILocalVariable(name: "slen", scope: !21, file: !1, line: 92, type: !7)
!24 = !DILocalVariable(name: "sublen", scope: !21, file: !1, line: 93, type: !7)
!25 = !DILocalVariable(name: "i", scope: !21, file: !1, line: 95, type: !7)
!26 = !DILocalVariable(name: "limit", scope: !21, file: !1, line: 96, type: !7)
!27 = !DILocalVariable(name: "matched", scope: !21, file: !1, line: 98, type: !7)
!28 = !DILocalVariable(name: "j", scope: !21, file: !1, line: 99, type: !7)
!29 = !DILocation(line: 92, column: 5, scope: !21)
!30 = !DILocation(line: 92, scope: !21)
!31 = !DILocation(line: 93, column: 5, scope: !21)
!32 = !DILocation(line: 93, scope: !21)
!33 = !DILocation(line: 94, column: 24, scope: !21)
!34 = !DILocation(line: 95, column: 5, scope: !21)
!35 = !DILocation(line: 95, scope: !21)
!36 = !DILocation(line: 96, column: 5, scope: !21)
!37 = !DILocation(line: 96, scope: !21)
!38 = !DILocation(line: 97, column: 5, scope: !21)
!39 = !DILocation(line: 98, column: 9, scope: !21)
!40 = !DILocation(line: 98, scope: !21)
!41 = !DILocation(line: 99, column: 9, scope: !21)
!42 = !DILocation(line: 99, scope: !21)
!43 = !DILocation(line: 100, column: 9, scope: !21)
!44 = !DILocation(line: 111, column: 5, scope: !21)
!45 = !DILocation(line: 105, column: 19, scope: !21)
!46 = !DILocation(line: 102, column: 25, scope: !21)
!47 = !DILocation(line: 103, column: 19, scope: !21)
!48 = !DILocation(line: 108, column: 22, scope: !21)
!49 = !DILocation(line: 109, column: 11, scope: !21)
!50 = distinct !DISubprogram(name: "codegen_str_ends_with", linkageName: "codegen_str_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DILocalVariable(name: "slen", scope: !50, file: !1, line: 115, type: !7)
!53 = !DILocalVariable(name: "suflen", scope: !50, file: !1, line: 116, type: !7)
!54 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 118, type: !7)
!55 = !DILocalVariable(name: "start", scope: !50, file: !1, line: 119, type: !7)
!56 = !DILocation(line: 115, column: 5, scope: !50)
!57 = !DILocation(line: 115, scope: !50)
!58 = !DILocation(line: 116, column: 5, scope: !50)
!59 = !DILocation(line: 116, scope: !50)
!60 = !DILocation(line: 117, column: 24, scope: !50)
!61 = !DILocation(line: 118, column: 5, scope: !50)
!62 = !DILocation(line: 118, scope: !50)
!63 = !DILocation(line: 119, column: 5, scope: !50)
!64 = !DILocation(line: 119, scope: !50)
!65 = !DILocation(line: 120, column: 5, scope: !50)
!66 = !DILocation(line: 124, column: 5, scope: !50)
!67 = !DILocation(line: 121, column: 58, scope: !50)
!68 = !DILocation(line: 122, column: 11, scope: !50)
!69 = distinct !DISubprogram(name: "CodegenCtx.new", linkageName: "CodegenCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!71 = !DILocalVariable(name: "ctx", scope: !69, file: !1, line: 248, type: !7)
!72 = !DILocalVariable(name: "m", scope: !69, file: !1, line: 249, type: !7)
!73 = !DILocalVariable(name: "tm", scope: !69, file: !1, line: 252, type: !7)
!74 = !DILocalVariable(name: "b", scope: !69, file: !1, line: 255, type: !7)
!75 = !DILocalVariable(name: "tflags", scope: !69, file: !1, line: 258, type: !7)
!76 = !DILocalVariable(name: "dib", scope: !69, file: !1, line: 271, type: !7)
!77 = !DILocalVariable(name: "dif", scope: !69, file: !1, line: 272, type: !7)
!78 = !DILocalVariable(name: "dicu", scope: !69, file: !1, line: 273, type: !7)
!79 = !DILocalVariable(name: "dt_i64", scope: !69, file: !1, line: 278, type: !7)
!80 = !DILocalVariable(name: "dt_f64", scope: !69, file: !1, line: 279, type: !7)
!81 = !DILocalVariable(name: "dt_bool", scope: !69, file: !1, line: 280, type: !7)
!82 = !DILocalVariable(name: "dt_ptr", scope: !69, file: !1, line: 281, type: !7)
!83 = !DILocation(line: 248, column: 9, scope: !69)
!84 = !DILocation(line: 248, scope: !69)
!85 = !DILocation(line: 249, column: 9, scope: !69)
!86 = !DILocation(line: 249, scope: !69)
!87 = !DILocation(line: 252, column: 9, scope: !69)
!88 = !DILocation(line: 252, scope: !69)
!89 = !DILocation(line: 255, column: 9, scope: !69)
!90 = !DILocation(line: 255, scope: !69)
!91 = !DILocation(line: 258, column: 9, scope: !69)
!92 = !DILocation(line: 258, scope: !69)
!93 = !DILocation(line: 259, column: 62, scope: !69)
!94 = !DILocation(line: 264, column: 69, scope: !69)
!95 = !DILocation(line: 260, column: 70, scope: !69)
!96 = !DILocation(line: 261, column: 71, scope: !69)
!97 = !DILocation(line: 262, column: 68, scope: !69)
!98 = !DILocation(line: 263, column: 68, scope: !69)
!99 = !DILocation(line: 266, column: 62, scope: !69)
!100 = !DILocation(line: 268, column: 64, scope: !69)
!101 = !DILocation(line: 271, column: 9, scope: !69)
!102 = !DILocation(line: 271, scope: !69)
!103 = !DILocation(line: 272, column: 9, scope: !69)
!104 = !DILocation(line: 272, scope: !69)
!105 = !DILocation(line: 273, column: 9, scope: !69)
!106 = !DILocation(line: 273, scope: !69)
!107 = !DILocation(line: 278, column: 9, scope: !69)
!108 = !DILocation(line: 278, scope: !69)
!109 = !DILocation(line: 279, column: 9, scope: !69)
!110 = !DILocation(line: 279, scope: !69)
!111 = !DILocation(line: 280, column: 9, scope: !69)
!112 = !DILocation(line: 280, scope: !69)
!113 = !DILocation(line: 281, column: 9, scope: !69)
!114 = !DILocation(line: 281, scope: !69)
!115 = !DILocation(line: 283, column: 9, scope: !69)
!116 = !DILocation(line: 267, column: 64, scope: !69)
!117 = distinct !DISubprogram(name: "CodegenCtx.set_debug_loc", linkageName: "CodegenCtx.set_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119}
!119 = !DILocalVariable(name: "loc", scope: !117, file: !1, line: 357, type: !7)
!120 = !DILocation(line: 357, column: 13, scope: !117)
!121 = !DILocation(line: 357, scope: !117)
!122 = distinct !DISubprogram(name: "CodegenCtx.clear_debug_loc", linkageName: "CodegenCtx.clear_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "CodegenCtx.emit_var_debug", linkageName: "CodegenCtx.emit_var_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127}
!125 = !DILocalVariable(name: "di_var", scope: !123, file: !1, line: 375, type: !7)
!126 = !DILocalVariable(name: "loc", scope: !123, file: !1, line: 377, type: !7)
!127 = !DILocalVariable(name: "bb", scope: !123, file: !1, line: 378, type: !7)
!128 = !DILocation(line: 373, column: 36, scope: !123)
!129 = !DILocation(line: 374, column: 33, scope: !123)
!130 = !DILocation(line: 375, column: 9, scope: !123)
!131 = !DILocation(line: 375, scope: !123)
!132 = !DILocation(line: 376, column: 26, scope: !123)
!133 = !DILocation(line: 377, column: 9, scope: !123)
!134 = !DILocation(line: 377, scope: !123)
!135 = !DILocation(line: 378, column: 9, scope: !123)
!136 = !DILocation(line: 378, scope: !123)
!137 = distinct !DISubprogram(name: "CodegenCtx.finalize_debug", linkageName: "CodegenCtx.finalize_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 387, column: 31, scope: !137)
!139 = distinct !DISubprogram(name: "CodegenCtx.dispose", linkageName: "CodegenCtx.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = distinct !DISubprogram(name: "CodegenCtx.get_module", linkageName: "CodegenCtx.get_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 409, column: 9, scope: !140)
!142 = distinct !DISubprogram(name: "CodegenCtx.get_target_machine", linkageName: "CodegenCtx.get_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 414, column: 9, scope: !142)
!144 = distinct !DISubprogram(name: "CodegenCtx.get_context", linkageName: "CodegenCtx.get_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 419, column: 9, scope: !144)
!146 = distinct !DISubprogram(name: "CodegenCtx.get_builder", linkageName: "CodegenCtx.get_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 424, column: 9, scope: !146)
!148 = distinct !DISubprogram(name: "CodegenCtx.get_ptr_bits", linkageName: "CodegenCtx.get_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 430, column: 9, scope: !148)
!150 = distinct !DISubprogram(name: "CodegenCtx.get_ty_size", linkageName: "CodegenCtx.get_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152}
!152 = !DILocalVariable(name: "bits", scope: !150, file: !1, line: 435, type: !7)
!153 = !DILocation(line: 435, column: 9, scope: !150)
!154 = !DILocation(line: 435, scope: !150)
!155 = !DILocation(line: 436, column: 25, scope: !150)
!156 = !DILocation(line: 437, column: 25, scope: !150)
!157 = !DILocation(line: 438, column: 9, scope: !150)
!158 = distinct !DISubprogram(name: "CodegenCtx.get_is_bare_metal", linkageName: "CodegenCtx.get_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 444, column: 9, scope: !158)
!160 = distinct !DISubprogram(name: "CodegenCtx.get_is_avr", linkageName: "CodegenCtx.get_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 449, column: 9, scope: !160)
!162 = distinct !DISubprogram(name: "CodegenCtx.print_ir", linkageName: "CodegenCtx.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 454, column: 9, scope: !162)
!164 = distinct !DISubprogram(name: "CodegenCtx.verify", linkageName: "CodegenCtx.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166}
!166 = !DILocalVariable(name: "result", scope: !164, file: !1, line: 459, type: !7)
!167 = !DILocation(line: 459, column: 9, scope: !164)
!168 = !DILocation(line: 459, scope: !164)
!169 = !DILocation(line: 460, column: 9, scope: !164)
!170 = distinct !DISubprogram(name: "CodegenCtx.push_scope", linkageName: "CodegenCtx.push_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!171 = !DILocation(line: 468, column: 26, scope: !170)
!172 = distinct !DISubprogram(name: "CodegenCtx.pop_scope", linkageName: "CodegenCtx.pop_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174}
!174 = !DILocalVariable(name: "i", scope: !172, file: !1, line: 473, type: !7)
!175 = !DILocation(line: 473, column: 9, scope: !172)
!176 = !DILocation(line: 473, scope: !172)
!177 = !DILocation(line: 474, column: 9, scope: !172)
!178 = !DILocation(line: 475, column: 15, scope: !172)
!179 = !DILocation(line: 485, column: 26, scope: !172)
!180 = !DILocation(line: 478, column: 32, scope: !172)
!181 = !DILocation(line: 479, column: 33, scope: !172)
!182 = !DILocation(line: 480, column: 36, scope: !172)
!183 = !DILocation(line: 481, column: 32, scope: !172)
!184 = !DILocation(line: 482, column: 32, scope: !172)
!185 = distinct !DISubprogram(name: "CodegenCtx.push_loop", linkageName: "CodegenCtx.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = distinct !DISubprogram(name: "CodegenCtx.pop_loop", linkageName: "CodegenCtx.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188}
!188 = !DILocalVariable(name: "n", scope: !186, file: !1, line: 496, type: !7)
!189 = !DILocation(line: 496, column: 9, scope: !186)
!190 = !DILocation(line: 496, scope: !186)
!191 = !DILocation(line: 498, column: 33, scope: !186)
!192 = !DILocation(line: 499, column: 32, scope: !186)
!193 = distinct !DISubprogram(name: "CodegenCtx.loop_break_bb", linkageName: "CodegenCtx.loop_break_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "n", scope: !193, file: !1, line: 505, type: !7)
!196 = !DILocation(line: 505, column: 9, scope: !193)
!197 = !DILocation(line: 505, scope: !193)
!198 = !DILocation(line: 506, column: 21, scope: !193)
!199 = !DILocation(line: 507, column: 9, scope: !193)
!200 = distinct !DISubprogram(name: "CodegenCtx.loop_cont_bb", linkageName: "CodegenCtx.loop_cont_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202}
!202 = !DILocalVariable(name: "n", scope: !200, file: !1, line: 512, type: !7)
!203 = !DILocation(line: 512, column: 9, scope: !200)
!204 = !DILocation(line: 512, scope: !200)
!205 = !DILocation(line: 513, column: 21, scope: !200)
!206 = !DILocation(line: 514, column: 9, scope: !200)
!207 = distinct !DISubprogram(name: "CodegenCtx.define_sym", linkageName: "CodegenCtx.define_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = distinct !DISubprogram(name: "CodegenCtx.define_sym_typed", linkageName: "CodegenCtx.define_sym_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym", linkageName: "CodegenCtx.lookup_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211}
!211 = !DILocalVariable(name: "i", scope: !209, file: !1, line: 538, type: !7)
!212 = !DILocation(line: 538, column: 9, scope: !209)
!213 = !DILocation(line: 538, scope: !209)
!214 = !DILocation(line: 539, column: 9, scope: !209)
!215 = !DILocation(line: 540, column: 15, scope: !209)
!216 = !DILocation(line: 545, column: 9, scope: !209)
!217 = !DILocation(line: 542, column: 17, scope: !209)
!218 = distinct !DISubprogram(name: "CodegenCtx.sym_needs_load", linkageName: "CodegenCtx.sym_needs_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220}
!220 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 550, type: !7)
!221 = !DILocation(line: 550, column: 9, scope: !218)
!222 = !DILocation(line: 550, scope: !218)
!223 = !DILocation(line: 551, column: 9, scope: !218)
!224 = !DILocation(line: 552, column: 15, scope: !218)
!225 = !DILocation(line: 557, column: 9, scope: !218)
!226 = !DILocation(line: 554, column: 17, scope: !218)
!227 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym_type", linkageName: "CodegenCtx.lookup_sym_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !228)
!228 = !{!229}
!229 = !DILocalVariable(name: "i", scope: !227, file: !1, line: 562, type: !7)
!230 = !DILocation(line: 562, column: 9, scope: !227)
!231 = !DILocation(line: 562, scope: !227)
!232 = !DILocation(line: 563, column: 9, scope: !227)
!233 = !DILocation(line: 564, column: 15, scope: !227)
!234 = !DILocation(line: 569, column: 9, scope: !227)
!235 = !DILocation(line: 566, column: 17, scope: !227)
!236 = distinct !DISubprogram(name: "CodegenCtx.register_fn_ret_type", linkageName: "CodegenCtx.register_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!237 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_ret_type", linkageName: "CodegenCtx.lookup_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239}
!239 = !DILocalVariable(name: "i", scope: !237, file: !1, line: 580, type: !7)
!240 = !DILocation(line: 580, column: 9, scope: !237)
!241 = !DILocation(line: 580, scope: !237)
!242 = !DILocation(line: 581, column: 9, scope: !237)
!243 = !DILocation(line: 582, column: 15, scope: !237)
!244 = !DILocation(line: 587, column: 9, scope: !237)
!245 = !DILocation(line: 584, column: 17, scope: !237)
!246 = distinct !DISubprogram(name: "CodegenCtx.register_trait_method", linkageName: "CodegenCtx.register_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!247 = distinct !DISubprogram(name: "CodegenCtx.lookup_trait_method_count", linkageName: "CodegenCtx.lookup_trait_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250}
!249 = !DILocalVariable(name: "count", scope: !247, file: !1, line: 603, type: !7)
!250 = !DILocalVariable(name: "i", scope: !247, file: !1, line: 604, type: !7)
!251 = !DILocation(line: 603, column: 9, scope: !247)
!252 = !DILocation(line: 603, scope: !247)
!253 = !DILocation(line: 604, column: 9, scope: !247)
!254 = !DILocation(line: 604, scope: !247)
!255 = !DILocation(line: 605, column: 9, scope: !247)
!256 = !DILocation(line: 606, column: 15, scope: !247)
!257 = !DILocation(line: 611, column: 9, scope: !247)
!258 = !DILocation(line: 608, column: 23, scope: !247)
!259 = distinct !DISubprogram(name: "CodegenCtx.has_trait_method", linkageName: "CodegenCtx.has_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261}
!261 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 616, type: !7)
!262 = !DILocation(line: 616, column: 9, scope: !259)
!263 = !DILocation(line: 616, scope: !259)
!264 = !DILocation(line: 617, column: 9, scope: !259)
!265 = !DILocation(line: 618, column: 15, scope: !259)
!266 = !DILocation(line: 623, column: 9, scope: !259)
!267 = !DILocation(line: 620, column: 17, scope: !259)
!268 = distinct !DISubprogram(name: "CodegenCtx.push_defer", linkageName: "CodegenCtx.push_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = distinct !DISubprogram(name: "CodegenCtx.clear_defers", linkageName: "CodegenCtx.clear_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = !DILocation(line: 640, column: 30, scope: !269)
!271 = !DILocation(line: 641, column: 32, scope: !269)
!272 = !DILocation(line: 642, column: 31, scope: !269)
!273 = !DILocation(line: 643, column: 32, scope: !269)
!274 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_name", linkageName: "CodegenCtx.resolve_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 652, column: 29, scope: !274)
!276 = !DILocation(line: 653, column: 29, scope: !274)
!277 = !DILocation(line: 654, column: 27, scope: !274)
!278 = !DILocation(line: 655, column: 27, scope: !274)
!279 = !DILocation(line: 656, column: 28, scope: !274)
!280 = !DILocation(line: 657, column: 28, scope: !274)
!281 = !DILocation(line: 658, column: 28, scope: !274)
!282 = !DILocation(line: 659, column: 28, scope: !274)
!283 = !DILocation(line: 660, column: 28, scope: !274)
!284 = !DILocation(line: 661, column: 28, scope: !274)
!285 = !DILocation(line: 662, column: 28, scope: !274)
!286 = !DILocation(line: 663, column: 28, scope: !274)
!287 = !DILocation(line: 664, column: 31, scope: !274)
!288 = !DILocation(line: 665, column: 29, scope: !274)
!289 = !DILocation(line: 667, column: 9, scope: !274)
!290 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_expr", linkageName: "CodegenCtx.resolve_type_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!291 = !DILocation(line: 682, column: 33, scope: !290)
!292 = !DILocation(line: 684, column: 9, scope: !290)
!293 = !DILocation(line: 674, column: 17, scope: !290)
!294 = !DILocation(line: 676, column: 34, scope: !290)
!295 = !DILocation(line: 677, column: 37, scope: !290)
!296 = !DILocation(line: 678, column: 36, scope: !290)
!297 = !DILocation(line: 679, column: 36, scope: !290)
!298 = !DILocation(line: 680, column: 35, scope: !290)
!299 = !DILocation(line: 681, column: 38, scope: !290)
!300 = distinct !DISubprogram(name: "CodegenCtx.error", linkageName: "CodegenCtx.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!301 = !DILocation(line: 690, column: 21, scope: !300)
!302 = distinct !DISubprogram(name: "CodegenCtx.register_enum_tag", linkageName: "CodegenCtx.register_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!303 = distinct !DISubprogram(name: "CodegenCtx.register_enum_payload", linkageName: "CodegenCtx.register_enum_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_tag", linkageName: "CodegenCtx.lookup_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306}
!306 = !DILocalVariable(name: "i", scope: !304, file: !1, line: 713, type: !7)
!307 = !DILocation(line: 713, column: 9, scope: !304)
!308 = !DILocation(line: 713, scope: !304)
!309 = !DILocation(line: 714, column: 9, scope: !304)
!310 = !DILocation(line: 715, column: 15, scope: !304)
!311 = !DILocation(line: 720, column: 9, scope: !304)
!312 = !DILocation(line: 717, column: 17, scope: !304)
!313 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_payload_type", linkageName: "CodegenCtx.lookup_enum_payload_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315}
!315 = !DILocalVariable(name: "i", scope: !313, file: !1, line: 725, type: !7)
!316 = !DILocation(line: 725, column: 9, scope: !313)
!317 = !DILocation(line: 725, scope: !313)
!318 = !DILocation(line: 726, column: 9, scope: !313)
!319 = !DILocation(line: 727, column: 15, scope: !313)
!320 = !DILocation(line: 732, column: 9, scope: !313)
!321 = !DILocation(line: 729, column: 17, scope: !313)
!322 = distinct !DISubprogram(name: "CodegenCtx.register_struct_field", linkageName: "CodegenCtx.register_struct_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!323 = distinct !DISubprogram(name: "CodegenCtx.register_struct_count", linkageName: "CodegenCtx.register_struct_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!324 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_index", linkageName: "CodegenCtx.lookup_struct_field_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326}
!326 = !DILocalVariable(name: "i", scope: !324, file: !1, line: 753, type: !7)
!327 = !DILocation(line: 753, column: 9, scope: !324)
!328 = !DILocation(line: 753, scope: !324)
!329 = !DILocation(line: 754, column: 9, scope: !324)
!330 = !DILocation(line: 755, column: 15, scope: !324)
!331 = !DILocation(line: 760, column: 9, scope: !324)
!332 = !DILocation(line: 757, column: 17, scope: !324)
!333 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_type", linkageName: "CodegenCtx.lookup_struct_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !334)
!334 = !{!335}
!335 = !DILocalVariable(name: "i", scope: !333, file: !1, line: 764, type: !7)
!336 = !DILocation(line: 764, column: 9, scope: !333)
!337 = !DILocation(line: 764, scope: !333)
!338 = !DILocation(line: 765, column: 9, scope: !333)
!339 = !DILocation(line: 766, column: 15, scope: !333)
!340 = !DILocation(line: 771, column: 9, scope: !333)
!341 = !DILocation(line: 768, column: 17, scope: !333)
!342 = distinct !DISubprogram(name: "CodegenCtx.resolve_vela_to_llvm_type", linkageName: "CodegenCtx.resolve_vela_to_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!343 = !DILocation(line: 775, column: 29, scope: !342)
!344 = !DILocation(line: 776, column: 29, scope: !342)
!345 = !DILocation(line: 777, column: 61, scope: !342)
!346 = !DILocation(line: 778, column: 45, scope: !342)
!347 = !DILocation(line: 779, column: 45, scope: !342)
!348 = !DILocation(line: 780, column: 45, scope: !342)
!349 = !DILocation(line: 781, column: 28, scope: !342)
!350 = !DILocation(line: 782, column: 28, scope: !342)
!351 = !DILocation(line: 783, column: 71, scope: !342)
!352 = !DILocation(line: 784, column: 46, scope: !342)
!353 = !DILocation(line: 787, column: 41, scope: !342)
!354 = !DILocation(line: 789, column: 55, scope: !342)
!355 = !DILocation(line: 790, column: 52, scope: !342)
!356 = !DILocation(line: 791, column: 9, scope: !342)
!357 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_count", linkageName: "CodegenCtx.lookup_struct_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !358)
!358 = !{!359}
!359 = !DILocalVariable(name: "i", scope: !357, file: !1, line: 818, type: !7)
!360 = !DILocation(line: 813, column: 9, scope: !361)
!361 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_type", linkageName: "CodegenCtx.lookup_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !362)
!362 = !{!363}
!363 = !DILocalVariable(name: "i", scope: !361, file: !1, line: 806, type: !7)
!364 = !DILocation(line: 818, column: 9, scope: !357)
!365 = !DILocation(line: 818, scope: !357)
!366 = !DILocation(line: 819, column: 9, scope: !357)
!367 = !DILocation(line: 820, column: 15, scope: !357)
!368 = !DILocation(line: 825, column: 9, scope: !357)
!369 = !DILocation(line: 822, column: 17, scope: !357)
!370 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_llvm_type", linkageName: "CodegenCtx.lookup_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !371)
!371 = !{!372}
!372 = !DILocalVariable(name: "i", scope: !370, file: !1, line: 850, type: !7)
!373 = !DILocation(line: 841, column: 9, scope: !374)
!374 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_llvm_type", linkageName: "CodegenCtx.lookup_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !375)
!375 = !{!376}
!376 = !DILocalVariable(name: "i", scope: !374, file: !1, line: 834, type: !7)
!377 = !DILocation(line: 850, column: 9, scope: !370)
!378 = !DILocation(line: 850, scope: !370)
!379 = !DILocation(line: 851, column: 9, scope: !370)
!380 = !DILocation(line: 852, column: 15, scope: !370)
!381 = !DILocation(line: 857, column: 9, scope: !370)
!382 = !DILocation(line: 854, column: 17, scope: !370)
!383 = distinct !DISubprogram(name: "CodegenCtx.resolve_fn_ret_llvm_type", linkageName: "CodegenCtx.resolve_fn_ret_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !384)
!384 = !{!385}
!385 = !DILocalVariable(name: "ret_type", scope: !383, file: !1, line: 794, type: !7)
!386 = !DILocation(line: 794, column: 9, scope: !383)
!387 = !DILocation(line: 794, scope: !383)
!388 = !DILocation(line: 795, column: 29, scope: !383)
!389 = !DILocation(line: 796, column: 9, scope: !383)
!390 = distinct !DISubprogram(name: "CodegenCtx.register_fn_type", linkageName: "CodegenCtx.register_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!391 = !DILocation(line: 806, column: 9, scope: !361)
!392 = !DILocation(line: 806, scope: !361)
!393 = !DILocation(line: 807, column: 9, scope: !361)
!394 = !DILocation(line: 808, column: 15, scope: !361)
!395 = !DILocation(line: 810, column: 17, scope: !361)
!396 = distinct !DISubprogram(name: "CodegenCtx.register_struct_llvm_type", linkageName: "CodegenCtx.register_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!397 = !DILocation(line: 834, column: 9, scope: !374)
!398 = !DILocation(line: 834, scope: !374)
!399 = !DILocation(line: 835, column: 9, scope: !374)
!400 = !DILocation(line: 836, column: 15, scope: !374)
!401 = !DILocation(line: 838, column: 17, scope: !374)
!402 = distinct !DISubprogram(name: "CodegenCtx.register_enum_llvm_type", linkageName: "CodegenCtx.register_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!403 = distinct !DISubprogram(name: "CodegenCtx.enum_type_has_payload", linkageName: "CodegenCtx.enum_type_has_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !404)
!404 = !{!405}
!405 = !DILocalVariable(name: "i", scope: !403, file: !1, line: 861, type: !7)
!406 = !DILocation(line: 861, column: 9, scope: !403)
!407 = !DILocation(line: 861, scope: !403)
!408 = !DILocation(line: 862, column: 9, scope: !403)
!409 = !DILocation(line: 863, column: 15, scope: !403)
!410 = !DILocation(line: 868, column: 9, scope: !403)
!411 = !DILocation(line: 865, column: 17, scope: !403)
!412 = distinct !DISubprogram(name: "CodegenCtx.register_foreign_fn", linkageName: "CodegenCtx.register_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!413 = distinct !DISubprogram(name: "CodegenCtx.lookup_foreign_fn_val", linkageName: "CodegenCtx.lookup_foreign_fn_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !414)
!414 = !{!415}
!415 = !DILocalVariable(name: "i", scope: !413, file: !1, line: 885, type: !7)
!416 = !DILocation(line: 885, column: 9, scope: !413)
!417 = !DILocation(line: 885, scope: !413)
!418 = !DILocation(line: 886, column: 9, scope: !413)
!419 = !DILocation(line: 887, column: 15, scope: !413)
!420 = !DILocation(line: 892, column: 9, scope: !413)
!421 = !DILocation(line: 889, column: 17, scope: !413)
!422 = distinct !DISubprogram(name: "CodegenCtx.lookup_foreign_fn_ty", linkageName: "CodegenCtx.lookup_foreign_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !423)
!423 = !{!424}
!424 = !DILocalVariable(name: "i", scope: !422, file: !1, line: 897, type: !7)
!425 = !DILocation(line: 897, column: 9, scope: !422)
!426 = !DILocation(line: 897, scope: !422)
!427 = !DILocation(line: 898, column: 9, scope: !422)
!428 = !DILocation(line: 899, column: 15, scope: !422)
!429 = !DILocation(line: 904, column: 9, scope: !422)
!430 = !DILocation(line: 901, column: 17, scope: !422)
!431 = distinct !DISubprogram(name: "CodegenCtx.is_foreign_fn", linkageName: "CodegenCtx.is_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !432)
!432 = !{!433}
!433 = !DILocalVariable(name: "i", scope: !431, file: !1, line: 908, type: !7)
!434 = !DILocation(line: 908, column: 9, scope: !431)
!435 = !DILocation(line: 908, scope: !431)
!436 = !DILocation(line: 909, column: 9, scope: !431)
!437 = !DILocation(line: 910, column: 15, scope: !431)
!438 = !DILocation(line: 913, column: 9, scope: !431)
!439 = !DILocation(line: 911, column: 51, scope: !431)
!440 = distinct !DISubprogram(name: "CodegenCtx.pre_register_payload_enum_types", linkageName: "CodegenCtx.pre_register_payload_enum_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !441)
!441 = !{!442, !443, !444, !445, !446}
!442 = !DILocalVariable(name: "i", scope: !440, file: !1, line: 920, type: !7)
!443 = !DILocalVariable(name: "n", scope: !440, file: !1, line: 921, type: !7)
!444 = !DILocalVariable(name: "etypes", scope: !440, file: !1, line: 922, type: !7)
!445 = !DILocalVariable(name: "tn", scope: !440, file: !1, line: 926, type: !7)
!446 = !DILocalVariable(name: "et", scope: !440, file: !1, line: 928, type: !7)
!447 = !DILocation(line: 919, column: 34, scope: !440)
!448 = !DILocation(line: 920, column: 9, scope: !440)
!449 = !DILocation(line: 920, scope: !440)
!450 = !DILocation(line: 921, column: 9, scope: !440)
!451 = !DILocation(line: 921, scope: !440)
!452 = !DILocation(line: 922, column: 9, scope: !440)
!453 = !DILocation(line: 922, scope: !440)
!454 = !DILocation(line: 925, column: 9, scope: !440)
!455 = !DILocation(line: 926, column: 13, scope: !440)
!456 = !DILocation(line: 926, scope: !440)
!457 = !DILocation(line: 931, column: 15, scope: !440)
!458 = !DILocation(line: 928, column: 17, scope: !440)
!459 = !DILocation(line: 928, scope: !440)
!460 = distinct !DISubprogram(name: "codegen_target_is_avr", linkageName: "codegen_target_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!461 = !DILocation(line: 941, column: 5, scope: !460)
!462 = distinct !DISubprogram(name: "codegen_target_is_bare_metal", linkageName: "codegen_target_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!463 = !DILocation(line: 945, column: 5, scope: !462)
!464 = distinct !DISubprogram(name: "codegen_target_ptr_bits", linkageName: "codegen_target_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!465 = !DILocation(line: 949, column: 5, scope: !464)
!466 = distinct !DISubprogram(name: "codegen_target_ty_size", linkageName: "codegen_target_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !467)
!467 = !{!468}
!468 = !DILocalVariable(name: "bits", scope: !466, file: !1, line: 954, type: !7)
!469 = !DILocation(line: 954, column: 5, scope: !466)
!470 = !DILocation(line: 954, scope: !466)
!471 = !DILocation(line: 955, column: 21, scope: !466)
!472 = !DILocation(line: 956, column: 21, scope: !466)
!473 = !DILocation(line: 957, column: 5, scope: !466)
!474 = distinct !DISubprogram(name: "codegen_file", linkageName: "codegen_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !475)
!475 = !{!476, !477, !478, !479, !480}
!476 = !DILocalVariable(name: "ctx", scope: !474, file: !1, line: 967, type: !7)
!477 = !DILocalVariable(name: "decls", scope: !474, file: !1, line: 968, type: !7)
!478 = !DILocalVariable(name: "n", scope: !474, file: !1, line: 969, type: !7)
!479 = !DILocalVariable(name: "decl", scope: !474, file: !1, line: 972, type: !7)
!480 = !DILocalVariable(name: "decl", scope: !474, file: !1, line: 996, type: !7)
!481 = !DILocation(line: 967, column: 5, scope: !474)
!482 = !DILocation(line: 967, scope: !474)
!483 = !DILocation(line: 968, column: 5, scope: !474)
!484 = !DILocation(line: 968, scope: !474)
!485 = !DILocation(line: 969, column: 5, scope: !474)
!486 = !DILocation(line: 969, scope: !474)
!487 = !DILocation(line: 971, column: 5, scope: !474)
!488 = !DILocation(line: 972, column: 9, scope: !474)
!489 = !DILocation(line: 972, scope: !474)
!490 = !DILocation(line: 995, column: 5, scope: !474)
!491 = !DILocation(line: 996, column: 9, scope: !474)
!492 = !DILocation(line: 996, scope: !474)
!493 = !DILocation(line: 1001, column: 5, scope: !474)
!494 = distinct !DISubprogram(name: "codegen_decls", linkageName: "codegen_decls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !495)
!495 = !{!496, !497, !498}
!496 = !DILocalVariable(name: "n", scope: !494, file: !1, line: 1007, type: !7)
!497 = !DILocalVariable(name: "decl", scope: !494, file: !1, line: 1010, type: !7)
!498 = !DILocalVariable(name: "decl", scope: !494, file: !1, line: 1033, type: !7)
!499 = !DILocation(line: 1007, column: 5, scope: !494)
!500 = !DILocation(line: 1007, scope: !494)
!501 = !DILocation(line: 1009, column: 5, scope: !494)
!502 = !DILocation(line: 1010, column: 9, scope: !494)
!503 = !DILocation(line: 1010, scope: !494)
!504 = !DILocation(line: 1032, column: 5, scope: !494)
!505 = !DILocation(line: 1033, column: 9, scope: !494)
!506 = !DILocation(line: 1033, scope: !494)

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
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.36 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"codegen: \00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.56 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>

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

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  %llvm_ctx = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %llvm_ctx, !dbg !66
}

define i64 @CodegenCtx.__field_set_llvm_ctx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_module(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  %module = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %module, !dbg !66
}

define i64 @CodegenCtx.__field_set_module(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  %builder = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %builder, !dbg !66
}

define i64 @CodegenCtx.__field_set_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  %target_triple = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_triple, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_machine(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  %target_machine = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_machine, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_machine(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_void(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  %ty_void = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_void, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_void(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i1(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  %ty_i1 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i1, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i1(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i8(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  %ty_i8 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i8, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i8(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i16(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !66
  %ty_i16 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i16, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i16(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !66
  %ty_i32 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i32, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !66
  %ty_i64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i64, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_f32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !66
  %ty_f32 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_f32, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_f32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !66
  %ty_f64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_f64, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !66
  %ty_ptr = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_ptr, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !66
  %sym_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !66
  %sym_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_is_alloca(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !66
  %sym_is_alloca = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_is_alloca, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_is_alloca(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !66
  %sym_depth = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_depth, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !66
  %sym_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_list_elem_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !66
  %sym_list_elem_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_list_elem_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_list_elem_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_scope_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !66
  %scope_depth = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %scope_depth, !dbg !66
}

define i64 @CodegenCtx.__field_set_scope_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_current_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !66
  %current_fn = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %current_fn, !dbg !66
}

define i64 @CodegenCtx.__field_set_current_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !66
  %enum_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_variant_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !66
  %enum_variant_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_variant_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_variant_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_tag_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !66
  %enum_tag_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_tag_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_tag_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_payload_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !66
  %enum_payload_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_payload_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_payload_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !66
  %struct_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27, !dbg !66
  %struct_field_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_indices(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28, !dbg !66
  %struct_field_indices = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_indices, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_indices(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29, !dbg !66
  %struct_field_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_list_elem_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30, !dbg !66
  %struct_field_list_elem_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_list_elem_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_list_elem_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_count_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31, !dbg !66
  %struct_count_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_count_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_count_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_count_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32, !dbg !66
  %struct_count_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_count_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_count_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33, !dbg !66
  %struct_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_llvm_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34, !dbg !66
  %struct_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_llvm_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35, !dbg !66
  %enum_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_llvm_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36, !dbg !66
  %enum_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_llvm_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_current_impl_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37, !dbg !66
  %current_impl_type = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %current_impl_type, !dbg !66
}

define i64 @CodegenCtx.__field_set_current_impl_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38, !dbg !66
  %errors = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %errors, !dbg !66
}

define i64 @CodegenCtx.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_loop_break_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39, !dbg !66
  %loop_break_bbs = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %loop_break_bbs, !dbg !66
}

define i64 @CodegenCtx.__field_set_loop_break_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_loop_cont_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40, !dbg !66
  %loop_cont_bbs = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %loop_cont_bbs, !dbg !66
}

define i64 @CodegenCtx.__field_set_loop_cont_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41, !dbg !66
  %fn_ret_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42, !dbg !66
  %fn_ret_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_list_elem_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43, !dbg !66
  %fn_ret_list_elem_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_list_elem_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_list_elem_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44, !dbg !66
  %fn_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_type_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45, !dbg !66
  %fn_type_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_type_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_type_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46, !dbg !66
  %trait_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_method_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47, !dbg !66
  %trait_method_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_method_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_method_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_method_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48, !dbg !66
  %trait_method_counts = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_method_counts, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_method_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_fn_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49, !dbg !66
  %defer_fn_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_fn_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_fn_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_arg_allocas(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50, !dbg !66
  %defer_arg_allocas = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_arg_allocas, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_arg_allocas(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_arg_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51, !dbg !66
  %defer_arg_counts = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_arg_counts, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_arg_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_is_errdefer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52, !dbg !66
  %defer_is_errdefer = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_is_errdefer, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_is_errdefer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53, !dbg !66
  %di_builder = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_builder, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54, !dbg !66
  %di_file = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_file, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_compile_unit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55, !dbg !66
  %di_compile_unit = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_compile_unit, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_compile_unit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_scope(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56, !dbg !66
  %di_scope = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_scope, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_scope(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enable_debug(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57, !dbg !66
  %enable_debug = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enable_debug, !dbg !66
}

define i64 @CodegenCtx.__field_set_enable_debug(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_finalized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58, !dbg !66
  %di_finalized = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_finalized, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_finalized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59, !dbg !66
  %di_type_i64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_i64, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60, !dbg !66
  %di_type_f64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_f64, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_bool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61, !dbg !66
  %di_type_bool = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_bool, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_bool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62, !dbg !66
  %di_type_ptr = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_ptr, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63, !dbg !66
  %test_mode = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_mode, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 64, !dbg !66
  %test_filter = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_filter, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 64, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 65, !dbg !66
  %test_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 65, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_fn_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 66, !dbg !66
  %test_fn_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_fn_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_fn_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 66, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_flags(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 67, !dbg !66
  %target_flags = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_flags, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_flags(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 67, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_foreign_fn_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 68, !dbg !66
  %foreign_fn_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %foreign_fn_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_foreign_fn_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 68, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_foreign_fn_vt(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 69, !dbg !66
  %foreign_fn_vt = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %foreign_fn_vt, !dbg !66
}

define i64 @CodegenCtx.__field_set_foreign_fn_vt(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 69, !dbg !66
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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !115
  store i64 %call, ptr %field, align 8, !dbg !115
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !115
  store i64 %call2, ptr %field112, align 8, !dbg !115
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !115
  store i64 %call10, ptr %field113, align 8, !dbg !115
  %triple114 = load ptr, ptr %triple, align 8, !dbg !115
  %v.i64115 = ptrtoint ptr %triple114 to i64, !dbg !115
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !115
  store i64 %v.i64115, ptr %field116, align 8, !dbg !115
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !115
  store i64 %call6, ptr %field117, align 8, !dbg !115
  %call118 = call i64 @LLVMVoidTypeInContext(i64 %call), !dbg !115
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !115
  store i64 %call118, ptr %field119, align 8, !dbg !115
  %call120 = call i64 @LLVMInt1TypeInContext(i64 %call), !dbg !115
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !115
  store i64 %call120, ptr %field121, align 8, !dbg !115
  %call122 = call i64 @LLVMInt8TypeInContext(i64 %call), !dbg !115
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !115
  store i64 %call122, ptr %field123, align 8, !dbg !115
  %call124 = call i64 @LLVMInt16TypeInContext(i64 %call), !dbg !115
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !115
  store i64 %call124, ptr %field125, align 8, !dbg !115
  %call126 = call i64 @LLVMInt32TypeInContext(i64 %call), !dbg !115
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !115
  store i64 %call126, ptr %field127, align 8, !dbg !115
  %call128 = call i64 @LLVMInt64TypeInContext(i64 %call), !dbg !115
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !115
  store i64 %call128, ptr %field129, align 8, !dbg !115
  %call130 = call i64 @LLVMFloatTypeInContext(i64 %call), !dbg !115
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !115
  store i64 %call130, ptr %field131, align 8, !dbg !115
  %call132 = call i64 @LLVMDoubleTypeInContext(i64 %call), !dbg !115
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !115
  store i64 %call132, ptr %field133, align 8, !dbg !115
  %call134 = call i64 @LLVMPointerTypeInContext(i64 %call, i64 0), !dbg !115
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !115
  store i64 %call134, ptr %field135, align 8, !dbg !115
  %call136 = call i64 @List.new(), !dbg !115
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !115
  store i64 %call136, ptr %field137, align 8, !dbg !115
  %call138 = call i64 @List.new(), !dbg !115
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !115
  store i64 %call138, ptr %field139, align 8, !dbg !115
  %call140 = call i64 @List.new(), !dbg !115
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !115
  store i64 %call140, ptr %field141, align 8, !dbg !115
  %call142 = call i64 @List.new(), !dbg !115
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !115
  store i64 %call142, ptr %field143, align 8, !dbg !115
  %call144 = call i64 @List.new(), !dbg !115
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !115
  store i64 %call144, ptr %field145, align 8, !dbg !115
  %call146 = call i64 @List.new(), !dbg !115
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !115
  store i64 %call146, ptr %field147, align 8, !dbg !115
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !115
  store i64 0, ptr %field148, align 8, !dbg !115
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !115
  store i64 0, ptr %field149, align 8, !dbg !115
  %call150 = call i64 @List.new(), !dbg !115
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !115
  store i64 %call150, ptr %field151, align 8, !dbg !115
  %call152 = call i64 @List.new(), !dbg !115
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !115
  store i64 %call152, ptr %field153, align 8, !dbg !115
  %call154 = call i64 @List.new(), !dbg !115
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !115
  store i64 %call154, ptr %field155, align 8, !dbg !115
  %call156 = call i64 @List.new(), !dbg !115
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !115
  store i64 %call156, ptr %field157, align 8, !dbg !115
  %call158 = call i64 @List.new(), !dbg !115
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !115
  store i64 %call158, ptr %field159, align 8, !dbg !115
  %call160 = call i64 @List.new(), !dbg !115
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !115
  store i64 %call160, ptr %field161, align 8, !dbg !115
  %call162 = call i64 @List.new(), !dbg !115
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !115
  store i64 %call162, ptr %field163, align 8, !dbg !115
  %call164 = call i64 @List.new(), !dbg !115
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !115
  store i64 %call164, ptr %field165, align 8, !dbg !115
  %call166 = call i64 @List.new(), !dbg !115
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 30, !dbg !115
  store i64 %call166, ptr %field167, align 8, !dbg !115
  %call168 = call i64 @List.new(), !dbg !115
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 31, !dbg !115
  store i64 %call168, ptr %field169, align 8, !dbg !115
  %call170 = call i64 @List.new(), !dbg !115
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 32, !dbg !115
  store i64 %call170, ptr %field171, align 8, !dbg !115
  %call172 = call i64 @List.new(), !dbg !115
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 33, !dbg !115
  store i64 %call172, ptr %field173, align 8, !dbg !115
  %call174 = call i64 @List.new(), !dbg !115
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 34, !dbg !115
  store i64 %call174, ptr %field175, align 8, !dbg !115
  %call176 = call i64 @List.new(), !dbg !115
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 35, !dbg !115
  store i64 %call176, ptr %field177, align 8, !dbg !115
  %call178 = call i64 @List.new(), !dbg !115
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 36, !dbg !115
  store i64 %call178, ptr %field179, align 8, !dbg !115
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 37, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field180, align 8, !dbg !115
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 38, !dbg !115
  store i64 0, ptr %field181, align 8, !dbg !115
  %call182 = call i64 @List.new(), !dbg !115
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 39, !dbg !115
  store i64 %call182, ptr %field183, align 8, !dbg !115
  %call184 = call i64 @List.new(), !dbg !115
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 40, !dbg !115
  store i64 %call184, ptr %field185, align 8, !dbg !115
  %call186 = call i64 @List.new(), !dbg !115
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 41, !dbg !115
  store i64 %call186, ptr %field187, align 8, !dbg !115
  %call188 = call i64 @List.new(), !dbg !115
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 42, !dbg !115
  store i64 %call188, ptr %field189, align 8, !dbg !115
  %call190 = call i64 @List.new(), !dbg !115
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 43, !dbg !115
  store i64 %call190, ptr %field191, align 8, !dbg !115
  %call192 = call i64 @List.new(), !dbg !115
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 44, !dbg !115
  store i64 %call192, ptr %field193, align 8, !dbg !115
  %call194 = call i64 @List.new(), !dbg !115
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 45, !dbg !115
  store i64 %call194, ptr %field195, align 8, !dbg !115
  %call196 = call i64 @List.new(), !dbg !115
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 46, !dbg !115
  store i64 %call196, ptr %field197, align 8, !dbg !115
  %call198 = call i64 @List.new(), !dbg !115
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 47, !dbg !115
  store i64 %call198, ptr %field199, align 8, !dbg !115
  %call200 = call i64 @List.new(), !dbg !115
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 48, !dbg !115
  store i64 %call200, ptr %field201, align 8, !dbg !115
  %call202 = call i64 @List.new(), !dbg !115
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 49, !dbg !115
  store i64 %call202, ptr %field203, align 8, !dbg !115
  %call204 = call i64 @List.new(), !dbg !115
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 50, !dbg !115
  store i64 %call204, ptr %field205, align 8, !dbg !115
  %call206 = call i64 @List.new(), !dbg !115
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 51, !dbg !115
  store i64 %call206, ptr %field207, align 8, !dbg !115
  %call208 = call i64 @List.new(), !dbg !115
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 52, !dbg !115
  store i64 %call208, ptr %field209, align 8, !dbg !115
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 53, !dbg !115
  store i64 %call100, ptr %field210, align 8, !dbg !115
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 54, !dbg !115
  store i64 %call104, ptr %field211, align 8, !dbg !115
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 55, !dbg !115
  store i64 %call105, ptr %field212, align 8, !dbg !115
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 56, !dbg !115
  store i64 0, ptr %field213, align 8, !dbg !115
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 57, !dbg !115
  store i64 1, ptr %field214, align 8, !dbg !115
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 58, !dbg !115
  store i64 0, ptr %field215, align 8, !dbg !115
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 59, !dbg !115
  store i64 %call108, ptr %field216, align 8, !dbg !115
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 60, !dbg !115
  store i64 %call109, ptr %field217, align 8, !dbg !115
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 61, !dbg !115
  store i64 %call110, ptr %field218, align 8, !dbg !115
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 62, !dbg !115
  store i64 %call111, ptr %field219, align 8, !dbg !115
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 63, !dbg !115
  store i64 0, ptr %field220, align 8, !dbg !115
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 64, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field221, align 8, !dbg !115
  %call222 = call i64 @List.new(), !dbg !115
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 65, !dbg !115
  store i64 %call222, ptr %field223, align 8, !dbg !115
  %call224 = call i64 @List.new(), !dbg !115
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 66, !dbg !115
  store i64 %call224, ptr %field225, align 8, !dbg !115
  %tflags226 = load i64, ptr %tflags, align 8, !dbg !115
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 67, !dbg !115
  store i64 %tflags226, ptr %field227, align 8, !dbg !115
  %call228 = call i64 @List.new(), !dbg !115
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 68, !dbg !115
  store i64 %call228, ptr %field229, align 8, !dbg !115
  %call230 = call i64 @List.new(), !dbg !115
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 69, !dbg !115
  store i64 %call230, ptr %field231, align 8, !dbg !115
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !115
  %enable_debug = load i64, ptr %field, align 8, !dbg !115
  %and.l = trunc i64 %enable_debug to i1, !dbg !115
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !115

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !115
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !115
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 56, !dbg !115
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
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !120
  %llvm_ctx = load i64, ptr %field9, align 8, !dbg !120
  %line10 = load i64, ptr %line, align 8, !dbg !120
  %col11 = load i64, ptr %col, align 8, !dbg !120
  %self12 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !120
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !120
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 56, !dbg !120
  %di_scope16 = load i64, ptr %field15, align 8, !dbg !120
  %call = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line10, i64 %col11, i64 %di_scope16), !dbg !120
  %loc = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %loc, align 8, !dbg !120
    #dbg_declare(ptr %loc, !119, !DIExpression(), !121)
  %self17 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !120
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !120
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !120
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !120
  %enable_debug = load i64, ptr %field, align 8, !dbg !120
  %cond = trunc i64 %enable_debug to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !120
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !120
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !120
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !120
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !120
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 56, !dbg !128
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
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 53, !dbg !130
  %di_builder = load i64, ptr %field13, align 8, !dbg !130
  %self14 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !130
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !130
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 56, !dbg !130
  %di_scope18 = load i64, ptr %field17, align 8, !dbg !130
  %name19 = load ptr, ptr %name, align 8, !dbg !130
  %v.i6420 = ptrtoint ptr %name19 to i64, !dbg !130
  %self21 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !130
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !130
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 59, !dbg !130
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
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !133
  %llvm_ctx = load i64, ptr %field35, align 8, !dbg !133
  %line36 = load i64, ptr %line, align 8, !dbg !133
  %self37 = load ptr, ptr %self, align 8, !dbg !133
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !133
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !133
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 56, !dbg !133
  %di_scope41 = load i64, ptr %field40, align 8, !dbg !133
  %call42 = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line36, i64 0, i64 %di_scope41), !dbg !133
  %loc = alloca i64, align 8, !dbg !133
  store i64 %call42, ptr %loc, align 8, !dbg !133
    #dbg_declare(ptr %loc, !126, !DIExpression(), !134)
  %self43 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !135
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !135
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !135
  %builder = load i64, ptr %field46, align 8, !dbg !135
  %call47 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !135
  %bb = alloca i64, align 8, !dbg !135
  store i64 %call47, ptr %bb, align 8, !dbg !135
    #dbg_declare(ptr %bb, !127, !DIExpression(), !136)
  %self48 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !135
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !135
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 53, !dbg !135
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !135
  %enable_debug = load i64, ptr %field, align 8, !dbg !135
  %and.l = trunc i64 %enable_debug to i1, !dbg !135
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !135

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !135
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !135
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !135
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 58, !dbg !135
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
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 53, !dbg !135
  %di_builder = load i64, ptr %field9, align 8, !dbg !135
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !135
  %self10 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !138
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 58, !dbg !138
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 57, !dbg !138
  %enable_debug = load i64, ptr %field, align 8, !dbg !138
  %cond = trunc i64 %enable_debug to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !138
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !138
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !138
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 58, !dbg !138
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
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !138
  %builder = load i64, ptr %field24, align 8, !dbg !138
  call void @LLVMDisposeBuilder(i64 %builder), !dbg !138
  %self25 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !138
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !138
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !138
  %module = load i64, ptr %field28, align 8, !dbg !138
  call void @LLVMDisposeModule(i64 %module), !dbg !138
  %self29 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !138
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !138
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !138
  %target_machine = load i64, ptr %field32, align 8, !dbg !138
  %ne = icmp ne i64 %target_machine, 0, !dbg !138
  %ne.i64 = zext i1 %ne to i64, !dbg !138
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !138
  br i1 %cond33, label %then34, label %else35, !dbg !138

then7:                                            ; preds = %then
  %self10 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !138
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 53, !dbg !138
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
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 53, !dbg !138
  %di_builder18 = load i64, ptr %field17, align 8, !dbg !138
  %call19 = call i64 @vela_di_dispose(i64 %di_builder18), !dbg !138
  br label %merge, !dbg !138

then34:                                           ; preds = %merge
  %self37 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !138
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !138
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !138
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
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !138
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !143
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !149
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !153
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !155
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
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !156
  %ty_i32 = load i64, ptr %field15, align 8, !dbg !156
  ret i64 %ty_i32, !dbg !156

else10:                                           ; preds = %merge
  br label %merge11, !dbg !156

merge11:                                          ; preds = %else10
  %self16 = load ptr, ptr %self, align 8, !dbg !157
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !157
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !157
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !157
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !159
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !161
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !167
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20, !dbg !171
  %scope_depth = load i64, ptr %field, align 8, !dbg !171
  %add = add i64 %scope_depth, 1, !dbg !171
  %self2 = load ptr, ptr %self, align 8, !dbg !171
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !171
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !171
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 20, !dbg !171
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !175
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 17, !dbg !178
  %sym_depth = load i64, ptr %field7, align 8, !dbg !178
  %i8 = load i64, ptr %i, align 8, !dbg !178
  %idx = call i64 @List.__index(i64 %sym_depth, i64 %i8), !dbg !178
  %self9 = load ptr, ptr %self, align 8, !dbg !178
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !178
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !178
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 20, !dbg !178
  %scope_depth = load i64, ptr %field12, align 8, !dbg !178
  %eq = icmp eq i64 %idx, %scope_depth, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond13, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  %self86 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !179
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !179
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 20, !dbg !179
  %scope_depth90 = load i64, ptr %field89, align 8, !dbg !179
  %sub91 = sub i64 %scope_depth90, 1, !dbg !179
  %self92 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6493 = ptrtoint ptr %self92 to i64, !dbg !179
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !179
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 20, !dbg !179
  store i64 %sub91, ptr %field95, align 8, !dbg !179
  ret void, !dbg !179

then:                                             ; preds = %while.body
  %self14 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !180
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !180
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 14, !dbg !180
  %sym_names18 = load i64, ptr %field17, align 8, !dbg !180
  %i19 = load i64, ptr %i, align 8, !dbg !180
  %a.ptr = inttoptr i64 %sym_names18 to ptr, !dbg !180
  %call20 = call ptr @list_remove_at_str(ptr %a.ptr, i64 %i19), !dbg !180
  %r.nat = ptrtoint ptr %call20 to i64, !dbg !180
  %self21 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !180
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !180
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 14, !dbg !180
  store i64 %r.nat, ptr %field24, align 8, !dbg !180
  %self25 = load ptr, ptr %self, align 8, !dbg !181
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !181
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !181
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 15, !dbg !181
  %sym_values = load i64, ptr %field28, align 8, !dbg !181
  %i29 = load i64, ptr %i, align 8, !dbg !181
  %a.ptr30 = inttoptr i64 %sym_values to ptr, !dbg !181
  %call31 = call ptr @list_remove_at_u64(ptr %a.ptr30, i64 %i29), !dbg !181
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !181
  %self33 = load ptr, ptr %self, align 8, !dbg !181
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !181
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !181
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 15, !dbg !181
  store i64 %r.nat32, ptr %field36, align 8, !dbg !181
  %self37 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !182
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !182
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !182
  %sym_is_alloca = load i64, ptr %field40, align 8, !dbg !182
  %i41 = load i64, ptr %i, align 8, !dbg !182
  %a.ptr42 = inttoptr i64 %sym_is_alloca to ptr, !dbg !182
  %call43 = call ptr @list_remove_at_bool(ptr %a.ptr42, i64 %i41), !dbg !182
  %r.nat44 = ptrtoint ptr %call43 to i64, !dbg !182
  %self45 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !182
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !182
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 16, !dbg !182
  store i64 %r.nat44, ptr %field48, align 8, !dbg !182
  %self49 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !183
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !183
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 17, !dbg !183
  %sym_depth53 = load i64, ptr %field52, align 8, !dbg !183
  %i54 = load i64, ptr %i, align 8, !dbg !183
  %a.ptr55 = inttoptr i64 %sym_depth53 to ptr, !dbg !183
  %call56 = call ptr @list_remove_at_u64(ptr %a.ptr55, i64 %i54), !dbg !183
  %r.nat57 = ptrtoint ptr %call56 to i64, !dbg !183
  %self58 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !183
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !183
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 17, !dbg !183
  store i64 %r.nat57, ptr %field61, align 8, !dbg !183
  %self62 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !184
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !184
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 18, !dbg !184
  %sym_types = load i64, ptr %field65, align 8, !dbg !184
  %i66 = load i64, ptr %i, align 8, !dbg !184
  %a.ptr67 = inttoptr i64 %sym_types to ptr, !dbg !184
  %call68 = call ptr @list_remove_at_str(ptr %a.ptr67, i64 %i66), !dbg !184
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !184
  %self70 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6471 = ptrtoint ptr %self70 to i64, !dbg !184
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !184
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 18, !dbg !184
  store i64 %r.nat69, ptr %field73, align 8, !dbg !184
  %self74 = load ptr, ptr %self, align 8, !dbg !185
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !185
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !185
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 19, !dbg !185
  %sym_list_elem_types = load i64, ptr %field77, align 8, !dbg !185
  %i78 = load i64, ptr %i, align 8, !dbg !185
  %a.ptr79 = inttoptr i64 %sym_list_elem_types to ptr, !dbg !185
  %call80 = call ptr @list_remove_at_str(ptr %a.ptr79, i64 %i78), !dbg !185
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !185
  %self82 = load ptr, ptr %self, align 8, !dbg !185
  %v.i6483 = ptrtoint ptr %self82 to i64, !dbg !185
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !185
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 19, !dbg !185
  store i64 %r.nat81, ptr %field85, align 8, !dbg !185
  br label %merge, !dbg !185

else:                                             ; preds = %while.body
  br label %merge, !dbg !185

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat81, %then ], [ 0, %else ], !dbg !185
  br label %while.cond, !dbg !185
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @list_remove_at_str(ptr, i64)

declare ptr @list_remove_at_u64(ptr, i64)

declare ptr @list_remove_at_bool(ptr, i64)

define void @CodegenCtx.push_loop(ptr %0, i64 %1, i64 %2) !dbg !186 {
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !179
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !179
  %break_bb2 = load i64, ptr %break_bb, align 8, !dbg !179
  %call = call i64 @List.push(i64 %loop_break_bbs, i64 %break_bb2), !dbg !179
  %self3 = load ptr, ptr %self, align 8, !dbg !179
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !179
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !179
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 40, !dbg !179
  %loop_cont_bbs = load i64, ptr %field6, align 8, !dbg !179
  %cont_bb7 = load i64, ptr %cont_bb, align 8, !dbg !179
  %call8 = call i64 @List.push(i64 %loop_cont_bbs, i64 %cont_bb7), !dbg !179
  ret void, !dbg !179
}

declare i64 @List.push(i64, i64)

define void @CodegenCtx.pop_loop(ptr %0) !dbg !187 {
entry:
  %self = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %self, align 8, !dbg !179
  %self1 = load ptr, ptr %self, align 8, !dbg !190
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !190
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !190
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !190
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !190
  %n = alloca i64, align 8, !dbg !190
  store i64 %call, ptr %n, align 8, !dbg !190
    #dbg_declare(ptr %n, !189, !DIExpression(), !191)
  %gt = icmp sgt i64 %call, 0, !dbg !190
  %gt.i64 = zext i1 %gt to i64, !dbg !190
  %cond = trunc i64 %gt.i64 to i1, !dbg !190
  br i1 %cond, label %then, label %else, !dbg !190

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !192
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !192
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !192
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 39, !dbg !192
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !192
  %sub = sub i64 %call, 1, !dbg !192
  %a.ptr = inttoptr i64 %loop_break_bbs6 to ptr, !dbg !192
  %call7 = call ptr @list_remove_at_u64(ptr %a.ptr, i64 %sub), !dbg !192
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !192
  %self8 = load ptr, ptr %self, align 8, !dbg !192
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !192
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !192
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 39, !dbg !192
  store i64 %r.nat, ptr %field11, align 8, !dbg !192
  %self12 = load ptr, ptr %self, align 8, !dbg !193
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !193
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !193
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 40, !dbg !193
  %loop_cont_bbs = load i64, ptr %field15, align 8, !dbg !193
  %sub16 = sub i64 %call, 1, !dbg !193
  %a.ptr17 = inttoptr i64 %loop_cont_bbs to ptr, !dbg !193
  %call18 = call ptr @list_remove_at_u64(ptr %a.ptr17, i64 %sub16), !dbg !193
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !193
  %self20 = load ptr, ptr %self, align 8, !dbg !193
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !193
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !193
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 40, !dbg !193
  store i64 %r.nat19, ptr %field23, align 8, !dbg !193
  br label %merge, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat19, %then ], [ 0, %else ], !dbg !193
  ret void, !dbg !193
}

define i64 @CodegenCtx.loop_break_bb(ptr %0) !dbg !194 {
entry:
  %self = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %self, align 8, !dbg !193
  %self1 = load ptr, ptr %self, align 8, !dbg !197
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !197
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !197
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !197
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !197
  %call = call i64 @List.len(i64 %loop_break_bbs), !dbg !197
  %n = alloca i64, align 8, !dbg !197
  store i64 %call, ptr %n, align 8, !dbg !197
    #dbg_declare(ptr %n, !196, !DIExpression(), !198)
  %eq = icmp eq i64 %call, 0, !dbg !197
  %eq.i64 = zext i1 %eq to i64, !dbg !197
  %cond = trunc i64 %eq.i64 to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

then:                                             ; preds = %entry
  ret i64 0, !dbg !199

else:                                             ; preds = %entry
  br label %merge, !dbg !199

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !200
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !200
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !200
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 39, !dbg !200
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !200
  %sub = sub i64 %call, 1, !dbg !200
  %idx = call i64 @List.__index(i64 %loop_break_bbs6, i64 %sub), !dbg !200
  ret i64 %idx, !dbg !200
}

define i64 @CodegenCtx.loop_cont_bb(ptr %0) !dbg !201 {
entry:
  %self = alloca ptr, align 8, !dbg !200
  store ptr %0, ptr %self, align 8, !dbg !200
  %self1 = load ptr, ptr %self, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !204
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 40, !dbg !204
  %loop_cont_bbs = load i64, ptr %field, align 8, !dbg !204
  %call = call i64 @List.len(i64 %loop_cont_bbs), !dbg !204
  %n = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %n, align 8, !dbg !204
    #dbg_declare(ptr %n, !203, !DIExpression(), !205)
  %eq = icmp eq i64 %call, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret i64 0, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !207
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !207
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !207
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 40, !dbg !207
  %loop_cont_bbs6 = load i64, ptr %field5, align 8, !dbg !207
  %sub = sub i64 %call, 1, !dbg !207
  %idx = call i64 @List.__index(i64 %loop_cont_bbs6, i64 %sub), !dbg !207
  ret i64 %idx, !dbg !207
}

define void @CodegenCtx.define_sym(ptr %0, ptr %1, i64 %2, i1 %3) !dbg !208 {
entry:
  %self = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %self, align 8, !dbg !207
  %name = alloca ptr, align 8, !dbg !207
  store ptr %1, ptr %name, align 8, !dbg !207
  %val = alloca i64, align 8, !dbg !207
  store i64 %2, ptr %val, align 8, !dbg !207
  %is_alloca = alloca i64, align 8, !dbg !207
  %p.nat = zext i1 %3 to i64, !dbg !207
  store i64 %p.nat, ptr %is_alloca, align 8, !dbg !207
  %self1 = load ptr, ptr %self, align 8, !dbg !207
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !207
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !207
  %sym_names = load i64, ptr %field, align 8, !dbg !207
  %name2 = load ptr, ptr %name, align 8, !dbg !207
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !207
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !207
  %self4 = load ptr, ptr %self, align 8, !dbg !207
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !207
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !207
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !207
  %sym_values = load i64, ptr %field7, align 8, !dbg !207
  %val8 = load i64, ptr %val, align 8, !dbg !207
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !207
  %self10 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !207
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !207
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !207
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !207
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !207
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !207
  %self16 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !207
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !207
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !207
  %sym_depth = load i64, ptr %field19, align 8, !dbg !207
  %self20 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !207
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !207
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 20, !dbg !207
  %scope_depth = load i64, ptr %field23, align 8, !dbg !207
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !207
  %self25 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !207
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !207
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !207
  %sym_types = load i64, ptr %field28, align 8, !dbg !207
  %call29 = call i64 @List.push(i64 %sym_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !207
  %self30 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !207
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !207
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 19, !dbg !207
  %sym_list_elem_types = load i64, ptr %field33, align 8, !dbg !207
  %call34 = call i64 @List.push(i64 %sym_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !207
  ret void, !dbg !207
}

define void @CodegenCtx.define_sym_typed(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) !dbg !209 {
entry:
  %self = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %self, align 8, !dbg !207
  %name = alloca ptr, align 8, !dbg !207
  store ptr %1, ptr %name, align 8, !dbg !207
  %val = alloca i64, align 8, !dbg !207
  store i64 %2, ptr %val, align 8, !dbg !207
  %is_alloca = alloca i64, align 8, !dbg !207
  %p.nat = zext i1 %3 to i64, !dbg !207
  store i64 %p.nat, ptr %is_alloca, align 8, !dbg !207
  %type_name = alloca ptr, align 8, !dbg !207
  store ptr %4, ptr %type_name, align 8, !dbg !207
  %self1 = load ptr, ptr %self, align 8, !dbg !207
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !207
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !207
  %sym_names = load i64, ptr %field, align 8, !dbg !207
  %name2 = load ptr, ptr %name, align 8, !dbg !207
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !207
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !207
  %self4 = load ptr, ptr %self, align 8, !dbg !207
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !207
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !207
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !207
  %sym_values = load i64, ptr %field7, align 8, !dbg !207
  %val8 = load i64, ptr %val, align 8, !dbg !207
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !207
  %self10 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !207
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !207
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !207
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !207
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !207
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !207
  %self16 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !207
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !207
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !207
  %sym_depth = load i64, ptr %field19, align 8, !dbg !207
  %self20 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !207
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !207
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 20, !dbg !207
  %scope_depth = load i64, ptr %field23, align 8, !dbg !207
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !207
  %self25 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !207
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !207
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !207
  %sym_types = load i64, ptr %field28, align 8, !dbg !207
  %type_name29 = load ptr, ptr %type_name, align 8, !dbg !207
  %v.i6430 = ptrtoint ptr %type_name29 to i64, !dbg !207
  %call31 = call i64 @List.push(i64 %sym_types, i64 %v.i6430), !dbg !207
  %self32 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !207
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !207
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 19, !dbg !207
  %sym_list_elem_types = load i64, ptr %field35, align 8, !dbg !207
  %call36 = call i64 @List.push(i64 %sym_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !207
  ret void, !dbg !207
}

define i64 @CodegenCtx.lookup_sym(ptr %0, ptr %1) !dbg !210 {
entry:
  %self = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %self, align 8, !dbg !207
  %name = alloca ptr, align 8, !dbg !207
  store ptr %1, ptr %name, align 8, !dbg !207
  %i = alloca i64, align 8, !dbg !213
  %self1 = load ptr, ptr %self, align 8, !dbg !213
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !213
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !213
  %sym_names = load i64, ptr %field, align 8, !dbg !213
  %call = call i64 @List.len(i64 %sym_names), !dbg !213
  store i64 %call, ptr %i, align 8, !dbg !213
    #dbg_declare(ptr %i, !212, !DIExpression(), !214)
  br label %while.cond, !dbg !215

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !215
  %gt = icmp sgt i64 %i2, 0, !dbg !215
  %gt.i64 = zext i1 %gt to i64, !dbg !215
  %cond = trunc i64 %gt.i64 to i1, !dbg !215
  br i1 %cond, label %while.body, label %while.end, !dbg !215

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !216
  %sub = sub i64 %i3, 1, !dbg !216
  store i64 %sub, ptr %i, align 8, !dbg !216
  %self4 = load ptr, ptr %self, align 8, !dbg !216
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !216
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !216
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !216
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !216
  %i9 = load i64, ptr %i, align 8, !dbg !216
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !216
  %name10 = load ptr, ptr %name, align 8, !dbg !216
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !216
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !216
  %cond12 = trunc i64 %streq to i1, !dbg !216
  br i1 %cond12, label %then, label %else, !dbg !216

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !217

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !218
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !218
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !218
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 15, !dbg !218
  %sym_values = load i64, ptr %field16, align 8, !dbg !218
  %i17 = load i64, ptr %i, align 8, !dbg !218
  %idx18 = call i64 @List.__index(i64 %sym_values, i64 %i17), !dbg !218
  ret i64 %idx18, !dbg !218

else:                                             ; preds = %while.body
  br label %merge, !dbg !218

merge:                                            ; preds = %else
  br label %while.cond, !dbg !218
}

define i1 @CodegenCtx.sym_needs_load(ptr %0, ptr %1) !dbg !219 {
entry:
  %self = alloca ptr, align 8, !dbg !217
  store ptr %0, ptr %self, align 8, !dbg !217
  %name = alloca ptr, align 8, !dbg !217
  store ptr %1, ptr %name, align 8, !dbg !217
  %i = alloca i64, align 8, !dbg !222
  %self1 = load ptr, ptr %self, align 8, !dbg !222
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !222
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !222
  %sym_names = load i64, ptr %field, align 8, !dbg !222
  %call = call i64 @List.len(i64 %sym_names), !dbg !222
  store i64 %call, ptr %i, align 8, !dbg !222
    #dbg_declare(ptr %i, !221, !DIExpression(), !223)
  br label %while.cond, !dbg !224

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !224
  %gt = icmp sgt i64 %i2, 0, !dbg !224
  %gt.i64 = zext i1 %gt to i64, !dbg !224
  %cond = trunc i64 %gt.i64 to i1, !dbg !224
  br i1 %cond, label %while.body, label %while.end, !dbg !224

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !225
  %sub = sub i64 %i3, 1, !dbg !225
  store i64 %sub, ptr %i, align 8, !dbg !225
  %self4 = load ptr, ptr %self, align 8, !dbg !225
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !225
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !225
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !225
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !225
  %i9 = load i64, ptr %i, align 8, !dbg !225
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !225
  %name10 = load ptr, ptr %name, align 8, !dbg !225
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !225
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !225
  %cond12 = trunc i64 %streq to i1, !dbg !225
  br i1 %cond12, label %then, label %else, !dbg !225

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !226

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !227
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !227
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !227
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 16, !dbg !227
  %sym_is_alloca = load i64, ptr %field16, align 8, !dbg !227
  %i17 = load i64, ptr %i, align 8, !dbg !227
  %idx18 = call i64 @List.__index(i64 %sym_is_alloca, i64 %i17), !dbg !227
  %r.i1 = trunc i64 %idx18 to i1, !dbg !227
  ret i1 %r.i1, !dbg !227

else:                                             ; preds = %while.body
  br label %merge, !dbg !227

merge:                                            ; preds = %else
  br label %while.cond, !dbg !227
}

define ptr @CodegenCtx.lookup_sym_type(ptr %0, ptr %1) !dbg !228 {
entry:
  %self = alloca ptr, align 8, !dbg !226
  store ptr %0, ptr %self, align 8, !dbg !226
  %name = alloca ptr, align 8, !dbg !226
  store ptr %1, ptr %name, align 8, !dbg !226
  %i = alloca i64, align 8, !dbg !231
  %self1 = load ptr, ptr %self, align 8, !dbg !231
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !231
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !231
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !231
  %sym_names = load i64, ptr %field, align 8, !dbg !231
  %call = call i64 @List.len(i64 %sym_names), !dbg !231
  store i64 %call, ptr %i, align 8, !dbg !231
    #dbg_declare(ptr %i, !230, !DIExpression(), !232)
  br label %while.cond, !dbg !233

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !233
  %gt = icmp sgt i64 %i2, 0, !dbg !233
  %gt.i64 = zext i1 %gt to i64, !dbg !233
  %cond = trunc i64 %gt.i64 to i1, !dbg !233
  br i1 %cond, label %while.body, label %while.end, !dbg !233

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !234
  %sub = sub i64 %i3, 1, !dbg !234
  store i64 %sub, ptr %i, align 8, !dbg !234
  %self4 = load ptr, ptr %self, align 8, !dbg !234
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !234
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !234
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !234
  %sym_names8 = load i64, ptr %field7, align 8, !dbg !234
  %i9 = load i64, ptr %i, align 8, !dbg !234
  %idx = call i64 @List.__index(i64 %sym_names8, i64 %i9), !dbg !234
  %name10 = load ptr, ptr %name, align 8, !dbg !234
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !234
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !234
  %cond12 = trunc i64 %streq to i1, !dbg !234
  br i1 %cond12, label %then, label %else, !dbg !234

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !235

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !236
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !236
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !236
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 18, !dbg !236
  %sym_types = load i64, ptr %field16, align 8, !dbg !236
  %i17 = load i64, ptr %i, align 8, !dbg !236
  %idx18 = call i64 @List.__index(i64 %sym_types, i64 %i17), !dbg !236
  %ret.ptr = inttoptr i64 %idx18 to ptr, !dbg !236
  ret ptr %ret.ptr, !dbg !236

else:                                             ; preds = %while.body
  br label %merge, !dbg !236

merge:                                            ; preds = %else
  br label %while.cond, !dbg !236
}

define void @CodegenCtx.register_fn_ret_type(ptr %0, ptr %1, ptr %2) !dbg !237 {
entry:
  %self = alloca ptr, align 8, !dbg !235
  store ptr %0, ptr %self, align 8, !dbg !235
  %name = alloca ptr, align 8, !dbg !235
  store ptr %1, ptr %name, align 8, !dbg !235
  %ret_type = alloca ptr, align 8, !dbg !235
  store ptr %2, ptr %ret_type, align 8, !dbg !235
  %self1 = load ptr, ptr %self, align 8, !dbg !235
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !235
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !235
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !235
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !235
  %name2 = load ptr, ptr %name, align 8, !dbg !235
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !235
  %call = call i64 @List.push(i64 %fn_ret_names, i64 %v.i643), !dbg !235
  %self4 = load ptr, ptr %self, align 8, !dbg !235
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !235
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !235
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 42, !dbg !235
  %fn_ret_types = load i64, ptr %field7, align 8, !dbg !235
  %ret_type8 = load ptr, ptr %ret_type, align 8, !dbg !235
  %v.i649 = ptrtoint ptr %ret_type8 to i64, !dbg !235
  %call10 = call i64 @List.push(i64 %fn_ret_types, i64 %v.i649), !dbg !235
  %self11 = load ptr, ptr %self, align 8, !dbg !235
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !235
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !235
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 43, !dbg !235
  %fn_ret_list_elem_types = load i64, ptr %field14, align 8, !dbg !235
  %call15 = call i64 @List.push(i64 %fn_ret_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !235
  ret void, !dbg !235
}

define ptr @CodegenCtx.lookup_fn_ret_type(ptr %0, ptr %1) !dbg !238 {
entry:
  %self = alloca ptr, align 8, !dbg !235
  store ptr %0, ptr %self, align 8, !dbg !235
  %name = alloca ptr, align 8, !dbg !235
  store ptr %1, ptr %name, align 8, !dbg !235
  %i = alloca i64, align 8, !dbg !241
  %self1 = load ptr, ptr %self, align 8, !dbg !241
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !241
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !241
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !241
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !241
  %call = call i64 @List.len(i64 %fn_ret_names), !dbg !241
  store i64 %call, ptr %i, align 8, !dbg !241
    #dbg_declare(ptr %i, !240, !DIExpression(), !242)
  br label %while.cond, !dbg !243

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !243
  %gt = icmp sgt i64 %i2, 0, !dbg !243
  %gt.i64 = zext i1 %gt to i64, !dbg !243
  %cond = trunc i64 %gt.i64 to i1, !dbg !243
  br i1 %cond, label %while.body, label %while.end, !dbg !243

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !244
  %sub = sub i64 %i3, 1, !dbg !244
  store i64 %sub, ptr %i, align 8, !dbg !244
  %self4 = load ptr, ptr %self, align 8, !dbg !244
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !244
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !244
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 41, !dbg !244
  %fn_ret_names8 = load i64, ptr %field7, align 8, !dbg !244
  %i9 = load i64, ptr %i, align 8, !dbg !244
  %idx = call i64 @List.__index(i64 %fn_ret_names8, i64 %i9), !dbg !244
  %name10 = load ptr, ptr %name, align 8, !dbg !244
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !244
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !244
  %cond12 = trunc i64 %streq to i1, !dbg !244
  br i1 %cond12, label %then, label %else, !dbg !244

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !245

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !246
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !246
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !246
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 42, !dbg !246
  %fn_ret_types = load i64, ptr %field16, align 8, !dbg !246
  %i17 = load i64, ptr %i, align 8, !dbg !246
  %idx18 = call i64 @List.__index(i64 %fn_ret_types, i64 %i17), !dbg !246
  %ret.ptr = inttoptr i64 %idx18 to ptr, !dbg !246
  ret ptr %ret.ptr, !dbg !246

else:                                             ; preds = %while.body
  br label %merge, !dbg !246

merge:                                            ; preds = %else
  br label %while.cond, !dbg !246
}

define void @CodegenCtx.register_trait_method(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !247 {
entry:
  %self = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %self, align 8, !dbg !245
  %trait_name = alloca ptr, align 8, !dbg !245
  store ptr %1, ptr %trait_name, align 8, !dbg !245
  %method_name = alloca ptr, align 8, !dbg !245
  store ptr %2, ptr %method_name, align 8, !dbg !245
  %param_count = alloca i64, align 8, !dbg !245
  store i64 %3, ptr %param_count, align 8, !dbg !245
  %self1 = load ptr, ptr %self, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !245
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !245
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !245
  %trait_type_names = load i64, ptr %field, align 8, !dbg !245
  %trait_name2 = load ptr, ptr %trait_name, align 8, !dbg !245
  %v.i643 = ptrtoint ptr %trait_name2 to i64, !dbg !245
  %call = call i64 @List.push(i64 %trait_type_names, i64 %v.i643), !dbg !245
  %self4 = load ptr, ptr %self, align 8, !dbg !245
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !245
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !245
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 47, !dbg !245
  %trait_method_names = load i64, ptr %field7, align 8, !dbg !245
  %method_name8 = load ptr, ptr %method_name, align 8, !dbg !245
  %v.i649 = ptrtoint ptr %method_name8 to i64, !dbg !245
  %call10 = call i64 @List.push(i64 %trait_method_names, i64 %v.i649), !dbg !245
  %self11 = load ptr, ptr %self, align 8, !dbg !245
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !245
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !245
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 48, !dbg !245
  %trait_method_counts = load i64, ptr %field14, align 8, !dbg !245
  %param_count15 = load i64, ptr %param_count, align 8, !dbg !245
  %call16 = call i64 @List.push(i64 %trait_method_counts, i64 %param_count15), !dbg !245
  ret void, !dbg !245
}

define i64 @CodegenCtx.lookup_trait_method_count(ptr %0, ptr %1) !dbg !248 {
entry:
  %self = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %self, align 8, !dbg !245
  %trait_name = alloca ptr, align 8, !dbg !245
  store ptr %1, ptr %trait_name, align 8, !dbg !245
  %count = alloca i64, align 8, !dbg !252
  store i64 0, ptr %count, align 8, !dbg !252
    #dbg_declare(ptr %count, !250, !DIExpression(), !253)
  %i = alloca i64, align 8, !dbg !254
  %self1 = load ptr, ptr %self, align 8, !dbg !254
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !254
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !254
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !254
  %trait_type_names = load i64, ptr %field, align 8, !dbg !254
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !254
  store i64 %call, ptr %i, align 8, !dbg !254
    #dbg_declare(ptr %i, !251, !DIExpression(), !255)
  br label %while.cond, !dbg !256

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !256
  %gt = icmp sgt i64 %i2, 0, !dbg !256
  %gt.i64 = zext i1 %gt to i64, !dbg !256
  %cond = trunc i64 %gt.i64 to i1, !dbg !256
  br i1 %cond, label %while.body, label %while.end, !dbg !256

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !257
  %sub = sub i64 %i3, 1, !dbg !257
  store i64 %sub, ptr %i, align 8, !dbg !257
  %self4 = load ptr, ptr %self, align 8, !dbg !257
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !257
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !257
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 46, !dbg !257
  %trait_type_names8 = load i64, ptr %field7, align 8, !dbg !257
  %i9 = load i64, ptr %i, align 8, !dbg !257
  %idx = call i64 @List.__index(i64 %trait_type_names8, i64 %i9), !dbg !257
  %trait_name10 = load ptr, ptr %trait_name, align 8, !dbg !257
  %v.i6411 = ptrtoint ptr %trait_name10 to i64, !dbg !257
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !257
  %cond12 = trunc i64 %streq to i1, !dbg !257
  br i1 %cond12, label %then, label %else, !dbg !257

while.end:                                        ; preds = %while.cond
  %count14 = load i64, ptr %count, align 8, !dbg !258
  ret i64 %count14, !dbg !258

then:                                             ; preds = %while.body
  %count13 = load i64, ptr %count, align 8, !dbg !259
  %add = add i64 %count13, 1, !dbg !259
  store i64 %add, ptr %count, align 8, !dbg !259
  br label %merge, !dbg !259

else:                                             ; preds = %while.body
  br label %merge, !dbg !259

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !259
  br label %while.cond, !dbg !259
}

define i1 @CodegenCtx.has_trait_method(ptr %0, ptr %1, ptr %2) !dbg !260 {
entry:
  %self = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %self, align 8, !dbg !258
  %trait_name = alloca ptr, align 8, !dbg !258
  store ptr %1, ptr %trait_name, align 8, !dbg !258
  %method_name = alloca ptr, align 8, !dbg !258
  store ptr %2, ptr %method_name, align 8, !dbg !258
  %i = alloca i64, align 8, !dbg !263
  %self1 = load ptr, ptr %self, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !263
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !263
  %trait_type_names = load i64, ptr %field, align 8, !dbg !263
  %call = call i64 @List.len(i64 %trait_type_names), !dbg !263
  store i64 %call, ptr %i, align 8, !dbg !263
    #dbg_declare(ptr %i, !262, !DIExpression(), !264)
  br label %while.cond, !dbg !265

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !265
  %gt = icmp sgt i64 %i2, 0, !dbg !265
  %gt.i64 = zext i1 %gt to i64, !dbg !265
  %cond = trunc i64 %gt.i64 to i1, !dbg !265
  br i1 %cond, label %while.body, label %while.end, !dbg !265

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !266
  %sub = sub i64 %i3, 1, !dbg !266
  store i64 %sub, ptr %i, align 8, !dbg !266
  %self4 = load ptr, ptr %self, align 8, !dbg !266
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !266
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !266
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 46, !dbg !266
  %trait_type_names8 = load i64, ptr %field7, align 8, !dbg !266
  %i9 = load i64, ptr %i, align 8, !dbg !266
  %idx = call i64 @List.__index(i64 %trait_type_names8, i64 %i9), !dbg !266
  %trait_name10 = load ptr, ptr %trait_name, align 8, !dbg !266
  %v.i6411 = ptrtoint ptr %trait_name10 to i64, !dbg !266
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !266
  %and.l = trunc i64 %streq to i1, !dbg !266
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !266

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !267

and.rhs:                                          ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !266
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !266
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !266
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 47, !dbg !266
  %trait_method_names = load i64, ptr %field15, align 8, !dbg !266
  %i16 = load i64, ptr %i, align 8, !dbg !266
  %idx17 = call i64 @List.__index(i64 %trait_method_names, i64 %i16), !dbg !266
  %method_name18 = load ptr, ptr %method_name, align 8, !dbg !266
  %v.i6419 = ptrtoint ptr %method_name18 to i64, !dbg !266
  %streq20 = call i64 @str_eq(i64 %idx17, i64 %v.i6419), !dbg !266
  %and.r = trunc i64 %streq20 to i1, !dbg !266
  br label %and.merge, !dbg !266

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq20, %and.rhs ], !dbg !266
  %cond21 = trunc i64 %and to i1, !dbg !266
  br i1 %cond21, label %then, label %else, !dbg !266

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !268

else:                                             ; preds = %and.merge
  br label %merge, !dbg !268

merge:                                            ; preds = %else
  br label %while.cond, !dbg !268
}

define void @CodegenCtx.push_defer(ptr %0, i64 %1, i64 %2, i64 %3, i1 %4) !dbg !269 {
entry:
  %self = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %self, align 8, !dbg !267
  %fn_val = alloca i64, align 8, !dbg !267
  store i64 %1, ptr %fn_val, align 8, !dbg !267
  %arg_alloca = alloca i64, align 8, !dbg !267
  store i64 %2, ptr %arg_alloca, align 8, !dbg !267
  %arg_count = alloca i64, align 8, !dbg !267
  store i64 %3, ptr %arg_count, align 8, !dbg !267
  %is_errdefer = alloca i64, align 8, !dbg !267
  %p.nat = zext i1 %4 to i64, !dbg !267
  store i64 %p.nat, ptr %is_errdefer, align 8, !dbg !267
  %self1 = load ptr, ptr %self, align 8, !dbg !267
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !267
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 49, !dbg !267
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !267
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !267
  %call = call i64 @List.push(i64 %defer_fn_values, i64 %fn_val2), !dbg !267
  %self3 = load ptr, ptr %self, align 8, !dbg !267
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !267
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !267
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 50, !dbg !267
  %defer_arg_allocas = load i64, ptr %field6, align 8, !dbg !267
  %arg_alloca7 = load i64, ptr %arg_alloca, align 8, !dbg !267
  %call8 = call i64 @List.push(i64 %defer_arg_allocas, i64 %arg_alloca7), !dbg !267
  %self9 = load ptr, ptr %self, align 8, !dbg !267
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !267
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !267
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 51, !dbg !267
  %defer_arg_counts = load i64, ptr %field12, align 8, !dbg !267
  %arg_count13 = load i64, ptr %arg_count, align 8, !dbg !267
  %call14 = call i64 @List.push(i64 %defer_arg_counts, i64 %arg_count13), !dbg !267
  %self15 = load ptr, ptr %self, align 8, !dbg !267
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !267
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !267
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 52, !dbg !267
  %defer_is_errdefer = load i64, ptr %field18, align 8, !dbg !267
  %is_errdefer19 = load i64, ptr %is_errdefer, align 8, !dbg !267
  %call20 = call i64 @List.push(i64 %defer_is_errdefer, i64 %is_errdefer19), !dbg !267
  ret void, !dbg !267
}

define void @CodegenCtx.clear_defers(ptr %0) !dbg !270 {
entry:
  %self = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %self, align 8, !dbg !267
  %call = call i64 @List.new(), !dbg !271
  %self1 = load ptr, ptr %self, align 8, !dbg !271
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !271
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !271
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 49, !dbg !271
  store i64 %call, ptr %field, align 8, !dbg !271
  %call2 = call i64 @List.new(), !dbg !272
  %self3 = load ptr, ptr %self, align 8, !dbg !272
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !272
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !272
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 50, !dbg !272
  store i64 %call2, ptr %field6, align 8, !dbg !272
  %call7 = call i64 @List.new(), !dbg !273
  %self8 = load ptr, ptr %self, align 8, !dbg !273
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !273
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !273
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 51, !dbg !273
  store i64 %call7, ptr %field11, align 8, !dbg !273
  %call12 = call i64 @List.new(), !dbg !274
  %self13 = load ptr, ptr %self, align 8, !dbg !274
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !274
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !274
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 52, !dbg !274
  store i64 %call12, ptr %field16, align 8, !dbg !274
  ret void, !dbg !274
}

define i64 @CodegenCtx.resolve_type_name(ptr %0, ptr %1) !dbg !275 {
entry:
  %self = alloca ptr, align 8, !dbg !274
  store ptr %0, ptr %self, align 8, !dbg !274
  %name = alloca ptr, align 8, !dbg !274
  store ptr %1, ptr %name, align 8, !dbg !274
  %name1 = load ptr, ptr %name, align 8, !dbg !274
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !274
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !274
  %cond = trunc i64 %streq to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !276
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !276
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !276
  %ty_void = load i64, ptr %field, align 8, !dbg !276
  ret i64 %ty_void, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !276
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !276
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !276
  %cond7 = trunc i64 %streq6 to i1, !dbg !276
  br i1 %cond7, label %then8, label %else9, !dbg !276

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !277
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !277
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !277
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !277
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !277
  ret i64 %ty_i1, !dbg !277

else9:                                            ; preds = %merge
  br label %merge10, !dbg !277

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !277
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !277
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !277
  %cond18 = trunc i64 %streq17 to i1, !dbg !277
  br i1 %cond18, label %then19, label %else20, !dbg !277

then19:                                           ; preds = %merge10
  %self22 = load ptr, ptr %self, align 8, !dbg !278
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !278
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !278
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 7, !dbg !278
  %ty_i8 = load i64, ptr %field25, align 8, !dbg !278
  ret i64 %ty_i8, !dbg !278

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !278

merge21:                                          ; preds = %else20
  %name26 = load ptr, ptr %name, align 8, !dbg !278
  %v.i6427 = ptrtoint ptr %name26 to i64, !dbg !278
  %streq28 = call i64 @str_eq(i64 %v.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !278
  %cond29 = trunc i64 %streq28 to i1, !dbg !278
  br i1 %cond29, label %then30, label %else31, !dbg !278

then30:                                           ; preds = %merge21
  %self33 = load ptr, ptr %self, align 8, !dbg !279
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !279
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !279
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 7, !dbg !279
  %ty_i837 = load i64, ptr %field36, align 8, !dbg !279
  ret i64 %ty_i837, !dbg !279

else31:                                           ; preds = %merge21
  br label %merge32, !dbg !279

merge32:                                          ; preds = %else31
  %name38 = load ptr, ptr %name, align 8, !dbg !279
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !279
  %streq40 = call i64 @str_eq(i64 %v.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !279
  %cond41 = trunc i64 %streq40 to i1, !dbg !279
  br i1 %cond41, label %then42, label %else43, !dbg !279

then42:                                           ; preds = %merge32
  %self45 = load ptr, ptr %self, align 8, !dbg !280
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !280
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !280
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 8, !dbg !280
  %ty_i16 = load i64, ptr %field48, align 8, !dbg !280
  ret i64 %ty_i16, !dbg !280

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !280

merge44:                                          ; preds = %else43
  %name49 = load ptr, ptr %name, align 8, !dbg !280
  %v.i6450 = ptrtoint ptr %name49 to i64, !dbg !280
  %streq51 = call i64 @str_eq(i64 %v.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !280
  %cond52 = trunc i64 %streq51 to i1, !dbg !280
  br i1 %cond52, label %then53, label %else54, !dbg !280

then53:                                           ; preds = %merge44
  %self56 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !281
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !281
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 8, !dbg !281
  %ty_i1660 = load i64, ptr %field59, align 8, !dbg !281
  ret i64 %ty_i1660, !dbg !281

else54:                                           ; preds = %merge44
  br label %merge55, !dbg !281

merge55:                                          ; preds = %else54
  %name61 = load ptr, ptr %name, align 8, !dbg !281
  %v.i6462 = ptrtoint ptr %name61 to i64, !dbg !281
  %streq63 = call i64 @str_eq(i64 %v.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !281
  %cond64 = trunc i64 %streq63 to i1, !dbg !281
  br i1 %cond64, label %then65, label %else66, !dbg !281

then65:                                           ; preds = %merge55
  %self68 = load ptr, ptr %self, align 8, !dbg !282
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !282
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !282
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !282
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !282
  ret i64 %ty_i32, !dbg !282

else66:                                           ; preds = %merge55
  br label %merge67, !dbg !282

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !282
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !282
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !282
  %cond75 = trunc i64 %streq74 to i1, !dbg !282
  br i1 %cond75, label %then76, label %else77, !dbg !282

then76:                                           ; preds = %merge67
  %self79 = load ptr, ptr %self, align 8, !dbg !283
  %v.i6480 = ptrtoint ptr %self79 to i64, !dbg !283
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !283
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 9, !dbg !283
  %ty_i3283 = load i64, ptr %field82, align 8, !dbg !283
  ret i64 %ty_i3283, !dbg !283

else77:                                           ; preds = %merge67
  br label %merge78, !dbg !283

merge78:                                          ; preds = %else77
  %name84 = load ptr, ptr %name, align 8, !dbg !283
  %v.i6485 = ptrtoint ptr %name84 to i64, !dbg !283
  %streq86 = call i64 @str_eq(i64 %v.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !283
  %cond87 = trunc i64 %streq86 to i1, !dbg !283
  br i1 %cond87, label %then88, label %else89, !dbg !283

then88:                                           ; preds = %merge78
  %self91 = load ptr, ptr %self, align 8, !dbg !284
  %v.i6492 = ptrtoint ptr %self91 to i64, !dbg !284
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !284
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 10, !dbg !284
  %ty_i64 = load i64, ptr %field94, align 8, !dbg !284
  ret i64 %ty_i64, !dbg !284

else89:                                           ; preds = %merge78
  br label %merge90, !dbg !284

merge90:                                          ; preds = %else89
  %name95 = load ptr, ptr %name, align 8, !dbg !284
  %v.i6496 = ptrtoint ptr %name95 to i64, !dbg !284
  %streq97 = call i64 @str_eq(i64 %v.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !284
  %cond98 = trunc i64 %streq97 to i1, !dbg !284
  br i1 %cond98, label %then99, label %else100, !dbg !284

then99:                                           ; preds = %merge90
  %self102 = load ptr, ptr %self, align 8, !dbg !285
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !285
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !285
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 10, !dbg !285
  %ty_i64106 = load i64, ptr %field105, align 8, !dbg !285
  ret i64 %ty_i64106, !dbg !285

else100:                                          ; preds = %merge90
  br label %merge101, !dbg !285

merge101:                                         ; preds = %else100
  %name107 = load ptr, ptr %name, align 8, !dbg !285
  %v.i64108 = ptrtoint ptr %name107 to i64, !dbg !285
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !285
  %cond110 = trunc i64 %streq109 to i1, !dbg !285
  br i1 %cond110, label %then111, label %else112, !dbg !285

then111:                                          ; preds = %merge101
  %self114 = load ptr, ptr %self, align 8, !dbg !286
  %v.i64115 = ptrtoint ptr %self114 to i64, !dbg !286
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !286
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 11, !dbg !286
  %ty_f32 = load i64, ptr %field117, align 8, !dbg !286
  ret i64 %ty_f32, !dbg !286

else112:                                          ; preds = %merge101
  br label %merge113, !dbg !286

merge113:                                         ; preds = %else112
  %name118 = load ptr, ptr %name, align 8, !dbg !286
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !286
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !286
  %cond121 = trunc i64 %streq120 to i1, !dbg !286
  br i1 %cond121, label %then122, label %else123, !dbg !286

then122:                                          ; preds = %merge113
  %self125 = load ptr, ptr %self, align 8, !dbg !287
  %v.i64126 = ptrtoint ptr %self125 to i64, !dbg !287
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !287
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 12, !dbg !287
  %ty_f64 = load i64, ptr %field128, align 8, !dbg !287
  ret i64 %ty_f64, !dbg !287

else123:                                          ; preds = %merge113
  br label %merge124, !dbg !287

merge124:                                         ; preds = %else123
  %name129 = load ptr, ptr %name, align 8, !dbg !287
  %v.i64130 = ptrtoint ptr %name129 to i64, !dbg !287
  %streq131 = call i64 @str_eq(i64 %v.i64130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !287
  %cond132 = trunc i64 %streq131 to i1, !dbg !287
  br i1 %cond132, label %then133, label %else134, !dbg !287

then133:                                          ; preds = %merge124
  %self136 = load ptr, ptr %self, align 8, !dbg !288
  %v.i64137 = ptrtoint ptr %self136 to i64, !dbg !288
  %a.ptr = inttoptr i64 %v.i64137 to ptr, !dbg !288
  %call = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr), !dbg !288
  ret i64 %call, !dbg !288

else134:                                          ; preds = %merge124
  br label %merge135, !dbg !288

merge135:                                         ; preds = %else134
  %name138 = load ptr, ptr %name, align 8, !dbg !288
  %v.i64139 = ptrtoint ptr %name138 to i64, !dbg !288
  %streq140 = call i64 @str_eq(i64 %v.i64139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !288
  %cond141 = trunc i64 %streq140 to i1, !dbg !288
  br i1 %cond141, label %then142, label %else143, !dbg !288

then142:                                          ; preds = %merge135
  %self145 = load ptr, ptr %self, align 8, !dbg !289
  %v.i64146 = ptrtoint ptr %self145 to i64, !dbg !289
  %s.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !289
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 7, !dbg !289
  %ty_i8149 = load i64, ptr %field148, align 8, !dbg !289
  ret i64 %ty_i8149, !dbg !289

else143:                                          ; preds = %merge135
  br label %merge144, !dbg !289

merge144:                                         ; preds = %else143
  %self150 = load ptr, ptr %self, align 8, !dbg !290
  %v.i64151 = ptrtoint ptr %self150 to i64, !dbg !290
  %a.ptr152 = inttoptr i64 %v.i64151 to ptr, !dbg !290
  %call153 = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr152), !dbg !290
  ret i64 %call153, !dbg !290
}

define i64 @CodegenCtx.resolve_type_expr(ptr %0, ptr %1) !dbg !291 {
entry:
  %self = alloca ptr, align 8, !dbg !290
  store ptr %0, ptr %self, align 8, !dbg !290
  %te = alloca ptr, align 8, !dbg !290
  store ptr %1, ptr %te, align 8, !dbg !290
  %te1 = load ptr, ptr %te, align 8, !dbg !290
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !290
  %match.res = alloca i64, align 8, !dbg !290
  store i64 0, ptr %match.res, align 8, !dbg !290
  %is.null = icmp eq i64 %v.i64, 0, !dbg !290
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !290

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !290
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !290
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !290
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !290
  br label %tag.done, !dbg !290

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !290
  br label %tag.done, !dbg !290

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !290
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !290
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !290
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !290
  %ctag = zext i8 %ctag.i8 to i64, !dbg !290
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !290
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !290

match.end:                                        ; preds = %match.next83
  %match.val = load i64, ptr %match.res, align 8, !dbg !292
  %self101 = load ptr, ptr %self, align 8, !dbg !293
  %v.i64102 = ptrtoint ptr %self101 to i64, !dbg !293
  %a.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !293
  %call104 = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr103), !dbg !293
  ret i64 %call104, !dbg !293

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !290
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !290
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !290
  %self2 = load ptr, ptr %self, align 8, !dbg !294
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !294
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !294
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !294
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !294
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !294
  %call = call i64 @CodegenCtx.resolve_type_name(ptr %a.ptr, ptr %a.ptr4), !dbg !294
  ret i64 %call, !dbg !294

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @TypeExpr.Ref(), !dbg !294
  %ctag.ptr7 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !294
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !294
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !294
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !294
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !294

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !294
  %pay.ptr13 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr212, i32 0, i32 1, !dbg !294
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !294
  %self15 = load ptr, ptr %self, align 8, !dbg !295
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !295
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !295
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !295
  %ty_ptr = load i64, ptr %field, align 8, !dbg !295
  ret i64 %ty_ptr, !dbg !295

match.next11:                                     ; preds = %match.next
  %ctor.ptr18 = call ptr @TypeExpr.RawPtr(), !dbg !295
  %ctag.ptr19 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr18, i32 0, i32 0, !dbg !295
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !295
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !295
  %match.cmp22 = icmp eq i64 %tag, %ctag21, !dbg !295
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !295

match.arm17:                                      ; preds = %match.next11
  %subj.ptr224 = inttoptr i64 %v.i64 to ptr, !dbg !295
  %pay.ptr25 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr224, i32 0, i32 1, !dbg !295
  %payload26 = load i64, ptr %pay.ptr25, align 8, !dbg !295
  %self27 = load ptr, ptr %self, align 8, !dbg !296
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !296
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !296
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !296
  %ty_ptr31 = load i64, ptr %field30, align 8, !dbg !296
  ret i64 %ty_ptr31, !dbg !296

match.next23:                                     ; preds = %match.next11
  %ctor.ptr33 = call ptr @TypeExpr.Slice(), !dbg !296
  %ctag.ptr34 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !296
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !296
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !296
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !296
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !296

match.arm32:                                      ; preds = %match.next23
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr40 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr239, i32 0, i32 1, !dbg !296
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !296
  %self42 = load ptr, ptr %self, align 8, !dbg !297
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !297
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !297
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 13, !dbg !297
  %ty_ptr46 = load i64, ptr %field45, align 8, !dbg !297
  ret i64 %ty_ptr46, !dbg !297

match.next38:                                     ; preds = %match.next23
  %ctor.ptr48 = call ptr @TypeExpr.Array(), !dbg !297
  %ctag.ptr49 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr48, i32 0, i32 0, !dbg !297
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !297
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !297
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !297
  br i1 %match.cmp52, label %match.arm47, label %match.next53, !dbg !297

match.arm47:                                      ; preds = %match.next38
  %subj.ptr254 = inttoptr i64 %v.i64 to ptr, !dbg !297
  %pay.ptr55 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr254, i32 0, i32 1, !dbg !297
  %payload56 = load i64, ptr %pay.ptr55, align 8, !dbg !297
  %self57 = load ptr, ptr %self, align 8, !dbg !298
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !298
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !298
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 13, !dbg !298
  %ty_ptr61 = load i64, ptr %field60, align 8, !dbg !298
  ret i64 %ty_ptr61, !dbg !298

match.next53:                                     ; preds = %match.next38
  %ctor.ptr63 = call ptr @TypeExpr.Func(), !dbg !298
  %ctag.ptr64 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !298
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !298
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !298
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !298
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !298

match.arm62:                                      ; preds = %match.next53
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !298
  %pay.ptr70 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr269, i32 0, i32 1, !dbg !298
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !298
  %self72 = load ptr, ptr %self, align 8, !dbg !299
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !299
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !299
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 13, !dbg !299
  %ty_ptr76 = load i64, ptr %field75, align 8, !dbg !299
  ret i64 %ty_ptr76, !dbg !299

match.next68:                                     ; preds = %match.next53
  %ctor.ptr78 = call ptr @TypeExpr.Generic(), !dbg !299
  %ctag.ptr79 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr78, i32 0, i32 0, !dbg !299
  %ctag.i880 = load i8, ptr %ctag.ptr79, align 1, !dbg !299
  %ctag81 = zext i8 %ctag.i880 to i64, !dbg !299
  %match.cmp82 = icmp eq i64 %tag, %ctag81, !dbg !299
  br i1 %match.cmp82, label %match.arm77, label %match.next83, !dbg !299

match.arm77:                                      ; preds = %match.next68
  %subj.ptr284 = inttoptr i64 %v.i64 to ptr, !dbg !299
  %pay.ptr85 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr284, i32 0, i32 1, !dbg !299
  %payload86 = load i64, ptr %pay.ptr85, align 8, !dbg !299
  %self87 = load ptr, ptr %self, align 8, !dbg !300
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !300
  %a.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !300
  %call90 = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr89), !dbg !300
  ret i64 %call90, !dbg !300

match.next83:                                     ; preds = %match.next68
  %ctor.ptr92 = call ptr @TypeExpr.Infer(), !dbg !300
  %ctag.ptr93 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr92, i32 0, i32 0, !dbg !300
  %ctag.i894 = load i8, ptr %ctag.ptr93, align 1, !dbg !300
  %ctag95 = zext i8 %ctag.i894 to i64, !dbg !300
  %match.cmp96 = icmp eq i64 %tag, %ctag95, !dbg !300
  br i1 %match.cmp96, label %match.arm91, label %match.end, !dbg !300

match.arm91:                                      ; preds = %match.next83
  %self97 = load ptr, ptr %self, align 8, !dbg !292
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !292
  %a.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !292
  %call100 = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr99), !dbg !292
  ret i64 %call100, !dbg !292
}

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare ptr @TypeExpr.Ref(i64)

declare i64 @TypeExpr.RawPtr()

declare ptr @TypeExpr.Slice(i64)

declare ptr @TypeExpr.Array(i64)

declare ptr @TypeExpr.Func(i64)

declare ptr @TypeExpr.Generic(i64)

declare i64 @TypeExpr.Infer()

define void @CodegenCtx.error(ptr %0, ptr %1) !dbg !301 {
entry:
  %self = alloca ptr, align 8, !dbg !293
  store ptr %0, ptr %self, align 8, !dbg !293
  %msg = alloca ptr, align 8, !dbg !293
  store ptr %1, ptr %msg, align 8, !dbg !293
  %msg1 = load ptr, ptr %msg, align 8, !dbg !293
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %msg1), !dbg !293
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !293
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !293
  call void @eprintln(ptr %a.ptr), !dbg !293
  %self2 = load ptr, ptr %self, align 8, !dbg !302
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !302
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !302
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !302
  %errors = load i64, ptr %field, align 8, !dbg !302
  %add = add i64 %errors, 1, !dbg !302
  %self3 = load ptr, ptr %self, align 8, !dbg !302
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !302
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !302
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 38, !dbg !302
  store i64 %add, ptr %field6, align 8, !dbg !302
  ret void, !dbg !302
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @CodegenCtx.register_enum_tag(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !303 {
entry:
  %self = alloca ptr, align 8, !dbg !302
  store ptr %0, ptr %self, align 8, !dbg !302
  %type_name = alloca ptr, align 8, !dbg !302
  store ptr %1, ptr %type_name, align 8, !dbg !302
  %variant_name = alloca ptr, align 8, !dbg !302
  store ptr %2, ptr %variant_name, align 8, !dbg !302
  %tag = alloca i64, align 8, !dbg !302
  store i64 %3, ptr %tag, align 8, !dbg !302
  %payload_type = alloca ptr, align 8, !dbg !302
  store ptr %4, ptr %payload_type, align 8, !dbg !302
  %self1 = load ptr, ptr %self, align 8, !dbg !302
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !302
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !302
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !302
  %enum_type_names = load i64, ptr %field, align 8, !dbg !302
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !302
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !302
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !302
  %self4 = load ptr, ptr %self, align 8, !dbg !302
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !302
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !302
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 23, !dbg !302
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !302
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !302
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !302
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !302
  %self11 = load ptr, ptr %self, align 8, !dbg !302
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !302
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !302
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 24, !dbg !302
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !302
  %tag15 = load i64, ptr %tag, align 8, !dbg !302
  %call16 = call i64 @List.push(i64 %enum_tag_values, i64 %tag15), !dbg !302
  %self17 = load ptr, ptr %self, align 8, !dbg !302
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !302
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !302
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 25, !dbg !302
  %enum_payload_types = load i64, ptr %field20, align 8, !dbg !302
  %payload_type21 = load ptr, ptr %payload_type, align 8, !dbg !302
  %v.i6422 = ptrtoint ptr %payload_type21 to i64, !dbg !302
  %call23 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6422), !dbg !302
  ret void, !dbg !302
}

define void @CodegenCtx.register_enum_payload(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !304 {
entry:
  %self = alloca ptr, align 8, !dbg !302
  store ptr %0, ptr %self, align 8, !dbg !302
  %type_name = alloca ptr, align 8, !dbg !302
  store ptr %1, ptr %type_name, align 8, !dbg !302
  %variant_name = alloca ptr, align 8, !dbg !302
  store ptr %2, ptr %variant_name, align 8, !dbg !302
  %payload_type = alloca ptr, align 8, !dbg !302
  store ptr %3, ptr %payload_type, align 8, !dbg !302
  %self1 = load ptr, ptr %self, align 8, !dbg !302
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !302
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !302
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22, !dbg !302
  %enum_type_names = load i64, ptr %field, align 8, !dbg !302
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !302
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !302
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !302
  %self4 = load ptr, ptr %self, align 8, !dbg !302
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !302
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !302
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 23, !dbg !302
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !302
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !302
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !302
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !302
  %self11 = load ptr, ptr %self, align 8, !dbg !302
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !302
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !302
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 24, !dbg !302
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !302
  %call15 = call i64 @List.push(i64 %enum_tag_values, i64 -1), !dbg !302
  %self16 = load ptr, ptr %self, align 8, !dbg !302
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !302
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !302
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 25, !dbg !302
  %enum_payload_types = load i64, ptr %field19, align 8, !dbg !302
  %payload_type20 = load ptr, ptr %payload_type, align 8, !dbg !302
  %v.i6421 = ptrtoint ptr %payload_type20 to i64, !dbg !302
  %call22 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6421), !dbg !302
  ret void, !dbg !302
}

define i64 @CodegenCtx.lookup_enum_tag(ptr %0, ptr %1, ptr %2) !dbg !305 {
entry:
  %self = alloca ptr, align 8, !dbg !302
  store ptr %0, ptr %self, align 8, !dbg !302
  %type_name = alloca ptr, align 8, !dbg !302
  store ptr %1, ptr %type_name, align 8, !dbg !302
  %variant_name = alloca ptr, align 8, !dbg !302
  store ptr %2, ptr %variant_name, align 8, !dbg !302
  %i = alloca i64, align 8, !dbg !308
  %self1 = load ptr, ptr %self, align 8, !dbg !308
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !308
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !308
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !308
  %enum_tag_values = load i64, ptr %field, align 8, !dbg !308
  %call = call i64 @List.len(i64 %enum_tag_values), !dbg !308
  store i64 %call, ptr %i, align 8, !dbg !308
    #dbg_declare(ptr %i, !307, !DIExpression(), !309)
  br label %while.cond, !dbg !310

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !310
  %gt = icmp sgt i64 %i2, 0, !dbg !310
  %gt.i64 = zext i1 %gt to i64, !dbg !310
  %cond = trunc i64 %gt.i64 to i1, !dbg !310
  br i1 %cond, label %while.body, label %while.end, !dbg !310

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !311
  %sub = sub i64 %i3, 1, !dbg !311
  store i64 %sub, ptr %i, align 8, !dbg !311
  %self4 = load ptr, ptr %self, align 8, !dbg !311
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !311
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !311
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !311
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !311
  %i8 = load i64, ptr %i, align 8, !dbg !311
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !311
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !311
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !311
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !311
  %and.l = trunc i64 %streq to i1, !dbg !311
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !311

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !312

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !311
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !311
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !311
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !311
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !311
  %i15 = load i64, ptr %i, align 8, !dbg !311
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !311
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !311
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !311
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !311
  %and.r = trunc i64 %streq19 to i1, !dbg !311
  br label %and.merge, !dbg !311

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !311
  %cond20 = trunc i64 %and to i1, !dbg !311
  br i1 %cond20, label %then, label %else, !dbg !311

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !313
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !313
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !313
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 24, !dbg !313
  %enum_tag_values25 = load i64, ptr %field24, align 8, !dbg !313
  %i26 = load i64, ptr %i, align 8, !dbg !313
  %idx27 = call i64 @List.__index(i64 %enum_tag_values25, i64 %i26), !dbg !313
  ret i64 %idx27, !dbg !313

else:                                             ; preds = %and.merge
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  br label %while.cond, !dbg !313
}

define ptr @CodegenCtx.lookup_enum_payload_type(ptr %0, ptr %1, ptr %2) !dbg !314 {
entry:
  %self = alloca ptr, align 8, !dbg !312
  store ptr %0, ptr %self, align 8, !dbg !312
  %type_name = alloca ptr, align 8, !dbg !312
  store ptr %1, ptr %type_name, align 8, !dbg !312
  %variant_name = alloca ptr, align 8, !dbg !312
  store ptr %2, ptr %variant_name, align 8, !dbg !312
  %i = alloca i64, align 8, !dbg !317
  %self1 = load ptr, ptr %self, align 8, !dbg !317
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !317
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !317
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !317
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !317
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !317
  store i64 %call, ptr %i, align 8, !dbg !317
    #dbg_declare(ptr %i, !316, !DIExpression(), !318)
  br label %while.cond, !dbg !319

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !319
  %gt = icmp sgt i64 %i2, 0, !dbg !319
  %gt.i64 = zext i1 %gt to i64, !dbg !319
  %cond = trunc i64 %gt.i64 to i1, !dbg !319
  br i1 %cond, label %while.body, label %while.end, !dbg !319

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !320
  %sub = sub i64 %i3, 1, !dbg !320
  store i64 %sub, ptr %i, align 8, !dbg !320
  %self4 = load ptr, ptr %self, align 8, !dbg !320
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !320
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !320
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !320
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !320
  %i8 = load i64, ptr %i, align 8, !dbg !320
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !320
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !320
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !320
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !320
  %and.l = trunc i64 %streq to i1, !dbg !320
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !320

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !321

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !320
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !320
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !320
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !320
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !320
  %i15 = load i64, ptr %i, align 8, !dbg !320
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !320
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !320
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !320
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !320
  %and.r = trunc i64 %streq19 to i1, !dbg !320
  br label %and.merge, !dbg !320

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !320
  %cond20 = trunc i64 %and to i1, !dbg !320
  br i1 %cond20, label %then, label %else, !dbg !320

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !322
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !322
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !322
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 25, !dbg !322
  %enum_payload_types25 = load i64, ptr %field24, align 8, !dbg !322
  %i26 = load i64, ptr %i, align 8, !dbg !322
  %idx27 = call i64 @List.__index(i64 %enum_payload_types25, i64 %i26), !dbg !322
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !322
  ret ptr %ret.ptr, !dbg !322

else:                                             ; preds = %and.merge
  br label %merge, !dbg !322

merge:                                            ; preds = %else
  br label %while.cond, !dbg !322
}

define void @CodegenCtx.register_struct_field(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !323 {
entry:
  %self = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %self, align 8, !dbg !321
  %type_name = alloca ptr, align 8, !dbg !321
  store ptr %1, ptr %type_name, align 8, !dbg !321
  %field_name = alloca ptr, align 8, !dbg !321
  store ptr %2, ptr %field_name, align 8, !dbg !321
  %index = alloca i64, align 8, !dbg !321
  store i64 %3, ptr %index, align 8, !dbg !321
  %field_type = alloca ptr, align 8, !dbg !321
  store ptr %4, ptr %field_type, align 8, !dbg !321
  %self1 = load ptr, ptr %self, align 8, !dbg !321
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !321
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !321
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26, !dbg !321
  %struct_type_names = load i64, ptr %field, align 8, !dbg !321
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !321
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !321
  %call = call i64 @List.push(i64 %struct_type_names, i64 %v.i643), !dbg !321
  %self4 = load ptr, ptr %self, align 8, !dbg !321
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !321
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !321
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 27, !dbg !321
  %struct_field_names = load i64, ptr %field7, align 8, !dbg !321
  %field_name8 = load ptr, ptr %field_name, align 8, !dbg !321
  %v.i649 = ptrtoint ptr %field_name8 to i64, !dbg !321
  %call10 = call i64 @List.push(i64 %struct_field_names, i64 %v.i649), !dbg !321
  %self11 = load ptr, ptr %self, align 8, !dbg !321
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !321
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !321
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 28, !dbg !321
  %struct_field_indices = load i64, ptr %field14, align 8, !dbg !321
  %index15 = load i64, ptr %index, align 8, !dbg !321
  %call16 = call i64 @List.push(i64 %struct_field_indices, i64 %index15), !dbg !321
  %self17 = load ptr, ptr %self, align 8, !dbg !321
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !321
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !321
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 29, !dbg !321
  %struct_field_types = load i64, ptr %field20, align 8, !dbg !321
  %field_type21 = load ptr, ptr %field_type, align 8, !dbg !321
  %v.i6422 = ptrtoint ptr %field_type21 to i64, !dbg !321
  %call23 = call i64 @List.push(i64 %struct_field_types, i64 %v.i6422), !dbg !321
  %self24 = load ptr, ptr %self, align 8, !dbg !321
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !321
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !321
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 30, !dbg !321
  %struct_field_list_elem_types = load i64, ptr %field27, align 8, !dbg !321
  %call28 = call i64 @List.push(i64 %struct_field_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !321
  ret void, !dbg !321
}

define void @CodegenCtx.register_struct_count(ptr %0, ptr %1, i64 %2) !dbg !324 {
entry:
  %self = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %self, align 8, !dbg !321
  %type_name = alloca ptr, align 8, !dbg !321
  store ptr %1, ptr %type_name, align 8, !dbg !321
  %count = alloca i64, align 8, !dbg !321
  store i64 %2, ptr %count, align 8, !dbg !321
  %self1 = load ptr, ptr %self, align 8, !dbg !321
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !321
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !321
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31, !dbg !321
  %struct_count_names = load i64, ptr %field, align 8, !dbg !321
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !321
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !321
  %call = call i64 @List.push(i64 %struct_count_names, i64 %v.i643), !dbg !321
  %self4 = load ptr, ptr %self, align 8, !dbg !321
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !321
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !321
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 32, !dbg !321
  %struct_count_values = load i64, ptr %field7, align 8, !dbg !321
  %count8 = load i64, ptr %count, align 8, !dbg !321
  %call9 = call i64 @List.push(i64 %struct_count_values, i64 %count8), !dbg !321
  ret void, !dbg !321
}

define i64 @CodegenCtx.lookup_struct_field_index(ptr %0, ptr %1, ptr %2) !dbg !325 {
entry:
  %self = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %self, align 8, !dbg !321
  %type_name = alloca ptr, align 8, !dbg !321
  store ptr %1, ptr %type_name, align 8, !dbg !321
  %field_name = alloca ptr, align 8, !dbg !321
  store ptr %2, ptr %field_name, align 8, !dbg !321
  %i = alloca i64, align 8, !dbg !328
  %self1 = load ptr, ptr %self, align 8, !dbg !328
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !328
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !328
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !328
  %struct_field_indices = load i64, ptr %field, align 8, !dbg !328
  %call = call i64 @List.len(i64 %struct_field_indices), !dbg !328
  store i64 %call, ptr %i, align 8, !dbg !328
    #dbg_declare(ptr %i, !327, !DIExpression(), !329)
  br label %while.cond, !dbg !330

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !330
  %gt = icmp sgt i64 %i2, 0, !dbg !330
  %gt.i64 = zext i1 %gt to i64, !dbg !330
  %cond = trunc i64 %gt.i64 to i1, !dbg !330
  br i1 %cond, label %while.body, label %while.end, !dbg !330

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !331
  %sub = sub i64 %i3, 1, !dbg !331
  store i64 %sub, ptr %i, align 8, !dbg !331
  %self4 = load ptr, ptr %self, align 8, !dbg !331
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !331
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !331
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 26, !dbg !331
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !331
  %i8 = load i64, ptr %i, align 8, !dbg !331
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !331
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !331
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !331
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !331
  %and.l = trunc i64 %streq to i1, !dbg !331
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !331

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !332

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !331
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !331
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !331
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 27, !dbg !331
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !331
  %i15 = load i64, ptr %i, align 8, !dbg !331
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !331
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !331
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !331
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !331
  %and.r = trunc i64 %streq19 to i1, !dbg !331
  br label %and.merge, !dbg !331

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !331
  %cond20 = trunc i64 %and to i1, !dbg !331
  br i1 %cond20, label %then, label %else, !dbg !331

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !333
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !333
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !333
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 28, !dbg !333
  %struct_field_indices25 = load i64, ptr %field24, align 8, !dbg !333
  %i26 = load i64, ptr %i, align 8, !dbg !333
  %idx27 = call i64 @List.__index(i64 %struct_field_indices25, i64 %i26), !dbg !333
  ret i64 %idx27, !dbg !333

else:                                             ; preds = %and.merge
  br label %merge, !dbg !333

merge:                                            ; preds = %else
  br label %while.cond, !dbg !333
}

define ptr @CodegenCtx.lookup_struct_field_type(ptr %0, ptr %1, ptr %2) !dbg !334 {
entry:
  %self = alloca ptr, align 8, !dbg !332
  store ptr %0, ptr %self, align 8, !dbg !332
  %type_name = alloca ptr, align 8, !dbg !332
  store ptr %1, ptr %type_name, align 8, !dbg !332
  %field_name = alloca ptr, align 8, !dbg !332
  store ptr %2, ptr %field_name, align 8, !dbg !332
  %i = alloca i64, align 8, !dbg !337
  %self1 = load ptr, ptr %self, align 8, !dbg !337
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !337
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !337
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !337
  %struct_field_types = load i64, ptr %field, align 8, !dbg !337
  %call = call i64 @List.len(i64 %struct_field_types), !dbg !337
  store i64 %call, ptr %i, align 8, !dbg !337
    #dbg_declare(ptr %i, !336, !DIExpression(), !338)
  br label %while.cond, !dbg !339

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !339
  %gt = icmp sgt i64 %i2, 0, !dbg !339
  %gt.i64 = zext i1 %gt to i64, !dbg !339
  %cond = trunc i64 %gt.i64 to i1, !dbg !339
  br i1 %cond, label %while.body, label %while.end, !dbg !339

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !340
  %sub = sub i64 %i3, 1, !dbg !340
  store i64 %sub, ptr %i, align 8, !dbg !340
  %self4 = load ptr, ptr %self, align 8, !dbg !340
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !340
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !340
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 26, !dbg !340
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !340
  %i8 = load i64, ptr %i, align 8, !dbg !340
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !340
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !340
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !340
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !340
  %and.l = trunc i64 %streq to i1, !dbg !340
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !340

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !341

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !340
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !340
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !340
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 27, !dbg !340
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !340
  %i15 = load i64, ptr %i, align 8, !dbg !340
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !340
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !340
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !340
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !340
  %and.r = trunc i64 %streq19 to i1, !dbg !340
  br label %and.merge, !dbg !340

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !340
  %cond20 = trunc i64 %and to i1, !dbg !340
  br i1 %cond20, label %then, label %else, !dbg !340

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !342
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !342
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !342
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 29, !dbg !342
  %struct_field_types25 = load i64, ptr %field24, align 8, !dbg !342
  %i26 = load i64, ptr %i, align 8, !dbg !342
  %idx27 = call i64 @List.__index(i64 %struct_field_types25, i64 %i26), !dbg !342
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !342
  ret ptr %ret.ptr, !dbg !342

else:                                             ; preds = %and.merge
  br label %merge, !dbg !342

merge:                                            ; preds = %else
  br label %while.cond, !dbg !342
}

define i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %0, ptr %1) !dbg !343 {
entry:
  %self = alloca ptr, align 8, !dbg !341
  store ptr %0, ptr %self, align 8, !dbg !341
  %name = alloca ptr, align 8, !dbg !341
  store ptr %1, ptr %name, align 8, !dbg !341
  %name1 = load ptr, ptr %name, align 8, !dbg !341
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !341
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !341
  %cond = trunc i64 %streq to i1, !dbg !341
  br i1 %cond, label %then, label %else, !dbg !341

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !344
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !344
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !344
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !344
  %ty_void = load i64, ptr %field, align 8, !dbg !344
  ret i64 %ty_void, !dbg !344

else:                                             ; preds = %entry
  br label %merge, !dbg !344

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !344
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !344
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !344
  %cond7 = trunc i64 %streq6 to i1, !dbg !344
  br i1 %cond7, label %then8, label %else9, !dbg !344

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !345
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !345
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !345
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !345
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !345
  ret i64 %ty_i1, !dbg !345

else9:                                            ; preds = %merge
  br label %merge10, !dbg !345

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !345
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !345
  %or.l = trunc i64 %streq17 to i1, !dbg !345
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !345

or.rhs:                                           ; preds = %merge10
  %name18 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !345
  %streq20 = call i64 @str_eq(i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !345
  br label %or.merge, !dbg !345

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %streq20, %or.rhs ], !dbg !345
  %or.l21 = trunc i64 %or to i1, !dbg !345
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !345

or.rhs22:                                         ; preds = %or.merge
  %name24 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6425 = ptrtoint ptr %name24 to i64, !dbg !345
  %streq26 = call i64 @str_eq(i64 %v.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !345
  br label %or.merge23, !dbg !345

or.merge23:                                       ; preds = %or.rhs22, %or.merge
  %or27 = phi i64 [ 1, %or.merge ], [ %streq26, %or.rhs22 ], !dbg !345
  %cond28 = trunc i64 %or27 to i1, !dbg !345
  br i1 %cond28, label %then29, label %else30, !dbg !345

then29:                                           ; preds = %or.merge23
  %self32 = load ptr, ptr %self, align 8, !dbg !346
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !346
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !346
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 7, !dbg !346
  %ty_i8 = load i64, ptr %field35, align 8, !dbg !346
  ret i64 %ty_i8, !dbg !346

else30:                                           ; preds = %or.merge23
  br label %merge31, !dbg !346

merge31:                                          ; preds = %else30
  %name36 = load ptr, ptr %name, align 8, !dbg !346
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !346
  %streq38 = call i64 @str_eq(i64 %v.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !346
  %or.l39 = trunc i64 %streq38 to i1, !dbg !346
  br i1 %or.l39, label %or.merge41, label %or.rhs40, !dbg !346

or.rhs40:                                         ; preds = %merge31
  %name42 = load ptr, ptr %name, align 8, !dbg !346
  %v.i6443 = ptrtoint ptr %name42 to i64, !dbg !346
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !346
  br label %or.merge41, !dbg !346

or.merge41:                                       ; preds = %or.rhs40, %merge31
  %or45 = phi i64 [ 1, %merge31 ], [ %streq44, %or.rhs40 ], !dbg !346
  %cond46 = trunc i64 %or45 to i1, !dbg !346
  br i1 %cond46, label %then47, label %else48, !dbg !346

then47:                                           ; preds = %or.merge41
  %self50 = load ptr, ptr %self, align 8, !dbg !347
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !347
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !347
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 8, !dbg !347
  %ty_i16 = load i64, ptr %field53, align 8, !dbg !347
  ret i64 %ty_i16, !dbg !347

else48:                                           ; preds = %or.merge41
  br label %merge49, !dbg !347

merge49:                                          ; preds = %else48
  %name54 = load ptr, ptr %name, align 8, !dbg !347
  %v.i6455 = ptrtoint ptr %name54 to i64, !dbg !347
  %streq56 = call i64 @str_eq(i64 %v.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !347
  %or.l57 = trunc i64 %streq56 to i1, !dbg !347
  br i1 %or.l57, label %or.merge59, label %or.rhs58, !dbg !347

or.rhs58:                                         ; preds = %merge49
  %name60 = load ptr, ptr %name, align 8, !dbg !347
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !347
  %streq62 = call i64 @str_eq(i64 %v.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !347
  br label %or.merge59, !dbg !347

or.merge59:                                       ; preds = %or.rhs58, %merge49
  %or63 = phi i64 [ 1, %merge49 ], [ %streq62, %or.rhs58 ], !dbg !347
  %cond64 = trunc i64 %or63 to i1, !dbg !347
  br i1 %cond64, label %then65, label %else66, !dbg !347

then65:                                           ; preds = %or.merge59
  %self68 = load ptr, ptr %self, align 8, !dbg !348
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !348
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !348
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !348
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !348
  ret i64 %ty_i32, !dbg !348

else66:                                           ; preds = %or.merge59
  br label %merge67, !dbg !348

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !348
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !348
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !348
  %or.l75 = trunc i64 %streq74 to i1, !dbg !348
  br i1 %or.l75, label %or.merge77, label %or.rhs76, !dbg !348

or.rhs76:                                         ; preds = %merge67
  %name78 = load ptr, ptr %name, align 8, !dbg !348
  %v.i6479 = ptrtoint ptr %name78 to i64, !dbg !348
  %streq80 = call i64 @str_eq(i64 %v.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !348
  br label %or.merge77, !dbg !348

or.merge77:                                       ; preds = %or.rhs76, %merge67
  %or81 = phi i64 [ 1, %merge67 ], [ %streq80, %or.rhs76 ], !dbg !348
  %cond82 = trunc i64 %or81 to i1, !dbg !348
  br i1 %cond82, label %then83, label %else84, !dbg !348

then83:                                           ; preds = %or.merge77
  %self86 = load ptr, ptr %self, align 8, !dbg !349
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !349
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !349
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 10, !dbg !349
  %ty_i64 = load i64, ptr %field89, align 8, !dbg !349
  ret i64 %ty_i64, !dbg !349

else84:                                           ; preds = %or.merge77
  br label %merge85, !dbg !349

merge85:                                          ; preds = %else84
  %name90 = load ptr, ptr %name, align 8, !dbg !349
  %v.i6491 = ptrtoint ptr %name90 to i64, !dbg !349
  %streq92 = call i64 @str_eq(i64 %v.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !349
  %cond93 = trunc i64 %streq92 to i1, !dbg !349
  br i1 %cond93, label %then94, label %else95, !dbg !349

then94:                                           ; preds = %merge85
  %self97 = load ptr, ptr %self, align 8, !dbg !350
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !350
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !350
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 11, !dbg !350
  %ty_f32 = load i64, ptr %field100, align 8, !dbg !350
  ret i64 %ty_f32, !dbg !350

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !350

merge96:                                          ; preds = %else95
  %name101 = load ptr, ptr %name, align 8, !dbg !350
  %v.i64102 = ptrtoint ptr %name101 to i64, !dbg !350
  %streq103 = call i64 @str_eq(i64 %v.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !350
  %cond104 = trunc i64 %streq103 to i1, !dbg !350
  br i1 %cond104, label %then105, label %else106, !dbg !350

then105:                                          ; preds = %merge96
  %self108 = load ptr, ptr %self, align 8, !dbg !351
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !351
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !351
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 12, !dbg !351
  %ty_f64 = load i64, ptr %field111, align 8, !dbg !351
  ret i64 %ty_f64, !dbg !351

else106:                                          ; preds = %merge96
  br label %merge107, !dbg !351

merge107:                                         ; preds = %else106
  %name112 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64113 = ptrtoint ptr %name112 to i64, !dbg !351
  %streq114 = call i64 @str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !351
  %or.l115 = trunc i64 %streq114 to i1, !dbg !351
  br i1 %or.l115, label %or.merge117, label %or.rhs116, !dbg !351

or.rhs116:                                        ; preds = %merge107
  %name118 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !351
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !351
  br label %or.merge117, !dbg !351

or.merge117:                                      ; preds = %or.rhs116, %merge107
  %or121 = phi i64 [ 1, %merge107 ], [ %streq120, %or.rhs116 ], !dbg !351
  %or.l122 = trunc i64 %or121 to i1, !dbg !351
  br i1 %or.l122, label %or.merge124, label %or.rhs123, !dbg !351

or.rhs123:                                        ; preds = %or.merge117
  %name125 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64126 = ptrtoint ptr %name125 to i64, !dbg !351
  %streq127 = call i64 @str_eq(i64 %v.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !351
  br label %or.merge124, !dbg !351

or.merge124:                                      ; preds = %or.rhs123, %or.merge117
  %or128 = phi i64 [ 1, %or.merge117 ], [ %streq127, %or.rhs123 ], !dbg !351
  %cond129 = trunc i64 %or128 to i1, !dbg !351
  br i1 %cond129, label %then130, label %else131, !dbg !351

then130:                                          ; preds = %or.merge124
  %self133 = load ptr, ptr %self, align 8, !dbg !352
  %v.i64134 = ptrtoint ptr %self133 to i64, !dbg !352
  %s.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !352
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 13, !dbg !352
  %ty_ptr = load i64, ptr %field136, align 8, !dbg !352
  ret i64 %ty_ptr, !dbg !352

else131:                                          ; preds = %or.merge124
  br label %merge132, !dbg !352

merge132:                                         ; preds = %else131
  %name137 = load ptr, ptr %name, align 8, !dbg !352
  %v.i64138 = ptrtoint ptr %name137 to i64, !dbg !352
  %streq139 = call i64 @str_eq(i64 %v.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !352
  %or.l140 = trunc i64 %streq139 to i1, !dbg !352
  br i1 %or.l140, label %or.merge142, label %or.rhs141, !dbg !352

or.rhs141:                                        ; preds = %merge132
  %name143 = load ptr, ptr %name, align 8, !dbg !352
  %v.i64144 = ptrtoint ptr %name143 to i64, !dbg !352
  %streq145 = call i64 @str_eq(i64 %v.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !352
  br label %or.merge142, !dbg !352

or.merge142:                                      ; preds = %or.rhs141, %merge132
  %or146 = phi i64 [ 1, %merge132 ], [ %streq145, %or.rhs141 ], !dbg !352
  %cond147 = trunc i64 %or146 to i1, !dbg !352
  br i1 %cond147, label %then148, label %else149, !dbg !352

then148:                                          ; preds = %or.merge142
  %self151 = load ptr, ptr %self, align 8, !dbg !353
  %v.i64152 = ptrtoint ptr %self151 to i64, !dbg !353
  %s.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !353
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 13, !dbg !353
  %ty_ptr155 = load i64, ptr %field154, align 8, !dbg !353
  ret i64 %ty_ptr155, !dbg !353

else149:                                          ; preds = %or.merge142
  br label %merge150, !dbg !353

merge150:                                         ; preds = %else149
  %name156 = load ptr, ptr %name, align 8, !dbg !353
  %v.i64157 = ptrtoint ptr %name156 to i64, !dbg !353
  %a.ptr = inttoptr i64 %v.i64157 to ptr, !dbg !353
  %call = call i64 @strlen(ptr %a.ptr), !dbg !353
  %gt = icmp sgt i64 %call, 0, !dbg !353
  %gt.i64 = zext i1 %gt to i64, !dbg !353
  %cond158 = trunc i64 %gt.i64 to i1, !dbg !353
  br i1 %cond158, label %then159, label %else160, !dbg !353

then159:                                          ; preds = %merge150
  %name162 = load ptr, ptr %name, align 8, !dbg !353
  %v.i64163 = ptrtoint ptr %name162 to i64, !dbg !353
  %a.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !353
  %call165 = call i64 @byte_at(ptr %a.ptr164, i64 0), !dbg !353
  %eq = icmp eq i64 %call165, 38, !dbg !353
  %eq.i64 = zext i1 %eq to i64, !dbg !353
  %cond166 = trunc i64 %eq.i64 to i1, !dbg !353
  br i1 %cond166, label %then167, label %else168, !dbg !353

else160:                                          ; preds = %merge150
  br label %merge161, !dbg !354

merge161:                                         ; preds = %else160, %merge169
  %ifval = phi i64 [ 0, %merge169 ], [ 0, %else160 ], !dbg !354
  %self175 = load ptr, ptr %self, align 8, !dbg !354
  %v.i64176 = ptrtoint ptr %self175 to i64, !dbg !354
  %name177 = load ptr, ptr %name, align 8, !dbg !354
  %v.i64178 = ptrtoint ptr %name177 to i64, !dbg !354
  %a.ptr179 = inttoptr i64 %v.i64176 to ptr, !dbg !354
  %a.ptr180 = inttoptr i64 %v.i64178 to ptr, !dbg !354
  %call181 = call i64 @CodegenCtx.lookup_struct_field_count(ptr %a.ptr179, ptr %a.ptr180), !dbg !354
  %gt182 = icmp sgt i64 %call181, 0, !dbg !354
  %gt.i64183 = zext i1 %gt182 to i64, !dbg !354
  %cond184 = trunc i64 %gt.i64183 to i1, !dbg !354
  br i1 %cond184, label %then185, label %else186, !dbg !354

then167:                                          ; preds = %then159
  %self170 = load ptr, ptr %self, align 8, !dbg !354
  %v.i64171 = ptrtoint ptr %self170 to i64, !dbg !354
  %s.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !354
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 13, !dbg !354
  %ty_ptr174 = load i64, ptr %field173, align 8, !dbg !354
  ret i64 %ty_ptr174, !dbg !354

else168:                                          ; preds = %then159
  br label %merge169, !dbg !354

merge169:                                         ; preds = %else168
  br label %merge161, !dbg !354

then185:                                          ; preds = %merge161
  %self188 = load ptr, ptr %self, align 8, !dbg !355
  %v.i64189 = ptrtoint ptr %self188 to i64, !dbg !355
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !355
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 13, !dbg !355
  %ty_ptr192 = load i64, ptr %field191, align 8, !dbg !355
  ret i64 %ty_ptr192, !dbg !355

else186:                                          ; preds = %merge161
  br label %merge187, !dbg !355

merge187:                                         ; preds = %else186
  %self193 = load ptr, ptr %self, align 8, !dbg !355
  %v.i64194 = ptrtoint ptr %self193 to i64, !dbg !355
  %name195 = load ptr, ptr %name, align 8, !dbg !355
  %v.i64196 = ptrtoint ptr %name195 to i64, !dbg !355
  %a.ptr197 = inttoptr i64 %v.i64194 to ptr, !dbg !355
  %a.ptr198 = inttoptr i64 %v.i64196 to ptr, !dbg !355
  %call199 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr197, ptr %a.ptr198), !dbg !355
  %ne = icmp ne i64 %call199, 0, !dbg !355
  %ne.i64 = zext i1 %ne to i64, !dbg !355
  %cond200 = trunc i64 %ne.i64 to i1, !dbg !355
  br i1 %cond200, label %then201, label %else202, !dbg !355

then201:                                          ; preds = %merge187
  %self204 = load ptr, ptr %self, align 8, !dbg !356
  %v.i64205 = ptrtoint ptr %self204 to i64, !dbg !356
  %s.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !356
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 13, !dbg !356
  %ty_ptr208 = load i64, ptr %field207, align 8, !dbg !356
  ret i64 %ty_ptr208, !dbg !356

else202:                                          ; preds = %merge187
  br label %merge203, !dbg !356

merge203:                                         ; preds = %else202
  %self209 = load ptr, ptr %self, align 8, !dbg !357
  %v.i64210 = ptrtoint ptr %self209 to i64, !dbg !357
  %a.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !357
  %call212 = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr211), !dbg !357
  ret i64 %call212, !dbg !357
}

define i64 @CodegenCtx.lookup_struct_field_count(ptr %0, ptr %1) !dbg !358 {
entry:
  %self = alloca ptr, align 8, !dbg !361
  store ptr %0, ptr %self, align 8, !dbg !361
  %type_name = alloca ptr, align 8, !dbg !361
  store ptr %1, ptr %type_name, align 8, !dbg !361
  %i = alloca i64, align 8, !dbg !365
  %self1 = load ptr, ptr %self, align 8, !dbg !365
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !365
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !365
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !365
  %struct_count_values = load i64, ptr %field, align 8, !dbg !365
  %call = call i64 @List.len(i64 %struct_count_values), !dbg !365
  store i64 %call, ptr %i, align 8, !dbg !365
    #dbg_declare(ptr %i, !360, !DIExpression(), !366)
  br label %while.cond, !dbg !367

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !367
  %gt = icmp sgt i64 %i2, 0, !dbg !367
  %gt.i64 = zext i1 %gt to i64, !dbg !367
  %cond = trunc i64 %gt.i64 to i1, !dbg !367
  br i1 %cond, label %while.body, label %while.end, !dbg !367

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !368
  %sub = sub i64 %i3, 1, !dbg !368
  store i64 %sub, ptr %i, align 8, !dbg !368
  %self4 = load ptr, ptr %self, align 8, !dbg !368
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !368
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !368
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 31, !dbg !368
  %struct_count_names = load i64, ptr %field7, align 8, !dbg !368
  %i8 = load i64, ptr %i, align 8, !dbg !368
  %idx = call i64 @List.__index(i64 %struct_count_names, i64 %i8), !dbg !368
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !368
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !368
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !368
  %cond11 = trunc i64 %streq to i1, !dbg !368
  br i1 %cond11, label %then, label %else, !dbg !368

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !369

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !370
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !370
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !370
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 32, !dbg !370
  %struct_count_values16 = load i64, ptr %field15, align 8, !dbg !370
  %i17 = load i64, ptr %i, align 8, !dbg !370
  %idx18 = call i64 @List.__index(i64 %struct_count_values16, i64 %i17), !dbg !370
  ret i64 %idx18, !dbg !370

else:                                             ; preds = %while.body
  br label %merge, !dbg !370

merge:                                            ; preds = %else
  br label %while.cond, !dbg !370
}

define i64 @CodegenCtx.lookup_enum_llvm_type(ptr %0, ptr %1) !dbg !371 {
entry:
  %self = alloca ptr, align 8, !dbg !374
  store ptr %0, ptr %self, align 8, !dbg !374
  %name = alloca ptr, align 8, !dbg !374
  store ptr %1, ptr %name, align 8, !dbg !374
  %i = alloca i64, align 8, !dbg !378
  %self1 = load ptr, ptr %self, align 8, !dbg !378
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !378
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !378
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !378
  %enum_llvm_types = load i64, ptr %field, align 8, !dbg !378
  %call = call i64 @List.len(i64 %enum_llvm_types), !dbg !378
  store i64 %call, ptr %i, align 8, !dbg !378
    #dbg_declare(ptr %i, !373, !DIExpression(), !379)
  br label %while.cond, !dbg !380

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !380
  %gt = icmp sgt i64 %i2, 0, !dbg !380
  %gt.i64 = zext i1 %gt to i64, !dbg !380
  %cond = trunc i64 %gt.i64 to i1, !dbg !380
  br i1 %cond, label %while.body, label %while.end, !dbg !380

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !381
  %sub = sub i64 %i3, 1, !dbg !381
  store i64 %sub, ptr %i, align 8, !dbg !381
  %self4 = load ptr, ptr %self, align 8, !dbg !381
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !381
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !381
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 35, !dbg !381
  %enum_llvm_names = load i64, ptr %field7, align 8, !dbg !381
  %i8 = load i64, ptr %i, align 8, !dbg !381
  %idx = call i64 @List.__index(i64 %enum_llvm_names, i64 %i8), !dbg !381
  %name9 = load ptr, ptr %name, align 8, !dbg !381
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !381
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !381
  %cond11 = trunc i64 %streq to i1, !dbg !381
  br i1 %cond11, label %then, label %else, !dbg !381

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !382

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !383
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !383
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !383
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 36, !dbg !383
  %enum_llvm_types16 = load i64, ptr %field15, align 8, !dbg !383
  %i17 = load i64, ptr %i, align 8, !dbg !383
  %idx18 = call i64 @List.__index(i64 %enum_llvm_types16, i64 %i17), !dbg !383
  ret i64 %idx18, !dbg !383

else:                                             ; preds = %while.body
  br label %merge, !dbg !383

merge:                                            ; preds = %else
  br label %while.cond, !dbg !383
}

define i64 @CodegenCtx.resolve_fn_ret_llvm_type(ptr %0, ptr %1) !dbg !384 {
entry:
  %self = alloca ptr, align 8, !dbg !357
  store ptr %0, ptr %self, align 8, !dbg !357
  %fn_name = alloca ptr, align 8, !dbg !357
  store ptr %1, ptr %fn_name, align 8, !dbg !357
  %self1 = load ptr, ptr %self, align 8, !dbg !387
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !387
  %fn_name2 = load ptr, ptr %fn_name, align 8, !dbg !387
  %v.i643 = ptrtoint ptr %fn_name2 to i64, !dbg !387
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !387
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !387
  %call = call ptr @CodegenCtx.lookup_fn_ret_type(ptr %a.ptr, ptr %a.ptr4), !dbg !387
  %r.nat = ptrtoint ptr %call to i64, !dbg !387
  %ret_type = alloca i64, align 8, !dbg !387
  store i64 %r.nat, ptr %ret_type, align 8, !dbg !387
    #dbg_declare(ptr %ret_type, !386, !DIExpression(), !388)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !387
  %cond = trunc i64 %streq to i1, !dbg !387
  br i1 %cond, label %then, label %else, !dbg !387

then:                                             ; preds = %entry
  %self5 = load ptr, ptr %self, align 8, !dbg !389
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !389
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !389
  %call8 = call i64 @CodegenCtx.get_ty_size(ptr %a.ptr7), !dbg !389
  ret i64 %call8, !dbg !389

else:                                             ; preds = %entry
  br label %merge, !dbg !389

merge:                                            ; preds = %else
  %self9 = load ptr, ptr %self, align 8, !dbg !390
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !390
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !390
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !390
  %call13 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %a.ptr11, ptr %a.ptr12), !dbg !390
  ret i64 %call13, !dbg !390
}

define void @CodegenCtx.register_fn_type(ptr %0, ptr %1, i64 %2) !dbg !391 {
entry:
  %self = alloca ptr, align 8, !dbg !390
  store ptr %0, ptr %self, align 8, !dbg !390
  %name = alloca ptr, align 8, !dbg !390
  store ptr %1, ptr %name, align 8, !dbg !390
  %ty = alloca i64, align 8, !dbg !390
  store i64 %2, ptr %ty, align 8, !dbg !390
  %self1 = load ptr, ptr %self, align 8, !dbg !390
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !390
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !390
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 44, !dbg !390
  %fn_type_names = load i64, ptr %field, align 8, !dbg !390
  %name2 = load ptr, ptr %name, align 8, !dbg !390
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !390
  %call = call i64 @List.push(i64 %fn_type_names, i64 %v.i643), !dbg !390
  %self4 = load ptr, ptr %self, align 8, !dbg !390
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !390
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !390
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 45, !dbg !390
  %fn_type_values = load i64, ptr %field7, align 8, !dbg !390
  %ty8 = load i64, ptr %ty, align 8, !dbg !390
  %call9 = call i64 @List.push(i64 %fn_type_values, i64 %ty8), !dbg !390
  ret void, !dbg !390
}

define i64 @CodegenCtx.lookup_fn_type(ptr %0, ptr %1) !dbg !362 {
entry:
  %self = alloca ptr, align 8, !dbg !390
  store ptr %0, ptr %self, align 8, !dbg !390
  %name = alloca ptr, align 8, !dbg !390
  store ptr %1, ptr %name, align 8, !dbg !390
  %i = alloca i64, align 8, !dbg !392
  %self1 = load ptr, ptr %self, align 8, !dbg !392
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !392
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !392
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 44, !dbg !392
  %fn_type_names = load i64, ptr %field, align 8, !dbg !392
  %call = call i64 @List.len(i64 %fn_type_names), !dbg !392
  store i64 %call, ptr %i, align 8, !dbg !392
    #dbg_declare(ptr %i, !364, !DIExpression(), !393)
  br label %while.cond, !dbg !394

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !394
  %gt = icmp sgt i64 %i2, 0, !dbg !394
  %gt.i64 = zext i1 %gt to i64, !dbg !394
  %cond = trunc i64 %gt.i64 to i1, !dbg !394
  br i1 %cond, label %while.body, label %while.end, !dbg !394

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !395
  %sub = sub i64 %i3, 1, !dbg !395
  store i64 %sub, ptr %i, align 8, !dbg !395
  %self4 = load ptr, ptr %self, align 8, !dbg !395
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !395
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !395
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 44, !dbg !395
  %fn_type_names8 = load i64, ptr %field7, align 8, !dbg !395
  %i9 = load i64, ptr %i, align 8, !dbg !395
  %idx = call i64 @List.__index(i64 %fn_type_names8, i64 %i9), !dbg !395
  %name10 = load ptr, ptr %name, align 8, !dbg !395
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !395
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !395
  %cond12 = trunc i64 %streq to i1, !dbg !395
  br i1 %cond12, label %then, label %else, !dbg !395

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !361

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !396
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !396
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !396
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 45, !dbg !396
  %fn_type_values = load i64, ptr %field16, align 8, !dbg !396
  %i17 = load i64, ptr %i, align 8, !dbg !396
  %idx18 = call i64 @List.__index(i64 %fn_type_values, i64 %i17), !dbg !396
  ret i64 %idx18, !dbg !396

else:                                             ; preds = %while.body
  br label %merge, !dbg !396

merge:                                            ; preds = %else
  br label %while.cond, !dbg !396
}

define void @CodegenCtx.register_struct_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !397 {
entry:
  %self = alloca ptr, align 8, !dbg !369
  store ptr %0, ptr %self, align 8, !dbg !369
  %name = alloca ptr, align 8, !dbg !369
  store ptr %1, ptr %name, align 8, !dbg !369
  %ty = alloca i64, align 8, !dbg !369
  store i64 %2, ptr %ty, align 8, !dbg !369
  %self1 = load ptr, ptr %self, align 8, !dbg !369
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !369
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !369
  %struct_llvm_names = load i64, ptr %field, align 8, !dbg !369
  %name2 = load ptr, ptr %name, align 8, !dbg !369
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !369
  %call = call i64 @List.push(i64 %struct_llvm_names, i64 %v.i643), !dbg !369
  %self4 = load ptr, ptr %self, align 8, !dbg !369
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !369
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !369
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 34, !dbg !369
  %struct_llvm_types = load i64, ptr %field7, align 8, !dbg !369
  %ty8 = load i64, ptr %ty, align 8, !dbg !369
  %call9 = call i64 @List.push(i64 %struct_llvm_types, i64 %ty8), !dbg !369
  ret void, !dbg !369
}

define i64 @CodegenCtx.lookup_struct_llvm_type(ptr %0, ptr %1) !dbg !375 {
entry:
  %self = alloca ptr, align 8, !dbg !369
  store ptr %0, ptr %self, align 8, !dbg !369
  %name = alloca ptr, align 8, !dbg !369
  store ptr %1, ptr %name, align 8, !dbg !369
  %i = alloca i64, align 8, !dbg !398
  %self1 = load ptr, ptr %self, align 8, !dbg !398
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !398
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !398
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !398
  %struct_llvm_types = load i64, ptr %field, align 8, !dbg !398
  %call = call i64 @List.len(i64 %struct_llvm_types), !dbg !398
  store i64 %call, ptr %i, align 8, !dbg !398
    #dbg_declare(ptr %i, !377, !DIExpression(), !399)
  br label %while.cond, !dbg !400

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !400
  %gt = icmp sgt i64 %i2, 0, !dbg !400
  %gt.i64 = zext i1 %gt to i64, !dbg !400
  %cond = trunc i64 %gt.i64 to i1, !dbg !400
  br i1 %cond, label %while.body, label %while.end, !dbg !400

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !401
  %sub = sub i64 %i3, 1, !dbg !401
  store i64 %sub, ptr %i, align 8, !dbg !401
  %self4 = load ptr, ptr %self, align 8, !dbg !401
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !401
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !401
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 33, !dbg !401
  %struct_llvm_names = load i64, ptr %field7, align 8, !dbg !401
  %i8 = load i64, ptr %i, align 8, !dbg !401
  %idx = call i64 @List.__index(i64 %struct_llvm_names, i64 %i8), !dbg !401
  %name9 = load ptr, ptr %name, align 8, !dbg !401
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !401
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !401
  %cond11 = trunc i64 %streq to i1, !dbg !401
  br i1 %cond11, label %then, label %else, !dbg !401

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !374

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !402
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !402
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !402
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 34, !dbg !402
  %struct_llvm_types16 = load i64, ptr %field15, align 8, !dbg !402
  %i17 = load i64, ptr %i, align 8, !dbg !402
  %idx18 = call i64 @List.__index(i64 %struct_llvm_types16, i64 %i17), !dbg !402
  ret i64 %idx18, !dbg !402

else:                                             ; preds = %while.body
  br label %merge, !dbg !402

merge:                                            ; preds = %else
  br label %while.cond, !dbg !402
}

define void @CodegenCtx.register_enum_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !403 {
entry:
  %self = alloca ptr, align 8, !dbg !374
  store ptr %0, ptr %self, align 8, !dbg !374
  %name = alloca ptr, align 8, !dbg !374
  store ptr %1, ptr %name, align 8, !dbg !374
  %ty = alloca i64, align 8, !dbg !374
  store i64 %2, ptr %ty, align 8, !dbg !374
  %self1 = load ptr, ptr %self, align 8, !dbg !374
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !374
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !374
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 35, !dbg !374
  %enum_llvm_names = load i64, ptr %field, align 8, !dbg !374
  %name2 = load ptr, ptr %name, align 8, !dbg !374
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !374
  %call = call i64 @List.push(i64 %enum_llvm_names, i64 %v.i643), !dbg !374
  %self4 = load ptr, ptr %self, align 8, !dbg !374
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !374
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !374
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 36, !dbg !374
  %enum_llvm_types = load i64, ptr %field7, align 8, !dbg !374
  %ty8 = load i64, ptr %ty, align 8, !dbg !374
  %call9 = call i64 @List.push(i64 %enum_llvm_types, i64 %ty8), !dbg !374
  ret void, !dbg !374
}

define i1 @CodegenCtx.enum_type_has_payload(ptr %0, ptr %1) !dbg !404 {
entry:
  %self = alloca ptr, align 8, !dbg !382
  store ptr %0, ptr %self, align 8, !dbg !382
  %type_name = alloca ptr, align 8, !dbg !382
  store ptr %1, ptr %type_name, align 8, !dbg !382
  %i = alloca i64, align 8, !dbg !407
  %self1 = load ptr, ptr %self, align 8, !dbg !407
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !407
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !407
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !407
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !407
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !407
  store i64 %call, ptr %i, align 8, !dbg !407
    #dbg_declare(ptr %i, !406, !DIExpression(), !408)
  br label %while.cond, !dbg !409

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !409
  %gt = icmp sgt i64 %i2, 0, !dbg !409
  %gt.i64 = zext i1 %gt to i64, !dbg !409
  %cond = trunc i64 %gt.i64 to i1, !dbg !409
  br i1 %cond, label %while.body, label %while.end, !dbg !409

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !410
  %sub = sub i64 %i3, 1, !dbg !410
  store i64 %sub, ptr %i, align 8, !dbg !410
  %self4 = load ptr, ptr %self, align 8, !dbg !410
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !410
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !410
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !410
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !410
  %i8 = load i64, ptr %i, align 8, !dbg !410
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !410
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !410
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !410
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !410
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !410
  %call12 = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr11), !dbg !410
  %p.nat = zext i1 %call12 to i64, !dbg !410
  %and.l = trunc i64 %p.nat to i1, !dbg !410
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !410

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !411

and.rhs:                                          ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !410
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !410
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !410
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 25, !dbg !410
  %enum_payload_types17 = load i64, ptr %field16, align 8, !dbg !410
  %i18 = load i64, ptr %i, align 8, !dbg !410
  %idx19 = call i64 @List.__index(i64 %enum_payload_types17, i64 %i18), !dbg !410
  %a.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !410
  %call21 = call i1 @str_eq(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !410
  %p.nat22 = zext i1 %call21 to i64, !dbg !410
  %eq = icmp eq i64 %p.nat22, 0, !dbg !410
  %eq.i64 = zext i1 %eq to i64, !dbg !410
  %and.r = trunc i64 %eq.i64 to i1, !dbg !410
  br label %and.merge, !dbg !410

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !410
  %cond23 = trunc i64 %and to i1, !dbg !410
  br i1 %cond23, label %then, label %else, !dbg !410

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !412

else:                                             ; preds = %and.merge
  br label %merge, !dbg !412

merge:                                            ; preds = %else
  br label %while.cond, !dbg !412
}

define void @CodegenCtx.register_foreign_fn(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !413 {
entry:
  %self = alloca ptr, align 8, !dbg !411
  store ptr %0, ptr %self, align 8, !dbg !411
  %name = alloca ptr, align 8, !dbg !411
  store ptr %1, ptr %name, align 8, !dbg !411
  %fn_val = alloca i64, align 8, !dbg !411
  store i64 %2, ptr %fn_val, align 8, !dbg !411
  %fn_ty = alloca i64, align 8, !dbg !411
  store i64 %3, ptr %fn_ty, align 8, !dbg !411
  %self1 = load ptr, ptr %self, align 8, !dbg !411
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !411
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !411
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 68, !dbg !411
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !411
  %name2 = load ptr, ptr %name, align 8, !dbg !411
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !411
  %call = call i64 @List.push(i64 %foreign_fn_names, i64 %v.i643), !dbg !411
  %self4 = load ptr, ptr %self, align 8, !dbg !411
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !411
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !411
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 69, !dbg !411
  %foreign_fn_vt = load i64, ptr %field7, align 8, !dbg !411
  %fn_val8 = load i64, ptr %fn_val, align 8, !dbg !411
  %call9 = call i64 @List.push(i64 %foreign_fn_vt, i64 %fn_val8), !dbg !411
  %self10 = load ptr, ptr %self, align 8, !dbg !411
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !411
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !411
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 69, !dbg !411
  %foreign_fn_vt14 = load i64, ptr %field13, align 8, !dbg !411
  %fn_ty15 = load i64, ptr %fn_ty, align 8, !dbg !411
  %call16 = call i64 @List.push(i64 %foreign_fn_vt14, i64 %fn_ty15), !dbg !411
  ret void, !dbg !411
}

define i64 @CodegenCtx.lookup_foreign_fn_val(ptr %0, ptr %1) !dbg !414 {
entry:
  %self = alloca ptr, align 8, !dbg !411
  store ptr %0, ptr %self, align 8, !dbg !411
  %name = alloca ptr, align 8, !dbg !411
  store ptr %1, ptr %name, align 8, !dbg !411
  %i = alloca i64, align 8, !dbg !417
  %self1 = load ptr, ptr %self, align 8, !dbg !417
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !417
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !417
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 68, !dbg !417
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !417
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !417
  store i64 %call, ptr %i, align 8, !dbg !417
    #dbg_declare(ptr %i, !416, !DIExpression(), !418)
  br label %while.cond, !dbg !419

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !419
  %gt = icmp sgt i64 %i2, 0, !dbg !419
  %gt.i64 = zext i1 %gt to i64, !dbg !419
  %cond = trunc i64 %gt.i64 to i1, !dbg !419
  br i1 %cond, label %while.body, label %while.end, !dbg !419

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !420
  %sub = sub i64 %i3, 1, !dbg !420
  store i64 %sub, ptr %i, align 8, !dbg !420
  %self4 = load ptr, ptr %self, align 8, !dbg !420
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !420
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !420
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 68, !dbg !420
  %foreign_fn_names8 = load i64, ptr %field7, align 8, !dbg !420
  %i9 = load i64, ptr %i, align 8, !dbg !420
  %idx = call i64 @List.__index(i64 %foreign_fn_names8, i64 %i9), !dbg !420
  %name10 = load ptr, ptr %name, align 8, !dbg !420
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !420
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !420
  %cond12 = trunc i64 %streq to i1, !dbg !420
  br i1 %cond12, label %then, label %else, !dbg !420

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !421

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !422
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !422
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !422
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 69, !dbg !422
  %foreign_fn_vt = load i64, ptr %field16, align 8, !dbg !422
  %i17 = load i64, ptr %i, align 8, !dbg !422
  %mul = mul i64 %i17, 2, !dbg !422
  %idx18 = call i64 @List.__index(i64 %foreign_fn_vt, i64 %mul), !dbg !422
  ret i64 %idx18, !dbg !422

else:                                             ; preds = %while.body
  br label %merge, !dbg !422

merge:                                            ; preds = %else
  br label %while.cond, !dbg !422
}

define i64 @CodegenCtx.lookup_foreign_fn_ty(ptr %0, ptr %1) !dbg !423 {
entry:
  %self = alloca ptr, align 8, !dbg !421
  store ptr %0, ptr %self, align 8, !dbg !421
  %name = alloca ptr, align 8, !dbg !421
  store ptr %1, ptr %name, align 8, !dbg !421
  %i = alloca i64, align 8, !dbg !426
  %self1 = load ptr, ptr %self, align 8, !dbg !426
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !426
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !426
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 68, !dbg !426
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !426
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !426
  store i64 %call, ptr %i, align 8, !dbg !426
    #dbg_declare(ptr %i, !425, !DIExpression(), !427)
  br label %while.cond, !dbg !428

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !428
  %gt = icmp sgt i64 %i2, 0, !dbg !428
  %gt.i64 = zext i1 %gt to i64, !dbg !428
  %cond = trunc i64 %gt.i64 to i1, !dbg !428
  br i1 %cond, label %while.body, label %while.end, !dbg !428

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !429
  %sub = sub i64 %i3, 1, !dbg !429
  store i64 %sub, ptr %i, align 8, !dbg !429
  %self4 = load ptr, ptr %self, align 8, !dbg !429
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !429
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !429
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 68, !dbg !429
  %foreign_fn_names8 = load i64, ptr %field7, align 8, !dbg !429
  %i9 = load i64, ptr %i, align 8, !dbg !429
  %idx = call i64 @List.__index(i64 %foreign_fn_names8, i64 %i9), !dbg !429
  %name10 = load ptr, ptr %name, align 8, !dbg !429
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !429
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !429
  %cond12 = trunc i64 %streq to i1, !dbg !429
  br i1 %cond12, label %then, label %else, !dbg !429

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !430

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !431
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !431
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !431
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 69, !dbg !431
  %foreign_fn_vt = load i64, ptr %field16, align 8, !dbg !431
  %i17 = load i64, ptr %i, align 8, !dbg !431
  %mul = mul i64 %i17, 2, !dbg !431
  %add = add i64 %mul, 1, !dbg !431
  %idx18 = call i64 @List.__index(i64 %foreign_fn_vt, i64 %add), !dbg !431
  ret i64 %idx18, !dbg !431

else:                                             ; preds = %while.body
  br label %merge, !dbg !431

merge:                                            ; preds = %else
  br label %while.cond, !dbg !431
}

define i1 @CodegenCtx.is_foreign_fn(ptr %0, ptr %1) !dbg !432 {
entry:
  %self = alloca ptr, align 8, !dbg !430
  store ptr %0, ptr %self, align 8, !dbg !430
  %name = alloca ptr, align 8, !dbg !430
  store ptr %1, ptr %name, align 8, !dbg !430
  %i = alloca i64, align 8, !dbg !435
  %self1 = load ptr, ptr %self, align 8, !dbg !435
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !435
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !435
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 68, !dbg !435
  %foreign_fn_names = load i64, ptr %field, align 8, !dbg !435
  %call = call i64 @List.len(i64 %foreign_fn_names), !dbg !435
  store i64 %call, ptr %i, align 8, !dbg !435
    #dbg_declare(ptr %i, !434, !DIExpression(), !436)
  br label %while.cond, !dbg !437

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !437
  %gt = icmp sgt i64 %i2, 0, !dbg !437
  %gt.i64 = zext i1 %gt to i64, !dbg !437
  %cond = trunc i64 %gt.i64 to i1, !dbg !437
  br i1 %cond, label %while.body, label %while.end, !dbg !437

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !438
  %sub = sub i64 %i3, 1, !dbg !438
  store i64 %sub, ptr %i, align 8, !dbg !438
  %self4 = load ptr, ptr %self, align 8, !dbg !438
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !438
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !438
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 68, !dbg !438
  %foreign_fn_names8 = load i64, ptr %field7, align 8, !dbg !438
  %i9 = load i64, ptr %i, align 8, !dbg !438
  %idx = call i64 @List.__index(i64 %foreign_fn_names8, i64 %i9), !dbg !438
  %name10 = load ptr, ptr %name, align 8, !dbg !438
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !438
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !438
  %cond12 = trunc i64 %streq to i1, !dbg !438
  br i1 %cond12, label %then, label %else, !dbg !438

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !439

then:                                             ; preds = %while.body
  ret i1 true, !dbg !440

else:                                             ; preds = %while.body
  br label %merge, !dbg !440

merge:                                            ; preds = %else
  br label %while.cond, !dbg !440
}

define void @CodegenCtx.pre_register_payload_enum_types(ptr %0) !dbg !441 {
entry:
  %self = alloca ptr, align 8, !dbg !439
  store ptr %0, ptr %self, align 8, !dbg !439
  %call = call i64 @abi_is_typed(), !dbg !439
  %eq = icmp eq i64 %call, 0, !dbg !439
  %eq.i64 = zext i1 %eq to i64, !dbg !439
  %cond = trunc i64 %eq.i64 to i1, !dbg !439
  br i1 %cond, label %then, label %else, !dbg !439

then:                                             ; preds = %entry
  ret void, !dbg !455

else:                                             ; preds = %entry
  br label %merge, !dbg !455

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !456
  store i64 0, ptr %i, align 8, !dbg !456
    #dbg_declare(ptr %i, !443, !DIExpression(), !457)
  %self1 = load ptr, ptr %self, align 8, !dbg !458
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !458
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !458
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !458
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !458
  %call2 = call i64 @List.len(i64 %enum_payload_types), !dbg !458
  %n = alloca i64, align 8, !dbg !458
  store i64 %call2, ptr %n, align 8, !dbg !458
    #dbg_declare(ptr %n, !444, !DIExpression(), !459)
  %self3 = load ptr, ptr %self, align 8, !dbg !460
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !460
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !460
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !460
  %word_ty = alloca i64, align 8, !dbg !460
  store i64 %call5, ptr %word_ty, align 8, !dbg !460
    #dbg_declare(ptr %word_ty, !445, !DIExpression(), !461)
  %etypes = alloca i64, align 8, !dbg !462
  %call6 = call i64 @List.new(), !dbg !462
  store i64 %call6, ptr %etypes, align 8, !dbg !462
    #dbg_declare(ptr %etypes, !446, !DIExpression(), !463)
  %etypes7 = load i64, ptr %etypes, align 8, !dbg !462
  %self8 = load ptr, ptr %self, align 8, !dbg !462
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !462
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !462
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 7, !dbg !462
  %ty_i8 = load i64, ptr %field11, align 8, !dbg !462
  %call12 = call i64 @List.push(i64 %etypes7, i64 %ty_i8), !dbg !462
  %etypes13 = load i64, ptr %etypes, align 8, !dbg !462
  %call14 = call i64 @List.push(i64 %etypes13, i64 %call5), !dbg !462
  %ctor_param_types = alloca i64, align 8, !dbg !464
  %call15 = call i64 @List.new(), !dbg !464
  store i64 %call15, ptr %ctor_param_types, align 8, !dbg !464
    #dbg_declare(ptr %ctor_param_types, !447, !DIExpression(), !465)
  %ctor_param_types16 = load i64, ptr %ctor_param_types, align 8, !dbg !464
  %call17 = call i64 @List.push(i64 %ctor_param_types16, i64 %call5), !dbg !464
  %self18 = load ptr, ptr %self, align 8, !dbg !466
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !466
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !466
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 13, !dbg !466
  %ty_ptr = load i64, ptr %field21, align 8, !dbg !466
  %ctor_param_types22 = load i64, ptr %ctor_param_types, align 8, !dbg !466
  %call23 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr, i64 %ctor_param_types22, i64 0), !dbg !466
  %payload_ctor_fn_ty = alloca i64, align 8, !dbg !466
  store i64 %call23, ptr %payload_ctor_fn_ty, align 8, !dbg !466
    #dbg_declare(ptr %payload_ctor_fn_ty, !448, !DIExpression(), !467)
  %empty_param_types = alloca i64, align 8, !dbg !468
  %call24 = call i64 @List.new(), !dbg !468
  store i64 %call24, ptr %empty_param_types, align 8, !dbg !468
    #dbg_declare(ptr %empty_param_types, !449, !DIExpression(), !469)
  %self25 = load ptr, ptr %self, align 8, !dbg !470
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !470
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !470
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 13, !dbg !470
  %ty_ptr29 = load i64, ptr %field28, align 8, !dbg !470
  %empty_param_types30 = load i64, ptr %empty_param_types, align 8, !dbg !470
  %call31 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr29, i64 %empty_param_types30, i64 0), !dbg !470
  %nullary_ctor_fn_ty = alloca i64, align 8, !dbg !470
  store i64 %call31, ptr %nullary_ctor_fn_ty, align 8, !dbg !470
    #dbg_declare(ptr %nullary_ctor_fn_ty, !450, !DIExpression(), !471)
  br label %while.cond, !dbg !472

while.cond:                                       ; preds = %merge53, %merge
  %i32 = load i64, ptr %i, align 8, !dbg !472
  %lt = icmp slt i64 %i32, %call2, !dbg !472
  %lt.i64 = zext i1 %lt to i64, !dbg !472
  %cond33 = trunc i64 %lt.i64 to i1, !dbg !472
  br i1 %cond33, label %while.body, label %while.end, !dbg !472

while.body:                                       ; preds = %while.cond
  %self34 = load ptr, ptr %self, align 8, !dbg !473
  %v.i6435 = ptrtoint ptr %self34 to i64, !dbg !473
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !473
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 22, !dbg !473
  %enum_type_names = load i64, ptr %field37, align 8, !dbg !473
  %i38 = load i64, ptr %i, align 8, !dbg !473
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i38), !dbg !473
  %tn = alloca i64, align 8, !dbg !473
  store i64 %idx, ptr %tn, align 8, !dbg !473
    #dbg_declare(ptr %tn, !451, !DIExpression(), !474)
  %self39 = load ptr, ptr %self, align 8, !dbg !473
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !473
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !473
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 25, !dbg !473
  %enum_payload_types43 = load i64, ptr %field42, align 8, !dbg !473
  %i44 = load i64, ptr %i, align 8, !dbg !473
  %idx45 = call i64 @List.__index(i64 %enum_payload_types43, i64 %i44), !dbg !473
  %a.ptr46 = inttoptr i64 %idx45 to ptr, !dbg !473
  %call47 = call i1 @str_eq(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !473
  %p.nat = zext i1 %call47 to i64, !dbg !473
  %eq48 = icmp eq i64 %p.nat, 0, !dbg !473
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !473
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !473
  br i1 %cond50, label %then51, label %else52, !dbg !473

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !475
  br label %while.cond78, !dbg !476

then51:                                           ; preds = %while.body
  %self54 = load ptr, ptr %self, align 8, !dbg !473
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !473
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !473
  %a.ptr57 = inttoptr i64 %idx to ptr, !dbg !473
  %call58 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr56, ptr %a.ptr57), !dbg !473
  %eq59 = icmp eq i64 %call58, 0, !dbg !473
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !473
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !473
  br i1 %cond61, label %then62, label %else63, !dbg !473

else52:                                           ; preds = %while.body
  br label %merge53, !dbg !477

merge53:                                          ; preds = %else52, %merge64
  %ifval76 = phi i64 [ %ifval, %merge64 ], [ 0, %else52 ], !dbg !477
  %i77 = load i64, ptr %i, align 8, !dbg !478
  %add = add i64 %i77, 1, !dbg !478
  store i64 %add, ptr %i, align 8, !dbg !478
  br label %while.cond, !dbg !478

then62:                                           ; preds = %then51
  %self65 = load ptr, ptr %self, align 8, !dbg !477
  %v.i6466 = ptrtoint ptr %self65 to i64, !dbg !477
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !477
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !477
  %llvm_ctx = load i64, ptr %field68, align 8, !dbg !477
  %etypes69 = load i64, ptr %etypes, align 8, !dbg !477
  %a.ptr70 = inttoptr i64 %idx to ptr, !dbg !477
  %call71 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, ptr %a.ptr70, i64 %etypes69, i64 0), !dbg !477
  %et = alloca i64, align 8, !dbg !477
  store i64 %call71, ptr %et, align 8, !dbg !477
    #dbg_declare(ptr %et, !452, !DIExpression(), !479)
  %self72 = load ptr, ptr %self, align 8, !dbg !477
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !477
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !477
  %a.ptr75 = inttoptr i64 %idx to ptr, !dbg !477
  call void @CodegenCtx.register_enum_llvm_type(ptr %a.ptr74, ptr %a.ptr75, i64 %call71), !dbg !477
  br label %merge64, !dbg !477

else63:                                           ; preds = %then51
  br label %merge64, !dbg !477

merge64:                                          ; preds = %else63, %then62
  %ifval = phi i64 [ 0, %then62 ], [ 0, %else63 ], !dbg !477
  br label %merge53, !dbg !477

while.cond78:                                     ; preds = %merge101, %while.end
  %i81 = load i64, ptr %i, align 8, !dbg !476
  %lt82 = icmp slt i64 %i81, %call2, !dbg !476
  %lt.i6483 = zext i1 %lt82 to i64, !dbg !476
  %cond84 = trunc i64 %lt.i6483 to i1, !dbg !476
  br i1 %cond84, label %while.body79, label %while.end80, !dbg !476

while.body79:                                     ; preds = %while.cond78
  %self85 = load ptr, ptr %self, align 8, !dbg !480
  %v.i6486 = ptrtoint ptr %self85 to i64, !dbg !480
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !480
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 22, !dbg !480
  %enum_type_names89 = load i64, ptr %field88, align 8, !dbg !480
  %i90 = load i64, ptr %i, align 8, !dbg !480
  %idx91 = call i64 @List.__index(i64 %enum_type_names89, i64 %i90), !dbg !480
  %tn92 = alloca i64, align 8, !dbg !480
  store i64 %idx91, ptr %tn92, align 8, !dbg !480
    #dbg_declare(ptr %tn92, !453, !DIExpression(), !481)
  %self93 = load ptr, ptr %self, align 8, !dbg !480
  %v.i6494 = ptrtoint ptr %self93 to i64, !dbg !480
  %a.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !480
  %a.ptr96 = inttoptr i64 %idx91 to ptr, !dbg !480
  %call97 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr95, ptr %a.ptr96), !dbg !480
  %ne = icmp ne i64 %call97, 0, !dbg !480
  %ne.i64 = zext i1 %ne to i64, !dbg !480
  %cond98 = trunc i64 %ne.i64 to i1, !dbg !480
  br i1 %cond98, label %then99, label %else100, !dbg !480

while.end80:                                      ; preds = %while.cond78
  ret void, !dbg !482

then99:                                           ; preds = %while.body79
  %self102 = load ptr, ptr %self, align 8, !dbg !483
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !483
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !483
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 23, !dbg !483
  %enum_variant_names = load i64, ptr %field105, align 8, !dbg !483
  %i106 = load i64, ptr %i, align 8, !dbg !483
  %idx107 = call i64 @List.__index(i64 %enum_variant_names, i64 %i106), !dbg !483
  %a.ptr108 = inttoptr i64 %idx91 to ptr, !dbg !483
  %a.ptr109 = inttoptr i64 %idx107 to ptr, !dbg !483
  %call110 = call ptr @vela_str_concat3(ptr %a.ptr108, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), ptr %a.ptr109), !dbg !483
  %r.nat = ptrtoint ptr %call110 to i64, !dbg !483
  %qualified = alloca i64, align 8, !dbg !483
  store i64 %r.nat, ptr %qualified, align 8, !dbg !483
    #dbg_declare(ptr %qualified, !454, !DIExpression(), !484)
  %self111 = load ptr, ptr %self, align 8, !dbg !483
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !483
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !483
  %a.ptr114 = inttoptr i64 %r.nat to ptr, !dbg !483
  %call115 = call i64 @CodegenCtx.lookup_fn_type(ptr %a.ptr113, ptr %a.ptr114), !dbg !483
  %eq116 = icmp eq i64 %call115, 0, !dbg !483
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !483
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !483
  br i1 %cond118, label %then119, label %else120, !dbg !483

else100:                                          ; preds = %while.body79
  br label %merge101, !dbg !483

merge101:                                         ; preds = %else100, %merge121
  %ifval148 = phi i64 [ %ifval147, %merge121 ], [ 0, %else100 ], !dbg !483
  %i149 = load i64, ptr %i, align 8, !dbg !482
  %add150 = add i64 %i149, 1, !dbg !482
  store i64 %add150, ptr %i, align 8, !dbg !482
  br label %while.cond78, !dbg !482

then119:                                          ; preds = %then99
  %self122 = load ptr, ptr %self, align 8, !dbg !483
  %v.i64123 = ptrtoint ptr %self122 to i64, !dbg !483
  %s.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !483
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 25, !dbg !483
  %enum_payload_types126 = load i64, ptr %field125, align 8, !dbg !483
  %i127 = load i64, ptr %i, align 8, !dbg !483
  %idx128 = call i64 @List.__index(i64 %enum_payload_types126, i64 %i127), !dbg !483
  %a.ptr129 = inttoptr i64 %idx128 to ptr, !dbg !483
  %call130 = call i1 @str_eq(ptr %a.ptr129, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !483
  %p.nat131 = zext i1 %call130 to i64, !dbg !483
  %eq132 = icmp eq i64 %p.nat131, 0, !dbg !483
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !483
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !483
  br i1 %cond134, label %then135, label %else136, !dbg !483

else120:                                          ; preds = %then99
  br label %merge121, !dbg !483

merge121:                                         ; preds = %else120, %merge137
  %ifval147 = phi i64 [ %ifval146, %merge137 ], [ 0, %else120 ], !dbg !483
  br label %merge101, !dbg !483

then135:                                          ; preds = %then119
  %self138 = load ptr, ptr %self, align 8, !dbg !483
  %v.i64139 = ptrtoint ptr %self138 to i64, !dbg !483
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !483
  %a.ptr141 = inttoptr i64 %r.nat to ptr, !dbg !483
  call void @CodegenCtx.register_fn_type(ptr %a.ptr140, ptr %a.ptr141, i64 %call23), !dbg !483
  br label %merge137, !dbg !483

else136:                                          ; preds = %then119
  %self142 = load ptr, ptr %self, align 8, !dbg !483
  %v.i64143 = ptrtoint ptr %self142 to i64, !dbg !483
  %a.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !483
  %a.ptr145 = inttoptr i64 %r.nat to ptr, !dbg !483
  call void @CodegenCtx.register_fn_type(ptr %a.ptr144, ptr %a.ptr145, i64 %call31), !dbg !483
  br label %merge137, !dbg !483

merge137:                                         ; preds = %else136, %then135
  %ifval146 = phi i64 [ 0, %then135 ], [ 0, %else136 ], !dbg !483
  br label %merge121, !dbg !483
}

define i64 @codegen_target_ty_size(ptr %0) !dbg !485 {
entry:
  %ctx = alloca ptr, align 8, !dbg !488
  store ptr %0, ptr %ctx, align 8, !dbg !488
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !490
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !490
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !490
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !490
  %target_flags = load i64, ptr %field, align 8, !dbg !490
  %rem = srem i64 %target_flags, 256, !dbg !490
  %bits = alloca i64, align 8, !dbg !490
  store i64 %rem, ptr %bits, align 8, !dbg !490
    #dbg_declare(ptr %bits, !487, !DIExpression(), !491)
  %eq = icmp eq i64 %rem, 16, !dbg !490
  %eq.i64 = zext i1 %eq to i64, !dbg !490
  %cond = trunc i64 %eq.i64 to i1, !dbg !490
  br i1 %cond, label %then, label %else, !dbg !490

then:                                             ; preds = %entry
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !492
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !492
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !492
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !492
  %ty_i16 = load i64, ptr %field5, align 8, !dbg !492
  ret i64 %ty_i16, !dbg !492

else:                                             ; preds = %entry
  br label %merge, !dbg !492

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %rem, 32, !dbg !492
  %eq.i647 = zext i1 %eq6 to i64, !dbg !492
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !492
  br i1 %cond8, label %then9, label %else10, !dbg !492

then9:                                            ; preds = %merge
  %ctx12 = load ptr, ptr %ctx, align 8, !dbg !493
  %v.i6413 = ptrtoint ptr %ctx12 to i64, !dbg !493
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !493
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !493
  %ty_i32 = load i64, ptr %field15, align 8, !dbg !493
  ret i64 %ty_i32, !dbg !493

else10:                                           ; preds = %merge
  br label %merge11, !dbg !493

merge11:                                          ; preds = %else10
  %ctx16 = load ptr, ptr %ctx, align 8, !dbg !494
  %v.i6417 = ptrtoint ptr %ctx16 to i64, !dbg !494
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !494
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !494
  %ty_i64 = load i64, ptr %field19, align 8, !dbg !494
  ret i64 %ty_i64, !dbg !494
}

define i1 @codegen_target_is_avr(ptr %0) !dbg !495 {
entry:
  %ctx = alloca ptr, align 8, !dbg !482
  store ptr %0, ptr %ctx, align 8, !dbg !482
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !496
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !496
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !496
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !496
  %target_triple = load i64, ptr %field, align 8, !dbg !496
  %a.ptr = inttoptr i64 %target_triple to ptr, !dbg !496
  %call = call i1 @target_starts_with_prefix(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !496
  %p.nat = zext i1 %call to i64, !dbg !496
  %r.i1 = trunc i64 %p.nat to i1, !dbg !496
  ret i1 %r.i1, !dbg !496
}

define i1 @codegen_target_is_bare_metal(ptr %0) !dbg !497 {
entry:
  %ctx = alloca ptr, align 8, !dbg !496
  store ptr %0, ptr %ctx, align 8, !dbg !496
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !498
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !498
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !498
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !498
  %target_flags = load i64, ptr %field, align 8, !dbg !498
  %gt = icmp sgt i64 %target_flags, 255, !dbg !498
  %gt.i64 = zext i1 %gt to i64, !dbg !498
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !498
  ret i1 %r.i1, !dbg !498
}

define i64 @codegen_target_ptr_bits(ptr %0) !dbg !489 {
entry:
  %ctx = alloca ptr, align 8, !dbg !498
  store ptr %0, ptr %ctx, align 8, !dbg !498
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !488
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !488
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !488
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 67, !dbg !488
  %target_flags = load i64, ptr %field, align 8, !dbg !488
  %rem = srem i64 %target_flags, 256, !dbg !488
  ret i64 %rem, !dbg !488
}

define ptr @codegen_file(ptr %0, ptr %1) !dbg !499 {
entry:
  %file = alloca ptr, align 8, !dbg !494
  store ptr %0, ptr %file, align 8, !dbg !494
  %triple = alloca ptr, align 8, !dbg !494
  store ptr %1, ptr %triple, align 8, !dbg !494
  %ctx = alloca ptr, align 8, !dbg !506
  %file1 = load i64, ptr %file, align 8, !dbg !506
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !506
  %fget = call i64 @File.__field_get_filename(ptr %xm.ptr), !dbg !506
  %triple2 = load ptr, ptr %triple, align 8, !dbg !506
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !506
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !506
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !506
  %call = call ptr @CodegenCtx.new(ptr %a.ptr, ptr %a.ptr3), !dbg !506
  %r.nat = ptrtoint ptr %call to i64, !dbg !506
  store i64 %r.nat, ptr %ctx, align 8, !dbg !506
    #dbg_declare(ptr %ctx, !501, !DIExpression(), !507)
  %file4 = load i64, ptr %file, align 8, !dbg !508
  %xm.ptr5 = inttoptr i64 %file4 to ptr, !dbg !508
  %fget6 = call i64 @File.__field_get_decls(ptr %xm.ptr5), !dbg !508
  %decls = alloca i64, align 8, !dbg !508
  store i64 %fget6, ptr %decls, align 8, !dbg !508
    #dbg_declare(ptr %decls, !502, !DIExpression(), !509)
  %call7 = call i64 @List.len(i64 %fget6), !dbg !510
  %n = alloca i64, align 8, !dbg !510
  store i64 %call7, ptr %n, align 8, !dbg !510
    #dbg_declare(ptr %n, !503, !DIExpression(), !511)
  %i = alloca i64, align 8, !dbg !512
  store i64 0, ptr %i, align 8, !dbg !512
  br label %for.cond, !dbg !512

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !512
  %cmp = icmp slt i64 %i8, %call7, !dbg !512
  br i1 %cmp, label %for.body, label %for.end, !dbg !512

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !513
  %idx = call i64 @List.__index(i64 %fget6, i64 %i9), !dbg !513
  %decl = alloca i64, align 8, !dbg !513
  store i64 %idx, ptr %decl, align 8, !dbg !513
    #dbg_declare(ptr %decl, !504, !DIExpression(), !514)
  %match.res = alloca i64, align 8, !dbg !513
  store i64 0, ptr %match.res, align 8, !dbg !513
  %is.null = icmp eq i64 %idx, 0, !dbg !513
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !513

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !513
  %i.next = add i64 %i.cur, 1, !dbg !513
  store i64 %i.next, ptr %i, align 8, !dbg !513
  br label %for.cond, !dbg !513

for.end:                                          ; preds = %for.cond
  %ctx27 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6428 = ptrtoint ptr %ctx27 to i64, !dbg !513
  %call29 = call i64 @pre_register_fn_types(i64 %v.i6428, i64 %fget6), !dbg !513
  %ctx30 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6431 = ptrtoint ptr %ctx30 to i64, !dbg !513
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !513
  %call33 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr32), !dbg !513
  %p.nat = zext i1 %call33 to i64, !dbg !513
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !513
  %not = zext i1 %not.cmp to i64, !dbg !513
  %cond = trunc i64 %not to i1, !dbg !513
  br i1 %cond, label %then, label %else, !dbg !513

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !513
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !513
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !513
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !513
  br label %tag.done, !dbg !513

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !513
  br label %tag.done, !dbg !513

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !513
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !513
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !513
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !513
  %ctag = zext i8 %ctag.i8 to i64, !dbg !513
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !513
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !513

match.end:                                        ; preds = %match.arm26, %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !513
  br label %for.inc, !dbg !513

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !513
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !513
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !513
  %ctx10 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6411 = ptrtoint ptr %ctx10 to i64, !dbg !513
  %call12 = call i64 @pre_register_enum(i64 %v.i6411, i64 %payload), !dbg !513
  store i64 %call12, ptr %match.res, align 8, !dbg !513
  br label %match.end, !dbg !513

match.next:                                       ; preds = %tag.done
  %ctor.ptr14 = call ptr @Decl.Trait(), !dbg !513
  %ctag.ptr15 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr14, i32 0, i32 0, !dbg !513
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !513
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !513
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !513
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !513

match.arm13:                                      ; preds = %match.next
  %subj.ptr220 = inttoptr i64 %idx to ptr, !dbg !513
  %pay.ptr21 = getelementptr inbounds nuw %Decl, ptr %subj.ptr220, i32 0, i32 1, !dbg !513
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !513
  %ctx23 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6424 = ptrtoint ptr %ctx23 to i64, !dbg !513
  %call25 = call i64 @pre_register_trait(i64 %v.i6424, i64 %payload22), !dbg !513
  store i64 %call25, ptr %match.res, align 8, !dbg !513
  br label %match.end, !dbg !513

match.next19:                                     ; preds = %match.next
  br label %match.arm26, !dbg !513

match.arm26:                                      ; preds = %match.next19
  br label %match.end, !dbg !513

then:                                             ; preds = %for.end
  %ctx34 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6435 = ptrtoint ptr %ctx34 to i64, !dbg !513
  %call36 = call i64 @register_runtime_typed_fns(i64 %v.i6435), !dbg !513
  br label %merge, !dbg !513

else:                                             ; preds = %for.end
  br label %merge, !dbg !513

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call36, %then ], [ 0, %else ], !dbg !513
  %ctx37 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6438 = ptrtoint ptr %ctx37 to i64, !dbg !513
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !513
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr39), !dbg !513
  %ctx40 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6441 = ptrtoint ptr %ctx40 to i64, !dbg !513
  %call42 = call i64 @pre_register_isolated_foreign_blocks(i64 %v.i6441, i64 %fget6), !dbg !513
  %ctx43 = load ptr, ptr %ctx, align 8, !dbg !513
  %v.i6444 = ptrtoint ptr %ctx43 to i64, !dbg !513
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !513
  %a.ptr46 = inttoptr i64 %fget6 to ptr, !dbg !513
  call void @pre_register_capabilities_foreign_blocks(ptr %a.ptr45, ptr %a.ptr46), !dbg !513
  %i47 = alloca i64, align 8, !dbg !515
  store i64 0, ptr %i47, align 8, !dbg !515
  br label %for.cond48, !dbg !515

for.cond48:                                       ; preds = %for.inc50, %merge
  %i52 = load i64, ptr %i47, align 8, !dbg !515
  %cmp53 = icmp slt i64 %i52, %call7, !dbg !515
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !515

for.body49:                                       ; preds = %for.cond48
  %i54 = load i64, ptr %i47, align 8, !dbg !516
  %idx55 = call i64 @List.__index(i64 %fget6, i64 %i54), !dbg !516
  %decl56 = alloca i64, align 8, !dbg !516
  store i64 %idx55, ptr %decl56, align 8, !dbg !516
    #dbg_declare(ptr %decl56, !505, !DIExpression(), !517)
  %ctx57 = load ptr, ptr %ctx, align 8, !dbg !516
  %v.i6458 = ptrtoint ptr %ctx57 to i64, !dbg !516
  %call59 = call i64 @codegen_decl(i64 %v.i6458, i64 %idx55), !dbg !516
  br label %for.inc50, !dbg !516

for.inc50:                                        ; preds = %for.body49
  %i.cur60 = load i64, ptr %i47, align 8, !dbg !516
  %i.next61 = add i64 %i.cur60, 1, !dbg !516
  store i64 %i.next61, ptr %i47, align 8, !dbg !516
  br label %for.cond48, !dbg !516

for.end51:                                        ; preds = %for.cond48
  %ctx62 = load ptr, ptr %ctx, align 8, !dbg !516
  %v.i6463 = ptrtoint ptr %ctx62 to i64, !dbg !516
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !516
  call void @emit_isolated_worker_mains(ptr %a.ptr64), !dbg !516
  %ctx65 = load ptr, ptr %ctx, align 8, !dbg !518
  %v.i6466 = ptrtoint ptr %ctx65 to i64, !dbg !518
  %ret.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !518
  ret ptr %ret.ptr, !dbg !518
}

declare i64 @File.__field_get_filename(i64)

declare i64 @File.__field_get_decls(i64)

declare ptr @Decl.Enum(i64)

declare i64 @pre_register_enum(i64, i64)

declare ptr @Decl.Trait(i64)

declare i64 @pre_register_trait(i64, i64)

declare i64 @pre_register_fn_types(i64, i64)

declare i64 @register_runtime_typed_fns(i64)

declare i64 @pre_register_isolated_foreign_blocks(i64, i64)

declare i64 @codegen_decl(i64, i64)

define void @codegen_decls(ptr %0, ptr %1) !dbg !519 {
entry:
  %ctx = alloca ptr, align 8, !dbg !518
  store ptr %0, ptr %ctx, align 8, !dbg !518
  %decls = alloca ptr, align 8, !dbg !518
  store ptr %1, ptr %decls, align 8, !dbg !518
  %decls1 = load i64, ptr %decls, align 8, !dbg !524
  %call = call i64 @List.len(i64 %decls1), !dbg !524
  %n = alloca i64, align 8, !dbg !524
  store i64 %call, ptr %n, align 8, !dbg !524
    #dbg_declare(ptr %n, !521, !DIExpression(), !525)
  %i = alloca i64, align 8, !dbg !526
  store i64 0, ptr %i, align 8, !dbg !526
  br label %for.cond, !dbg !526

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !526
  %cmp = icmp slt i64 %i2, %call, !dbg !526
  br i1 %cmp, label %for.body, label %for.end, !dbg !526

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !527
  %i4 = load i64, ptr %i, align 8, !dbg !527
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !527
  %decl = alloca i64, align 8, !dbg !527
  store i64 %idx, ptr %decl, align 8, !dbg !527
    #dbg_declare(ptr %decl, !522, !DIExpression(), !528)
  %match.res = alloca i64, align 8, !dbg !527
  store i64 0, ptr %match.res, align 8, !dbg !527
  %is.null = icmp eq i64 %idx, 0, !dbg !527
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !527

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !527
  %i.next = add i64 %i.cur, 1, !dbg !527
  store i64 %i.next, ptr %i, align 8, !dbg !527
  br label %for.cond, !dbg !527

for.end:                                          ; preds = %for.cond
  %ctx21 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6422 = ptrtoint ptr %ctx21 to i64, !dbg !527
  %decls23 = load i64, ptr %decls, align 8, !dbg !527
  %call24 = call i64 @pre_register_fn_types(i64 %v.i6422, i64 %decls23), !dbg !527
  %ctx25 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6426 = ptrtoint ptr %ctx25 to i64, !dbg !527
  %a.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !527
  %call27 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr), !dbg !527
  %p.nat = zext i1 %call27 to i64, !dbg !527
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !527
  %not = zext i1 %not.cmp to i64, !dbg !527
  %cond = trunc i64 %not to i1, !dbg !527
  br i1 %cond, label %then, label %else, !dbg !527

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !527
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !527
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !527
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !527
  br label %tag.done, !dbg !527

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !527
  br label %tag.done, !dbg !527

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !527
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !527
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !527
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !527
  %ctag = zext i8 %ctag.i8 to i64, !dbg !527
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !527
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !527

match.end:                                        ; preds = %match.arm20, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !527
  br label %for.inc, !dbg !527

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !527
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !527
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !527
  %ctx5 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i64 = ptrtoint ptr %ctx5 to i64, !dbg !527
  %call6 = call i64 @pre_register_enum(i64 %v.i64, i64 %payload), !dbg !527
  store i64 %call6, ptr %match.res, align 8, !dbg !527
  br label %match.end, !dbg !527

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Trait(), !dbg !527
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !527
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !527
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !527
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !527
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !527

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %idx to ptr, !dbg !527
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !527
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !527
  %ctx17 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6418 = ptrtoint ptr %ctx17 to i64, !dbg !527
  %call19 = call i64 @pre_register_trait(i64 %v.i6418, i64 %payload16), !dbg !527
  store i64 %call19, ptr %match.res, align 8, !dbg !527
  br label %match.end, !dbg !527

match.next13:                                     ; preds = %match.next
  br label %match.arm20, !dbg !527

match.arm20:                                      ; preds = %match.next13
  br label %match.end, !dbg !527

then:                                             ; preds = %for.end
  %ctx28 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6429 = ptrtoint ptr %ctx28 to i64, !dbg !527
  %call30 = call i64 @register_runtime_typed_fns(i64 %v.i6429), !dbg !527
  br label %merge, !dbg !527

else:                                             ; preds = %for.end
  br label %merge, !dbg !527

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call30, %then ], [ 0, %else ], !dbg !527
  %ctx31 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6432 = ptrtoint ptr %ctx31 to i64, !dbg !527
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !527
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr33), !dbg !527
  %ctx34 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6435 = ptrtoint ptr %ctx34 to i64, !dbg !527
  %decls36 = load i64, ptr %decls, align 8, !dbg !527
  %call37 = call i64 @pre_register_isolated_foreign_blocks(i64 %v.i6435, i64 %decls36), !dbg !527
  %ctx38 = load ptr, ptr %ctx, align 8, !dbg !527
  %v.i6439 = ptrtoint ptr %ctx38 to i64, !dbg !527
  %decls40 = load i64, ptr %decls, align 8, !dbg !527
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !527
  %a.ptr42 = inttoptr i64 %decls40 to ptr, !dbg !527
  call void @pre_register_capabilities_foreign_blocks(ptr %a.ptr41, ptr %a.ptr42), !dbg !527
  %i43 = alloca i64, align 8, !dbg !529
  store i64 0, ptr %i43, align 8, !dbg !529
  br label %for.cond44, !dbg !529

for.cond44:                                       ; preds = %for.inc46, %merge
  %i48 = load i64, ptr %i43, align 8, !dbg !529
  %cmp49 = icmp slt i64 %i48, %call, !dbg !529
  br i1 %cmp49, label %for.body45, label %for.end47, !dbg !529

for.body45:                                       ; preds = %for.cond44
  %decls50 = load i64, ptr %decls, align 8, !dbg !530
  %i51 = load i64, ptr %i43, align 8, !dbg !530
  %idx52 = call i64 @List.__index(i64 %decls50, i64 %i51), !dbg !530
  %decl53 = alloca i64, align 8, !dbg !530
  store i64 %idx52, ptr %decl53, align 8, !dbg !530
    #dbg_declare(ptr %decl53, !523, !DIExpression(), !531)
  %ctx54 = load ptr, ptr %ctx, align 8, !dbg !530
  %v.i6455 = ptrtoint ptr %ctx54 to i64, !dbg !530
  %call56 = call i64 @codegen_decl(i64 %v.i6455, i64 %idx52), !dbg !530
  br label %for.inc46, !dbg !530

for.inc46:                                        ; preds = %for.body45
  %i.cur57 = load i64, ptr %i43, align 8, !dbg !530
  %i.next58 = add i64 %i.cur57, 1, !dbg !530
  store i64 %i.next58, ptr %i43, align 8, !dbg !530
  br label %for.cond44, !dbg !530

for.end47:                                        ; preds = %for.cond44
  %ctx59 = load ptr, ptr %ctx, align 8, !dbg !530
  %v.i6460 = ptrtoint ptr %ctx59 to i64, !dbg !530
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !530
  call void @emit_isolated_worker_mains(ptr %a.ptr61), !dbg !530
  %ctx62 = load ptr, ptr %ctx, align 8, !dbg !530
  %v.i6463 = ptrtoint ptr %ctx62 to i64, !dbg !530
  %s.ptr = inttoptr i64 %v.i6463 to ptr, !dbg !530
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 63, !dbg !530
  %test_mode = load i64, ptr %field, align 8, !dbg !530
  %cond64 = trunc i64 %test_mode to i1, !dbg !530
  br i1 %cond64, label %then65, label %else66, !dbg !530

then65:                                           ; preds = %for.end47
  %ctx68 = load ptr, ptr %ctx, align 8, !dbg !530
  %v.i6469 = ptrtoint ptr %ctx68 to i64, !dbg !530
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !530
  call void @codegen_test_harness(ptr %a.ptr70), !dbg !530
  br label %merge67, !dbg !530

else66:                                           ; preds = %for.end47
  br label %merge67, !dbg !530

merge67:                                          ; preds = %else66, %then65
  %ifval71 = phi i64 [ 0, %then65 ], [ 0, %else66 ], !dbg !530
  ret void, !dbg !530
}

declare ptr @list_set_at_str(ptr, i64, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_starts_with_prefix", linkageName: "target_starts_with_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 82, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "plen", scope: !2, file: !1, line: 83, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 85, type: !7)
!10 = !DILocation(line: 82, column: 5, scope: !2)
!11 = !DILocation(line: 82, scope: !2)
!12 = !DILocation(line: 83, column: 5, scope: !2)
!13 = !DILocation(line: 83, scope: !2)
!14 = !DILocation(line: 84, column: 22, scope: !2)
!15 = !DILocation(line: 85, column: 5, scope: !2)
!16 = !DILocation(line: 85, scope: !2)
!17 = !DILocation(line: 86, column: 5, scope: !2)
!18 = !DILocation(line: 90, column: 5, scope: !2)
!19 = !DILocation(line: 87, column: 50, scope: !2)
!20 = !DILocation(line: 88, column: 11, scope: !2)
!21 = distinct !DISubprogram(name: "codegen_str_contains", linkageName: "codegen_str_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24, !25, !26, !27, !28}
!23 = !DILocalVariable(name: "slen", scope: !21, file: !1, line: 94, type: !7)
!24 = !DILocalVariable(name: "sublen", scope: !21, file: !1, line: 95, type: !7)
!25 = !DILocalVariable(name: "i", scope: !21, file: !1, line: 97, type: !7)
!26 = !DILocalVariable(name: "limit", scope: !21, file: !1, line: 98, type: !7)
!27 = !DILocalVariable(name: "matched", scope: !21, file: !1, line: 100, type: !7)
!28 = !DILocalVariable(name: "j", scope: !21, file: !1, line: 101, type: !7)
!29 = !DILocation(line: 94, column: 5, scope: !21)
!30 = !DILocation(line: 94, scope: !21)
!31 = !DILocation(line: 95, column: 5, scope: !21)
!32 = !DILocation(line: 95, scope: !21)
!33 = !DILocation(line: 96, column: 24, scope: !21)
!34 = !DILocation(line: 97, column: 5, scope: !21)
!35 = !DILocation(line: 97, scope: !21)
!36 = !DILocation(line: 98, column: 5, scope: !21)
!37 = !DILocation(line: 98, scope: !21)
!38 = !DILocation(line: 99, column: 5, scope: !21)
!39 = !DILocation(line: 100, column: 9, scope: !21)
!40 = !DILocation(line: 100, scope: !21)
!41 = !DILocation(line: 101, column: 9, scope: !21)
!42 = !DILocation(line: 101, scope: !21)
!43 = !DILocation(line: 102, column: 9, scope: !21)
!44 = !DILocation(line: 113, column: 5, scope: !21)
!45 = !DILocation(line: 107, column: 19, scope: !21)
!46 = !DILocation(line: 104, column: 25, scope: !21)
!47 = !DILocation(line: 105, column: 19, scope: !21)
!48 = !DILocation(line: 110, column: 22, scope: !21)
!49 = !DILocation(line: 111, column: 11, scope: !21)
!50 = distinct !DISubprogram(name: "codegen_str_ends_with", linkageName: "codegen_str_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DILocalVariable(name: "slen", scope: !50, file: !1, line: 117, type: !7)
!53 = !DILocalVariable(name: "suflen", scope: !50, file: !1, line: 118, type: !7)
!54 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 120, type: !7)
!55 = !DILocalVariable(name: "start", scope: !50, file: !1, line: 121, type: !7)
!56 = !DILocation(line: 117, column: 5, scope: !50)
!57 = !DILocation(line: 117, scope: !50)
!58 = !DILocation(line: 118, column: 5, scope: !50)
!59 = !DILocation(line: 118, scope: !50)
!60 = !DILocation(line: 119, column: 24, scope: !50)
!61 = !DILocation(line: 120, column: 5, scope: !50)
!62 = !DILocation(line: 120, scope: !50)
!63 = !DILocation(line: 121, column: 5, scope: !50)
!64 = !DILocation(line: 121, scope: !50)
!65 = !DILocation(line: 122, column: 5, scope: !50)
!66 = !DILocation(line: 126, column: 5, scope: !50)
!67 = !DILocation(line: 123, column: 58, scope: !50)
!68 = !DILocation(line: 124, column: 11, scope: !50)
!69 = distinct !DISubprogram(name: "CodegenCtx.new", linkageName: "CodegenCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!71 = !DILocalVariable(name: "ctx", scope: !69, file: !1, line: 261, type: !7)
!72 = !DILocalVariable(name: "m", scope: !69, file: !1, line: 262, type: !7)
!73 = !DILocalVariable(name: "tm", scope: !69, file: !1, line: 265, type: !7)
!74 = !DILocalVariable(name: "b", scope: !69, file: !1, line: 268, type: !7)
!75 = !DILocalVariable(name: "tflags", scope: !69, file: !1, line: 271, type: !7)
!76 = !DILocalVariable(name: "dib", scope: !69, file: !1, line: 284, type: !7)
!77 = !DILocalVariable(name: "dif", scope: !69, file: !1, line: 285, type: !7)
!78 = !DILocalVariable(name: "dicu", scope: !69, file: !1, line: 286, type: !7)
!79 = !DILocalVariable(name: "dt_i64", scope: !69, file: !1, line: 291, type: !7)
!80 = !DILocalVariable(name: "dt_f64", scope: !69, file: !1, line: 292, type: !7)
!81 = !DILocalVariable(name: "dt_bool", scope: !69, file: !1, line: 293, type: !7)
!82 = !DILocalVariable(name: "dt_ptr", scope: !69, file: !1, line: 294, type: !7)
!83 = !DILocation(line: 261, column: 9, scope: !69)
!84 = !DILocation(line: 261, scope: !69)
!85 = !DILocation(line: 262, column: 9, scope: !69)
!86 = !DILocation(line: 262, scope: !69)
!87 = !DILocation(line: 265, column: 9, scope: !69)
!88 = !DILocation(line: 265, scope: !69)
!89 = !DILocation(line: 268, column: 9, scope: !69)
!90 = !DILocation(line: 268, scope: !69)
!91 = !DILocation(line: 271, column: 9, scope: !69)
!92 = !DILocation(line: 271, scope: !69)
!93 = !DILocation(line: 272, column: 62, scope: !69)
!94 = !DILocation(line: 277, column: 69, scope: !69)
!95 = !DILocation(line: 273, column: 70, scope: !69)
!96 = !DILocation(line: 274, column: 71, scope: !69)
!97 = !DILocation(line: 275, column: 68, scope: !69)
!98 = !DILocation(line: 276, column: 68, scope: !69)
!99 = !DILocation(line: 279, column: 62, scope: !69)
!100 = !DILocation(line: 281, column: 64, scope: !69)
!101 = !DILocation(line: 284, column: 9, scope: !69)
!102 = !DILocation(line: 284, scope: !69)
!103 = !DILocation(line: 285, column: 9, scope: !69)
!104 = !DILocation(line: 285, scope: !69)
!105 = !DILocation(line: 286, column: 9, scope: !69)
!106 = !DILocation(line: 286, scope: !69)
!107 = !DILocation(line: 291, column: 9, scope: !69)
!108 = !DILocation(line: 291, scope: !69)
!109 = !DILocation(line: 292, column: 9, scope: !69)
!110 = !DILocation(line: 292, scope: !69)
!111 = !DILocation(line: 293, column: 9, scope: !69)
!112 = !DILocation(line: 293, scope: !69)
!113 = !DILocation(line: 294, column: 9, scope: !69)
!114 = !DILocation(line: 294, scope: !69)
!115 = !DILocation(line: 296, column: 9, scope: !69)
!116 = !DILocation(line: 280, column: 64, scope: !69)
!117 = distinct !DISubprogram(name: "CodegenCtx.set_debug_loc", linkageName: "CodegenCtx.set_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119}
!119 = !DILocalVariable(name: "loc", scope: !117, file: !1, line: 373, type: !7)
!120 = !DILocation(line: 373, column: 13, scope: !117)
!121 = !DILocation(line: 373, scope: !117)
!122 = distinct !DISubprogram(name: "CodegenCtx.clear_debug_loc", linkageName: "CodegenCtx.clear_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "CodegenCtx.emit_var_debug", linkageName: "CodegenCtx.emit_var_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127}
!125 = !DILocalVariable(name: "di_var", scope: !123, file: !1, line: 391, type: !7)
!126 = !DILocalVariable(name: "loc", scope: !123, file: !1, line: 393, type: !7)
!127 = !DILocalVariable(name: "bb", scope: !123, file: !1, line: 394, type: !7)
!128 = !DILocation(line: 389, column: 36, scope: !123)
!129 = !DILocation(line: 390, column: 33, scope: !123)
!130 = !DILocation(line: 391, column: 9, scope: !123)
!131 = !DILocation(line: 391, scope: !123)
!132 = !DILocation(line: 392, column: 26, scope: !123)
!133 = !DILocation(line: 393, column: 9, scope: !123)
!134 = !DILocation(line: 393, scope: !123)
!135 = !DILocation(line: 394, column: 9, scope: !123)
!136 = !DILocation(line: 394, scope: !123)
!137 = distinct !DISubprogram(name: "CodegenCtx.finalize_debug", linkageName: "CodegenCtx.finalize_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 403, column: 31, scope: !137)
!139 = distinct !DISubprogram(name: "CodegenCtx.dispose", linkageName: "CodegenCtx.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = distinct !DISubprogram(name: "CodegenCtx.get_module", linkageName: "CodegenCtx.get_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 425, column: 9, scope: !140)
!142 = distinct !DISubprogram(name: "CodegenCtx.get_target_machine", linkageName: "CodegenCtx.get_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 430, column: 9, scope: !142)
!144 = distinct !DISubprogram(name: "CodegenCtx.get_context", linkageName: "CodegenCtx.get_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 435, column: 9, scope: !144)
!146 = distinct !DISubprogram(name: "CodegenCtx.get_builder", linkageName: "CodegenCtx.get_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 440, column: 9, scope: !146)
!148 = distinct !DISubprogram(name: "CodegenCtx.get_ptr_bits", linkageName: "CodegenCtx.get_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 446, column: 9, scope: !148)
!150 = distinct !DISubprogram(name: "CodegenCtx.get_ty_size", linkageName: "CodegenCtx.get_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152}
!152 = !DILocalVariable(name: "bits", scope: !150, file: !1, line: 451, type: !7)
!153 = !DILocation(line: 451, column: 9, scope: !150)
!154 = !DILocation(line: 451, scope: !150)
!155 = !DILocation(line: 452, column: 25, scope: !150)
!156 = !DILocation(line: 453, column: 25, scope: !150)
!157 = !DILocation(line: 454, column: 9, scope: !150)
!158 = distinct !DISubprogram(name: "CodegenCtx.get_is_bare_metal", linkageName: "CodegenCtx.get_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 460, column: 9, scope: !158)
!160 = distinct !DISubprogram(name: "CodegenCtx.get_is_avr", linkageName: "CodegenCtx.get_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 465, column: 9, scope: !160)
!162 = distinct !DISubprogram(name: "CodegenCtx.print_ir", linkageName: "CodegenCtx.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 470, column: 9, scope: !162)
!164 = distinct !DISubprogram(name: "CodegenCtx.verify", linkageName: "CodegenCtx.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166}
!166 = !DILocalVariable(name: "result", scope: !164, file: !1, line: 475, type: !7)
!167 = !DILocation(line: 475, column: 9, scope: !164)
!168 = !DILocation(line: 475, scope: !164)
!169 = !DILocation(line: 476, column: 9, scope: !164)
!170 = distinct !DISubprogram(name: "CodegenCtx.push_scope", linkageName: "CodegenCtx.push_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!171 = !DILocation(line: 484, column: 26, scope: !170)
!172 = distinct !DISubprogram(name: "CodegenCtx.pop_scope", linkageName: "CodegenCtx.pop_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174}
!174 = !DILocalVariable(name: "i", scope: !172, file: !1, line: 489, type: !7)
!175 = !DILocation(line: 489, column: 9, scope: !172)
!176 = !DILocation(line: 489, scope: !172)
!177 = !DILocation(line: 490, column: 9, scope: !172)
!178 = !DILocation(line: 491, column: 15, scope: !172)
!179 = !DILocation(line: 502, column: 26, scope: !172)
!180 = !DILocation(line: 494, column: 32, scope: !172)
!181 = !DILocation(line: 495, column: 33, scope: !172)
!182 = !DILocation(line: 496, column: 36, scope: !172)
!183 = !DILocation(line: 497, column: 32, scope: !172)
!184 = !DILocation(line: 498, column: 32, scope: !172)
!185 = !DILocation(line: 499, column: 42, scope: !172)
!186 = distinct !DISubprogram(name: "CodegenCtx.push_loop", linkageName: "CodegenCtx.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!187 = distinct !DISubprogram(name: "CodegenCtx.pop_loop", linkageName: "CodegenCtx.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189}
!189 = !DILocalVariable(name: "n", scope: !187, file: !1, line: 513, type: !7)
!190 = !DILocation(line: 513, column: 9, scope: !187)
!191 = !DILocation(line: 513, scope: !187)
!192 = !DILocation(line: 515, column: 33, scope: !187)
!193 = !DILocation(line: 516, column: 32, scope: !187)
!194 = distinct !DISubprogram(name: "CodegenCtx.loop_break_bb", linkageName: "CodegenCtx.loop_break_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196}
!196 = !DILocalVariable(name: "n", scope: !194, file: !1, line: 522, type: !7)
!197 = !DILocation(line: 522, column: 9, scope: !194)
!198 = !DILocation(line: 522, scope: !194)
!199 = !DILocation(line: 523, column: 21, scope: !194)
!200 = !DILocation(line: 524, column: 9, scope: !194)
!201 = distinct !DISubprogram(name: "CodegenCtx.loop_cont_bb", linkageName: "CodegenCtx.loop_cont_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203}
!203 = !DILocalVariable(name: "n", scope: !201, file: !1, line: 529, type: !7)
!204 = !DILocation(line: 529, column: 9, scope: !201)
!205 = !DILocation(line: 529, scope: !201)
!206 = !DILocation(line: 530, column: 21, scope: !201)
!207 = !DILocation(line: 531, column: 9, scope: !201)
!208 = distinct !DISubprogram(name: "CodegenCtx.define_sym", linkageName: "CodegenCtx.define_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = distinct !DISubprogram(name: "CodegenCtx.define_sym_typed", linkageName: "CodegenCtx.define_sym_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym", linkageName: "CodegenCtx.lookup_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212}
!212 = !DILocalVariable(name: "i", scope: !210, file: !1, line: 557, type: !7)
!213 = !DILocation(line: 557, column: 9, scope: !210)
!214 = !DILocation(line: 557, scope: !210)
!215 = !DILocation(line: 558, column: 9, scope: !210)
!216 = !DILocation(line: 559, column: 15, scope: !210)
!217 = !DILocation(line: 564, column: 9, scope: !210)
!218 = !DILocation(line: 561, column: 17, scope: !210)
!219 = distinct !DISubprogram(name: "CodegenCtx.sym_needs_load", linkageName: "CodegenCtx.sym_needs_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !220)
!220 = !{!221}
!221 = !DILocalVariable(name: "i", scope: !219, file: !1, line: 569, type: !7)
!222 = !DILocation(line: 569, column: 9, scope: !219)
!223 = !DILocation(line: 569, scope: !219)
!224 = !DILocation(line: 570, column: 9, scope: !219)
!225 = !DILocation(line: 571, column: 15, scope: !219)
!226 = !DILocation(line: 576, column: 9, scope: !219)
!227 = !DILocation(line: 573, column: 17, scope: !219)
!228 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym_type", linkageName: "CodegenCtx.lookup_sym_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230}
!230 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 581, type: !7)
!231 = !DILocation(line: 581, column: 9, scope: !228)
!232 = !DILocation(line: 581, scope: !228)
!233 = !DILocation(line: 582, column: 9, scope: !228)
!234 = !DILocation(line: 583, column: 15, scope: !228)
!235 = !DILocation(line: 588, column: 9, scope: !228)
!236 = !DILocation(line: 585, column: 17, scope: !228)
!237 = distinct !DISubprogram(name: "CodegenCtx.register_fn_ret_type", linkageName: "CodegenCtx.register_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_ret_type", linkageName: "CodegenCtx.lookup_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !239)
!239 = !{!240}
!240 = !DILocalVariable(name: "i", scope: !238, file: !1, line: 600, type: !7)
!241 = !DILocation(line: 600, column: 9, scope: !238)
!242 = !DILocation(line: 600, scope: !238)
!243 = !DILocation(line: 601, column: 9, scope: !238)
!244 = !DILocation(line: 602, column: 15, scope: !238)
!245 = !DILocation(line: 607, column: 9, scope: !238)
!246 = !DILocation(line: 604, column: 17, scope: !238)
!247 = distinct !DISubprogram(name: "CodegenCtx.register_trait_method", linkageName: "CodegenCtx.register_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!248 = distinct !DISubprogram(name: "CodegenCtx.lookup_trait_method_count", linkageName: "CodegenCtx.lookup_trait_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251}
!250 = !DILocalVariable(name: "count", scope: !248, file: !1, line: 623, type: !7)
!251 = !DILocalVariable(name: "i", scope: !248, file: !1, line: 624, type: !7)
!252 = !DILocation(line: 623, column: 9, scope: !248)
!253 = !DILocation(line: 623, scope: !248)
!254 = !DILocation(line: 624, column: 9, scope: !248)
!255 = !DILocation(line: 624, scope: !248)
!256 = !DILocation(line: 625, column: 9, scope: !248)
!257 = !DILocation(line: 626, column: 15, scope: !248)
!258 = !DILocation(line: 631, column: 9, scope: !248)
!259 = !DILocation(line: 628, column: 23, scope: !248)
!260 = distinct !DISubprogram(name: "CodegenCtx.has_trait_method", linkageName: "CodegenCtx.has_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !261)
!261 = !{!262}
!262 = !DILocalVariable(name: "i", scope: !260, file: !1, line: 636, type: !7)
!263 = !DILocation(line: 636, column: 9, scope: !260)
!264 = !DILocation(line: 636, scope: !260)
!265 = !DILocation(line: 637, column: 9, scope: !260)
!266 = !DILocation(line: 638, column: 15, scope: !260)
!267 = !DILocation(line: 643, column: 9, scope: !260)
!268 = !DILocation(line: 640, column: 17, scope: !260)
!269 = distinct !DISubprogram(name: "CodegenCtx.push_defer", linkageName: "CodegenCtx.push_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = distinct !DISubprogram(name: "CodegenCtx.clear_defers", linkageName: "CodegenCtx.clear_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!271 = !DILocation(line: 660, column: 30, scope: !270)
!272 = !DILocation(line: 661, column: 32, scope: !270)
!273 = !DILocation(line: 662, column: 31, scope: !270)
!274 = !DILocation(line: 663, column: 32, scope: !270)
!275 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_name", linkageName: "CodegenCtx.resolve_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 672, column: 29, scope: !275)
!277 = !DILocation(line: 673, column: 29, scope: !275)
!278 = !DILocation(line: 674, column: 27, scope: !275)
!279 = !DILocation(line: 675, column: 27, scope: !275)
!280 = !DILocation(line: 676, column: 28, scope: !275)
!281 = !DILocation(line: 677, column: 28, scope: !275)
!282 = !DILocation(line: 678, column: 28, scope: !275)
!283 = !DILocation(line: 679, column: 28, scope: !275)
!284 = !DILocation(line: 680, column: 28, scope: !275)
!285 = !DILocation(line: 681, column: 28, scope: !275)
!286 = !DILocation(line: 682, column: 28, scope: !275)
!287 = !DILocation(line: 683, column: 28, scope: !275)
!288 = !DILocation(line: 688, column: 31, scope: !275)
!289 = !DILocation(line: 689, column: 29, scope: !275)
!290 = !DILocation(line: 691, column: 9, scope: !275)
!291 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_expr", linkageName: "CodegenCtx.resolve_type_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!292 = !DILocation(line: 709, column: 33, scope: !291)
!293 = !DILocation(line: 711, column: 9, scope: !291)
!294 = !DILocation(line: 698, column: 17, scope: !291)
!295 = !DILocation(line: 700, column: 34, scope: !291)
!296 = !DILocation(line: 701, column: 37, scope: !291)
!297 = !DILocation(line: 702, column: 36, scope: !291)
!298 = !DILocation(line: 703, column: 36, scope: !291)
!299 = !DILocation(line: 704, column: 35, scope: !291)
!300 = !DILocation(line: 708, column: 38, scope: !291)
!301 = distinct !DISubprogram(name: "CodegenCtx.error", linkageName: "CodegenCtx.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!302 = !DILocation(line: 717, column: 21, scope: !301)
!303 = distinct !DISubprogram(name: "CodegenCtx.register_enum_tag", linkageName: "CodegenCtx.register_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = distinct !DISubprogram(name: "CodegenCtx.register_enum_payload", linkageName: "CodegenCtx.register_enum_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!305 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_tag", linkageName: "CodegenCtx.lookup_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !306)
!306 = !{!307}
!307 = !DILocalVariable(name: "i", scope: !305, file: !1, line: 740, type: !7)
!308 = !DILocation(line: 740, column: 9, scope: !305)
!309 = !DILocation(line: 740, scope: !305)
!310 = !DILocation(line: 741, column: 9, scope: !305)
!311 = !DILocation(line: 742, column: 15, scope: !305)
!312 = !DILocation(line: 747, column: 9, scope: !305)
!313 = !DILocation(line: 744, column: 17, scope: !305)
!314 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_payload_type", linkageName: "CodegenCtx.lookup_enum_payload_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !315)
!315 = !{!316}
!316 = !DILocalVariable(name: "i", scope: !314, file: !1, line: 752, type: !7)
!317 = !DILocation(line: 752, column: 9, scope: !314)
!318 = !DILocation(line: 752, scope: !314)
!319 = !DILocation(line: 753, column: 9, scope: !314)
!320 = !DILocation(line: 754, column: 15, scope: !314)
!321 = !DILocation(line: 759, column: 9, scope: !314)
!322 = !DILocation(line: 756, column: 17, scope: !314)
!323 = distinct !DISubprogram(name: "CodegenCtx.register_struct_field", linkageName: "CodegenCtx.register_struct_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!324 = distinct !DISubprogram(name: "CodegenCtx.register_struct_count", linkageName: "CodegenCtx.register_struct_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!325 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_index", linkageName: "CodegenCtx.lookup_struct_field_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327}
!327 = !DILocalVariable(name: "i", scope: !325, file: !1, line: 781, type: !7)
!328 = !DILocation(line: 781, column: 9, scope: !325)
!329 = !DILocation(line: 781, scope: !325)
!330 = !DILocation(line: 782, column: 9, scope: !325)
!331 = !DILocation(line: 783, column: 15, scope: !325)
!332 = !DILocation(line: 788, column: 9, scope: !325)
!333 = !DILocation(line: 785, column: 17, scope: !325)
!334 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_type", linkageName: "CodegenCtx.lookup_struct_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !335)
!335 = !{!336}
!336 = !DILocalVariable(name: "i", scope: !334, file: !1, line: 792, type: !7)
!337 = !DILocation(line: 792, column: 9, scope: !334)
!338 = !DILocation(line: 792, scope: !334)
!339 = !DILocation(line: 793, column: 9, scope: !334)
!340 = !DILocation(line: 794, column: 15, scope: !334)
!341 = !DILocation(line: 799, column: 9, scope: !334)
!342 = !DILocation(line: 796, column: 17, scope: !334)
!343 = distinct !DISubprogram(name: "CodegenCtx.resolve_vela_to_llvm_type", linkageName: "CodegenCtx.resolve_vela_to_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!344 = !DILocation(line: 808, column: 29, scope: !343)
!345 = !DILocation(line: 809, column: 29, scope: !343)
!346 = !DILocation(line: 810, column: 61, scope: !343)
!347 = !DILocation(line: 811, column: 45, scope: !343)
!348 = !DILocation(line: 812, column: 45, scope: !343)
!349 = !DILocation(line: 813, column: 45, scope: !343)
!350 = !DILocation(line: 814, column: 28, scope: !343)
!351 = !DILocation(line: 815, column: 28, scope: !343)
!352 = !DILocation(line: 816, column: 71, scope: !343)
!353 = !DILocation(line: 817, column: 46, scope: !343)
!354 = !DILocation(line: 820, column: 41, scope: !343)
!355 = !DILocation(line: 822, column: 55, scope: !343)
!356 = !DILocation(line: 823, column: 52, scope: !343)
!357 = !DILocation(line: 826, column: 9, scope: !343)
!358 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_count", linkageName: "CodegenCtx.lookup_struct_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !359)
!359 = !{!360}
!360 = !DILocalVariable(name: "i", scope: !358, file: !1, line: 854, type: !7)
!361 = !DILocation(line: 849, column: 9, scope: !362)
!362 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_type", linkageName: "CodegenCtx.lookup_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !363)
!363 = !{!364}
!364 = !DILocalVariable(name: "i", scope: !362, file: !1, line: 842, type: !7)
!365 = !DILocation(line: 854, column: 9, scope: !358)
!366 = !DILocation(line: 854, scope: !358)
!367 = !DILocation(line: 855, column: 9, scope: !358)
!368 = !DILocation(line: 856, column: 15, scope: !358)
!369 = !DILocation(line: 861, column: 9, scope: !358)
!370 = !DILocation(line: 858, column: 17, scope: !358)
!371 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_llvm_type", linkageName: "CodegenCtx.lookup_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !372)
!372 = !{!373}
!373 = !DILocalVariable(name: "i", scope: !371, file: !1, line: 886, type: !7)
!374 = !DILocation(line: 877, column: 9, scope: !375)
!375 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_llvm_type", linkageName: "CodegenCtx.lookup_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !376)
!376 = !{!377}
!377 = !DILocalVariable(name: "i", scope: !375, file: !1, line: 870, type: !7)
!378 = !DILocation(line: 886, column: 9, scope: !371)
!379 = !DILocation(line: 886, scope: !371)
!380 = !DILocation(line: 887, column: 9, scope: !371)
!381 = !DILocation(line: 888, column: 15, scope: !371)
!382 = !DILocation(line: 893, column: 9, scope: !371)
!383 = !DILocation(line: 890, column: 17, scope: !371)
!384 = distinct !DISubprogram(name: "CodegenCtx.resolve_fn_ret_llvm_type", linkageName: "CodegenCtx.resolve_fn_ret_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !385)
!385 = !{!386}
!386 = !DILocalVariable(name: "ret_type", scope: !384, file: !1, line: 829, type: !7)
!387 = !DILocation(line: 829, column: 9, scope: !384)
!388 = !DILocation(line: 829, scope: !384)
!389 = !DILocation(line: 831, column: 29, scope: !384)
!390 = !DILocation(line: 832, column: 9, scope: !384)
!391 = distinct !DISubprogram(name: "CodegenCtx.register_fn_type", linkageName: "CodegenCtx.register_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!392 = !DILocation(line: 842, column: 9, scope: !362)
!393 = !DILocation(line: 842, scope: !362)
!394 = !DILocation(line: 843, column: 9, scope: !362)
!395 = !DILocation(line: 844, column: 15, scope: !362)
!396 = !DILocation(line: 846, column: 17, scope: !362)
!397 = distinct !DISubprogram(name: "CodegenCtx.register_struct_llvm_type", linkageName: "CodegenCtx.register_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!398 = !DILocation(line: 870, column: 9, scope: !375)
!399 = !DILocation(line: 870, scope: !375)
!400 = !DILocation(line: 871, column: 9, scope: !375)
!401 = !DILocation(line: 872, column: 15, scope: !375)
!402 = !DILocation(line: 874, column: 17, scope: !375)
!403 = distinct !DISubprogram(name: "CodegenCtx.register_enum_llvm_type", linkageName: "CodegenCtx.register_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!404 = distinct !DISubprogram(name: "CodegenCtx.enum_type_has_payload", linkageName: "CodegenCtx.enum_type_has_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !405)
!405 = !{!406}
!406 = !DILocalVariable(name: "i", scope: !404, file: !1, line: 897, type: !7)
!407 = !DILocation(line: 897, column: 9, scope: !404)
!408 = !DILocation(line: 897, scope: !404)
!409 = !DILocation(line: 898, column: 9, scope: !404)
!410 = !DILocation(line: 899, column: 15, scope: !404)
!411 = !DILocation(line: 904, column: 9, scope: !404)
!412 = !DILocation(line: 901, column: 17, scope: !404)
!413 = distinct !DISubprogram(name: "CodegenCtx.register_foreign_fn", linkageName: "CodegenCtx.register_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!414 = distinct !DISubprogram(name: "CodegenCtx.lookup_foreign_fn_val", linkageName: "CodegenCtx.lookup_foreign_fn_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !415)
!415 = !{!416}
!416 = !DILocalVariable(name: "i", scope: !414, file: !1, line: 921, type: !7)
!417 = !DILocation(line: 921, column: 9, scope: !414)
!418 = !DILocation(line: 921, scope: !414)
!419 = !DILocation(line: 922, column: 9, scope: !414)
!420 = !DILocation(line: 923, column: 15, scope: !414)
!421 = !DILocation(line: 928, column: 9, scope: !414)
!422 = !DILocation(line: 925, column: 17, scope: !414)
!423 = distinct !DISubprogram(name: "CodegenCtx.lookup_foreign_fn_ty", linkageName: "CodegenCtx.lookup_foreign_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !424)
!424 = !{!425}
!425 = !DILocalVariable(name: "i", scope: !423, file: !1, line: 933, type: !7)
!426 = !DILocation(line: 933, column: 9, scope: !423)
!427 = !DILocation(line: 933, scope: !423)
!428 = !DILocation(line: 934, column: 9, scope: !423)
!429 = !DILocation(line: 935, column: 15, scope: !423)
!430 = !DILocation(line: 940, column: 9, scope: !423)
!431 = !DILocation(line: 937, column: 17, scope: !423)
!432 = distinct !DISubprogram(name: "CodegenCtx.is_foreign_fn", linkageName: "CodegenCtx.is_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !433)
!433 = !{!434}
!434 = !DILocalVariable(name: "i", scope: !432, file: !1, line: 944, type: !7)
!435 = !DILocation(line: 944, column: 9, scope: !432)
!436 = !DILocation(line: 944, scope: !432)
!437 = !DILocation(line: 945, column: 9, scope: !432)
!438 = !DILocation(line: 946, column: 15, scope: !432)
!439 = !DILocation(line: 949, column: 9, scope: !432)
!440 = !DILocation(line: 947, column: 51, scope: !432)
!441 = distinct !DISubprogram(name: "CodegenCtx.pre_register_payload_enum_types", linkageName: "CodegenCtx.pre_register_payload_enum_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !442)
!442 = !{!443, !444, !445, !446, !447, !448, !449, !450, !451, !452, !453, !454}
!443 = !DILocalVariable(name: "i", scope: !441, file: !1, line: 956, type: !7)
!444 = !DILocalVariable(name: "n", scope: !441, file: !1, line: 957, type: !7)
!445 = !DILocalVariable(name: "word_ty", scope: !441, file: !1, line: 961, type: !7)
!446 = !DILocalVariable(name: "etypes", scope: !441, file: !1, line: 962, type: !7)
!447 = !DILocalVariable(name: "ctor_param_types", scope: !441, file: !1, line: 971, type: !7)
!448 = !DILocalVariable(name: "payload_ctor_fn_ty", scope: !441, file: !1, line: 973, type: !7)
!449 = !DILocalVariable(name: "empty_param_types", scope: !441, file: !1, line: 974, type: !7)
!450 = !DILocalVariable(name: "nullary_ctor_fn_ty", scope: !441, file: !1, line: 975, type: !7)
!451 = !DILocalVariable(name: "tn", scope: !441, file: !1, line: 979, type: !7)
!452 = !DILocalVariable(name: "et", scope: !441, file: !1, line: 982, type: !7)
!453 = !DILocalVariable(name: "tn", scope: !441, file: !1, line: 993, type: !7)
!454 = !DILocalVariable(name: "qualified", scope: !441, file: !1, line: 995, type: !7)
!455 = !DILocation(line: 955, column: 34, scope: !441)
!456 = !DILocation(line: 956, column: 9, scope: !441)
!457 = !DILocation(line: 956, scope: !441)
!458 = !DILocation(line: 957, column: 9, scope: !441)
!459 = !DILocation(line: 957, scope: !441)
!460 = !DILocation(line: 961, column: 9, scope: !441)
!461 = !DILocation(line: 961, scope: !441)
!462 = !DILocation(line: 962, column: 9, scope: !441)
!463 = !DILocation(line: 962, scope: !441)
!464 = !DILocation(line: 971, column: 9, scope: !441)
!465 = !DILocation(line: 971, scope: !441)
!466 = !DILocation(line: 973, column: 9, scope: !441)
!467 = !DILocation(line: 973, scope: !441)
!468 = !DILocation(line: 974, column: 9, scope: !441)
!469 = !DILocation(line: 974, scope: !441)
!470 = !DILocation(line: 975, column: 9, scope: !441)
!471 = !DILocation(line: 975, scope: !441)
!472 = !DILocation(line: 978, column: 9, scope: !441)
!473 = !DILocation(line: 979, column: 13, scope: !441)
!474 = !DILocation(line: 979, scope: !441)
!475 = !DILocation(line: 991, column: 11, scope: !441)
!476 = !DILocation(line: 992, column: 9, scope: !441)
!477 = !DILocation(line: 982, column: 21, scope: !441)
!478 = !DILocation(line: 986, column: 15, scope: !441)
!479 = !DILocation(line: 982, scope: !441)
!480 = !DILocation(line: 993, column: 13, scope: !441)
!481 = !DILocation(line: 993, scope: !441)
!482 = !DILocation(line: 1004, column: 15, scope: !441)
!483 = !DILocation(line: 995, column: 17, scope: !441)
!484 = !DILocation(line: 995, scope: !441)
!485 = distinct !DISubprogram(name: "codegen_target_ty_size", linkageName: "codegen_target_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !486)
!486 = !{!487}
!487 = !DILocalVariable(name: "bits", scope: !485, file: !1, line: 1027, type: !7)
!488 = !DILocation(line: 1022, column: 5, scope: !489)
!489 = distinct !DISubprogram(name: "codegen_target_ptr_bits", linkageName: "codegen_target_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!490 = !DILocation(line: 1027, column: 5, scope: !485)
!491 = !DILocation(line: 1027, scope: !485)
!492 = !DILocation(line: 1028, column: 21, scope: !485)
!493 = !DILocation(line: 1029, column: 21, scope: !485)
!494 = !DILocation(line: 1030, column: 5, scope: !485)
!495 = distinct !DISubprogram(name: "codegen_target_is_avr", linkageName: "codegen_target_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!496 = !DILocation(line: 1014, column: 5, scope: !495)
!497 = distinct !DISubprogram(name: "codegen_target_is_bare_metal", linkageName: "codegen_target_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!498 = !DILocation(line: 1018, column: 5, scope: !497)
!499 = distinct !DISubprogram(name: "codegen_file", linkageName: "codegen_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !500)
!500 = !{!501, !502, !503, !504, !505}
!501 = !DILocalVariable(name: "ctx", scope: !499, file: !1, line: 1040, type: !7)
!502 = !DILocalVariable(name: "decls", scope: !499, file: !1, line: 1041, type: !7)
!503 = !DILocalVariable(name: "n", scope: !499, file: !1, line: 1042, type: !7)
!504 = !DILocalVariable(name: "decl", scope: !499, file: !1, line: 1045, type: !7)
!505 = !DILocalVariable(name: "decl", scope: !499, file: !1, line: 1069, type: !7)
!506 = !DILocation(line: 1040, column: 5, scope: !499)
!507 = !DILocation(line: 1040, scope: !499)
!508 = !DILocation(line: 1041, column: 5, scope: !499)
!509 = !DILocation(line: 1041, scope: !499)
!510 = !DILocation(line: 1042, column: 5, scope: !499)
!511 = !DILocation(line: 1042, scope: !499)
!512 = !DILocation(line: 1044, column: 5, scope: !499)
!513 = !DILocation(line: 1045, column: 9, scope: !499)
!514 = !DILocation(line: 1045, scope: !499)
!515 = !DILocation(line: 1068, column: 5, scope: !499)
!516 = !DILocation(line: 1069, column: 9, scope: !499)
!517 = !DILocation(line: 1069, scope: !499)
!518 = !DILocation(line: 1074, column: 5, scope: !499)
!519 = distinct !DISubprogram(name: "codegen_decls", linkageName: "codegen_decls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !520)
!520 = !{!521, !522, !523}
!521 = !DILocalVariable(name: "n", scope: !519, file: !1, line: 1080, type: !7)
!522 = !DILocalVariable(name: "decl", scope: !519, file: !1, line: 1083, type: !7)
!523 = !DILocalVariable(name: "decl", scope: !519, file: !1, line: 1106, type: !7)
!524 = !DILocation(line: 1080, column: 5, scope: !519)
!525 = !DILocation(line: 1080, scope: !519)
!526 = !DILocation(line: 1082, column: 5, scope: !519)
!527 = !DILocation(line: 1083, column: 9, scope: !519)
!528 = !DILocation(line: 1083, scope: !519)
!529 = !DILocation(line: 1105, column: 5, scope: !519)
!530 = !DILocation(line: 1106, column: 9, scope: !519)
!531 = !DILocation(line: 1106, scope: !519)
